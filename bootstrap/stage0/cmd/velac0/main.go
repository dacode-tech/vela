package main

import (
	"flag"
	"fmt"
	"os"
	"runtime/debug"

	"github.com/vela-lang/vela/bootstrap/stage0/ast"
	"github.com/vela-lang/vela/bootstrap/stage0/codegen"
	"github.com/vela-lang/vela/bootstrap/stage0/parser"
	"github.com/vela-lang/vela/bootstrap/stage0/types"
)

func main() {
	// Limit memory to 2GB to prevent runaway allocation from parser bugs
	debug.SetMemoryLimit(2 * 1024 * 1024 * 1024)

	emit := flag.String("emit", "llvm-ir", "Output format: llvm-ir, ast")
	output := flag.String("o", "", "Output file (default: stdout)")
	flag.Parse()

	if flag.NArg() < 1 {
		fmt.Fprintln(os.Stderr, "usage: velac0 [options] <file.vl> [file2.vl ...]")
		os.Exit(1)
	}

	// Parse all input files and merge declarations
	merged := &ast.File{Filename: flag.Arg(0)}
	hasErrors := false

	for _, filename := range flag.Args() {
		source, err := os.ReadFile(filename)
		if err != nil {
			fmt.Fprintf(os.Stderr, "error: %s\n", err)
			os.Exit(1)
		}

		p := parser.New(string(source), filename)
		file, errs := p.ParseFile(filename)
		if len(errs) > 0 {
			for _, e := range errs {
				fmt.Fprintf(os.Stderr, "%s: parse error: %s\n", filename, e)
			}
			hasErrors = true
			continue
		}
		merged.Decls = append(merged.Decls, file.Decls...)
	}

	if hasErrors {
		os.Exit(1)
	}

	// Type check
	checker := types.NewChecker()
	tyErrs := checker.Check(merged)
	if len(tyErrs) > 0 {
		for _, e := range tyErrs {
			fmt.Fprintf(os.Stderr, "type error: %s\n", e)
		}
		// Continue anyway for bootstrap — type errors are expected
		// since the type checker is simplified
		fmt.Fprintf(os.Stderr, "warning: %d type errors (continuing for bootstrap)\n", len(tyErrs))
	}

	var out string
	switch *emit {
	case "llvm-ir":
		emitter := codegen.New(checker)
		out = emitter.EmitFile(merged)
	case "ast":
		out = fmt.Sprintf("%+v\n", merged)
	default:
		fmt.Fprintf(os.Stderr, "unknown emit format: %s\n", *emit)
		os.Exit(1)
	}

	if *output != "" {
		if err := os.WriteFile(*output, []byte(out), 0644); err != nil {
			fmt.Fprintf(os.Stderr, "error writing output: %s\n", err)
			os.Exit(1)
		}
	} else {
		fmt.Print(out)
	}
}

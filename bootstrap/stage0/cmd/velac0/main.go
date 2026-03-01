package main

import (
	"flag"
	"fmt"
	"os"

	"github.com/vela-lang/vela/bootstrap/stage0/codegen"
	"github.com/vela-lang/vela/bootstrap/stage0/parser"
	"github.com/vela-lang/vela/bootstrap/stage0/types"
)

func main() {
	emit := flag.String("emit", "llvm-ir", "Output format: llvm-ir, ast")
	output := flag.String("o", "", "Output file (default: stdout)")
	flag.Parse()

	if flag.NArg() < 1 {
		fmt.Fprintln(os.Stderr, "usage: velac0 [options] <file.vl>")
		os.Exit(1)
	}

	filename := flag.Arg(0)
	source, err := os.ReadFile(filename)
	if err != nil {
		fmt.Fprintf(os.Stderr, "error: %s\n", err)
		os.Exit(1)
	}

	// Parse
	p := parser.New(string(source), filename)
	file, errs := p.ParseFile(filename)
	if len(errs) > 0 {
		for _, e := range errs {
			fmt.Fprintf(os.Stderr, "parse error: %s\n", e)
		}
		os.Exit(1)
	}

	// Type check
	checker := types.NewChecker()
	tyErrs := checker.Check(file)
	if len(tyErrs) > 0 {
		for _, e := range tyErrs {
			fmt.Fprintf(os.Stderr, "type error: %s\n", e)
		}
		os.Exit(1)
	}

	var out string
	switch *emit {
	case "llvm-ir":
		emitter := codegen.New(checker)
		out = emitter.EmitFile(file)
	case "ast":
		out = fmt.Sprintf("%+v\n", file)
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

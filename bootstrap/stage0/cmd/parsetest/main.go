package main

import (
	"fmt"
	"os"
	"path/filepath"

	"github.com/vela-lang/vela/bootstrap/stage0/parser"
)

func main() {
	files, _ := filepath.Glob("/Users/mouse/RPM/vela/bootstrap/stage1/src/*.vl")
	if len(files) == 0 {
		fmt.Println("No .vl files found")
		os.Exit(1)
	}
	totalErrors := 0
	totalDecls := 0
	for _, f := range files {
		src, err := os.ReadFile(f)
		if err != nil {
			fmt.Printf("READ ERROR %s: %s\n", f, err)
			continue
		}
		p := parser.New(string(src), filepath.Base(f))
		file, errs := p.ParseFile(filepath.Base(f))
		nDecls := len(file.Decls)
		if len(errs) > 0 {
			fmt.Printf("FAIL %s: %d errors, %d decls\n", filepath.Base(f), len(errs), nDecls)
			for i, e := range errs {
				if i < 10 {
					fmt.Printf("  %s\n", e)
				}
			}
			if len(errs) > 10 {
				fmt.Printf("  ... and %d more\n", len(errs)-10)
			}
			totalErrors += len(errs)
		} else {
			fmt.Printf("OK   %s: %d decls\n", filepath.Base(f), nDecls)
		}
		totalDecls += nDecls
	}
	fmt.Printf("\nTotal: %d files, %d decls, %d errors\n", len(files), totalDecls, totalErrors)
}

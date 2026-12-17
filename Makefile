PDFLATEX ?= pdflatex

.PHONY: check
check:
	@set -eu; \
	build_dir=$$(mktemp -d .listingsextra-check.XXXXXX); \
	trap 'rm -rf "$$build_dir"' 0; \
	trap 'exit 1' 1 2 3 15; \
	"$(PDFLATEX)" -no-shell-escape -halt-on-error -interaction=nonstopmode \
		-file-line-error -output-directory="$$build_dir" tests/languages.tex; \
	test -s "$$build_dir/languages.pdf"

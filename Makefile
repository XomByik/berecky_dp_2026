.PHONY: all clean

all: thesis.pdf

thesis.pdf: thesis.tex metadata.tex acronyms.tex glossary.tex bibliography.bib \
            chapters/*.tex appendixes/*.tex
	mkdir -p build/chapters build/appendixes
	lualatex -shell-escape -interaction=nonstopmode -output-directory=build thesis.tex
	biber --input-directory=build --output-directory=build thesis
	makeglossaries -d build thesis
	lualatex -shell-escape -interaction=nonstopmode -output-directory=build thesis.tex
	lualatex -shell-escape -interaction=nonstopmode -output-directory=build thesis.tex
	cp build/thesis.pdf thesis.pdf

clean:
	rm -rf build _minted-thesis thesis.pdf

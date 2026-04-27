# ISVS Specification

This repository contains the LaTeX source and compiled output for the ISVS specification document.

## Structure

- `ISVS_Specification.pdf`: final compiled PDF.
- `src/main.tex`: main LaTeX source file.
- `src/refs.bib`: bibliography database.
- `.build/`: LaTeX intermediate files (aux, log, bcf, bbl, etc.).

The project is configured so that:
- the final PDF exists only at the repository root as `ISVS_Specification.pdf`,
- intermediate files are written to `.build/` at the repository root,
- no build artifacts are left inside `src/`.

## Build (VS Code)

Use the LaTeX Workshop recipe `latexmk (xelatex+biber via .latexmkrc)`.

## Build (CLI from project root)

Run:

```bash
latexmk -pdf -interaction=nonstopmode -file-line-error -norc -r .latexmkrc -cd src/main.tex
```

## Build (CLI from src/)

Run:

```bash
latexmk -pdf -interaction=nonstopmode -file-line-error -norc -r ../.latexmkrc main.tex
```

Both commands produce the same result:
- `ISVS_Specification.pdf` at repository root,
- intermediates in `.build/` at repository root.

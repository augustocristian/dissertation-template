# Build the thesis: XeLaTeX + biber (the class needs fontspec; pdflatex fails).
# Run `make help` for the targets. Needs a POSIX shell with grep/sed/rm (Linux,
# macOS, Git Bash, the Dev Container); `make docker` also needs Docker, and on
# Windows must be run from Git Bash.

MAIN    := main
XELATEX := xelatex -interaction=nonstopmode -halt-on-error -synctex=1
BIBER   := biber
AUX     := aux bcf bbl blg log toc lof lot lol out run.xml synctex.gz
SOURCES := $(MAIN).tex uniovitfg.cls extracommands.sty abstract.tex declaration.tex \
           acknowledgements.tex bibliography.bib \
           $(wildcard chapters/*.tex sheets/*.tex img/diagrams/*.tex img/logos/* snippets/*)
# The image is read from the Dev Container definition: one source of truth.
IMAGE   := $(shell sed -n 's/.*"image": *"\([^"]*\)".*/\1/p' .devcontainer/devcontainer.json)

.DEFAULT_GOAL := pdf
.PHONY: pdf rebuild quick check clean distclean name docker help

pdf: $(MAIN).pdf check ## Build main.pdf if any source changed, then check it

# Same sequence as CI and the Dev Container recipe: xelatex, biber, xelatex x2
# (the last two passes settle the index, cross-references and bibliography).
$(MAIN).pdf: $(SOURCES)
	$(XELATEX) $(MAIN).tex
	$(BIBER) $(MAIN)
	$(XELATEX) $(MAIN).tex
	$(XELATEX) $(MAIN).tex

rebuild: distclean pdf ## Clean everything and build from scratch (what CI does)

quick: ## Single XeLaTeX pass (fast preview; no bibliography refresh)
	$(XELATEX) $(MAIN).tex

check: ## Fail on LaTeX errors or undefined references (what CI checks)
	@if grep -n '^! ' $(MAIN).log; then echo "ERROR: $(MAIN).log has LaTeX errors"; exit 1; fi
	@if grep -E 'LaTeX Warning: (Reference|Citation) .* undefined' $(MAIN).log; then \
	  echo "ERROR: undefined references/citations remain"; exit 1; fi
	@echo "OK: $(MAIN).pdf built, no errors, no undefined references"

clean: ## Remove auxiliary files (keeps main.pdf)
	rm -f $(foreach e,$(AUX),$(MAIN).$(e))

distclean: clean ## Clean + remove main.pdf
	rm -f $(MAIN).pdf

name: ## Print the name CI gives the PDF
	@bash .github/scripts/pdf-name.sh $(MAIN).tex

docker: ## Rebuild inside the pinned TeX Live image (no local LaTeX needed)
	docker run --rm -v "$(CURDIR)":/work -w /work $(IMAGE) make rebuild

help: ## Show this help
	@grep -E '^[a-z]+:.*## ' $(MAKEFILE_LIST) | sed 's/:[^#]*## /\t/' | sort

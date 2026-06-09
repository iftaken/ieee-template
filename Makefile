# ============================================================
# IEEE Journal Template - Makefile
# IEEEtran document class
# ============================================================

MAIN = main
SHELL = bash

.PHONY : main clean cleanall help

.DEFAULT_GOAL := help

help: ## Show available commands
	@grep -E '^[a-zA-Z_-]+ :.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = " :.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

main : $(MAIN).pdf ## Compile paper (main.pdf)

$(MAIN).pdf : main.tex references.bib FORCE_MAKE
	tectonic -X compile main.tex

FORCE_MAKE:

clean : ## Clean intermediate build files
	@rm -f *.aux *.log *.out *.toc *.bbl *.blg *.synctex.gz *.fdb_latexmk *.fls *.spl *.glo *.gls *.alg *.idx *.ind *.ilg *.brf *.nav *.snm *.vrb *.xdy *.run.xml
	@echo "Intermediate files cleaned"

cleanall : clean ## Clean all generated files (including PDF)
	@rm -f $(MAIN).pdf
	@echo "All generated files cleaned (including PDF)"

init : ## Run initialization script
	bash init.sh

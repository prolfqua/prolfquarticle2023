# The saved Benchmark objects require this historical version of prolfqua.
PROLFQUA_TAG := v.1.5.0
PROLFQUA_URL := https://github.com/fgcz/prolfqua/archive/refs/tags/$(PROLFQUA_TAG).tar.gz
PAPER_LIB := $(CURDIR)/lib
PAPER_SOURCE := inst/article/paper.Rmd

.PHONY: install-prolfqua paper

$(PAPER_LIB)/prolfqua/DESCRIPTION:
	mkdir -p "$(PAPER_LIB)"
	curl -fsSL "$(PROLFQUA_URL)" -o "$(PAPER_LIB)/prolfqua-$(PROLFQUA_TAG).tar.gz"
	R_LIBS="$(PAPER_LIB)" R CMD INSTALL -l "$(PAPER_LIB)" "$(PAPER_LIB)/prolfqua-$(PROLFQUA_TAG).tar.gz"

install-prolfqua: $(PAPER_LIB)/prolfqua/DESCRIPTION

paper: install-prolfqua
	R_LIBS="$(PAPER_LIB)" Rscript -e "rmarkdown::render('$(PAPER_SOURCE)', output_dir = '.')"

help-package:
	@echo ""
	@echo "Article:"
	@echo "  make paper             - render paper.pdf with the historical prolfqua release"
	@echo "  make install-prolfqua  - install prolfqua $(PROLFQUA_TAG) into lib/"

clean-package:
	rm -f paper.pdf paper.tex paper.log paper.html
	rm -rf paper_files _bookdown_files

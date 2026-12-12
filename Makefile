.PHONY: all install-prolfqua paper clean help

# prolfqua 1.5.0: the last release with the Benchmark class whose objects Benchresults/ holds
PROLFQUA_TAG := v.1.5.0
PROLFQUA_URL := https://github.com/fgcz/prolfqua/archive/refs/tags/$(PROLFQUA_TAG).tar.gz
LIB := $(CURDIR)/lib

all: paper

help:
	@echo "  make install-prolfqua  - install prolfqua $(PROLFQUA_TAG) into lib/"
	@echo "  make paper            - render paper.Rmd to paper.pdf with the prolfqua in lib/"
	@echo "  make clean            - remove generated outputs"

$(LIB)/prolfqua/DESCRIPTION:
	mkdir -p $(LIB) src
	curl -fsSL $(PROLFQUA_URL) | tar -xz -C src
	R_LIBS=$(LIB) R CMD INSTALL -l $(LIB) src/prolfqua-$(PROLFQUA_TAG) > install_prolfqua.log 2>&1

install-prolfqua: $(LIB)/prolfqua/DESCRIPTION

paper: install-prolfqua
	R_LIBS=$(LIB) Rscript -e "rmarkdown::render('paper.Rmd')"

clean:
	rm -f paper.pdf paper.tex paper.log paper.html
	rm -rf paper_files _bookdown_files

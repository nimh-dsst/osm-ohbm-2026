# Makefile for OSM OHBM 2026 A0 Poster

.PHONY: all compile slides clean help

# tectonic + biber live in the shared OSM venv on the MacBook
OSM_VENV_BIN ?= $(HOME)/proj/osm/venv/bin
export PATH := $(OSM_VENV_BIN):$(PATH)

POSTER_DIR := latex-poster
POSTER_SRC := osm-ohbm-2026-poster.tex

SLIDES_DIR := latex-emrg-sess-slides
SLIDES_SRC := osm-ohbm-2026-emergent-session.tex

all: compile slides

# Compile the poster with tectonic (handles biber internally)
compile:
	@echo "Compiling OHBM 2026 poster..."
	cd $(POSTER_DIR) && tectonic -X compile $(POSTER_SRC)
	@echo "Output: $(POSTER_DIR)/osm-ohbm-2026-poster.pdf"

# Compile the Open Science Room emergent-session slides (beamer)
slides:
	@echo "Compiling OHBM 2026 emergent-session slides..."
	cd $(SLIDES_DIR) && tectonic -X compile $(SLIDES_SRC)
	@echo "Output: $(SLIDES_DIR)/osm-ohbm-2026-emergent-session.pdf"

# Remove LaTeX auxiliary files
clean:
	@echo "Cleaning auxiliary files..."
	cd $(POSTER_DIR) && rm -f *.aux *.bbl *.bcf *.blg *.log *.out *.run.xml *.toc
	cd $(SLIDES_DIR) && rm -f *.aux *.log *.nav *.out *.snm *.toc *.vrb

help:
	@echo "Targets:"
	@echo "  compile  - build latex-poster/osm-ohbm-2026-poster.pdf with tectonic"
	@echo "  slides   - build latex-emrg-sess-slides/osm-ohbm-2026-emergent-session.pdf with tectonic"
	@echo "  clean    - remove LaTeX auxiliary files"

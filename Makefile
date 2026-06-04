# Makefile for OSM OHBM 2026 A0 Poster

.PHONY: all compile clean help

# tectonic + biber live in the shared OSM venv on the MacBook
OSM_VENV_BIN ?= $(HOME)/proj/osm/venv/bin
export PATH := $(OSM_VENV_BIN):$(PATH)

POSTER_DIR := latex-poster
POSTER_SRC := poster.tex

all: compile

# Compile the poster with tectonic (handles biber internally)
compile:
	@echo "Compiling OHBM 2026 poster..."
	cd $(POSTER_DIR) && tectonic -X compile $(POSTER_SRC)
	@echo "Output: $(POSTER_DIR)/poster.pdf"

# Remove LaTeX auxiliary files
clean:
	@echo "Cleaning auxiliary files..."
	cd $(POSTER_DIR) && rm -f *.aux *.bbl *.bcf *.blg *.log *.out *.run.xml *.toc

help:
	@echo "Targets:"
	@echo "  compile  - build latex-poster/poster.pdf with tectonic"
	@echo "  clean    - remove LaTeX auxiliary files"

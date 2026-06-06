# CLAUDE.md - OSM OHBM 2026 Poster

Persistent project context for agents working in this repo. For the current
task state and next steps, read `HANDOFF.md`.

## What this is

An A0 **portrait** LaTeX poster for the Organization for Human Brain Mapping
(OHBM) 2026 annual meeting (Bordeaux, June 15-18, 2026). It presents the
Open Science Metrics analysis of open data sharing across ~784k biomedical
articles, reusing the broad biomedical framing from the draft preprint
(`../osm-preprint-2026`) and the title/authors from the ICSSI 2026 abstract
(`../osm-icssi-2026`).

GitHub: `nimh-dsst/osm-ohbm-2026` (private). Remote `origin`, branch `main`.

## Build

```bash
make compile          # -> latex-poster/poster.pdf
make clean
```

- Compiler is **tectonic** (XeTeX engine), with `biber`, in `~/proj/osm/venv/bin`.
  The Makefile prepends that to PATH. (Note: the venv is `~/proj/osm/venv`, NOT
  `~/proj/venv`.)
- Typical compile time ~7s after the first run (first run downloads the tectonic
  bundle and is slow).

## Rendering the PDF to an image (to inspect layout)

Use **Ghostscript** (`gs`), which is reliable and fast (~1s):

```bash
gs -dSAFER -dBATCH -dNOPAUSE -sDEVICE=png16m -r45 -dFirstPage=1 -dLastPage=1 \
   -sOutputFile=/tmp/ohbm_poster.png latex-poster/poster.pdf
```

Avoid `pdftoppm` here - it has intermittently hung the shell for this PDF.

## CRITICAL gotcha: Roboto fonts under tectonic

The poster must render in **Roboto** (sans-serif), matching the INCF poster.
The common pattern `\usepackage[sfdefault]{roboto}` + `\usepackage[T1]{fontenc}`
works under **pdfLaTeX** but silently falls back to **serif Latin Modern** under
**tectonic/XeTeX**. This repo instead loads Roboto via `fontspec` by OTF filename
(the OTFs ship in tectonic's bundle); see `latex-poster/preamble.tex`.

Verify fonts are correct after any preamble change:

```bash
pdffonts latex-poster/poster.pdf   # must list Roboto-Regular/Bold/Italic, NOT SFRM*/LM*
```

## Structure

```
latex-poster/
  poster.tex      # content + box layout (custom posterbox macro)
  preamble.tex    # A0 portrait geometry, Roboto via fontspec, colors, macros
  references.bib  # cited refs (biblatex, science style)
  figures/        # funders/journals figures + NIH/DSST logos
Makefile, README.md, LICENSE (CC0), CLAUDE.md, HANDOFF.md
```

## Style invariants (match the INCF poster `../osm-2025-12-poster-incf/latex-poster`)

- Font: Roboto (sfdefault). Forest-green scheme: title `#38761d`, all box accents
  use `COLtitle`.
- Font sizes (match INCF): title 75/85, authors 50/60, affiliations 30/40,
  posterbox body 25/30, posterbox title 50/50, caption 20/25, references 25/30
  (the bottom-strip references box is intentionally smaller at 20/24).
- `posterbox` macro uppercases titles; positions are relative anchors
  (`pos={Prev.south-|Start}` for stacking, `Prev.east|-...` for columns).

## OHBM hard constraints

- A0 (841 x 1189 mm), **vertical/portrait**, printed on paper. No conference
  branding required (per author). Institutional logos (NIH/DSST) only.

## Sibling repos (siblings of this one under ~/proj/osm)

- `osm-preprint-2026` - source manuscript, figures, and `results/*.csv` data;
  figure-generation scripts in `scripts/`.
- `osm-icssi-2026` - ICSSI abstract = source of the poster title/authors.
- `osm-2025-12-poster-incf` - the canonical poster template/style.
- `open-science-metrics` - meta-repo (its README "Related" table lists this repo).
- `osm-pipeline`, `datalad-osm` - upstream data processing / DuckDB registries.

## Conventions

- Commit generated `poster.pdf` (small, aids review).
- AI-assisted commits use `Co-Authored-By: Claude <noreply@anthropic.com>`.
- Only push when asked.

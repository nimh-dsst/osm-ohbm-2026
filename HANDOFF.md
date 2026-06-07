# OHBM 2026 Poster - Hand-off to next agent

Date: 2026-06-06. You are picking up an A0 portrait LaTeX poster that is
**functional, complete in content, and now has poster-tuned figures**.

Read `CLAUDE.md` first for build commands, the Roboto/tectonic font gotcha, and
repo structure. This document covers current state and what to do next.

## UPDATE 2026-06-06 (figures regenerated)

The **primary task is done**: both figures were regenerated from the summary
CSVs by a new standalone script, `scripts/make_poster_figures.py`, which writes
directly into `latex-poster/figures/`. To rebuild them:

```bash
~/proj/osm/venv/bin/python scripts/make_poster_figures.py   # or: uv run python ...
make compile
```

Design of the new figures (replaces the reused preprint charts):
- Wide aspect (~4450x3992 px) so `\includegraphics[width=\linewidth]` fills the
  column with no side whitespace; ~32 cm tall in place.
- Forest-green dual bars (observed solid + corrected-estimate light), 95% Wilson
  CI whiskers, dashed baseline, "obs% (est. X%)" annotations, legend above.
- **No YlOrRd colorbar** (dropped for legibility) - captions in `osm-ohbm-2026-poster.tex`
  were updated to match; the new selection is **funders = top 18 by funded-
  article volume** (ranked by rate) and **journals = top 18 by open-data rate**
  (>=150 articles). If you change `N_FUNDERS`/`N_JOURNALS` or the selection,
  update the captions/prose in `osm-ohbm-2026-poster.tex` too.
- Roboto is rendered in matplotlib via TTFs bundled at `scripts/fonts/`
  (the system has no Roboto; these were fetched from googlefonts/roboto-2).
  Note Roboto's static TTF lacks the U+2192 arrow glyph - avoid it in labels.

Remaining open items: the **QR placeholder** (item 3 below) and any further
**layout polish** (item 2) - both optional. The layout is balanced and free of
overflow as of this commit.

## UPDATE 2026-06-06 (layout pass from author feedback)

Second round of edits, all in `preamble.tex` / `osm-ohbm-2026-poster.tex`:
- **QR codes moved to the top corners** (header), smaller, with labels:
  top-left "Code & data" (`\QRcodeB`, currently the repo URL --- **still the
  Zenodo placeholder**, swap in the DOI when minted) and top-right "Dashboard"
  (`\QRcode`). The institutional logos now sit inboard of the QRs; the old
  bottom footer (QR + disclaimer + repeated logos) was removed.
- **Figure caption + prose merged** into one body-font block under each figure
  (no more separate small-font `\captionof`).
- **Takeaways reordered**: tenfold-variation bullet first; the 8.7%/16.6%
  bullet reworded to make clear it is overall-vs-funded (not temporal).
- **Acknowledgments + Generative AI + Funding** merged into one small-font
  (20/24) box; the required NIH/NCI funding disclaimer lives there now.
- Figures regenerated slightly taller (`figsize` height 13.5 -> 15.5) to fill
  the vertical space the removed footer freed; title width widened so it sets
  in three lines.

## UPDATE 2026-06-06 (major-funder filter + QR plaintext)

Third round of edits:
- **Funders figure now shows MAJOR funders only** (23), matching the preprint's
  Figure 1 filter: `aggregated_works_count >= 100,000` (funder's total OpenAlex
  output) AND a Weibull-3% funded-article threshold (>=2,586 here). Implemented
  in `scripts/make_poster_figures.py::_major_funder_filter` (uses scipy for the
  Weibull fit, with a hard-coded fallback threshold). This is the same logic as
  preprint `scripts/table_funders.py` (`--min-works-figure 100000
  --figure-survival 0.03`). It drops smaller/regional funders such as the
  National Science Foundation of Sri Lanka (only ~15.8k lifetime works) from the
  headline ranking. The rationale: the project's goal is to get *peer* major
  funders (NIH, NSF, UKRI...) competing on data sharing.
- **Methods** has a transparent bullet describing the filter and pointing to the
  preprint for the full 816-funder ranking.
- The **funders figure text** explicitly acknowledges the excluded
  smaller/regional funders (NSF Sri Lanka 27.7%; EMBL/SciLifeLab 45--53%).
## UPDATE 2026-06-07 (bottom-box layout + a last-paragraph leading gotcha)

- **Bottom boxes harmonized to the 0.5 grid.** References and Acknowledgments &
  Funding are now each `0.5\linewidth` (matching every other box). References
  continues the left column under the funders figure; Acknowledgments & Funding
  is anchored under **Discussion** (`pos={Discussion.south-|Intro.east}`) so it
  fills the gap that used to sit between Discussion and the bottom strip.
- The two results figures now have **independent heights** (funders 13.8,
  journals 16.5 in `make_poster_figures.py`) so each column fills to the bottom:
  the right column has less text above its figure, so the journals figure is
  taller to compensate (their bottoms end up roughly level).
- **GOTCHA -- last paragraph in a box takes the wrong leading.** The Funding
  paragraph rendered double-spaced because the *last* paragraph in a tikz-node
  box inherits the leading in effect when the group closes (the node's default
  25/30pt), not the `\fontsize{15}{18}` set at the top of the box content. Fix:
  end that paragraph with an explicit `\par` while the small font is still
  active. If you add/return text to a small-font box and the final paragraph
  looks double-spaced, make sure it ends with `\par`.

## UPDATE 2026-06-06 (spacing/font polish + a Roboto-Bold gotcha)

- **QR layout/spacing**: QRs are now drawn `\qrcode[tight,...]` (the package
  otherwise adds a 4-module quiet zone that left a big gap between each QR and
  its label/link). The descriptive word sits directly above, the link directly
  below, both in the green title font (link 16pt bold, label 22pt bold). The
  Code & data link is the obvious placeholder `10.Zenodo.XXXX`.
- **Funders caption**: merged into a single paragraph (no mid-caption break).
- **GOTCHA -- Roboto-Bold inflates line leading.** A *long* `\textbf{...}` run
  inside a flowing (multi-line) paragraph makes XeTeX insert ~13pt of extra
  space *above* the line that holds it -- Roboto-Bold reports an inflated box
  height under fontspec. `\lineskiplimit` does NOT suppress it. Workaround used
  here: emphasise long phrases in body text with `\emph{...}` (italic), not
  `\textbf{...}`. Short bold runs (a few words, numbers) are fine. If you add a
  long bold phrase to a paragraph and see a stray gap above its line, switch it
  to `\emph`.

## UPDATE 2026-06-06 (earlier: QR plaintext)

- **QR codes**: each has its descriptive word on the line *above* and a
  clickable link on the line *below*, both in the green title font.
  `\hypersetup{hidelinks}` makes all links render as plain (boxless) clickable
  text. The Dashboard link is `opensciencemetrics.org`. **The "Code & data"
  link is an obvious placeholder, `10.Zenodo.XXXX`** (clicks through to the repo
  for now) --- mint the Zenodo DOI and replace this string in `preamble.tex`,
  and update `\QRcodeB{}` in `osm-ohbm-2026-poster.tex` so the QR encodes the DOI too.

## How to run / where you are

- You are running locally from `~/proj/osm/osm-ohbm-2026`.
- You have access to these siblings (use freely):
  `~/proj/osm/{docs,osm-preprint-2026,osm-pipeline,open-science-metrics,osm-2025-12-poster-incf,osm-icssi-2026,datalad-osm}`
- Build: `make compile` -> `latex-poster/osm-ohbm-2026-poster.pdf`. Inspect by rendering with
  `gs` (see CLAUDE.md). Verify fonts with `pdffonts` after preamble edits.

## Current state (what works)

- Compiles cleanly with tectonic; Roboto is correctly embedded (matches the INCF
  poster style). Title/authors from the ICSSI abstract.
- Content is solid and uses the broad biomedical framing from the preprint:
  Introduction, Methods, Takeaways, Results: Funders (figure), Results: Journals
  (figure), Discussion, References, Acknowledgments, Generative AI, Code & Data
  (QR placeholder).
- Layout: two figure-dominated columns on top + a full-width bottom strip of
  four small boxes. Header: NIH logo (L), DSST logo (R), centered title. Footer:
  NIH/DSST logos, funding disclaimer, dashboard QR.
- Latest commit on `main` is the font/figure/layout fix
  ("Fix Roboto font under tectonic; enlarge figures; restructure layout").

## Known weaknesses to address

1. **Figures (primary task).** ~~Both figures are reused as-is from the
   preprint...~~ **DONE** - regenerated poster-tuned via
   `scripts/make_poster_figures.py` (see the UPDATE section above). The notes
   below are retained for reference / if you want to re-tune them.
2. **Overall design.** Free to rethink the grid, figure placement, balance, and
   whether both figures stay full-detail or are trimmed to top-N for legibility.
3. **QR placeholder.** The "Code & Data" box QR currently encodes the repo URL
   and is labeled a placeholder - replace with the real Zenodo DOI when minted.

## PRIMARY TASK: regenerate the two figures from data

Goal: figures sized/shaped for an A0 portrait poster column, with **large,
legible labels and value annotations**, and an aspect ratio that fills the
column width without excessive vertical height.

### Easiest path - plot directly from the summary CSVs (no DuckDB needed)

All the data is already computed in:

- `../osm-preprint-2026/results/funders_summary_2024_2025.csv`
- `../osm-preprint-2026/results/journals_summary_2024_2025.csv`

Columns (both): `funder_name`/`journal_name`, `country` (funders),
`total_articles`, `open_data_articles`, `open_data_pct`, `corrected_pct`,
`ci_lo_pct`, `ci_hi_pct`, `aggregated_works_count`, `pdf_covered`, `xml_only`, ...

The current charts draw, per entity: a light bar = `corrected_pct` (estimated),
a solid bar = `open_data_pct` (observed), error whiskers from `ci_lo_pct` to
`ci_hi_pct`, bar color = `total_articles` on a log scale (YlOrRd), and a dashed
baseline line (funders 16.6%, journals 8.7%).

Recommendation: write a small standalone `scripts/make_poster_figures.py` in
THIS repo that reads those CSVs and emits poster-tuned PNGs straight into
`latex-poster/figures/`. Design knobs to consider (your call):
- Aspect ratio closer to the column (wider, less tall); pick a top-N (e.g. top
  15-20) so rows are tall and labels are big.
- Large font sizes (label/tick/annotation), thicker bars, high DPI (>=300).
- Keep the observed/estimated dual-bar + CI whiskers + log-color encoding so the
  captions in `osm-ohbm-2026-poster.tex` stay accurate (or update the captions if you change
  the encoding).
- Match the green/Roboto aesthetic if practical (e.g. Roboto via matplotlib, or
  at least a clean sans-serif).

### Reference implementation to mine

The preprint's generators show exactly how the existing charts are built:
- `../osm-preprint-2026/scripts/table_funders.py` -> `generate_funder_bar_chart`
  (around line 688; note `figsize=(10, 0.45*n+2.0)`, fontsize 7-8).
- `../osm-preprint-2026/scripts/table_journals.py` -> `generate_journal_bar_chart`
  (around line 51).
Copy the plotting logic and restyle for the poster rather than reusing the
preprint's print-sized output.

### If you instead want to re-run the full pipeline (usually unnecessary)

`../osm-preprint-2026/Makefile` targets `funder-table-2024` / `journal-table-2024`
regenerate everything from a DuckDB registry. The loader
(`scripts/utils/data_loader.py::_find_duckdb_default`) looks for
`OSM_DUCKDB_PATH`, then `../datalad-osm/duckdbs/pmid_registry.duckdb`. Note the
`datalad-osm/duckdbs/*.duckdb` files are **git-annex symlinks** (e.g.
`oddpub_v7_registry.duckdb`) - you may need `datalad get` to materialize content,
and to set `OSM_DUCKDB_PATH` to the right registry. Prefer the CSV path above
unless you specifically need to change the underlying numbers.

## After regenerating

1. Drop the new PNGs into `latex-poster/figures/`, update `\includegraphics`
   sizing in `osm-ohbm-2026-poster.tex` (currently `height=33cm`; with a wider aspect you'll
   likely switch to `width=\linewidth`), and re-tune the layout/box balance.
2. `make compile`, render with `gs`, and visually check: portrait A0, no
   overflow, legible labels, balanced columns, fonts still Roboto (`pdffonts`).
3. Commit (include `osm-ohbm-2026-poster.pdf`) and, if asked, push to `origin main`.

## Numbers you can rely on (from the preprint abstract/article)

- Corpus: 784,262 OA PMC articles, Jan 2024 - Jun 2025; 256,660 PDF (32.7%),
  527,602 XML-only (67.3%). Overall open data 8.7%; funded 16.6%.
- PDF detection finds ~52% more data statements than XML. Corrected journal
  estimates up to 92.9% (Nature Genetics). Top funders ~20%+ observed (ANR, NSF,
  Wellcome, SNSF, DFG; NIH largest at 20.5%).

## Title / authors (already in osm-ohbm-2026-poster.tex; keep unless told otherwise)

"Who funds Open Science? Tracking data sharing in publications across major
funders." Authors: Josh Lawrimore^1, Christoph Li^2, Dustin Moraczewski^2,
Adam Thomas^2 (^1 FNLCR CMRP Directorate; ^2 NIMH Data Science & Sharing Team).

## Session log (for context, not action)

- Repo scaffolded from the INCF template; meta-repo README updated with an
  `osm-ohbm-2026` row.
- Fixed the serif fallback by switching to fontspec-loaded Roboto under tectonic.
- Enlarged figures (25->33 cm) and moved aux boxes to a full-width bottom strip.
- Preprint repo (`osm-preprint-2026`, branch `claude/keen-babbage-7pXdk`) is
  synced with GitHub (was already pushed; fast-forwarded locally).

# Open Science Metrics - OHBM 2026 Poster & Slides

**Conference:** Organization for Human Brain Mapping (OHBM) 2026 Annual Meeting
**Location:** Bordeaux, France (Palais 2 l'Atlantique)
**Dates:** June 15-18, 2026
**Format:** A0 portrait poster + emergent-session slides (LaTeX)

## Overview

This repository contains the LaTeX source, figures, and figure-generation code
for the OSM poster presented at OHBM 2026: *Who Funds Open Science? Tracking Data
Sharing in Publications Across Major Funders.* The poster summarizes a
cross-sectional analysis of ~784,000 open access biomedical research articles
(Jan 2024 - Jun 2025), measuring open data sharing rates across major funders and
journals using a PDF-first detection pipeline (MinerU + oddpub v7.2.3) with
OpenAlex metadata.

It also contains the companion slide deck for the OHBM 2026 Open Science Room
emergent session *How Should We Measure Open Data Sharing?*, which presents the
same analysis in a 20-minute talk covering the motivation (declared data sharing
remains below 10%), the NIH S-Index challenge, the detection pipeline, and the
funder/journal rankings.

The underlying analysis pipeline, datasets, and full results live in the OSM
meta-repository, [nimh-dsst/open-science-metrics](https://github.com/nimh-dsst/open-science-metrics),
which links to every component (pipeline, dashboard, preprint, and abstracts).
Full results are also explorable interactively at
https://www.opensciencemetrics.org

## Repository Structure

```
osm-ohbm-2026/
├── latex-poster/
│   ├── osm-ohbm-2026-poster.tex        # Poster content (boxes, layout)
│   ├── preamble.tex      # A0 portrait setup, colors, fonts, macros
│   ├── references.bib    # Cited references
│   └── figures/          # Funder figure + institutional logos
├── latex-emrg-sess-slides/
│   ├── osm-ohbm-2026-emergent-session.tex   # Beamer slide deck
│   ├── beamerpreamble.tex                   # 16:9 setup, colors, fonts
│   └── figures/          # Funder/journal/dashboard figures + logos
├── Makefile              # `make compile` (poster) / `make slides` (deck)
├── LICENSE               # CC0 1.0
└── README.md
```

## Building the Poster and Slides

Requires `tectonic` (and `biber`), available in the shared OSM venv
(`~/proj/osm/venv/bin/`):

```bash
make compile          # builds latex-poster/osm-ohbm-2026-poster.pdf
make slides           # builds latex-emrg-sess-slides/osm-ohbm-2026-emergent-session.pdf
make clean            # removes LaTeX auxiliary files
```

The poster is sized for **A0 portrait** (841 mm x 1189 mm), per OHBM 2026
requirements (vertical orientation, must not exceed A0).

## Methodology (summary)

- ~784,262 open access PMC articles, Jan 2024 - Jun 2025
- Full text from ~257k PDFs via MinerU; remainder from PMC XML
- Open data / open code statements detected with oddpub v7.2.3
- Funder, journal, institution metadata from OpenAlex (816 funders normalized)
- Journal-level correction factors (head-to-head PDF vs XML) with 95% Wilson CIs

## Key Findings

- Overall open data rate: 8.7% (16.6% among funded articles)
- More than tenfold variation across funders and journals
- PDF-based detection finds ~52% more data sharing statements than XML alone
- Corrected journal estimates reach up to 92.9% (Nature Genetics)

## Related Repositories

- [open-science-metrics](https://github.com/nimh-dsst/open-science-metrics) - meta-repo
- [osm-icssi-2026](https://github.com/nimh-dsst/osm-icssi-2026) - ICSSI 2026 extended abstract
- [osm-2025-12-poster-incf](https://github.com/nimh-dsst/osm-2025-12-poster-incf) - INCF 2025 poster
- [osm-dashboard](https://github.com/nimh-dsst/osm-dashboard) - interactive dashboard

## Citation

This poster is archived on Zenodo. Cite the concept DOI (always resolves to the
latest version):

> DOI: [10.5281/zenodo.20630081](https://doi.org/10.5281/zenodo.20630081)

The underlying analysis, code, and data are in the OSM meta-repository,
[nimh-dsst/open-science-metrics](https://github.com/nimh-dsst/open-science-metrics).

## License

CC0 1.0 Universal (public domain dedication). See [LICENSE](LICENSE).

# BUBT Public Resources

LaTeX templates and document resources for Bangladesh University of Business
and Technology (BUBT), built and maintained for public use.

Everything here is open source and free to use, modify, and share under the MIT
licence — with one exception: the BUBT logo and institutional marks remain the
property of BUBT. See [Licence](#licence) below.

## What's in here

```
bubt-public/
├── .gitignore
├── LICENSE
├── README.md
└── templates/
    └── project-proposals/     LaTeX template for the CSE project proposal
```

### `templates/project-proposals`

A modular LaTeX template for the BUBT Department of CSE project proposal.
The layout lives in a reusable class, the cover metadata in one entry file, and
every proposal section is its own file under `sections/`.

Highlights:

- **LuaLaTeX + New Computer Modern** — clean, print-ready typography. pdfLaTeX
  cannot build it, since the fonts are OpenType.
- **TikZ preloaded** with the libraries needed to draw system architecture and
  database/ER diagrams, sharing the template's colour palette.
- **Table and figure helpers** (`bubttable`, `\bubtfigure`) for consistent
  output without hand-tuning column widths.
- **Vector cover logo**, converted from SVG to PDF at build time.

Build it with:

```sh
cd templates/project-proposals
make            # build main.pdf
make watch      # rebuild on every save
make logo       # regenerate the logo PDF from the SVG
```

Full documentation is in
[`templates/project-proposals/README.md`](templates/project-proposals/README.md).

## Requirements

- TeX Live with LuaLaTeX, including `texlive-luatex`, `texlive-latexextra`,
  and `texlive-fontsextra` (for New Computer Modern and TikZ).
- `rsvg-convert` (from `librsvg`) to regenerate the logo from SVG. A normal
  build only needs it when the logo PDF is missing.
- `watchexec` for `make watch`.
- GNU Make.

On Arch Linux:

```sh
sudo pacman -S texlive-luatex texlive-latexextra texlive-fontsextra librsvg watchexec
```

## Contributing

Issues and pull requests are welcome. If you are a BUBT student or teacher and
have a document resource worth sharing, open an issue describing it.

Please do not commit build artefacts — `.gitignore` already excludes them.
Compiled PDFs and images are ignored, except where a file is a genuine source
input.

## Licence

Copyright (c) 2026 Saif Shahriar. Released under the [MIT Licence](LICENSE).

### The logo is not MIT

The BUBT logo and institutional marks are **not** covered by the MIT licence.
They are the property of Bangladesh University of Business and Technology, and
all rights remain with BUBT. The logo is included only so the template produces
a correctly branded cover for genuine BUBT coursework.

Do not reuse the BUBT logo or marks outside of BUBT documents, and do not imply
this repository is endorsed by or affiliated with BUBT. If you adapt the
template for another institution, swap in that institution's own logo.

See [`LICENSE`](LICENSE) for the full text of the exception.

## Disclaimer

This is an unofficial, community-maintained resource. It is not an official
publication of BUBT, and it is not endorsed by the university or the Department
of CSE. Check with your course teacher before relying on a template for
submitted work — requirements can change between courses and semesters.

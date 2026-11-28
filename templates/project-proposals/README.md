# BUBT CSE Project Proposal Template

A modular LaTeX template for the BUBT Department of CSE project proposal.
The layout lives in a reusable class, the cover metadata lives in one place,
and every proposal section is a separate file under `sections/`.

Compile with LuaLaTeX (or `make`) from this directory. The text is set in
New Computer Modern, an OpenType font, so pdfLaTeX cannot build this document.

## Structure

```
project-proposals/
├── main.tex                             entry point: metadata, team, section order
├── bubtproposal.cls                     layout, cover page, table and figure helpers
├── sections/
│   ├── 01-project-information.tex
│   ├── 02-introduction.tex
│   ├── 03-problem-statement.tex
│   ├── 04-objectives.tex
│   ├── 05-features.tex
│   ├── 06-architecture.tex
│   ├── 07-database.tex
│   ├── 08-tools.tex
│   ├── 09-outcomes.tex
│   ├── 10-references.tex
│   ├── 11-contributions.tex
│   └── 12-evaluation.tex
├── assets/
│   ├── bubt-logo.svg
│   └── bubt-logo.pdf
├── Makefile
└── README.md
```

## Build

```sh
make                 # builds main.pdf with LuaLaTeX
make clean           # removes auxiliary files
```

Without Make:

```sh
latexmk -lualatex main.tex
```

The engine is a variable, so you can still force pdfLaTeX with
`make ENGINE=-pdf` — but only after changing the font setup in the class.

Run the build from this directory so that `assets/bubt-logo.svg` and the
`sections/` paths resolve.

## Customize the cover

Edit the `\bubtsetup` block at the top of the entry file:

| Key               | Default                                              |
| ----------------- | ---------------------------------------------------- |
| `title`           | `[Project Title]`                                    |
| `course`          | `Advanced Programming Lab`                           |
| `course-code`     | `[Course Code]`                                      |
| `semester`        | `[Semester]`                                         |
| `submission-date` | `[Day Month Year]`                                   |
| `teacher`         | `Mst. Aklima Khatun Akhi`                            |
| `teacher-title`   | `Lecturer, Dept. of CSE`                             |
| `department`      | `Department of Computer Science and Engineering`     |
| `university`      | `Bangladesh University of Business and Technology (BUBT)` |
| `logo`            | `assets/bubt-logo.pdf`                               |

Wrap values that contain commas in braces:

```latex
\bubtsetup{
  title = {Campus Library Manager, Version 2},
  ...
}
```

Add one line per student:

```latex
\bubtmember{2021001}{Alice Rahman}{A}{2021}
\bubtmember{2021002}{Bob Hasan}{B}{2021}
```

To use another logo, replace `assets/bubt-logo.svg` (then run `make logo`) or set the `logo` key.
The image is scaled to the original 68bp width. If the file is missing, the
cover prints a visible placeholder instead of failing.

## Edit the proposal

Each file in `sections/` contains one section. Reorder, remove, or add
`\input{...}` lines in the entry file to change the document structure.
A section file that should start on a new page begins with `\clearpage`.

Bracketed text such as `[Feature name]` is an intentional prompt: replace it
with the project's details, and delete the template note at the bottom of the
cover before submitting.

## Writing tables

Every content table uses the same helpers:

```latex
\begin{bubttable}{|P{57.6mm}|P{97.6mm}|}
  \bubthead{Item & Proposed Details}
  \bubtrow{Application type & Desktop application}
  \bubtrow{GUI framework & JavaFX}
\end{bubttable}
```

- `P{<width>}` is a ragged-right paragraph column of that width.
- `\bubthead{...}` bolds each cell of the shaded header row and ends the row.
  The `&` separators are split automatically, so any number of columns works.
- `\bubtrow{...}` ends a data row and draws the grid line.

The table's first row is shaded, so `\bubthead` must come first. For a table
without a heading, use plain `a & b \\ \hline` rows after the environment
starts (the first row will still be shaded). Page margins are set in the class;
override them in the entry file with `\geometry{margin=20mm}` if needed.

## Figures

The architecture section shows the default placeholder:

```latex
\bubtfigure{Proposed system architecture}{[Insert system architecture diagram here]}
```

To insert a diagram, pass its path as the optional argument and leave the
placeholder empty:

```latex
\bubtfigure[assets/architecture.pdf]{Proposed system architecture}{}
```

The caption is numbered automatically (`Figure 1. ...`).

## Drawing diagrams with TikZ

TikZ is preloaded by the class with the libraries needed for architecture and
database diagrams, so no `\usepackage` is required in a section file. The
placeholder text can be replaced with a `tikzpicture`:

```latex
\bubtfigure{Proposed system architecture}{%
  \begin{tikzpicture}[
      box/.style={draw=grid, fill=boxfill, rounded corners=2pt,
                  minimum width=30mm, minimum height=9mm, align=center},
      flow/.style={-{Stealth[]}, draw=grid, thick}]
    \node[box] (ui) {User Interface};
    \node[box, right=of ui] (logic) {Application Logic};
    \draw[flow] (ui) -- (logic);
  \end{tikzpicture}}
```

Available libraries: `positioning` (`right=of ...`), `arrows.meta`
(`-{Stealth[]}`), `shapes.geometric` (cylinders for data stores),
`shapes.multipart` (a table box with a header row), `fit` and `backgrounds`
(wrap nodes in a labelled layer box), `calc` (coordinate arithmetic), and
`matrix` (grid layouts).

The class colours `headfill`, `boxfill`, and `grid` match the tables, so
diagrams stay visually consistent with the rest of the document.

## Reusing the class

`bubtproposal.cls` contains no project-specific text except the defaults for
the BUBT cover. Another course or department can reuse the layout by copying
this directory and changing the metadata keys; no layout changes are required.

## Differences from the single-file version

The original `Java_Project_Proposal_Template.tex` embedded the logo as a raw
PDF literal block. The logo is now the vector `assets/bubt-logo.svg`, converted
to PDF for the build, and the entry file only contains metadata, team members,
and the list of sections.

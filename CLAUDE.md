# plantillaUnioviTFG

Unofficial LaTeX port of the research group's Word template for BSc/MSc
theses (TFG/TFM) at the Escuela Politécnica de Ingeniería de Gijón,
Universidad de Oviedo, since extended to the Escuela de Ingeniería
Informática and several degrees (see "School and degree presets"). Repo:
`augustocristian/dissertation-template`; the project lives at the repo root.

A **reusable class-based template**: the design system lives in
`uniovitfg.cls` (v1.3); `main.tex` + the content files are a filled-in
*example* thesis that doubles as living documentation. A student edits
`main.tex`'s metadata block and `chapters/*.tex`, rarely the class. The
original `.docx` is not in the repo; rely on this file and the rendered PDF.

## Docs: keep in sync

- `README.md`: student-facing, **in Spanish** (badges, index, "what to
  change" checklist, build, Overleaf, CI/PDF naming, customization). Overlaps
  with this file by design; update both when a feature or build step changes.
- This file: dev-facing gotchas and design decisions.
- Code comments and file names are in English; rendered text defaults to Spanish.
- Both READMEs (`README.md`, `.claude/palettes/README.md`) end with the
  centered GIIS footer block (`img/giis-footer.svg`, linked to giis.uniovi.es).

## Build

**XeLaTeX or LuaLaTeX only** (the class hard-errors under pdflatex: `fontspec`
for Aptos). Needs `biber` (`biblatex` + `biblatex-ieee`), not bibtex.

- **Dev Container (default)**: `.devcontainer/devcontainer.json` is the
  **single source of truth** for the environment: `texlive/texlive:latest-full`
  pinned by digest, extensions LaTeX Workshop + Claude Code + GitLens, recipe
  xelatex → biber → xelatex ×2, build on save. CI builds in this same
  container. To bump TeX Live: take the new `latest-full` digest from Docker
  Hub, change it **only** there, verify with a clean rebuild.
- **`Makefile`** (run `make help`; help is generated from the `##` comments):
  `pdf` (default; rebuilds if a source changed, then `check`), `rebuild`
  (distclean + pdf; what CI runs), `quick` (one xelatex pass), `check` (fails
  on `^! ` errors and undefined references/citations in `main.log`), `clean`,
  `distclean`, `name` (prints the CI PDF name), `docker` (rebuild in the pinned
  image; Windows: from Git Bash). The `docker` target reads the image from
  `devcontainer.json`.
- **Local install is opt-in**: no `.vscode/settings.json` is committed
  (`.vscode/` is fully ignored); the README gives the recipe snippet.
- **Overleaf works**: `main.tex` starts with `% !TeX program = xelatex` /
  `% !BIB program = biber`; nothing needs shell-escape; Carlito loads by file
  name (see Design decisions). `.claude/`, `.github/`, `.devcontainer/`,
  `Makefile` need not be uploaded.

`Underfull \hbox` warnings from the right-ragged chapter titles are expected.
MiKTeX/TeX Live auto-install missing packages on first compile.

## CI: PDF build and publish

`.github/workflows/build-thesis.yml`: compile the thesis and expose the PDF.
Triggers: `push` + manual dispatch only (no `pull_request`). Actions pinned to
commit SHAs with a `# vX.Y.Z` comment, runners to `ubuntu-24.04`.

- **`build`**: `devcontainers/ci` (`push: never`) runs `make rebuild` inside
  the Dev Container (the `^! `/undefined-reference check lives in `make
  check`), names the PDF with `pdf-name.sh`, uploads artifact `thesis-pdf`
  (30 days) and writes its URL to the run summary.
- **`publish`** (default branch only; `contents: write` on this job only):
  deletes the rolling release `latest-pdf` if it exists and recreates it with
  the PDF, so the tag follows the commit and there is one login-free URL (the
  README "Último PDF" badge links to `releases/tag/latest-pdf`). A fork needs
  Settings → Actions → "Read and write permissions".
- **Line endings**: `.gitattributes` forces LF for `*.sh`, `Makefile`, `*.yml`,
  `.devcontainer/*.json` and marks `*.pdf/png/jpg` binary. A CRLF
  `pdf-name.sh` once broke CI (`pipefail\r`); the script also strips `\r` from
  `main.tex`.
- **PDF name** `{year}-{school}-{TFG|TFM}-{SurnameName}-{branch}-{commit7}.pdf`
  from `.github/scripts/pdf-name.sh`, parsing the *active* (non-commented)
  lines of `main.tex`: year = last 4-digit number in `\thesisdate{}`; school =
  `epigijon`/`eii` from the last `\degreepreset{}`/`\schoolpreset{}` (default
  `epigijon`); `TFM` only for `\degreepreset{master}`; SurnameName = `\author{}`
  without accents, last two words are the surnames and go first (1 word as is;
  2 words: last is the surname). Branch/commit come from `github.ref_name` /
  `github.sha` (env `BRANCH`/`COMMIT`; locally `make name`).
  A hand-set `\school{}`/`\thesistype{}` is invisible to the script; a new
  preset key must be added to its `case`, which errors on unknown keys by design.

## File map

- `main.tex`: metadata, language toggle, `\input` sequence. **The only file
  most users edit.**
- `uniovitfg.cls`: fonts, colours, geometry, header/footer
  (`\setheaderlogos`), chapter/section styling, cover (`\maketitle`), tutor
  rows, presets, `sheet` environment, tables, bilingual toggle (`\bilingual`,
  `\bicaption`), `\nohyph`.
- `extracommands.sty` (v1.2): `\step{n}` and draft-review markers.
- `declaration.tex`, `acknowledgements.tex`: header, no footer.
- `abstract.tex`: Resumen/Abstract. **`\startmainmatter` here resets the page
  counter to 1**, matching the Word template.
- `bibliography.bib`: 5 example entries, all cited (biber lists only cited
  ones): `sommerville2016software`, `schwaber2020scrum`, `beyer2016sre`,
  `fowler2002patterns`, `iso2011quality`.
- `snippets/Average.java`: example for `\lstinputlisting`.
- `chapters/ch01…ch10_*.tex`: the 10 chapters (below).
- `sheets/`: `ch03_risk_sheet_example.tex` (`sheet` fact-card) and the budget
  skeleton.
- `img/diagrams/`: TikZ figures (see "Figures").
- `img/logos/`: vector PDFs. `logouniovi.pdf` (round seal, page header),
  `logouniovi-header.pdf` (despite the name: full shield + wordmark, cover),
  `logoepigijon.pdf` (header right by default), `logoeii.pdf` (EII presets;
  exact name, no hyphen), `logohpccds.pdf` (HP logo, kept on purpose,
  currently unreferenced), `company_logo_placeholder.png` (replace for
  internship theses).
- `img/giis-footer.svg`: README footer.
- `.devcontainer/`, `.github/` (`workflows/build-thesis.yml`,
  `scripts/pdf-name.sh`, `dependabot.yml`), `Makefile`, `.gitattributes`,
  `.gitignore` (LaTeX artefacts, `.vscode/`, every `*.pdf` except under `img/`).
- `.claude/palettes/`: `fishcolors.csv` (all fishualize palettes), `swatches/`, README.

### Chapters

1 Descripción general (Resumen/Palabras clave/Abstract/Keywords) · 2
Introducción (**headings only, empty on purpose**; scope lives in ch. 4) · 3
Planificación y Gestión (Gantts, deviation chart, burndown, budget, risk sheet)
· 4 Requisitos de usuario · 5 Requisitos del Sistema (story map) · 6 Diseño ·
7 Implementación (inline Python + `\lstinputlisting` Java) · 8 Manuales · 9
Conclusiones y Trabajo Futuro · 10 Apéndices (`\printbibliography`).

Only the clean outline of the Word template was ported. Inserting a chapter
shifts every later `chXX` (files in `chapters/`, `img/diagrams/`, `sheets/`,
and the `fig:`/`tab:`/`lst:` labels): one regex pass (`ch0([2-9])` → next
number, highest first for the file moves), then grep for stragglers. New
chapters use plain `\chapter`/`\section`. Template-only sentences in ch03 are
marked `% TEMPLATE NOTE: delete this sentence in your thesis`.

## Design decisions (each was a real, reproducible bug)

- **Never use `\bilingual{es}{en}` directly inside `\caption{...}`**
  (figure/table/lstlisting). It expands via `\ifthesisenglish`, and hyperref's
  `\newlabel`/bookmark machinery re-processes caption text in a way that
  corrupts the `.aux` on the *second* pass (fine from scratch, then breaks).
  Use **`\bicaption{ES}{EN}`** for figures/tables: the language test happens
  *before* `\caption`, which only ever receives plain text. For `lstlisting`'s
  `caption=`, resolve to a `\def`'d macro first (see `ch07`).
- **Don't test a macro *parameter* holding another macro's NAME with
  `\ifdefempty`/`\ifblank`** (etoolbox); they only work on a literal macro
  name. `\tutorlogocell`'s argument arrives as a macro token
  (`\headerlogoleft` or `\@companylogopath`, legitimately empty without
  `\companylogo{}`). Use `\edef\tmp{#1}` then `\ifx\tmp\@empty ... \fi`. Bit
  twice; don't "simplify" it back.
- **Chapter opening pages keep the fancy header** (both logos + running
  title). Stock `report.cls` switches to `plain`; patched with
  `\patchcmd{\chapter}{\thispagestyle{plain}}{\thispagestyle{fancy}}{}{}`.
- **`\tableofcontents`/`\listoffigures`/`\listoftables`/`\lstlistoflistings`
  call `\chapter*` internally**, but Word uses a small unnumbered "Subtitle"
  style. `\frontmatterlist{...}` re-`\titleformat`s `\chapter` inside a
  `\begingroup` so the override doesn't leak into real chapters.
- **Page numbering restart**: cover + declaration + acknowledgements + index
  are hidden pages; numbering restarts at 1 right before the Resumen/Abstract
  (`\startmainmatter` at the top of `abstract.tex`, not before Chapter 1).
- **`\@`-prefixed kernel macros (`\@title`, `\@author`, …) need
  `\makeatletter`/`\makeatother` in content `.tex` files** (not in the
  `.cls`). Forgetting it doesn't error; it prints literal `title`/`author`.
  `abstract.tex` uses the public `\thesistypeabbrevvalue`; `main.tex`'s
  `\hypersetup` needs the explicit guard.
- **Fonts fall back gracefully** via `\IfFontExistsTF`: Aptos → Calibri →
  Carlito (body), Aptos Display → Calibri Light → Carlito (display).
- **Load the final Carlito fallback by file name** (`Carlito-Regular.ttf` plus
  `BoldFont`/`ItalicFont`/`BoldItalicFont`), **never** `\setmainfont{Carlito}`.
  A bare name resolves via the OS font manager (fontconfig/Core Text);
  Overleaf has the `carlito` TeX package but doesn't register it as an OS
  font, so a bare name hard-errors there. A file name resolves via kpathsea.
  This was the real Overleaf compile bug.

## Cover-page people system (author + tutors)

- `\author{Name}`: centered, own line, bigger/bold. No photos (removed by
  request; check git history before rebuilding them).
- `\tutor{Name}` (academic) / `\companytutor{Name}` (company): called once per
  person, any number, shown **one per line**: institution logo on the left
  (university logo, or `\companylogo{}` for company), small role label above
  the name.
- `\companylogo{path}` ALSO replaces the UNIOVI logo in the top-left of every
  page header (internship theses show the company brand).
- Implementation: `\tutor`/`\companytutor` `\gappto` one `\tutorcell{...}` per
  person onto `\@academiccreditrows`/`\@companycreditrows`, which `\maketitle`
  drops into a tabular via `\creditgroup`. Every row self-closes with `\\`.
- **Vertically centering the logo against the two-line "role\\name" text is
  not free from `m{}` columns** (an `\includegraphics` is all height above
  baseline; `m{}` centres by raw height+depth, putting the logo too high).
  Fix (see `\tutorcell`): measure the text into a saved box
  (`\@tutortextbox`) and `\raisebox` the logo by `0.5(\ht - \dp)`. Two traps:
  `\raisebox` doesn't do inline dimen arithmetic (`0.5\ht0-0.5\dp0` silently
  prints "-0.5"), so wrap in `\dimexpr ... \relax`; and the measuring `\sbox`
  must be `\global`, because `\halign` groups each cell (a local `\sbox`
  vanished: the row rendered with no tutor text and compiled with zero errors).

## Bilingual toggle

`\thesislanguage{spanish}` (default) or `{english}` near the top of `main.tex`
(unknown value → `\ClassError`). Flips babel (hyphenation, `\today`),
`\contentsname`/`\listfigurename`/`\listtablename`/`\chaptername`/
`\lstlistingname`/`\bibname`, and every chapter/section title + placeholder
paragraph via `\bilingual{es}{en}` (mind the caption rule above).
`\thesistype`/`\thesistypeabbrev` get language-appropriate defaults ("Trabajo
Fin de Grado"/"TFG" vs "Bachelor's Thesis"/"BSc Thesis"), resolved lazily in
`\AtBeginDocument` only if nothing set them (`\ifdefempty{\@thesistype}`);
`\degreepreset{master}` sets both explicitly, so the guard skips them.

Chapter 1 is a deliberate exception: §1.1/1.3 always show one Spanish
(Resumen) and one English (Abstract) blurb whatever the language, since
Spanish universities require both. Only that chapter's title and the 1.2/1.4
headings are language-fixed. §1.1 also demos the draft-review markers.

## School and degree presets

Two layers, both resolved **immediately at call time** (unlike `\thesistype`'s
`\AtBeginDocument` default): they branch on `\ifthesisenglish` when called,
which is only correct because `main.tex` calls `\thesislanguage{}` earlier.
Don't reorder `main.tex` or move either preset into `\AtBeginDocument`.

- `\schoolpreset{epigijon|eii}`: sets `\school{}`, `\schoollogo{}` (wrapper
  that `\renewcommand`s `\headerlogoright`) and that school's default
  `\degree{}`. Unknown key → `\ClassError`.
- `\degreepreset{it|datos|master|software}`: calls `\schoolpreset{}` for the
  right school, then overrides `\degree{}` (`master` also
  `\thesistype{}`/`\thesistypeabbrev{}`: a Máster is a TFM). `it`/`software`
  keep their school's default degree.
- Degree names are the **official English names from uniovi.es** (look them
  up, don't translate ad hoc). For a new preset, also update `pdf-name.sh`.
- A logo filename mismatch fails at `\includegraphics` time, not at the preset
  call (`logoeii.pdf` was once `logo-eii.pdf`).
- `\ifschooleii` / `\eiionly{...}`: `\schoolpreset{eii}` (so also
  `\degreepreset{software}`) sets the flag, every other preset clears it.
  EII-only content (currently the OBS/PBS subsection of ch. 3) is wrapped in
  `\eiionly{...}`. For a hand-set school call `\schooleiitrue`.
- Deliberately not a rigid enum: `\school`/`\schoollogo`/`\degree`/
  `\thesistype`/`\thesistypeabbrev` stay independently callable, so unlisted
  schools/degrees are set by hand and any preset piece can be overridden.

## Draft-review comments (`extracommands.sty`)

Optional scaffolding; `main.tex` opts in with
`\usepackage[showcomments,showtodos]{extracommands}`.

- `\TODO{}` and per-reviewer `\augusto{}`/`\tutortwo{}`/`\student{}` are thin
  wrappers (`\todomarker`/`\notemarker`) over one `\draftmarker` (gating
  option, colour, `\ding{}` symbol, label, text): a coloured `\marginnote{}`
  symbol at the call site plus a real `\footnote{}` with the labelled text. A
  new reviewer is one more `\newcommand{\name}[1]{\notemarker{color}{\ding{n}}{Label}{#1}}`
  with an unused colour/`\ding` code.
- **Hidden by default, shown via options**: `showtodos`/`showcomments` are two
  independent etoolbox booleans; each gates its marker to the real
  implementation or a no-op `{}`. Calls can stay in the source; drop the two
  options for the final compile.
- The no-op also skips the `\footnote{}`, so hidden markers don't shift real
  footnote numbers.
- `\step{n}` (small circled number, e.g. manual steps) is unrelated; it just
  lives in the same file.
- Demoed in `ch01` §1.1 (the three margin symbols overlap there; not a bug).

## Figures, tables and listings

Naming (`chXX` = chapter number, `YY` = figure number within the chapter):

| What | Pattern | Example |
|---|---|---|
| Figure file | `img/diagrams/chXX_figYY_<name>.tex` | `ch03_fig06_burndown.tex` |
| Helper shared by several figures/tables | `chXX_<name>.tex` (no `figYY`) | `ch03_gantt_palette.tex`, `sheets/ch03_budget_macros.tex` |
| Table / sheet file | `sheets/chXX_<name>.tex` | `sheets/ch03_budget_initial.tex` |
| Label | `fig:chXX-<name>`, `tab:chXX-<name>`, `lst:chXX-<name>` | `fig:ch05-storymap`, `lst:ch07-example-java` |

`<name>` is lower-case; `_` in file names, `-` in labels, and the label's
`<name>` matches the file's. Inserting a figure mid-chapter renumbers the later
`figYY` files. On a rename, grep the old name in `chapters/`, `sheets/`,
`README.md` and this file. Each figure is `\input` inside the chapter's `figure`
environment with `\bicaption`.

Figure details:
- `ch03_gantt_palette.tex` (safe to `\input` repeatedly) holds **both**
  palettes (Stegastes_variabilis = `fish1`–`fish5`, sprint colours `sprintN`
  + `sprintN-text`; Bodianus_pulchellus = `bodianus1`–`5`, `planned`,
  `actual`), the semantic colours (`epic`, `epic-text`, `ideal`, `milestone`)
  and the single sprint list `\sprintweeks`/`\sprintids` (keep in sync with
  `\deviationdata` and the sprint Gantts). `ch05_fig01_storymap.tex` loads it
  itself.
- `ch03_sprint_gantt_macro.tex`: `\sprintgantt`, day-by-day chart, `\input`
  once. In its week-label list each date must be its own `\bilingual{..}{..}`
  item (a comma inside one makes a single label).
- ch03 demos one overview Gantt (3 sprints) + one Gantt per sprint with
  made-up phases (the overview milestone diamond is `fish2`), the
  planned-vs-actual deviation bars (`\deviationdata`) and the burndown
  (`\burndownactual`), both in the monitoring-plan subsection.
- **Budget** (`sheets/ch03_budget_*.tex`, example data, `tabularx` full-width):
  `ch03_budget_macros` defines the rates once (`\budgetrateoh` 0.12,
  `\budgetrateprofit` 0.06, `\budgetratevat` 0.21), `\budgetpct`,
  `\budgetpkgname{N}`, `\budgetdivpct` (division-by-zero guard), `\budgetrow`,
  `\budgetlabour`, `\budgettotal`…; money goes through `\fpeval`, so totals are
  computed, never typed. `\budgetreset` lives inside a header cell because
  `\rowcolor`/`\multicolumn` must be first in their row and `tabularx`
  typesets the body twice. `ch03_budget_initial` = 4 packages + summary;
  `ch03_budget_final` = initial vs. final + a narrative using the same macros.
  Labels: `tab:ch03-budget-pkg1`…`pkg4`, `tab:ch03-budget-initial-summary`,
  `tab:ch03-budget-final`.

## Charts and diagrams: colour palettes (fishualize)

**IRON RULE — no exceptions, no "just this once":** every graphic you create
(Gantt, story map, bar/line/pie chart, diagram, TikZ/pgfplots figure,
matplotlib/R plot…) takes its colours from the
[fishualize](https://github.com/nschiett/fishualize) palettes — never ad-hoc,
theme or library-default colours. If a figure doesn't fit any palette below,
pick another fishualize palette; do not make up colours.

- One palette = one fish species, 5 hex colours. All 175 palettes are vendored
  in `.claude/palettes/fishcolors.csv` (`option,hex`; see the README next to
  it). Look hex codes up there, never invent or "approximate" them.
- **Default for new figures**: `Hypsypops_rubicundus` (unless the user names
  another). The example thesis itself uses `Stegastes_variabilis` and
  `Bodianus_pulchellus`.
- Pick by purpose; hex values copied verbatim from `fishcolors.csv`:

| Palette (species) | Colours, in order | Use for |
|---|---|---|
| `Hypsypops_rubicundus` (default) | `#0c59fe` `#15e0fa` `#fec700` `#fb7200` `#fc0f00` | General purpose: Gantt, story maps, bar charts |
| `Trimma_lantana` | `#4ab2b8` `#edba36` `#f6871f` `#ed1c24` `#791214` | Closest to the template's teal; good with the page header |
| `Scarus_quoyi` | `#D53288` `#DC8045` `#21B14B` `#008AC2` `#3F459B` | Most distinguishable categories (5 unrelated series, story-map epics) |
| `Lepomis_megalotis` | `#56c0bf` `#8ee5b0` `#f6d25c` `#d5752d` `#5e1a0a` | Teal-to-warm progression (project phases, risk levels low→high) |
| `Prionace_glauca` | `#003c74` `#024F70` `#06A2BC` `#00D0F3` `#A0F5F7` | Sequential single-hue blue/teal (heatmaps, stacked magnitude) |
| `Coryphaena_hippurus` | `#003c74` `#4a88f8` `#02b6a3` `#9dce03` `#f1e700` | Cool-to-yellow categories; line charts |
| `Etheostoma_spectabile` | `#cc3d24` `#f3c558` `#6dae90` `#30b4cc` `#004f7a` | Warm/cool contrast (planned vs. actual, pros vs. cons) |
| `Stegastes_variabilis` | `#4F22F2` `#173761` `#F8BB19` `#CAAF01` `#4A57AA` | Used by the ch03 Gantts, burndown sprint bands/ideal line and the ch05 story map (`fish1`–`fish5`); dark violet/navy + yellow (white text on the dark bars) |
| `Bodianus_pulchellus` | `#de0502` `#d44d78` `#c190b2` `#78bbdc` `#fdf50a` | Used by the ch03 deviation bars and burndown line: planned = `#78bbdc`, actual = `#de0502` (red) |
| `Zebrasoma_velifer` | `#283f99` `#cfc9c8` `#f1eb58` `#aa812d` `#442316` | Sober look; neutral grey as "done/inactive" |

  Add each new palette here, verbatim from the CSV, when you start using it.
- One palette per figure, ideally one for the whole thesis so figures look
  consistent. Categories take the palette's colours in order; for more than 5,
  interpolate along the palette (like `fish(n, option=…)`) instead of mixing
  in colours from elsewhere.
- In LaTeX, define colours once (`\definecolor{fish1}{HTML}{4F22F2}` …) and
  reuse them, so changing palette is a one-place edit.
- Keep text/label contrast readable (pale colours like `#15e0fa`, `#cfc9c8`,
  `#A0F5F7` need dark text), and don't rely on colour alone to tell series
  apart (add labels, hatching or markers) so the figure survives B/W printing.

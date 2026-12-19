<div align="center">

# Plantilla LaTeX de TFG/TFM — Universidad de Oviedo

Plantilla LaTeX para TFG/TFM de la Universidad de Oviedo (EPI Gijón y EII).
Idioma ES/EN, escuelas y titulaciones, comentarios de revisión, bibliografía
IEEE y PDF automático.

[![Build thesis PDF](https://github.com/augustocristian/dissertation-template/actions/workflows/build-thesis.yml/badge.svg)](https://github.com/augustocristian/dissertation-template/actions/workflows/build-thesis.yml)
[![Último PDF](https://img.shields.io/badge/%C3%9Altimo_PDF-descargar-008383)](https://github.com/augustocristian/dissertation-template/releases/tag/latest-pdf)
[![Último commit](https://img.shields.io/github/last-commit/augustocristian/dissertation-template?color=00A8A4&label=%C3%BAltimo%20commit)](https://github.com/augustocristian/dissertation-template/commits/main)
![XeLaTeX](https://img.shields.io/badge/compilador-XeLaTeX_%2B_biber-008383)
![Idiomas](https://img.shields.io/badge/idioma-ES_%7C_EN-00A8A4)
[![Overleaf](https://img.shields.io/badge/Overleaf-compatible-47A141?logo=overleaf&logoColor=white)](#overleaf)

</div>

Tú editas `main.tex` (metadatos) y `chapters/*.tex` (contenido); el diseño vive en
`uniovitfg.cls` y rara vez hay que tocarlo. Los capítulos de ejemplo documentan
cada función.

## Índice

1. [Qué cambiar](#1-qué-cambiar)
2. [Compilar](#2-compilar) — [Dev Container](#dev-container-por-defecto) · [Instalación local](#instalación-local-opcional) · [Overleaf](#overleaf)
3. [CI y PDF publicado](#3-ci-y-pdf-publicado)
4. [Estructura del repositorio](#4-estructura-del-repositorio)
5. [Personalización](#5-personalización)
6. [Solución de problemas](#6-solución-de-problemas)

---

## 1. Qué cambiar

1. **Crea tu repo**: `Use this template` → repositorio **privado** llamado
   `{TFG|TFM}<AÑO(YY)>-{EII|EPI}-<APELLIDO><NOMBRE>`, compartido con **todos** tus tutores.
2. **Tus datos** en la sección *THESIS METADATA* de `main.tex`:

| Qué | Comando | Valor |
|---|---|---|
| Idioma | `\thesislanguage{}` | `spanish` / `english` |
| Título | `\title{}` | |
| Autor/a | `\author{}` | `Nombre Apellido1 Apellido2` (el nombre del PDF depende de este orden) |
| Tutores | `\tutor{}` | Uno por tutor |
| Tutor de empresa | `\companytutor{}` + `\companylogo{}` | Solo en empresa; si no, borra ambas |
| Escuela/titulación | `\degreepreset{}` | `it`, `datos`, `master`, `software` |
| Fecha, ciudad, curso, DNI | `\thesisdate{}`, `\city{}`, `\academicyear{}`, `\dni{}` | |
| Comentarios de revisión | `\usepackage[showcomments,showtodos]{extracommands}` | Antes de entregar, quita las opciones |

3. **Tus textos**: `declaration.tex`, `acknowledgements.tex`, `abstract.tex`,
   `chapters/ch01…ch10_*.tex` y `bibliography.bib`. Mantén los `\chapter`/`\section`.
4. **Limpia el ejemplo**: marcadores `\TODO`/`\augusto`/`\student` del capítulo 1,
   `sheets/ch03_*.tex`, `snippets/Average.java`, tablas y figuras de ejemplo, y
   `img/logos/company_logo_placeholder.png` (sustitúyelo o bórralo).

---

## 2. Compilar

Hace falta **XeLaTeX + biber** (`pdflatex` no vale). Secuencia manual:

```bash
xelatex main.tex && biber main && xelatex main.tex && xelatex main.tex
```

### Dev Container (por defecto)

[`.devcontainer/devcontainer.json`](.devcontainer/devcontainer.json) es la única fuente
de verdad del entorno (imagen `texlive/texlive:latest-full` fijada por digest) y CI
compila dentro del mismo contenedor, así que tu PDF y el de CI coinciden. No instalas LaTeX.

1. Instala [Docker](https://docs.docker.com/get-docker/) y [VSCode](https://code.visualstudio.com/)
   con la extensión [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers).
2. Abre la carpeta y pulsa **Reopen in Container** (la primera vez descarga ~5 GB).
3. Abre `main.tex`: se compila al guardar (`Ctrl+S`) o con ▶ (`Ctrl+Alt+B`), con la receta
   `xelatex ➜ biber ➜ xelatex ➜ xelatex`. El contenedor instala también LaTeX Workshop,
   GitLens y Claude Code.

Desde la terminal (dentro del contenedor, o en cualquier sitio con `make`):

| Comando | Qué hace |
|---|---|
| `make` / `make pdf` | Compila `main.pdf` si cambió algo y lo comprueba |
| `make rebuild` | Limpia todo y compila desde cero (lo que hace CI) |
| `make quick` | Una sola pasada de XeLaTeX (vista previa rápida) |
| `make check` | Falla si hay errores de LaTeX o referencias sin resolver |
| `make clean` / `make distclean` | Borra auxiliares / auxiliares + `main.pdf` |
| `make name` | Muestra el nombre que CI dará al PDF |
| `make docker` | `make rebuild` en la imagen fijada, sin LaTeX local (en Windows, desde Git Bash) |
| `make help` | Lista los objetivos |

### Instalación local (opcional)

Solo si no puedes usar Docker.

1. Instala [MiKTeX](https://miktex.org/download) (Windows), [MacTeX](https://www.tug.org/mactex/)
   (macOS) o `sudo apt install texlive-full` (Linux). Comprueba `xelatex --version` y `biber --version`.
2. Instala la extensión [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop)
   y copia a tu `.vscode/settings.json` (git lo ignora) los ajustes `latex-workshop.latex.tools` y
   `latex-workshop.latex.recipes` de [`devcontainer.json`](.devcontainer/devcontainer.json).
3. Abre `main.tex` y pulsa ▶, o ejecuta `make` en la terminal.

### Overleaf

`New Project` → `Upload Project` (o importa desde GitHub) con `main.tex` en la **raíz**.

- Menú → *Compiler* = **XeLaTeX**, y *Main document* = `main.tex`.
- Verás Carlito en vez de Aptos: es normal.
- Si se comporta raro, *Recompile from scratch* (o limpia la caché).
- Sube solo los ficheros LaTeX; no hacen falta `.claude/`, `.github/`, `.devcontainer/` ni los
  ficheros generados (`.aux`, `.pdf`…).

---

## 3. CI y PDF publicado

[`build-thesis.yml`](.github/workflows/build-thesis.yml) compila en cada `push` (o a mano en
*Actions* → *Run workflow*). Si hay errores o referencias sin resolver, falla y no publica.

El PDF se llama `{año}-{escuela}-{TFG|TFM}-{ApellidosNombre}-{rama}-{commit}.pdf`, p. ej.
`2026-epigijon-TFG-PerezGomezMariaJose-main-56a922a.pdf`, calculado desde `main.tex`
(`make name` para probarlo):

- `año`: último año de 4 cifras de `\thesisdate`.
- `escuela`: `epigijon`/`eii` según el último `\degreepreset`/`\schoolpreset` (por defecto `epigijon`).
- `TFM` solo con `\degreepreset{master}`.
- `ApellidosNombre`: `\author` sin tildes; las **dos últimas palabras** son los apellidos.

**Descarga**: el PDF de `main` está en la release
[`latest-pdf`](https://github.com/augustocristian/dissertation-template/releases/tag/latest-pdf)
(sin login). Otras ramas solo generan el artefacto `thesis-pdf` (30 días, con login).

> En tu repo, cambia `augustocristian/dissertation-template` en los badges y activa
> *Settings → Actions → General → Workflow permissions → Read and write* para que se cree la release.

---

## 4. Estructura del repositorio

```
📁 .
├── 📄 main.tex                           ← datos del TFG/TFM, idioma y orden de capítulos
├── 🎨 uniovitfg.cls                      ← la plantilla en sí (fuentes, colores, estilos, presets)
├── 🧩 extracommands.sty                  ← \step, \TODO y comentarios de revisión (\augusto, ...)
├── 📝 declaration.tex                    ← Declaración de autoría / Statement of Authorship
├── 🙏 acknowledgements.tex               ← Agradecimientos / Acknowledgements
├── 📋 abstract.tex                       ← Resumen/Abstract (aquí la numeración vuelve a 1)
├── 🔖 bibliography.bib                   ← referencias (IEEE)
├── 🛠️ Makefile                           ← make / rebuild / check / docker ...
├── 📚 chapters/
│   ├── 📖 ch01_general_description.tex
│   ├── 📖 ch02_introduction.tex
│   ├── 📖 ch03_planning_and_management.tex
│   ├── 📖 ch04_user_requirements.tex
│   ├── 📖 ch05_system_requirements.tex
│   ├── 📖 ch06_design.tex
│   ├── 📖 ch07_implementation.tex
│   ├── 📖 ch08_manuals.tex
│   ├── 📖 ch09_conclusions.tex
│   └── 📖 ch10_appendices.tex
├── 🗂️ sheets/                            ← ch03_*.tex: presupuesto y ficha de riesgos de ejemplo
├── 💻 snippets/
│   └── ☕ Average.java                   ← ejemplo de código en fichero aparte
├── 🖼️ img/
│   ├── 📊 diagrams/                      ← figuras TikZ: chXX_figYY_<nombre>.tex + auxiliares (paleta, macros)
│   ├── 🏛️ logos/                         ← logotipos institucionales (PDF vectorial) y de empresa
│   └── 🦑 giis-footer.svg                ← logo del pie de este README
├── 🐳 .devcontainer/devcontainer.json    ← compilación en contenedor (por defecto)
├── 🎨 .claude/palettes/                  ← paletas fishualize (colores de figuras)
└── 🤖 .github/
    ├── ⚙️ workflows/build-thesis.yml     ← compila y publica el PDF
    ├── 🏷️ scripts/pdf-name.sh            ← calcula el nombre del PDF
    └── 📦 dependabot.yml                 ← actualiza las acciones fijadas
```

---

## 5. Personalización

### Idioma

```latex
\thesislanguage{spanish}   % o english
```

Cambia `babel`, índices, "Capítulo"/"Chapter", pies de figura, declaración, agradecimientos,
escuela/titulación y los títulos de los capítulos. En tus textos usa `\bilingual{español}{inglés}`,
o texto fijo si solo escribes en un idioma. Para pies de figura/tabla usa
**`\bicaption{ES}{EN}`**; nunca `\caption{\bilingual{..}{..}}`, que corrompe el `.aux` en la
segunda compilación (en `lstlisting`, resuelve antes el texto en una macro con `\def`).

### Escuela y titulación

`\degreepreset{...}` fija escuela (portada + logo de cabecera), titulación y tipo, en el idioma elegido:

| Preset | Titulación | Escuela | Tipo |
|---|---|---|---|
| `it` (por defecto) | Grado en Ingeniería Informática en Tecnologías de la Información | EPI Gijón | TFG |
| `datos` | Grado en Ciencia e Ingeniería de Datos | EPI Gijón | TFG |
| `master` | Máster en Ingeniería Informática | EPI Gijón | TFM |
| `software` | Grado en Ingeniería Informática del Software | EII | TFG |

Para otra titulación, o para cambiar una sola pieza, llama después del preset a:
`\school{}` `\schoollogo{}` `\degree{}` `\thesistype{}` `\thesistypeabbrev{}`.
`\schoolpreset{epigijon|eii}` fija solo escuela + logo.

Algunas secciones solo salen en memorias de la EII (por ahora, *OBS y PBS* en el capítulo de
planificación): aparecen con `\degreepreset{software}` o `\schoolpreset{eii}`. Para tu propio
contenido solo-EII, envuélvelo en `\eiionly{...}` (con escuela puesta a mano, `\schooleiitrue`).

### Autor y tutores

```latex
\author{Nombre Apellido1 Apellido2}
\tutor{D. Cristian Augusto}               % uno por tutor académico
\companytutor{D./Dña. Nombre Apellido}    % solo en empresa
\companylogo{img/logos/logo_empresa.png}  % logo de los tutores de empresa y de la
                                          % cabecera (sustituye al de UNIOVI)
```

Cada tutor sale en su línea con el logo de su institución.

### Comentarios de revisión y TODOs

```latex
\TODO{...}       \augusto{...}  % tutor (rojo)
\tutortwo{...}   \student{...}  % 2.º tutor (azul) / autor/a (naranja)
```

Salen como símbolo en el margen + nota al pie, solo si `main.tex` carga
`\usepackage[showcomments,showtodos]{extracommands}`. Para entregar, quita las opciones (las
llamadas pueden quedarse). `\step{n}` pone un número en un círculo (pasos de un manual).

### Cajas, fichas, código, bibliografía y tablas

```latex
\begin{note} Texto destacado. \end{note}                 % caja de nota

\begin{sheet}{Título}                                   % ficha; ejemplo: sheets/ch03_risk_sheet_example.tex
  \sheetfield{Campo}{Valor}
\end{sheet}

\lstinputlisting[language=Java, caption={Mi fragmento}, label={lst:mi-codigo}]{snippets/MiFichero.java}
```

- **Bibliografía**: añade entradas a `bibliography.bib` y cita con `\cite{clave}`; el listado sale de
  `\printbibliography` (en `ch10`). Tras cambiar citas, ejecuta `biber main`.
- **Tablas**: `booktabs` (`\toprule`, `\midrule`, `\bottomrule`); `\tableheaderfont` antes de la primera
  celda pone la cabecera en negrita teal oscuro.

### Convención de nombres

`chXX` = número del capítulo; `YY` = número de la figura dentro del capítulo.

| Qué | Patrón | Ejemplo |
|---|---|---|
| Figura | `img/diagrams/chXX_figYY_<nombre>.tex` | `ch03_fig06_burndown.tex` |
| Auxiliar compartido | `chXX_<nombre>.tex` | `ch03_gantt_palette.tex` |
| Tabla / ficha | `sheets/chXX_<nombre>.tex` | `sheets/ch03_budget_initial.tex` |
| Etiqueta | `fig:chXX-<nombre>`, `tab:…`, `lst:…` | `fig:ch05-storymap` |

### Colores de figuras

Toda figura nueva usa paletas [fishualize](https://github.com/nschiett/fishualize), nunca colores
inventados. Paleta por defecto: `Hypsypops_rubicundus`; las 175 están en `.claude/palettes/` y la
guía de uso en [`CLAUDE.md`](CLAUDE.md).

---

## 6. Solución de problemas

| Síntoma | Causa y solución |
|---|---|
| Error de `fontspec` / "XeTeX required" | Compilas con `pdflatex`. Usa **XeLaTeX** |
| Citas como `[?]` o bibliografía vacía | Falta `biber main` y dos pasadas más de XeLaTeX (`make`) |
| `.aux` corrupto tras añadir una figura | Usaste `\bilingual` dentro de `\caption`: usa `\bicaption`, borra los auxiliares (`make clean`) |
| Sale Carlito en vez de Aptos | Normal si no tienes Microsoft 365 (ni en Overleaf) |
| `Unable to load picture or PDF file` | Ruta incorrecta en `\companylogo{}`/`\schoollogo{}` |
| Símbolos y notas de colores en el PDF | Quita `[showcomments,showtodos]` de `extracommands` |
| El workflow no publica la release | Activa *Read and write permissions* en *Settings → Actions → General* |

---

<p align="center">
  <a href="https://giis.uniovi.es/"><img src="img/giis-footer.svg" alt="GIIS - Software Engineering Research Group, University of Oviedo" height="28"/></a>
</p>

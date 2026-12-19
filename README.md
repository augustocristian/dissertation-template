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

---

## Índice

1. [Qué cambiar](#qué-cambiar)
2. [Compilar](#compilar)
   - [Dev Container (por defecto)](#opción-1-dev-container-por-defecto)
   - [Instalación local (sin Docker)](#opción-2-instalación-local-sin-docker)
   - [Overleaf](#overleaf)
3. [PDF automático](#pdf-automático)
4. [Estructura](#estructura)
5. [Personalización](#personalización)
6. [Problemas frecuentes](#problemas-frecuentes)

---

## Qué cambiar

1. **Crea tu repo**: `Use this template` → repositorio **privado** llamado
   `{TFG|TFM}<AÑO(YY)>-{EII|EPI}-<APELLIDO><NOMBRE>`, compartido con **todos** tus tutores.
2. **Tus datos** en la sección *THESIS METADATA* de `main.tex`:

| Qué | Comando | Valor |
|---|---|---|
| Idioma | `\thesislanguage{}` | `spanish` / `english` |
| Título | `\title{}` | |
| Autor/a | `\author{}` | `Nombre Apellido1 Apellido2` (el PDF depende de este orden) |
| Tutores | `\tutor{}` | Uno por tutor |
| Tutor de empresa | `\companytutor{}` + `\companylogo{}` | Solo en empresa; si no, borra ambas |
| Escuela/titulación | `\degreepreset{}` | `it`, `datos`, `master`, `software` |
| Fecha, ciudad, curso, DNI | `\thesisdate{}`, `\city{}`, `\academicyear{}`, `\dni{}` | |
| Comentarios de revisión | `\usepackage[showcomments,showtodos]{extracommands}` | Antes de entregar, quita las opciones |

3. **Tus textos**: `declaration.tex`, `acknowledgements.tex`, `abstract.tex`,
   `chapters/ch01…ch10_*.tex` y `bibliography.bib`. Mantén los
   `\chapter`/`\section`.
4. **Limpia el ejemplo**: marcadores `\TODO`/`\augusto`/`\student` del
   capítulo 1, `sheets/ch03_risk_sheet_example.tex`, `snippets/Average.java`, tabla y
   figura de ejemplo, y `img/logos/company_logo_placeholder.png` (sustitúyelo o bórralo).

---

## Compilar

Requisito común: **XeLaTeX + biber** (no vale `pdflatex`). Secuencia:

```bash
xelatex main.tex && biber main && xelatex main.tex && xelatex main.tex
```

### Opción 1: Dev Container (por defecto)

GitHub Actions compila dentro de este mismo Dev Container (`devcontainer.json`
es la única fuente de verdad: imagen `texlive/texlive:latest-full` fijada por
digest), así que el PDF local y el de CI coinciden. No instalas LaTeX.

1. Instala [Docker](https://docs.docker.com/get-docker/) y [VSCode](https://code.visualstudio.com/) con la extensión
   [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers).
2. Abre la carpeta y pulsa **Reopen in Container** (la primera vez descarga ~5 GB).
3. Abre `main.tex`: se compila solo cada vez que guardas (`Ctrl+S`); también puedes pulsar ▶ (`Ctrl+Alt+B`). Ya está
   configurada la receta `xelatex ➜ biber ➜ xelatex ➜ xelatex`.

Sin VSCode: `docker run --rm -v "$PWD":/work -w /work texlive/texlive:latest-full@sha256:4817e449593b3a0ae547200910a337721633926d5dbcd3116ec718e3be1f988d bash -c "xelatex main.tex && biber main && xelatex main.tex && xelatex main.tex"`
(en PowerShell, `${PWD}` en lugar de `$PWD`).

### Opción 2: instalación local (sin Docker)

Desactivada por defecto: no hay `.vscode/settings.json` en el repo. Úsala solo si no puedes usar Docker.

1. Instala una distribución: [MiKTeX](https://miktex.org/download) (Windows),
   [MacTeX](https://www.tug.org/mactex/) (macOS) o `sudo apt install texlive-full` (Linux).
   Comprueba `xelatex --version` y `biber --version`.
2. Instala la extensión [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop).
3. Crea `.vscode/settings.json` (git lo ignora) con:

   ```json
   {
     "latex-workshop.latex.tools": [
       { "name": "xelatex", "command": "xelatex",
         "args": ["-synctex=1", "-interaction=nonstopmode", "-file-line-error", "%DOC%"] },
       { "name": "biber", "command": "biber", "args": ["%DOCFILE%"] }
     ],
     "latex-workshop.latex.recipes": [
       { "name": "xelatex ➜ biber ➜ xelatex ➜ xelatex",
         "tools": ["xelatex", "biber", "xelatex", "xelatex"] }
     ],
     "latex-workshop.latex.recipe.default": "first"
   }
   ```
4. Abre `main.tex` y pulsa ▶ (`Ctrl+Alt+B`).

### Overleaf

`New Project` → `Upload Project` con el contenido de esta carpeta en la
**raíz** (o importa desde GitHub). `% !TeX program = xelatex` en la primera
línea de `main.tex` selecciona XeLaTeX; si falla `fontspec`, comprueba en el
menú que `Compiler` sea XeLaTeX. Usa Carlito en lugar de Aptos (normal).

---

## PDF automático

[`build-thesis.yml`](.github/workflows/build-thesis.yml) compila en cada
`push` (o a mano en *Actions* → *Run workflow*). Si hay errores o referencias
sin resolver, falla y no publica nada.

Nombre del PDF, calculado a partir de `main.tex`:

```
{año}-{escuela}-{TFG|TFM}-{ApellidosNombre}-{rama}-{commit}.pdf
 2026-epigijon-TFG-PerezGomezMariaJose-main-56a922a.pdf
```

- `año`: último año de 4 cifras en `\thesisdate`.
- `escuela`: `epigijon`/`eii` según el último `\degreepreset`/`\schoolpreset`.
- `TFM` solo con `\degreepreset{master}`.
- `ApellidosNombre`: `\author` sin tildes; las **dos últimas palabras** son los apellidos.

Prueba local: `bash .github/scripts/pdf-name.sh`.

**Descarga**: el PDF de `main` está en la release
[`latest-pdf`](https://github.com/augustocristian/dissertation-template/releases/tag/latest-pdf)
(sin login). Otras ramas solo generan el artefacto `thesis-pdf` (30 días, con login).

> En tu propio repo, cambia `augustocristian/dissertation-template` en los
> badges y activa *Settings → Actions → General → Workflow permissions →
> Read and write* para que se cree la release.

---

## Estructura

```
📁 .
├── 🐳 .devcontainer/devcontainer.json    ← compilación en contenedor (por defecto)
├── 📄 main.tex                           ← datos del TFG/TFM + conmutador de idioma
├── 🎨 uniovitfg.cls                      ← la plantilla en sí (fuentes, colores, estilos)
├── 🧩 extracommands.sty                  ← \step, \TODO y comentarios de revisión (\augusto, ...)
├── 📝 declaration.tex                    ← Declaración de autoría / Statement of Authorship
├── 🙏 acknowledgements.tex               ← Agradecimientos / Acknowledgements
├── 📋 abstract.tex                       ← Resumen (portadilla, reinicia la página en 1)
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
├── 🗂️ sheets/
│   └── 📇 risk_sheet_example.tex         ← ejemplo de "ficha"
├── 💻 snippets/
│   └── ☕ Average.java                   ← ejemplo de código en fichero aparte
├── 📊 img/diagrams/                     ← diagramas de Gantt en TikZ (colores fishualize)
├── 🔖 bibliography.bib                   ← referencias (IEEE)
├── 🖼️ img/
│   └── 🏛️ logos/                         ← logotipos institucionales (PDF vectorial)
└── 🤖 .github/
    ├── ⚙️ workflows/build-thesis.yml     ← compila y publica el PDF
    └── 🏷️ scripts/pdf-name.sh            ← calcula el nombre del PDF
```

---

## Convención de nombres

`chXX` = número del capítulo; `YY` = número de la figura dentro del capítulo.

| Qué | Patrón | Ejemplo |
|---|---|---|
| Fichero de figura | `img/diagrams/chXX_figYY_<nombre>.tex` | `ch03_fig06_burndown.tex` |
| Auxiliar compartido (paleta, macros) | `chXX_<nombre>.tex` | `ch03_gantt_palette.tex` |
| Tabla / ficha | `sheets/chXX_<nombre>.tex` | `sheets/ch03_budget_initial.tex` |
| Etiqueta | `fig:chXX-<nombre>`, `tab:…`, `lst:…` | `fig:ch05-storymap` |

## Personalización

### Escuela y titulación

`\degreepreset{...}` fija escuela (portada + logo de cabecera), titulación y tipo (TFG/TFM), en el idioma de `\thesislanguage{}`:

| Preset | Titulación | Escuela | Tipo |
|---|---|---|---|
| `it` (por defecto) | Grado en Ingeniería Informática en Tecnologías de la Información | EPI Gijón | TFG |
| `datos` | Grado en Ciencia e Ingeniería de Datos | EPI Gijón | TFG |
| `master` | Máster en Ingeniería Informática | EPI Gijón | TFM |
| `software` | Grado en Ingeniería Informática del Software | Escuela de Ingeniería Informática | TFG |

Para una titulación no listada, o para cambiar una sola pieza, llama a estos comandos después del preset (o en su lugar):

```latex
\school{...}  \schoollogo{...}  \degree{...}  \thesistype{...}  \thesistypeabbrev{...}
```

`\schoolpreset{epigijon|eii}` fija solo escuela + logo.
Algunas secciones solo aparecen en las memorias de la EII (por ahora, *OBS y
PBS* en el capítulo de planificación): salen con `\degreepreset{software}` o
`\schoolpreset{eii}` y se ocultan en el resto. Para tu propio contenido solo-EII,
envuélvelo en `\eiionly{...}`; con una escuela puesta a mano, usa `\schooleiitrue`. El nombre del PDF usa
la escuela del último preset de `main.tex` (o `epigijon` si no hay).

### Autor y tutores

```latex
\author{Nombre Apellido1 Apellido2}
\tutor{D. Cristian Augusto}               % uno por tutor académico
\companytutor{D./Dña. Nombre Apellido}    % solo en empresa
\companylogo{img/logos/logo_empresa.png}  % logo de los tutores de empresa
                                          % y de la cabecera (sustituye al de UNIOVI)
```

Cada tutor sale en su línea, con el logo de su institución. Sin `\companylogo`, esa columna queda en blanco.

### Comentarios de revisión y TODOs

```latex
\TODO{...}       \augusto{...}  % tutor (rojo)
\tutortwo{...}   \student{...}  % 2.º tutor (azul) / autor/a (naranja)
```

Aparecen como símbolo de color en el margen + nota al pie. Están ocultos
salvo que `main.tex` cargue
`\usepackage[showcomments,showtodos]{extracommands}`: quita las opciones para
la copia de entrega (las llamadas pueden quedarse). `\step{n}` pone un número
en un círculo (pasos de un manual).

### Fichas ("sheets")

```latex
% sheets/mi_ficha.tex, luego \input{sheets/mi_ficha} en el capítulo
\begin{sheet}{Título}
  \sheetfield{Campo}{Valor}
\end{sheet}
```

Ejemplo: `sheets/ch03_risk_sheet_example.tex`.

### Código en fichero aparte

```latex
\lstinputlisting[language=Java, caption={Mi fragmento}, label={lst:mi-codigo}]{snippets/MiFichero.java}
```

### Bibliografía (IEEE)

Añade entradas a `bibliography.bib` y cita con `\cite{clave}`. El listado se
genera con `\printbibliography` (ya en `ch10`). Tras cambiar citas, ejecuta `biber main`.

### Tablas

`booktabs` (`\toprule`, `\midrule`, `\bottomrule`); `\tableheaderfont` antes de la primera celda da la cabecera en negrita teal oscuro:

```latex
\toprule
\tableheaderfont Columna A & Columna B \\
\midrule
```

### Idioma

```latex
\thesislanguage{spanish}   % o english
```

Cambia `babel`, índices, "Capítulo"/"Chapter", pies de figura, declaración,
agradecimientos, escuela/titulación y los títulos de `chapters/*.tex`. En tus
capítulos usa `\bilingual{español}{inglés}`, o texto fijo si solo escribes en un idioma.

> **No uses `\bilingual` dentro de `\caption{...}`**: corrompe el `.aux` en la
> segunda compilación. Envuelve el `\caption` entero en
> `\ifthesisenglish ... \else ... \fi` (en `lstlisting`, resuélvelo antes en
> una macro con `\def`). Los capítulos de ejemplo muestran el patrón.

---

## Problemas frecuentes

| Síntoma | Causa y solución |
|---|---|
| Error de `fontspec` / "XeTeX required" | Compilas con `pdflatex`. Cambia el compilador a **XeLaTeX** |
| Citas como `[?]` o bibliografía vacía | Falta ejecutar `biber main` y dos pasadas más de XeLaTeX |
| Fallo por `.aux` corrupto tras añadir una figura | Usaste `\bilingual` dentro de `\caption` (ver [Conmutador de idioma](#conmutador-de-idioma)); borra los `.aux` y corrige |
| El PDF sale con Carlito en vez de Aptos | Normal si no tienes Microsoft 365 ([Overleaf](#overleaf)) |
| `Unable to load picture or PDF file` | Ruta incorrecta en `\companylogo{}`/`\schoollogo{}` |
| Aparecen símbolos y notas de colores en el PDF | Quita `[showcomments,showtodos]` de `extracommands` |
| El workflow no publica la release | Activa *Read and write permissions* en *Settings → Actions → General* |

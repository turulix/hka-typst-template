# HKA Typst template library

A reusable, **unofficial** template for Hochschule Karlsruhe (HKA). It provides
bachelor's thesis, master's thesis, project report, and exposé layouts through
local Typst imports. No external Typst packages are required.

The API and project organisation are inspired by
[Lasse Rosenow's HAW Hamburg template](https://github.com/LasseRosenow/HAW-Hamburg-Typst-Template).
The implementation here is independent and uses HKA wording, an HKA
logo and a configurable accent color, defaulting to black and white. This is not a
claim of official HKA corporate-design approval. Faculty, course, degree,
examiners, dates, and company can all be changed.

## Start here

Install [Typst](https://github.com/typst/typst/releases) 0.15 or newer, or use the
Tinymist extension in VS Code. The examples were compiled with Typst 0.15.2.

From the `template` directory:

```powershell
typst compile --root . examples/bachelor-thesis/main.typ build/bachelor-thesis.pdf
```

Create `build` first if needed (`New-Item -ItemType Directory -Force build`),
or use the included build script, which creates it automatically:

```powershell
./build.ps1                    # all four examples
./build.ps1 -Kind expose       # just the exposé
```

Generated previews are written to `build/` (ignored by Git). Open
`examples/bachelor-thesis/main.typ` for the full example, or
`examples/expose/main.typ` for a generic proposal starter.
All example dates, faculty/course entries, and supervisor names are placeholders.

Always compile the example's `main.typ`, rather than individual chapter files.
The `--root` option is necessary because example files import the library two
directories above them. In Tinymist, open `template` as the workspace folder and
preview the selected example's `main.typ`.

## Use the library in your own document

Create `my-thesis.typ` directly inside this folder:

```typst
#import "lib.typ": bachelor-thesis

#show: bachelor-thesis.with(
  language: "de",
  title-de: "Titel meiner Bachelorarbeit",
  title-en: "Title of My Bachelor’s Thesis",
  author: "Vorname Nachname",
  student-id: "123456",
  faculty: "Ihre Fakultät",
  study-course: "Ihr Studiengang",
  degree: "Bachelor of Science",
  supervisors: ("Prof. Dr. Erstprüfung", "Prof. Dr. Zweitprüfung"),
  submission-date: datetime(year: 2025, month: 9, day: 30),
)

= Einleitung
Hier beginnt die Arbeit.
```

Compile with `typst compile my-thesis.typ`. Use `master-thesis`, `report`, or
`expose` instead of `bachelor-thesis` to change the document type. All four
functions share the same parameters. Reports and exposés can use `title:`
instead of bilingual titles.

To start a separate project, copy the **whole `template` folder**, including
`lib.typ`, `lib/`, and `assets/`. There is no published `@preview/hka-thesis`
package to install; `typst.toml` only describes this local library.

## Layout and options

The default layout uses A4 paper, an unnumbered cover, Roman-numbered front
matter, Arabic-numbered main text starting at 1, justified 11 pt serif body text,
and black sans-serif headings. The logo, rules, links, code, and example graphics
also use monochrome styling by default. Font fallbacks are included. Figures and tables
retain continuous numbering through the appendix; appendix headings use A, A.1,
and so on.

| Parameter | Default / usage |
| --- | --- |
| `language` | `"de"` or `"en"`; controls labels and hyphenation |
| `title` | Single-language title; takes precedence over bilingual titles |
| `title-de`, `title-en` | Strings; the title matching `language` is required unless `title` is supplied; the other is optional and appears on the cover |
| `subtitle` | Optional cover subtitle |
| `author` | Required author string |
| `student-id`, `faculty`, `study-course`, `degree`, `company` | Optional cover fields; omitted when `none` |
| `supervisors` | Array of names/content, e.g. `("Name",)`; preserves the supplied order |
| `start-date`, `submission-date` | `datetime`, string, or `none`; no invented submission date |
| `abstract-de`, `abstract-en` | Optional content blocks; each receives its own front-matter page |
| `keywords-de`, `keywords-en` | Arrays of strings, printed with the corresponding abstract |
| `table-of-contents` | `true` |
| `list-of-figures`, `list-of-tables` | `true` for theses, `false` for report/exposé; lists appear only when matching figures exist |
| `listings` | `false`; enable for a list of `figure(kind: raw, ...)` elements |
| `before-content` | Optional front matter, such as abbreviations, before Arabic page 1 |
| `after-content` | Optional bibliography, appendix, declaration, etc. |
| `accent` | `black`; affects headings, links, rules, and the bundled HKA logo |
| `logo` | `auto` uses the bundled logo in the accent color; pass `image("my-logo.svg", height: 32mm)` for a custom image, or `none` to hide it |
| `font` | `("Libertinus Serif", "New Computer Modern")` |
| `heading-font` | `"DejaVu Sans"` |
| `font-size` | `11pt` |
| `margins` | `(left: 30mm, right: 25mm, top: 25mm, bottom: 25mm)` |
| `heading-numbering` | `"1.1"`; use `"I.1"` for Roman chapter numbers |
| `running-title` | Optional short text in the running header; defaults to the document type |

Set `accent` to your faculty's color in any of the four document templates.
For example (replace the illustrative hex value with your faculty's color):

```typst
#show: report.with(
  title: "Projektbericht",
  author: "Vorname Nachname",
  accent: rgb("65378b"),
  font-size: 12pt,
  margins: (x: 25mm, y: 25mm),
)
```

Omit `accent` or set `accent: black` for black and white. A custom `logo` image
keeps its own colors; only the bundled logo is recolored automatically.

## References, appendices, and declarations

The bachelor's example demonstrates included chapters, a BibLaTeX `.bib` file,
citations, cross-references, figures, tables, code listings, and an appendix.
Set your bibliography's citation style explicitly, for example `"ieee"` or
`"harvard-cite-them-right"`.

```typst
#import "lib.typ": appendix, declaration

// Usually placed inside after-content:
#bibliography("references.bib", style: "ieee")
#pagebreak()
#appendix(language: "de")[
  = Zusätzliche Ergebnisse <extra-results>
  Ergänzende Materialien.
]
#declaration(
  author: "Vorname Nachname",
  language: "de",
  place: "Karlsruhe",
  date: "30.09.2025",
  wording: [Hier den verbindlichen Wortlaut Ihrer Fakultät einsetzen.],
)
```

`declaration` supplies a generic starter text and signature lines. Its text is
**not an official HKA declaration**. Replace it with the wording required by
your faculty, including any requirements about AI tools. The helper adds a
page break automatically; `appendix` leaves page breaks to the author.

## Structure

```text
template/
  lib.typ                       public imports and document presets
  lib/document.typ              cover, typography, front matter, pagination
  lib/translations.typ          German and English labels
  lib/helpers.typ               appendix and declaration
  assets/hka-logo.svg            HKA logo with explicit SVG bounds
  examples/bachelor-thesis/     complete example with chapters and bibliography
  examples/master-thesis/      English example
  examples/report/             German project report
  examples/expose/             proposal starter
  build.ps1                     compile examples with the Typst CLI
  typst.toml                    local package metadata
  build/                        generated previews (not versioned)
```

## HKA guidance and provenance

HKA's [general thesis information](https://www.h-ka.de/studieren/studium-organisieren/pruefungen/abschlussarbeiten)
directs students to their faculty or supervisor for organisational questions.
The [KMM bachelor's thesis guide](https://www.h-ka.de/fileadmin/Hochschule_Karlsruhe_HKA/Bilder_FK-IMM/IMM_KMM/Dokumente/HKA_FK-IMM_KMMB_Leitfaden_Bachelor-Thesis_20230227.pdf)
is one faculty-specific example mentioning cover fields including student ID,
programme, HKA logo, thesis title/type, processing dates, examiners, and company.
Those fields are supported here; the guide is not treated as a university-wide
layout specification. Check the current instructions for your own programme.

The source code is MIT-licensed. The HKA logo includes an explicit SVG viewBox
for correct sizing.
The logo is excluded from the software license; its rights remain with HKA.
No source code or assets from the GPL-licensed HAW template are bundled.

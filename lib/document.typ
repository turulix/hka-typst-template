#import "translations.typ": labels

#let default-logo(accent) = image(
  bytes(read("../assets/hka-logo.svg").replace("#000000", accent.to-rgb().to-hex())),
  format: "svg",
  height: 32mm,
)

#let hka-document(
  body,
  kind: "bachelor",
  language: "de",
  title: none,
  title-de: none,
  title-en: none,
  subtitle: none,
  author: "",
  student-id: none,
  faculty: none,
  study-course: none,
  degree: none,
  supervisors: (),
  company: none,
  start-date: none,
  submission-date: none,
  abstract-de: none,
  abstract-en: none,
  keywords-de: (),
  keywords-en: (),
  table-of-contents: true,
  list-of-figures: true,
  list-of-tables: true,
  listings: false,
  before-content: none,
  after-content: none,
  logo: auto,
  accent: black,
  font: ("Libertinus Serif", "New Computer Modern"),
  heading-font: "DejaVu Sans",
  font-size: 11pt,
  margins: (left: 30mm, right: 25mm, top: 25mm, bottom: 25mm),
  heading-numbering: "1.1",
  running-title: none,
) = {
  let t = labels(language)
  let cover-logo = if logo == auto { default-logo(accent) } else { logo }
  assert(kind in ("bachelor", "master", "report", "expose"), message: "Unknown document kind")
  let main-title = if title != none { title } else if language == "en" { title-en } else { title-de }
  assert(main-title != none, message: "Provide title or the title matching language")
  assert(author != "", message: "Provide an author")
  assert(type(supervisors) == array, message: "supervisors must be an array, e.g. (\"Name\",)")
  let display-date(value) = if type(value) == datetime {
    value.display(if language == "de" { "[day].[month].[year]" } else { "[year]-[month]-[day]" })
  } else { value }

  set document(title: main-title, author: author)
  set text(font: font, size: font-size, lang: language)
  set par(justify: true, leading: 0.65em)
  set page(paper: "a4", margin: margins, numbering: "i", number-align: center,
    header: context {
      set text(font: heading-font, size: 8pt, fill: luma(40%))
      grid(columns: (1fr, auto), gutter: 8mm,
        [Hochschule Karlsruhe],
        if running-title != none { running-title } else { t.at(kind) },
      )
      v(2mm)
      line(length: 100%, stroke: 0.4pt + accent)
    },
  )
  set heading(numbering: heading-numbering)
  show heading: set text(font: heading-font, fill: accent)
  show heading.where(level: 1): set block(above: 1.8em, below: 1em)
  show link: set text(fill: accent)
  show raw: set text(size: 9pt)
  set raw(theme: none)
  set table(inset: 7pt, stroke: 0.4pt + luma(75%))

  // A separate page scope keeps the cover unnumbered and out of the running header.
  page(header: none, footer: none, numbering: none, {
    set par(justify: false)
    grid(columns: (1fr, auto), gutter: 10mm,
      [#text(font: heading-font, size: 14pt, weight: "bold")[Hochschule Karlsruhe]
        #linebreak()#text(size: 10pt)[University of Applied Sciences]
        #if faculty != none { v(5mm); text(size: 11pt, faculty) }],
      if cover-logo != none { cover-logo },
    )
    v(22mm)
    text(font: heading-font, size: 13pt, fill: accent, t.at(kind))
    v(8mm)
    text(font: heading-font, size: 25pt, weight: "bold", main-title)
    if subtitle != none { v(5mm); text(size: 14pt, subtitle) }
    let other-title = if language == "de" { title-en } else { title-de }
    if other-title != none and other-title != main-title {
      v(7mm)
      text(size: 12pt, fill: luma(40%), other-title)
    }
    v(9mm)
    line(length: 35mm, stroke: 2pt + accent)
    v(1fr)
    let rows = ()
    for (label, value) in (
      (t.student, author),
      (t.student-id, student-id),
      (t.course, study-course),
      (if language == "de" { "Angestrebter Grad" } else { "Degree" }, degree),
      (t.supervisors, if supervisors.len() > 0 { supervisors.join(linebreak()) }),
      (t.company, company),
      (t.start, display-date(start-date)),
      (t.submission, display-date(submission-date)),
    ) {
      if value != none and value != "" {
        rows.push(text(weight: "bold", label))
        rows.push(value)
      }
    }
    text(size: 10pt, grid(columns: (45mm, 1fr), column-gutter: 5mm, row-gutter: 4mm, ..rows))
    v(8mm)
  })

  counter(page).update(1)
  let abstract-page(lang, title, body, keywords) = {
    if body != none {
      set text(lang: lang)
      heading(numbering: none, outlined: false, title)
      body
      if keywords.len() > 0 {
        v(1em)
        strong(if lang == "de" { "Schlagwörter: " } else { "Keywords: " })
        keywords.join(", ")
      }
      pagebreak(weak: true)
    }
  }
  abstract-page("de", "Kurzfassung", abstract-de, keywords-de)
  abstract-page("en", "Abstract", abstract-en, keywords-en)
  if table-of-contents {
    outline(title: t.contents, indent: auto)
    pagebreak(weak: true)
  }
  // Query first so an unused list does not create an empty page.
  context {
    for (enabled, target, title) in (
      (list-of-figures, figure.where(kind: image), t.figures),
      (list-of-tables, figure.where(kind: table), t.tables),
      (listings, figure.where(kind: raw), t.listings),
    ) {
      if enabled and query(target).len() > 0 {
        outline(title: title, target: target)
        pagebreak(weak: true)
      }
    }
  }
  if before-content != none { before-content; pagebreak(weak: true) }

  set page(numbering: "1")
  counter(page).update(1)
  body
  if after-content != none { pagebreak(weak: true); after-content }
}

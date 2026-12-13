// Scope appendix numbering to this content; references retain their own numbering.
#let appendix(body, language: "de") = {
  import "translations.typ": labels
  set heading(numbering: "A.1", supplement: labels(language).appendix)
  counter(heading).update(0)
  body
}

// Supply the exact wording required by your faculty through `wording`.
// No claim is made that the default is an official HKA declaration.
#let declaration(
  author: "",
  language: "de",
  place: "Karlsruhe",
  date: none,
  wording: none,
) = {
  assert(language in ("de", "en"), message: "language must be de or en")
  pagebreak(weak: true)
  heading(numbering: none, outlined: false,
    if language == "de" { "Selbstständigkeitserklärung" } else { "Declaration of Authorship" })
  if wording != none {
    wording
  } else if language == "de" {
    [Hiermit erkläre ich, dass ich die vorliegende Arbeit selbstständig verfasst und
    alle verwendeten Quellen und Hilfsmittel angegeben habe. Wörtlich oder
    sinngemäß übernommene Inhalte sind als solche kenntlich gemacht.]
  } else {
    [I declare that I have written this work independently and acknowledged all
    sources and aids used. Direct quotations and paraphrases are identified as such.]
  }
  v(2cm)
  grid(columns: (1fr, 1fr), gutter: 15mm,
    [#line(length: 100%)\ #place#if date != none { [, #date] }],
    [#line(length: 100%)\ #author],
  )
}

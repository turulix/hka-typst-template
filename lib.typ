// Public entry point. Local imports work without a Typst Universe package.
#import "lib/document.typ": hka-document
#import "lib/helpers.typ": appendix, declaration

#let bachelor-thesis = hka-document.with(kind: "bachelor")
#let master-thesis = hka-document.with(kind: "master")
#let report = hka-document.with(kind: "report", list-of-figures: false, list-of-tables: false)
#let expose = hka-document.with(kind: "expose", list-of-figures: false, list-of-tables: false)

#import "../../lib.typ": bachelor-thesis, appendix, declaration

#show: bachelor-thesis.with(
  language: "de",
  title-de: "Titel der Bachelorarbeit",
  title-en: "Title of the Bachelor’s Thesis",
  subtitle: "Optionaler Untertitel",
  author: "Vorname Nachname",
  student-id: "123456",
  faculty: "Fakultät Informatik und Wirtschaftsinformatik",
  study-course: "Informatik",
  degree: "Bachelor of Science",
  supervisors: ("Prof. Dr. Erstprüfer/in", "Prof. Dr. Zweitprüfer/in"),
  // company: "Unternehmen GmbH",
  start-date: datetime(year: 2025, month: 6, day: 1),
  submission-date: datetime(year: 2025, month: 9, day: 30),
  abstract-de: [Beschreiben Sie hier Problem, Methode, Ergebnisse und Beitrag der Arbeit.],
  keywords-de: ("Schlagwort", "Methode"),
  abstract-en: [Describe the problem, method, results, and contribution of this thesis.],
  keywords-en: ("Keyword", "Method"),
  listings: true,
  before-content: [
    #heading(numbering: none)[Abkürzungsverzeichnis]
    / HKA: Hochschule Karlsruhe
    / API: Application Programming Interface
  ],
  after-content: [
    #bibliography("references.bib", style: "ieee", title: "Literaturverzeichnis")
    #pagebreak()
    #appendix[
      = Ergänzende Materialien <appendix-data>
      Zusätzliche Daten und Auswertungen stehen hier.
    ]
    #declaration(author: "Vorname Nachname", date: "30.09.2025")
  ],
)

#include "chapters/introduction.typ"
#include "chapters/method.typ"

= Ergebnisse und Diskussion

Stellen Sie die Ergebnisse dar und diskutieren Sie die Grenzen der Methode.
Ergänzende Materialien finden Sie in @appendix-data.

= Fazit und Ausblick

Beantworten Sie die Forschungsfrage und benennen Sie offene Fragen.

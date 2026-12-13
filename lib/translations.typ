#let labels(language) = {
  assert(language in ("de", "en"), message: "language must be de or en")
  if language == "de" {
    (
      bachelor: "Bachelorarbeit", master: "Masterarbeit", report: "Projektbericht",
      expose: "Exposé zur Abschlussarbeit", course: "Studiengang",
      student: "Verfasst von", student-id: "Matrikelnummer",
      supervisors: "Prüfende / Betreuung", company: "Unternehmen",
      start: "Ausgabedatum", submission: "Abgabedatum",
      contents: "Inhaltsverzeichnis", figures: "Abbildungsverzeichnis",
      tables: "Tabellenverzeichnis", listings: "Quellcodeverzeichnis",
      keywords: "Schlagwörter", appendix: "Anhang",
    )
  } else {
    (
      bachelor: "Bachelor’s Thesis", master: "Master’s Thesis", report: "Project Report",
      expose: "Thesis Proposal", course: "Degree programme",
      student: "Submitted by", student-id: "Student ID",
      supervisors: "Examiners / Supervisors", company: "Company",
      start: "Start date", submission: "Submission date",
      contents: "Contents", figures: "List of Figures",
      tables: "List of Tables", listings: "List of Listings",
      keywords: "Keywords", appendix: "Appendix",
    )
  }
}

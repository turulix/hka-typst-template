#import "../../lib.typ": expose

#show: expose.with(
  language: "de",
  title: "Titel des Exposés",
  author: "Vorname Nachname",
  student-id: "123456",
  faculty: "Ihre Fakultät",
  study-course: "Ihr Studiengang",
  supervisors: ("Name der Betreuung",),
  submission-date: datetime(year: 2025, month: 9, day: 30),
  table-of-contents: false,
)

= Ausgangssituation und Motivation
Welche Herausforderung adressiert die geplante Arbeit?

= Zielsetzung und Forschungsfrage
Welchen Beitrag soll die Arbeit leisten? Wie wird der Erfolg gemessen?

= Stand der Forschung
Welche Ansätze existieren und welche Forschungslücke bleibt offen?

= Vorgehensweise
Beschreiben Sie Datenbasis, technische Umsetzung und Evaluation.

= Geplante Gliederung
+ Einleitung
+ Grundlagen und verwandte Arbeiten
+ Konzeption und Umsetzung
+ Evaluation
+ Fazit und Ausblick

= Zeitplan
#table(
  columns: (1fr, 2fr),
  table.header([*Zeitraum*], [*Arbeitspaket*]),
  [Woche 1–3], [Literaturrecherche und Anforderungen],
  [Woche 4–8], [Konzeption und Implementierung],
  [Woche 9–12], [Evaluation und Auswertung],
  [Woche 13–16], [Ausarbeitung und Überarbeitung],
)

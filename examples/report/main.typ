#import "../../lib.typ": report

#show: report.with(
  language: "de",
  title: "Titel des Projektberichts",
  author: "Vorname Nachname",
  student-id: "123456",
  faculty: "Ihre Fakultät",
  study-course: "Ihr Studiengang",
  supervisors: ("Prof. Dr. Betreuung",),
  submission-date: datetime(year: 2025, month: 9, day: 30),
)

= Aufgabenstellung
Beschreiben Sie das Problem und die Ziele des Projekts.

= Umsetzung
Erläutern Sie Vorgehensweise und technische Entscheidungen.

= Ergebnisse
Dokumentieren Sie Ergebnisse und Grenzen.

= Fazit
Fassen Sie die Erkenntnisse zusammen.

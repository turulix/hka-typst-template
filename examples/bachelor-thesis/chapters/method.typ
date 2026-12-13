= Grundlagen und Methodik

Beschreiben Sie Daten, Verfahren und Evaluationskriterien.

#figure(
  table(
    columns: (1fr, 1fr),
    table.header([*Kriterium*], [*Messgröße*]),
    [Qualität], [Precision und Recall],
    [Effizienz], [Laufzeit pro Dokument],
  ),
  caption: [Beispielhafte Evaluationskriterien.],
) <tab-evaluation>

#figure(
  ```python
  def extract(document):
      return {"entities": [], "relations": []}
  ```,
  kind: raw,
  supplement: [Listing],
  caption: [Platzhalter für eine Extraktionsfunktion.],
) <code-extraction>

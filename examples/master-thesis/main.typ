#import "../../lib.typ": master-thesis, declaration

#show: master-thesis.with(
  language: "en",
  title-en: "Title of the Master’s Thesis",
  title-de: "Titel der Masterarbeit",
  author: "First Last",
  student-id: "123456",
  faculty: "Faculty of Computer Science and Business Information Systems",
  study-course: "Computer Science",
  degree: "Master of Science",
  supervisors: ("Prof. Dr. First Examiner", "Prof. Dr. Second Examiner"),
  submission-date: datetime(year: 2025, month: 9, day: 30),
  abstract-en: [Summarise the problem, research method, findings, and contribution.],
  keywords-en: ("Research", "Evaluation"),
  after-content: [#declaration(author: "First Last", language: "en")],
)

= Introduction
Describe the motivation and formulate the research question.

== Objectives
Define the contribution and measurable objectives.

= Related Work
Position the thesis within the existing research.

= Method and Evaluation
Describe the approach, experiments, results, and limitations.

= Conclusion
Answer the research question and identify future work.

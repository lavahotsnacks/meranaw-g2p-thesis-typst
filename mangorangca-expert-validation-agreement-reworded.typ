#set text(font: "Arial", size: 11pt)
#set par(justify: true)

// Link formatting for the email address
#show link: set text(blue)
#show link: underline

// *** PAGE 1: FIRST PAGE WITH FULL LETTERHEAD ***
#set page(
  margin: (top: 120pt, bottom: 1in, left: 1in, right: 1in),
  header: [
    #grid(
      columns: (auto, 1fr),
      align: (left + horizon, right + horizon),
      stack(
        dir: ltr,
        spacing: 12pt,
        image("logo-msu.png", height: 50pt),
        image("logo-cics.png", height: 50pt)
      ),
      [
        #set par(leading: 0.25em)
        #text(size: 8pt)[REPUBLIC OF THE PHILIPPINES] \
        #text(size: 11pt, weight: "bold", fill: rgb("#662028"))[MINDANAO STATE UNIVERSITY] \
        #text(size: 9pt, weight: "bold")[COLLEGE OF INFORMATION AND COMPUTING SCIENCES] \
        #text(size: 9pt, weight: "bold")[Bachelor of Science in Computer Science] \
        #text(size: 8pt)[MARAWI CITY, 9700]
      ]
    )
    #line(length: 100%, stroke: 0.5pt)
  ],
  footer: context [
    #set text(size: 9pt)
    #align(center)[#counter(page).get().first()]
  ]
)

#align(center)[
  #text(weight: "bold", size: 14pt)[Linguistic Validation Agreement] \
  #text(size: 11pt, style: "italic")[Meranaw Grapheme-to-Phoneme (G2P) Gold Standard Dataset] \
  #v(1em)
]

= 1. Rationale and Contextual Purpose
A Grapheme-to-Phoneme (G2P) system converts written text into pronunciation symbols using the International Phonetic Alphabet (IPA). In Meranaw, this process is complex due to variations in spelling traditions and shifts in pronunciation rules.

Automated algorithms can produce errors or miss rare language patterns. For this reason, building a reliable system requires a verified reference dataset, known as Ground Truth. This study uses a Human-in-the-Loop post-editing workflow. It combines computational speed with linguistic validation to produce an accurate dataset. The system works at a phonemic level, capturing only the sound categories that distinguish word meanings, not fine-grained phonetic details. The system is tested on standard orthography; informal spelling and typed variations are not included in testing.

= 2. Agreed Scope of Work
This agreement sets the terms of collaboration for the linguistic validation phase. The Field Expert agrees to serve as the primary linguistic validator for a selected Meranaw vocabulary sample.

The Field Expert is given access to a Google Sheet containing the validation dataset. This gives the expert immediate access to review the dataset. The sheet contains:
- The selected Meranaw vocabulary sample.
- Instructions and guidelines for validation.

The expert reviews the dataset and records correct transcriptions where needed, following the instructions in the spreadsheet.

= 3. Academic Attribution and Ethical Protocol
This section defines the responsibilities and protections in this collaborative research.

Under university research ethics, all expert contributions are protected and credited. By signing this agreement, the Field Expert agrees to review the dataset following the provided guidelines. In recognition of this work, the researcher guarantees the Field Expert will receive formal attribution as the primary linguistic validator in the finished thesis.

This ensures the expert's contribution to Meranaw computational linguistics is recorded and recognized under academic conventions.

#pagebreak()

// *** SIGNATURE BLOCK ***
#grid(
  columns: (1fr, 1fr),
  [
    Prepared by:
    #v(3.5em)
    *Abdul Hamid B. Mangorangca* \
    Bachelor of Science in Computer Science \
    #link("mailto:mangorangca.ab181@s.msumain.edu.ph")[mangorangca.ab181\@s.msumain.edu.ph] \
  ],
  [
    Noted by:
    #v(3.5em)
    *Prof. Johaira R. Isra* \
    Thesis Adviser
  ]
)

#v(2.5em)

Conforme:
#v(3.5em)
*Dr. Johara D. Alangca-Azis* \
English Department, College of Social Sciences and Humanities \
Mindanao State University \
Date: ________________________

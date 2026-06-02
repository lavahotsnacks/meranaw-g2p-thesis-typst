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
A Grapheme-to-Phoneme (G2P) computational system automatically converts written text into standardized pronunciation symbols using the International Phonetic Alphabet (IPA). For the Meranaw language, this process is highly complex due to variations in spelling traditions and subtle shifts in pronunciation rules. 

Because automated algorithms can propagate errors or overlook rare language patterns, building a highly reliable system requires a verified dataset known as a Ground Truth. This research utilizes a Human-in-the-Loop post-editing workflow. By combining computational speed with professional linguistic validation, this method ensures the final dataset achieves a high standard of accuracy. The system evaluated under this agreement operates strictly at a phonemic level, capturing only the broad, abstract sound categories that differentiate word meanings, rather than fine-grained phonetic details.

= 2. Agreed Scope of Work
This agreement formalizes the collaboration parameters for the linguistic validation phase of the study. The Field Expert agrees to serve as the primary linguistic validator, providing domain oversight for a selected Meranaw vocabulary sample.

Accompanying this agreement, the Field Expert is provided with direct administrative access to a secured Google Sheet containing the validation dataset. This open access allows for an immediate review of the validation scope. The shared workspace contains:
- The selected Meranaw vocabulary sample dataset.
- Embedded operational instructions and guidelines for validation.

The validation task requires the Field Expert to audit the dataset and record the correct phonemic transcriptions where necessary, following the specific workflow instructions provided directly within the spreadsheet.

= 3. Academic Attribution and Ethical Protocol
This section defines the institutional responsibilities and academic safeguards applied to this collaborative research.

In accordance with university research ethics, all expert contributions are fully protected and credited. By executing this document, the Field Expert commits to auditing the dataset under the parameters detailed in the provided guidelines. In recognition of this expert service, the researcher guarantees that the Field Expert will receive formal academic attribution as the primary linguistic validator within the methodology, reference, and acknowledgment sections of the final undergraduate thesis manuscript. 

This framework ensures that the expert's intellectual contribution to Meranaw computational linguistics is permanently documented and recognized under standard academic conventions.

#v(2.5em)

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
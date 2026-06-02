#set text(font: "Arial", size: 11pt)
#set par(justify: true, leading: 1.5em)

// *** PAGE SETUP ***
#set page(
  paper: "us-letter",
  margin: (top: 1.5in, bottom: 1in, left: 1.25in, right: 1.25in)
)

#v(40pt)

// *** TITLE ***
#align(center)[
  #text(size: 16pt, weight: "bold", font: "Times New Roman", tracking: 2pt)[C E R T I F I C A T I O N]
]

#v(30pt)

// *** GREETING ***
#text(weight: "bold")[TO WHOM IT MAY CONCERN:]

#v(15pt)

// *** BODY PARAGRAPHS ***
#pad(x: 0%)[
This is to certify that I have reviewed the Meranaw phonemic dataset developed by #text(hyphenate: false)[*Abdul Hamid Bongcarawan Mangorangca*] for his undergraduate Computer Science thesis. The corrections, remarks, and assessments recorded in the dataset reflect my best professional judgment.
#linebreak()
This certification is issued upon the request of the researcher for his undergraduate thesis.
]

#v(30pt)

// *** DATE AND CLOSING ***
Given this #box(width: 2cm, stroke: (bottom: 0.5pt), inset: (bottom: 2pt)) day of #box(width: 3cm, stroke: (bottom: 0.5pt), inset: (bottom: 2pt)), 2026, at Mindanao State University, Marawi City, Philippines.

#v(60pt)

// *** SIGNATURE BLOCK ***
#grid(
  columns: (1fr),
  align: left,
  [
    *Dr. Johara D. Alangca-Azis* \
    Field Expert / Linguistic Validator \
    Mindanao State University \
  ]
)
#import "letterhead.typ": msu-header

// ─── Tunable Values ───────────────────────────────────────────────────────────

#let body-font-size = 13pt
#let body-leading   = 0.65em
#let footer-font-size = 8pt

#let pg-margin-top    = 0.6in
#let pg-margin-bottom = 0.5in
#let pg-margin-left   = 0.8in
#let pg-margin-right  = 0.8in

#let table-margin-top    = 0.25in
#let table-margin-bottom = 0.25in
#let table-margin-left   = 0.25in
#let table-margin-right  = 0.25in

#let logo-height      = 36pt
#let logo-spacing     = 10pt

#let instruction-font-size = 10pt
#let table-cell-inset  = 12pt
#let table-stroke      = 0.5pt + rgb("#cccccc")
#let table-stripe-fill = rgb("#f4f4f4")
#let table-header-fill = rgb("#e8e8e8")

#let col-num          = 1fr
#let col-orthography  = auto
#let col-pos          = 1.25fr
#let col-definition   = 3fr
#let col-predicted    = auto
#let col-corrected    = 4fr
#let col-notes        = 4fr

#let csv-path = "../../code/results/meranaw_gold_standard_predicted_2026-06-02_T-13-35-20.csv"

// ─── Page & Text Setup ────────────────────────────────────────────────────────

#set text(font: "Arial", size: body-font-size)
#set par(justify: true, leading: body-leading)

#set page(
  paper: "us-letter",
  flipped:  true,
  margin: (top: pg-margin-top, bottom: pg-margin-bottom, left: pg-margin-left, right: pg-margin-right),
  footer: context [
    #set text(size: footer-font-size)
    #align(center)[#counter(page).get().first()]
  ]
)

// ─── Page 1: Letterhead + Instructions ────────────────────────────────────────

#set text(size: instruction-font-size)

#msu-header()

#v(0.75em)

#align(center)[
  #text(weight: "bold", size: 13pt)[MERANAW G2P SYSTEM: EXPERT VALIDATION] \
  #text(size: 9pt, style: "italic")[Grapheme-to-Phoneme Gold Standard Dataset]
]

#v(0.75em)

#grid(
  columns: (1fr, 1fr),
  gutter: 24pt,

  [
#text(weight: "bold")[1. Research Context]

This research builds a working Grapheme-to-Phoneme (G2P) system for the Meranaw language. While early language tools often skipped regional Philippine languages, this system directly applies the standard Meranaw spelling rules that capture the contrast between plain and ejective consonants. By turning documented sound rules into a series of computational steps, the project connects linguistic research to practical speech technology. The validated dataset provides a foundation for future Meranaw tools, including text-to-speech and speech recognition, helping under-resourced languages function in modern digital spaces. The system is tested on standard orthography; informal spelling and typed variations are not included in testing.

#v(0.5em)

#text(weight: "bold")[2. Validation Instructions]

Please check the transcriptions in the table on the following pages for phonemic accuracy. The system works at the phonemic level, capturing sound categories that distinguish meaning, not fine-grained phonetic details.

- If the prediction is correct: Place a ✓ in the Corrected IPA column. Leave Notes blank.
- If the prediction is wrong: Write the correct IPA transcription using /slashes/ in the Corrected IPA column. Note the error type and any observations in Notes.
  ],

  [
#text(weight: "bold")[3. Error Categories]

- Substitution Error (Wrong Phoneme): The system used the wrong sound. Often happens when a rule misses a heavy consonant digraph or maps a vowel incorrectly.
- Deletion Error (Missing Phoneme): The system left out a sound that should be in the word. Often appears as a missing word-final glottal stop.
- Insertion Error (Extra Phoneme): The system added a sound that does not belong. Often happens when glide insertion or schwa epenthesis is applied incorrectly.
- Orthographic or Miscellaneous Error: The source word in the dictionary is non-standard or misspelled. Also covers rare cases that do not fit the three types above.

#v(0.5em)

#text(weight: "bold")[4. Reference: Mappings and Rules]

#text(weight: "bold")[Consonant and Vowel Mappings]

The system maps these Meranaw letters to IPA symbols:
- ph → /p'/ (ejective)
- th → /t'/ (ejective)
- kh → /k'/ (ejective)
- z  → /z/  (heavy obstruent)
- ng → /ŋ/  (velar nasal)
- e  → /ə/  (schwa)
All other letters (p, t, k, a, i, o) map directly to the same IPA symbols.

#text(weight: "bold")[Structural Rules]

The system applies changes based on surrounding letters. Keep these in mind during validation:
- â, ê, or ' at the end of a word → /ʔ/ (glottal stop)
- i followed by a or o → inserts /y/ between them
- o followed by a → inserts /w/ between them
  ],
)

#pagebreak()

// ─── Pages 2+: Validation Table ───────────────────────────────────────────────

#set text(size: body-font-size)
#set page(margin: (top: table-margin-top, bottom: table-margin-bottom, left: table-margin-left, right: table-margin-right))

#let data = csv(csv-path)

#let cells = data.slice(1).enumerate().map(((i, row)) => {
  let fill = if calc.rem(i, 2) == 0 { table-stripe-fill } else { none }

  (
    table.cell(fill: fill, align: center)[#row.at(0)],
    table.cell(fill: fill)[#row.at(1)],
    table.cell(fill: fill, align: center)[#row.at(2)],
    table.cell(fill: fill)[#row.at(3)],
    table.cell(fill: fill)[#row.at(4)],
    table.cell(fill: fill)[],
    table.cell(fill: fill)[],
  )
})

#table(
  columns: (col-num, col-orthography, col-pos, col-definition, col-predicted, col-corrected, col-notes),
  inset: table-cell-inset,
  stroke: table-stroke,

  table.header(
    table.cell(fill: table-header-fill)[*\#*],
    table.cell(fill: table-header-fill)[*Orthography*],
    table.cell(fill: table-header-fill)[*POS*],
    table.cell(fill: table-header-fill)[*Definition*],
    table.cell(fill: table-header-fill)[*Predicted IPA*],
    table.cell(fill: table-header-fill)[*Corrected IPA*],
    table.cell(fill: table-header-fill)[*Notes*],
  ),

  ..cells.flatten(),
)

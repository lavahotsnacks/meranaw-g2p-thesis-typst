// =============================================================================
// Meranaw G2P Gold Standard -- Expert Validation Sheet
// =============================================================================
//
// Compile:  typst compile --root . typst/mangorangca-dataset-validation-sheet.typ output.pdf
//           The --root flag allows csv() to read files outside the typst/ directory.
//
// Tune the values below to adjust font size, spacing, column widths, etc.

// ─── Tunable Values ───────────────────────────────────────────────────────────

#let body-font-size = 13pt          // font size for body text and table content
#let body-leading   = 0.65em        // line spacing
#let footer-font-size = 8pt         // page number size

// Page margins (US-letter landscape: 11in wide x 8.5in tall)
#let pg-margin-top    = 0.6in
#let pg-margin-bottom = 0.5in
#let pg-margin-left   = 0.8in
#let pg-margin-right  = 0.8in

// Table page margins (narrower for maximum writing area)
#let table-margin-top    = 0.25in
#let table-margin-bottom = 0.25in
#let table-margin-left   = 0.25in
#let table-margin-right  = 0.25in

// Letterhead
#let logo-height      = 36pt        // MSU and CICS logo size
#let logo-spacing     = 10pt        // gap between the two logos

// Table appearance
#let instruction-font-size = 10pt     // font size for the instruction page (separate from table)
#let table-cell-inset  = 12pt        // space around text inside each cell (for handwriting clearance)
#let table-stroke      = 0.5pt + rgb("#cccccc")  // cell border
#let table-stripe-fill = rgb("#f4f4f4")           // alternating row background
#let table-header-fill = rgb("#e8e8e8")           // column header background

// Table column widths (fractional -- fills available page width automatically)
//   Fixed-width reference:  0.35in  1.05in  0.30in  1.85in  1.60in  1.70in  1.15in
#let col-num          = 1fr    // word ID
#let col-orthography  = auto    // Meranaw word
#let col-pos          = 1.25fr    // part of speech
#let col-definition   = 3fr    // English definition
#let col-predicted    = auto    // system-generated IPA
#let col-corrected    = 4fr    // expert fills IPA (or ✓)
#let col-notes        =     4fr    // expert notes

// CSV data file (path relative to this .typ file)
#let csv-path = "../code/results/meranaw_gold_standard_predicted_2026-06-02_T-13-35-20.csv"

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

#grid(
  columns: (auto, 1fr),
  align: (left + horizon, right + horizon),
  stack(
    dir: ltr,
    spacing: logo-spacing,
    image("logo-msu.png", height: logo-height),
    image("logo-cics.png", height: logo-height)
  ),
  [
    #set par(leading: 0.2em)
    #text(size: 7pt)[REPUBLIC OF THE PHILIPPINES] \
    #text(size: 10pt, weight: "bold", fill: rgb("#662028"))[MINDANAO STATE UNIVERSITY] \
    #text(size: 8pt, weight: "bold")[COLLEGE OF INFORMATION AND COMPUTING SCIENCES] \
    #text(size: 8pt, weight: "bold")[Bachelor of Science in Computer Science] \
    #text(size: 7pt)[MARAWI CITY, 9700]
  ]
)
#line(length: 100%, stroke: 0.5pt)

#v(0.75em)

#align(center)[
  #text(weight: "bold", size: 13pt)[MERANAW G2P SYSTEM: EXPERT VALIDATION] \
  #text(size: 9pt, style: "italic")[Grapheme-to-Phoneme Gold Standard Dataset]
]

#v(0.75em)

#grid(
  columns: (1fr, 1fr),
  gutter: 24pt,

  // ─── Left Column: Context + Instructions ───
  [

#text(weight: "bold")[1. Research Context]

This research builds a working Grapheme-to-Phoneme (G2P) system for the Meranaw language. While early language tools often skipped regional Philippine languages, this system directly applies the standard Meranaw spelling rules that capture the contrast between plain and ejective consonants. By turning documented sound rules into a series of computational steps, the project connects linguistic research to practical speech technology. The validated dataset provides a foundation for future Meranaw tools, including text-to-speech and speech recognition, helping under-resourced languages function in modern digital spaces. The system is tested on standard orthography; informal spelling and typed variations are not included in testing.

#v(0.5em)

#text(weight: "bold")[2. Validation Instructions]

Please check the transcriptions in the table on the following pages for phonemic accuracy. The system works at the phonemic level, capturing sound categories that distinguish meaning, not fine-grained phonetic details.

- If the prediction is correct: Place a ✓ in the Corrected IPA column. Leave Notes blank.
- If the prediction is wrong: Write the correct IPA transcription using /slashes/ in the Corrected IPA column. Note the error type and any observations in Notes.

  ],

  // ─── Right Column: Reference ───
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
    table.cell(fill: fill, align: center)[#row.at(0)],   // word_id
    table.cell(fill: fill)[#row.at(1)],                   // orthography
    table.cell(fill: fill, align: center)[#row.at(2)],    // part_of_speech
    table.cell(fill: fill)[#row.at(3)],                   // definition_en
    table.cell(fill: fill)[#row.at(4)],                   // predicted_phonemic_ipa
    table.cell(fill: fill)[],                             // corrected_phonemic_ipa (blank for expert)
    table.cell(fill: fill)[],                             // expert_notes (blank for expert)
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

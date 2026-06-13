// Conceptual framework diagram for Meranaw G2P study.
// CIPO model: Context → (Input → Process → Output) → Evaluation.
// Uses fletcher for node-and-arrow layout on CeTZ.

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

#let g2p-framework() = {
  set text(size: 9pt)

  let hdr = rgb("e8e8e8")
  let bdy = rgb("fafafa")
  let bs = 0.5pt + luma(160)
  let cside = 3.4cm
  let cmain = 6cm
  let ibw = 1.8cm
  let ibh = 1.2cm

  diagram(
    cell-size: 7mm,
    spacing: (2.5em, 1.2em),
    node-stroke: 0.6pt + luma(140),
    node-fill: none,

    // === Context (O1) — center, above ===
    node((1, 0),
      align(center)[*Context* (Objective 1)],
      width: cmain,
      fill: hdr,
    ),
    node((1, 1),
      {
        set text(size: 7pt)
        stack(
          dir: ltr,
          spacing: 0.3em,
          align(center, rect(width: ibw, height: ibh, fill: white, stroke: bs, inset: 2pt)[
            Published\ Literature
          ]),
          align(center, rect(width: ibw, height: ibh, fill: white, stroke: bs, inset: 2pt)[
            Digitized\ Lexicon
          ]),
          align(center, rect(width: ibw, height: ibh, fill: white, stroke: bs, inset: 2pt)[
            Expert\ Validator
          ]),
        )
      },
      width: cmain,
      fill: bdy,
      inset: 4pt,
    ),

    // === Context → Process arrow ===
    edge((1, 1), (1, 2), "->"),

    // === Input (left) ===
    node((0, 2),
      align(center)[*Input*],
      width: cside,
      fill: hdr,
    ),
    node((0, 3),
      align(center, rect(width: 2.8cm, height: 1.3cm, fill: white, stroke: bs, inset: 5pt)[
        Meranaw Word
      ]),
      width: cside,
      fill: bdy,
      inset: 5pt,
    ),

    // === Process (center, O2+O3) ===
    node((1, 2),
      align(center)[*Process* (Objectives 2--3)],
      width: cmain,
      fill: hdr,
    ),
    node((1, 3),
      align(center, rect(width: 5.4cm, fill: white, stroke: bs, inset: 5pt)[
        #set text(size: 8pt)
        *Rule Formalization* (O2)\
        Context-free mappings (TSV) · Context-sensitive rules (YAML) · Exception dictionary\
        \
        *FST Compilation & Composition* (O3)\
        case #sym.arrow.r digraphs #sym.arrow.r conventions #sym.arrow.r glottal #sym.arrow.r hiatus #sym.arrow.l exceptions.tsv\
        Composed FST (single-pass transducer)
      ]),
      width: cmain,
      fill: bdy,
      inset: 5pt,
    ),

    // === Output (right) ===
    node((2, 2),
      align(center)[*Output*],
      width: cside,
      fill: hdr,
    ),
    node((2, 3),
      {
        set text(size: 8pt)
        align(center, rect(width: 2.8cm, height: 1.6cm, fill: white, stroke: bs, inset: 5pt)[
          IPA Phonemic Transcription
        ])
        v(3pt)
        align(center, text(size: 6.5pt, fill: luma(120))[
          Rule tracing: files fired, rules triggered, intermediate forms
        ])
      },
      width: cside,
      fill: bdy,
      inset: 5pt,
    ),

    // === Input → Process → Output arrows ===
    edge((0, 3), (1, 3), "->"),
    edge((1, 3), (2, 3), "->"),

    // === Evaluation (O4) — below Process, same column ===
    node((1, 4),
      align(center)[*Evaluation* (Objective 4)],
      width: cmain,
      fill: hdr,
    ),
    node((1, 5),
      {
        set text(size: 7pt)
        stack(
          dir: ltr,
          spacing: 0.3em,
          align(center, rect(width: ibw, height: ibh, fill: white, stroke: bs, inset: 2pt)[
            Gold\ Standard
          ]),
          align(center, rect(width: ibw, height: ibh, fill: white, stroke: bs, inset: 2pt)[
            Expert\ Validation
          ]),
          align(center, rect(width: ibw, height: ibh, fill: white, stroke: bs, inset: 2pt)[
            Error\ Analysis
          ]),
        )
      },
      width: cmain,
      fill: bdy,
      inset: 4pt,
    ),

    // === Feedback: Evaluation → Process ===
    edge((1, 5), (1, 3), "->",
      bend: -70deg,
      stroke: (thickness: 0.8pt, dash: "dashed"),
    ),
  )
}

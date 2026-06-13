// Conceptual framework diagram for Meranaw G2P study.
// Uses fletcher for node-and-arrow layout on CeTZ.

#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

#let g2p-framework() = {
  set text(size: 9pt)

  let header-fill = rgb("e8e8e8")
  let body-fill = rgb("fafafa")
  let box-stroke = 0.5pt + luma(160)
  let tier-width = 12.5cm
  let box-w = 3.6cm
  let box-h = 1.1cm
  let tier-inset = 6pt

  diagram(
    cell-size: 8mm,
    spacing: 0.5em,
    node-stroke: 0.6pt + luma(140),
    node-fill: none,

    // === Tier 1: Knowledge Sources ===
    node((0, 0),
      align(center)[*Knowledge Sources* (Objective 1)],
      width: tier-width,
      fill: header-fill,
    ),
    node((0, 1),
      {
        set text(size: 8pt)
        stack(
          dir: ltr,
          spacing: 0.7em,
          align(center, rect(
            width: box-w, height: box-h,
            fill: white, stroke: box-stroke, inset: 4pt,
          )[Published Linguistic Works]),
          align(center, rect(
            width: box-w, height: box-h,
            fill: white, stroke: box-stroke, inset: 4pt,
          )[Digitized Lexicon]),
          align(center, rect(
            width: box-w, height: box-h,
            fill: white, stroke: box-stroke, inset: 4pt,
          )[Native-Speaker Expert\ Validator]),
        )
      },
      width: tier-width,
      fill: body-fill,
      inset: tier-inset,
    ),

    edge("d", "->"),

    // === Tier 2: Rule Formalization ===
    node((0, 2),
      align(center)[*Rule Formalization* (Objective 2)],
      width: tier-width,
      fill: header-fill,
    ),
    node((0, 3),
      {
        set text(size: 8pt)
        stack(
          dir: ltr,
          spacing: 0.7em,
          align(center, rect(
            width: box-w, height: box-h,
            fill: white, stroke: box-stroke, inset: 4pt,
          )[Context-Free Mappings\ (TSV)]),
          align(center, rect(
            width: box-w, height: box-h,
            fill: white, stroke: box-stroke, inset: 4pt,
          )[Context-Sensitive Rules\ (YAML)]),
          align(center, rect(
            width: box-w, height: box-h,
            fill: white, stroke: box-stroke, inset: 4pt,
          )[Exception Dictionary\ (TSV)]),
        )
      },
      width: tier-width,
      fill: body-fill,
      inset: tier-inset,
    ),

    edge("d", "->"),

    // === Tier 3: FST Compilation & Composition ===
    node((0, 4),
      align(center)[*FST Compilation & Composition* (Objective 3)],
      width: tier-width,
      fill: header-fill,
    ),
    node((0, 5),
      align(center, rect(
        width: 12cm,
        fill: white, stroke: box-stroke, inset: 6pt,
      )[
        #set text(size: 8pt)
        case #sym.arrow.r digraphs #sym.arrow.r glottal #sym.arrow.r hiatus\
        #sym.arrow.l exceptions.tsv\
        *Composed FST (single-pass transducer)*
      ]),
      width: tier-width,
      fill: body-fill,
      inset: tier-inset,
    ),

    edge("d", "->"),

    // === Tier 4: Execution ===
    node((0, 6),
      align(center)[*Execution*],
      width: tier-width,
      fill: header-fill,
    ),
    node((0, 7),
      {
        set text(size: 8pt)
        stack(
          dir: ltr,
          spacing: 1.2em,
          align(center, rect(
            width: box-w, height: box-h,
            fill: white, stroke: box-stroke, inset: 4pt,
          )[Meranaw Word\ Input]),
          align(center + horizon, text(size: 12pt)[#sym.arrow.r]),
          align(center, rect(
            width: box-w, height: box-h,
            fill: white, stroke: box-stroke, inset: 4pt,
          )[IPA Output]),
        )
      },
      width: tier-width,
      fill: body-fill,
      inset: tier-inset,
    ),
    node((0, 8),
      align(center, text(size: 7pt, fill: luma(120))[
        Rule tracing records files fired, rules triggered, and intermediate forms
      ]),
      width: tier-width,
      fill: none,
    ),

    edge("d", "->"),

    // === Tier 5: Evaluation ===
    node((0, 9),
      align(center)[*Evaluation* (Objective 4)],
      width: tier-width,
      fill: header-fill,
    ),
    node((0, 10),
      {
        set text(size: 8pt)
        stack(
          dir: ltr,
          spacing: 0.7em,
          align(center, rect(
            width: box-w, height: box-h,
            fill: white, stroke: box-stroke, inset: 4pt,
          )[Gold Standard]),
          align(center, rect(
            width: box-w, height: box-h,
            fill: white, stroke: box-stroke, inset: 4pt,
          )[Expert\ Validation]),
          align(center, rect(
            width: box-w, height: box-h,
            fill: white, stroke: box-stroke, inset: 4pt,
          )[Error Analysis]),
        )
      },
      width: tier-width,
      fill: body-fill,
      inset: tier-inset,
    ),
  )
}

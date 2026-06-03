#import "config.typ": meta, styles

#let guide = styles.at(meta.thesis.style_guide)

#let theme(body) = {
  // uncomment to set custom font
  // set text(font: guide.font, size: guide.body_size, lang: meta.document.language)

  // page
  set page(
    paper: "a4",
    numbering: "1",
    margin: (left: 1.5in, right: 1in, top: 1in, bottom: 1in),
  )

  // text
  set text(size: guide.body_size, lang: meta.document.language)
  set par(justify: true, leading: 0.65em)
  set heading(numbering: "1.1")
  show heading.where(level: 1): it => align(center, it)

  // code
  show raw.where(block: true): block.with(
    fill: luma(240),
    inset: 10pt,
    radius: 4pt,
    width: 100%,
  )

  body
}

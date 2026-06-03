#set page(
  paper: "a4",
  numbering: "1",
  margin: (left: 1.5in, right: 1in, top: 1in, bottom: 1in),
)
#set heading(numbering: "1.1")
#show heading.where(level: 1): it => align(center, it)
#show: body => context {
  if state("ch-standalone", true).get() {
    set par(justify: true, leading: 0.65em)
    set text(size: 12pt, lang: "en")
    show raw.where(block: true): block.with(
      fill: luma(240),
      inset: 10pt,
      radius: 4pt,
      width: 100%,
    )
  }
  body
}

= Conclusion and Recommendations

#context {
  if state("ch-standalone", true).get() {
    bibliography("../reference.bib", style: "../apa.csl", title: "References")
  }
}

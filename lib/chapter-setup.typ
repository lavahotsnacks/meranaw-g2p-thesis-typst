#import "config.typ": line_leading, first_line_indent
#import "theme.typ": theme

#let apply-setup() = {
  set page(
    paper: "a4",
    numbering: "1",
    margin: (left: 1.5in, right: 1in, top: 1in, bottom: 1in),
  )
  set par(justify: true, leading: line_leading, first-line-indent: first_line_indent)
  set heading(numbering: "1.1")
}

#let apply-standalone(body) = context {
  if state("ch-standalone", true).get() {
    theme(body)
  } else {
    body
  }
}

#let bibliography-guard() = context {
  if state("ch-standalone", true).get() {
    bibliography("../reference.bib", style: "../apa.csl", title: "References")
  }
}

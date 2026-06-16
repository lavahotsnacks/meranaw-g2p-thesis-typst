#let meta = toml("../metadata.toml")
#let inst = toml("../institution.toml")

// style guides: apa, ieee, chicago

#let styles = (
  apa: (
    body_size: 12pt,
    font: "Times New Roman",
    csl: "apa",
  ),
  ieee: (
    body_size: 10pt,
    font: "Times New Roman",
    csl: "ieee",
  ),
  chicago: (
    body_size: 12pt,
    font: "Times New Roman",
    csl: "chicago-author-date",
  ),
)

#let line_leading = (meta.page.line_spacing - 1) * 1em
#let first_line_indent = (
  amount: meta.page.first_line_indent * 1in,
  all: meta.page.first_line_indent_all,
)

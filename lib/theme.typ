#import "config.typ": meta, styles, line_leading, first_line_indent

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
  set par(justify: true, leading: line_leading, first-line-indent: first_line_indent)
  set heading(numbering: "1.1")
  show heading.where(level: 1): it => {
    if meta.page.chapter_heading_two_line {
      context {
        let is_chapter = state("in-chapters", false).get()
        let is_standalone = state("ch-standalone", true).get()
        let was_shown = state("ch-title-shown", false).get()

        if is_chapter {
          let n = counter(heading).get().first()
          let fmt = meta.page.chapter_number_format
          state("ch-title-shown", false).update(true)
          block(width: 100%, below: 2em, align(center)[
            #text(weight: "regular")[CHAPTER #numbering(fmt, n)] \
            #text(weight: "bold")[#upper(it.body)]
          ])
        } else if is_standalone and not was_shown {
          state("ch-title-shown", false).update(true)
          let ch_n = state("ch-number", 0).get()
          let n = if ch_n > 0 { ch_n } else { counter(heading).get().first() }
          let fmt = meta.page.chapter_number_format
          block(width: 100%, below: 2em, align(center)[
            #text(weight: "regular")[CHAPTER #numbering(fmt, n)] \
            #text(weight: "bold")[#upper(it.body)]
          ])
        } else {
          block(width: 100%, below: 2em, align(center)[#upper(it.body)])
        }
      }
    } else {
      block(width: 100%, below: 2em, align(center)[#upper(it.body)])
    }
  }

  // code
  show raw.where(block: true): block.with(
    fill: luma(240),
    inset: 10pt,
    radius: 4pt,
    width: 100%,
  )

  body
}

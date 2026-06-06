#import "config.typ": meta, inst, styles

#let guide = styles.at(meta.thesis.style_guide)
#let title-size = guide.body_size + 2pt

// helpers

#let authors-block() = [
  #for author in meta.authors [
    #strong(author.name) \
  ]
]

#let adviser-block() = [
  #if meta.adviser.show [
    #strong(meta.adviser.name) \
    #text(size: guide.body_size)[#meta.adviser.label]
  ]
]

#let inst-context() = [
  #meta.thesis.label \
  Presented to the Faculty of the \
  #inst.university.college \
  #inst.university.name \
  #inst.university.campus
]

#let degree-statement() = [
  In Partial Fulfillment \
  of the Requirements for the Degree \
  #inst.degree.name
]

#let render-title() = {
  if meta.thesis.title_mode == "single" {
    text(size: title-size, weight: "bold")[#meta.thesis.title]
  } else {
    for line in meta.thesis.title_lines [
      #text(size: title-size, weight: "bold")[#line] \
    ]
  }
}

// cover 1: base scale

#let cover1() = {
  // scale: 0.5 1 2 3 5 em
  let sp-xs = 0.5em
  let sp-sm = 1em
  let sp-md = 2em
  let sp-lg = 3em
  let sp-xl = 5em

  align(center)[
    #set par(justify: false)

    #v(sp-xl)
    #render-title()
    #v(sp-md)
    #inst-context()
    #v(sp-sm)
    #degree-statement()
    #v(sp-lg)
    By \
    #v(sp-xs)
    #authors-block()
    #v(sp-md)
    #adviser-block()
    #v(sp-xl)
    #meta.document.date
  ]
}

// cover 2: 1.25x scale

#let cover2() = {
  // scale: 0.5 1.25 2.5 4 5 em
  let sp-xs = 0.5em
  let sp-sm = 1.25em
  let sp-md = 2.5em
  let sp-lg = 4em
  let sp-xl = 5em

  align(center)[
    #set par(justify: false)

    #v(sp-xl)
    #render-title()
    #v(sp-md)
    #inst-context()
    #v(sp-sm)
    #degree-statement()
    #v(sp-lg)
    By \
    #v(sp-xs)
    #authors-block()
    #v(sp-md)
    #adviser-block()
    #v(sp-xl)
    #meta.document.date
  ]
}

// cover 3: auto-max, ordinary top margin

#let cover3() = {
  align(center)[
    #set par(justify: false)

    #render-title()

    #v(1fr)
    #inst-context()
    #v(1fr)
    #degree-statement()
    #v(1fr)
    By \
    #v(0.5em)
    #authors-block()
    #v(1fr)
    #adviser-block()
    #v(1fr)
    #meta.document.date
  ]
}

// cover 4: proportional fr, weighted by semantic distance

#let cover4() = {
  align(center)[
    #set par(justify: false)

    #v(1fr)

    #render-title()

    #v(0.75fr)
    #inst-context()
    #v(0.5fr)
    #degree-statement()
    #v(1fr)
    By \
    #v(0.5em)
    #authors-block()
    #v(0.5fr)
    #adviser-block()
    #v(1.5fr)
    #meta.document.date

    #v(1fr)
  ]
}

// dispatch

#let cover-page() = {
  let style = meta.thesis.cover_style
  if style == "2" { cover2() }
  else if style == "3" { cover3() }
  else if style == "4" { cover4() }
  else           { cover1() }
}

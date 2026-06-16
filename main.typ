#import "lib/config.typ": meta, styles, first_line_indent
#import "lib/theme.typ": theme
#import "lib/cover.typ": cover-page
#import "lib/context.typ": standalone

#let in-chapters = state("in-chapters", false)

#let guide = styles.at(meta.thesis.style_guide)
#set document(author: meta.authors.at(0).name, title: meta.thesis.title)
#show: theme

#set page(numbering: none)
#cover-page()
#pagebreak()
#counter(page).update(1)
#set page(numbering: "1")

#standalone.update(false)
#set heading(numbering: none)
#set par(first-line-indent: 0pt)
#include "chapters/00-abstract.typ"
#set par(first-line-indent: first_line_indent)

#pagebreak()
#set par(first-line-indent: 0pt)
= Table of Contents
#outline(depth: 2, title: none)
#set par(first-line-indent: first_line_indent)

#pagebreak()
#counter(heading).update(0)
#set heading(numbering: "1.1")

#in-chapters.update(true)
#include "chapters/01-introduction.typ"
#if meta.page.page_break_between_chapters { pagebreak() }
#include "chapters/02-literature.typ"
#if meta.page.page_break_between_chapters { pagebreak() }
#include "chapters/03-theory.typ"
#if meta.page.page_break_between_chapters { pagebreak() }
#include "chapters/04-methodology.typ"
#if meta.page.page_break_between_chapters { pagebreak() }
#include "chapters/05-results.typ"
#if meta.page.page_break_between_chapters { pagebreak() }
#include "chapters/06-conclusion.typ"

#in-chapters.update(false)

#if meta.page.page_break_between_chapters { pagebreak() }
#set par(first-line-indent: 0pt)
#bibliography("reference.bib", style: "./" + guide.csl + ".csl", title: "References")
#set par(first-line-indent: first_line_indent)

#if meta.page.page_break_between_chapters { pagebreak() }
#set heading(numbering: none)
#set par(first-line-indent: 0pt)
#include "chapters/07-appendices.typ"
#set par(first-line-indent: first_line_indent)

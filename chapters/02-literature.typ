#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(2) }
#counter(heading).update(1)

= Review of Related Literature

#bibliography-guard()

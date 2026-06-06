#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(4) }
#counter(heading).update(3)

= Results and Discussion

#bibliography-guard()

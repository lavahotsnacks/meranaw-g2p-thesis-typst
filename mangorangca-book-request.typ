#set text(font: "Arial")
#set par(justify: true)

#set page(
  margin: (top: 100pt, bottom: 1in, left: 1in, right: 1in),
  
  header: [
    #grid(
      columns: (auto, 1fr),
      align: (left + horizon, right + horizon),
      
      stack(
        dir: ltr,
        spacing: 12pt,
        image("logo-msu.png", height: 50pt),
        image("logo-cics.png", height: 50pt)
      ),
      
      [
        #set par(leading: 0.25em) 
        
        #text(size: 8pt)[REPUBLIC OF THE PHILIPPINES] \
        #text(size: 11pt, weight: "bold", fill: rgb("#662028"))[MINDANAO STATE UNIVERSITY] \
        #text(size: 9pt, weight: "bold")[COLLEGE OF INFORMATION AND COMPUTING SCIENCES] \
        #text(size: 9pt, weight: "bold")[Bachelor of Science in Computer Science] \
        #text(size: 8pt)[MARAWI CITY, 9700]
      ]
    )
    #line(length: 100%, stroke: 0.5pt)
  ]
)

June 1, 2026

*Ms. Ayesha Merdeka M. Alonto* \
Director, Meranaw Cultural Heritage Center \
Mindanao State University \
Marawi City, Philippines

\
*SUBJECT: Request to Borrow "Sinanadan ko Kazorat sa Basa Meranaw"*
\
\
Greetings Ms. Alonto,

I am Abdul Hamid Bongcarawan Mangorangca, a senior Computer Science student currently working on my undergraduate thesis. My research focuses on developing a Grapheme-to-Phoneme (G2P) conversion system that automatically translates written Meranaw words into their correct phonemic pronunciations using the International Phonetic Alphabet (IPA).

I respectfully request to borrow a copy of *Sinanadan ko Kazorat sa Basa Meranaw* (Learning Guide for the Writing of The Meranaw Language) by the Meranaw Orthography Team of Mindanao State University. I understand the Center has a copy available for reference. I wish to study the orthographic conventions documented in this work and determine whether any rules can be incorporated into my system.

The material will be used solely for research purposes. I assure you it will be handled with care and returned to the Center immediately after the conclusion of the study.

Hoping for your kind consideration, and thank you for the time.

#linebreak()

#show link: set text(blue)
#show link: underline

#grid(
  columns: (1fr, 1fr),
  [
    Best regards,
    
    #v(4em)
    
    *Abdul Hamid B. Mangorangca* \
    Bachelor of Science in Computer Science \
    #link("mailto:mangorangca.ab181@s.msumain.edu.ph")[mangorangca.ab181\@s.msumain.edu.ph] \
  ],
  [
    Noted by:
    
    #v(4em)
    
    *Prof. Johaira R. Isra* \
    Thesis Adviser
  ]
)

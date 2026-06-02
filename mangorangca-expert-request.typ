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

May 11, 2026

*Ms. Ayesha Merdeka M. Alonto* \
Director, Meranaw Cultural Heritage Center \
Mindanao State University \
Marawi City, Philippines

\
*SUBJECT: Request to Serve as Field Expert for Undergraduate Thesis*
\
\
Greetings Ms. Alonto,

I am Abdul Hamid Bongcarawan Mangorangca, a senior Computer Science student from Ditsaan-Ramain currently working on my undergraduate thesis. My research focuses on developing a computer system that automatically translates written Meranaw words into their correct phonemic pronunciations using the International Phonetic Alphabet (IPA).

To build this system, I have successfully converted linguistic descriptions from published resources into automated computer rules. I have now covered most of the documented linguistic rules found in the available literature. However, I need to expand the system's coverage by analyzing more words and identifying patterns not yet captured in academic publications. As the developer of this computational tool, I am seeking the guidance of a Meranaw language expert to provide additional vocabulary and identify undocumented rules or exceptions to ensure my technical rules comprehensively reflect the actual spoken language.

I respectfully request your assistance in identifying a qualified Meranaw language expert to serve as the Field Expert for this study, whether by recommending a member of your staff or connecting me with a suitable expert from your broader network. The selected expert will not need any programming experience; the role focuses entirely on providing linguistic insights beyond what is currently published. Specifically, I need assistance in compiling and reviewing a broader list of Meranaw words paired with their target IPA transcriptions. The expert will also help discover additional linguistic rules or unique exceptions that apply to these new words. Finally, their insight will be crucial in testing the system against this expanded vocabulary and refining the automated rules to ensure they accurately handle a wider variety of Meranaw terminology.

Hoping for kind consideration of this request, and thank you for the time.

#linebreak()

#show link: set text(blue)
#show link: underline

#grid(
  columns: (1fr, 1fr), // Splits the page into two equal columns
  [
    Best regards,
    
    #v(2em)
    
    *Abdul Hamid B. Mangorangca* \
    Bachelor of Science in Computer Science \
    #link("mailto:mangorangca.ab181@s.msumain.edu.ph")[mangorangca.ab181\@s.msumain.edu.ph] \
  ],
  [
    Noted by:
    
    #v(2em)
    
    *Prof. Johaira R. Isra* \
    Thesis Adviser
  ]
)
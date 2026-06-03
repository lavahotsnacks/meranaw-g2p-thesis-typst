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

= Introduction

== Background of the Study

// Global / International Context

      // The Role of Speech in Human-Computer Interaction
Modern computers can read text out loud and sound accurate. They do so by mapping each written symbol, a grapheme, to its corresponding sound symbol, a phoneme. This process is called Grapheme-to-Phoneme (G2P) conversion. A phoneme can change the meaning of a word, for example, /t/ and /θ/ are two distinct phonemes where swapping one for the other creates a different sounding word (e.g., tin -> "/tɪn/" vs. thin -> "/θɪn/"). Before a Text-to-Speech (TTS) system can produce spoken audio from text, it needs G2P as it is a foundational component.

However, the mapping from spelling to sound is not the same across languages. It is governed by a language's orthography, which includes its alphabet, spelling rules, and how symbols represent sound. Orthographies fall on a spectrum. A shallow or regular orthography has a predictable correspondence between graphemes and phonemes, as seen in Tagalog and Spanish, and makes the process for G2P easier. A deep or irregular orthography prioritizes historical and morphological relationships over phonemic consistency, as seen in English, where the grapheme sequence "ough" produces different pronunciations in "tough," "through," and "though." Because each language's orthography has its own set of mappings, a G2P system built for one language cannot simply be reused for another, otherwise it would sound inaccurate.

      // The Uneven Distribution of Language Technology
G2P infrastructure is concentrated in high-resource languages like English, as it has large text corpora, recorded speech, computational tools like spell checkers and grammar check. A low-resource language is one with minimal or no digital infrastructure. They are spoken by smaller populations or in regions with less technology investment. Over 98% of languages, or over 7000 languages, are low-resource languages. Hence, the Digital Language Divide.

When a language community lacks a G2P system, several technologies become impossible to build: voice assistants, reading tools for the visually impaired, pronunciation learning applications, and automatic transcription of oral histories, among others.

// Local / Philippine Context

      // Philippine Languages and the Computational Gap
The Philippines has 170 indigenous languages, and only few have received computational attention. G2P and ASR have been built for Tagalog, Cebuano, and Hiligaynon @aquino_g2p_2019, three of the most widely spoken languages in the country.

// Regional / Meranaw Context

      // What Linguists Have Documented About Meranaw Pronunciation
Meranaw, a language spoken by over one million people primarily in Lanao del Sur, Mindanao, has long had linguistic documentation. The language features a schwa vowel /ə/ (written as "e") and a contrast between plain and heavy obstruent consonants. @lobel_maranao_2009 documented this contrast, identifying the ejective consonants /k'/, /p'/, /t'/, and /s'/.

// Gap

      // The Gap Between Description and Computation
Despite the body of linguistic documentation, no computational G2P system exists for the Meranaw language. As a result, Meranaw remains excluded from the speech technology ecosystem that other Philippine languages have begun to enter. Without a G2P system, the development of text-to-speech and automatic speech recognition applications for Meranaw cannot proceed.

      // Bridging the GAP
This study addresses this gap by building the first executable G2P system for Meranaw. The system encodes phonological rules documented by linguists into a verifiable computational model, taking a Meranaw word as input and producing its phonemic transcription as output. By providing this missing component, the system establishes the foundation necessary for future TTS and ASR development in Meranaw.

== Statement of the Problem

//  [Paragraph 1: You add — state the gap. What is missing and what does it block?]

The phonological descriptions published by linguists are written in prose for a human academic audience; they cannot be directly executed by a computer. No one has yet formalized these descriptions into a computational model capable of producing phonemic transcriptions from Meranaw text. [You add — what kind of gap is this? Why does this distinction matter? Existing tools prove encoding is possible but lack Meranaw mappings?]

//  [Paragraph 3: You add — the research question.]

== Research Objectives

=== General objective

To design, implement, and evaluate a rule-based grapheme-to-phoneme conversion system for the Meranaw language

=== Specific objectives

- To synthesize the relevant linguistic aspects of Meranaw language
- To formulate the G2P mapping rules for the Meranaw language
- To implement the formulated G2P rules into a finite state transducer system
- To evaluate the developed FST-based Meranaw G2P system

== Scope and Limitation

== Significance of the Study

== Definition of Terms

#context {
  if state("ch-standalone", true).get() {
    bibliography("../reference.bib", style: "../apa.csl", title: "References")
  }
}

#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(1) }
#counter(heading).update(0)

= Introduction

== Background of the Study

// Global / International Context

      // The Role of Speech in Human-Computer Interaction
Modern computers can read text out loud and sound accurate. They do so by mapping each written symbol, a grapheme, to its corresponding sound symbol, a phoneme. This process is called Grapheme-to-Phoneme (G2P) conversion. A phoneme can change the meaning of a word, for example, /t/ and /θ/ are two different phonemes where swapping one for the other creates a different sounding word, like "tin" as in "/tɪn/" and thin as in "/θɪn/". Speech applications like Text-to-Speech (TTS) rely on G2P as a foundational component to know how to produce spoken audio from text.

However, the mapping from written symbol to sound symbol is not the same across languages. How the written symbol interacts with sound symbols is shown through the language's orthography, which includes its alphabet, spelling rules, and what symbols represent which sounds, which can also depend on context. Orthographies fall on a spectrum. A shallow orthography is predictable, as the written letters seem to sound how they are written, as seen in Tagalog and Spanish, and this makes the process for G2P easier. A deep orthography like in English has inconsistencies, for example, the grapheme sequence "ough" produces different pronunciations in "tough", "through", and "though" despite looking so similar. Because each language's orthography has its own rules, a G2P system built for one language cannot simply be reused for another, otherwise it would sound inaccurate.

      // The Uneven Distribution of Language Technology
G2P infrastructure is common in high-resource languages, like English, which occupies the most on the Internet, in published books, and through digital tools like spell checkers, dictionaries, and grammar checkers. For low-resource language, it is the opposite where there is minimal to no digital infrastructure. They are spoken by smaller populations. Over 98% of languages are low-resource languages. Hence, the Digital Language Divide.

When a language community lacks a G2P system, several technologies are locked out, like voice assistants, reading tools for the visually impaired, pronunciation learning applications, and automatic transcription of oral histories.

// Local / Philippine Context

      // Philippine Languages and the Computational Gap
The Philippines has 170 indigenous languages, and only few have received computational attention. G2P and automatic speech recognition (ASR) have been built for Tagalog, Cebuano, and Hiligaynon @aquino_g2p_2019, three of the most widely spoken languages in the country.

// Regional / Meranaw Context

      // What Linguists Have Documented About Meranaw Pronunciation
Meranaw, a language spoken by over one million people in Lanao del Sur, Mindanao, has long had linguistic documentation. The language features a schwa vowel /ə/ (written as "e") and a contrast between plain and heavy obstruent consonants. #cite(<lobel_maranao_2009>, form: "author") documented this contrast identifying the ejective consonants /k'/, /p'/, /t'/, and /s'/. Some rules are context-sensitive, applying only when specific sounds surround them. Others are cascading, where one rule must complete before the next runs because the output of the first feeds the input of the second.

// Gap

      // The Gap Between Description and Computation
Despite the body of linguistic documentation, no computational G2P system exists for the Meranaw language. As a result, Meranaw remains excluded from the speech technology ecosystem that other Philippine languages have begun to enter. Without a G2P system, the development of TTS and automatic speech recognition (ASR) applications for Meranaw cannot proceed.

      // Bridging the GAP
This study addresses this gap by building the first executable G2P system for Meranaw. The system encodes phonological rules documented by linguists into a verifiable computational model, taking a Meranaw word as input and producing its phonemic transcription as output. By providing this missing component, the system establishes the foundation necessary for future TTS and ASR development in Meranaw.

== Statement of the Problem

Meranaw phonology has been documented by linguists. These descriptions are written in prose for human readers, but they cannot be executed by a computer. Some rules make the problem more than simple letter replacement, like rules that depend on what's around them or rules firing in a specific order because the output of one feeds the input of another. Existing pronunciation systems or G2P tools have been built for other languages but don't know the rules for Meranaw. The problem this study addresses is the lack of a formal computational model that encodes these documented rules into a system capable of producing accurate phonemic transcription from Meranaw text.

== Research Objectives

=== General objective

To design, implement, and evaluate a rule-based grapheme-to-phoneme conversion system for the Meranaw language

=== Specific objectives

- To synthesize the relevant linguistic aspects of Meranaw language
- To formulate the G2P mapping rules for the Meranaw language
- To implement the formulated G2P rules into a finite state transducer system
- To evaluate the developed FST-based Meranaw G2P system

== Significance of the Study

The Meranaw people benefit the most from this study. No computational tool exists to verify how a written Meranaw word should be pronounced. Teachers developing Meranaw materials and learners studying the language rely on human instructors for pronunciation guidance. The system provides a pronunciation reference that can be used in digital tools including dictionaries and language learning applications.

Researchers, including NLP practitioners and students working on similar projects, benefit from this study. The system is the first computational tool for a Mindanao language or a language of the Moro ethnolinguistic group. Philippine NLP tools are concentrated on Tagalog, Cebuano, and Hiligaynon. Researchers working on other languages must build pronunciation systems from scratch. The system and the study serve as a reference to a rule-based approach. The documented methodology lowers the barrier for researchers tackling similar G2P problems for other low-resource languages.

Speech technology developers working on TTS and ASR for Austronesian languages benefit from this study. They gain a prerequisite component that did not previously exist for Meranaw. Text-to-Speech and automatic speech recognition systems need a G2P module to convert written text into pronunciation data. Without it, speech technology cannot start. The system provides the missing layer and enables development of future Meranaw speech applications.

== Scope and Limitation

This study covers word-level grapheme-to-phoneme conversion for Meranaw. The system accepts a word in the modern orthography established by #cite(<lobel_maranao_2009>, form: "author"). The system handles phonological processes: mapping written symbols to their corresponding sound symbols and applying context-sensitive sound changes. The output is a phonemic transcription in IPA. The system uses a rule-based approach. Evaluation is conducted against a representative sample of Meranaw words validated by a linguistic expert. Performance is measured by comparing the system's output to reference transcriptions.

This study excludes some areas. Sentence-level grapheme-to-phoneme conversion, such as how pronunciation changes when words meet in connected speech, is not accounted for. Output is limited to the phonemic level and does not include fine phonetic detail. The system operates on the surface spelling of each word.

This study has some constraints beyond its control. The availability of qualified linguistic experts was limited. The evaluation sample is representative but not exhaustive, as the dataset it was extracted from had some limitations. The system encodes only the phonological rules documented in published literature. Any processes not yet described by linguists are not accounted for.

#bibliography-guard()

#set page(
  paper: "a4",
  numbering: "1",
  margin: (left: 1.5in, right: 1in, top: 1in, bottom: 1in),
)
#import "../lib/config.typ": line_leading
#set par(justify: true, leading: line_leading)
#show: body => context {
  if state("ch-standalone", true).get() {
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

#counter(heading).update(0)

= Appendices

== Appendix A: Definition of Terms

*Automatic Speech Recognition (ASR).* A technology that converts spoken audio into text. In this study, ASR is a downstream application that depends on G2P conversion. [defined in §1.1]

*BOS / EOS.* Boundary markers. [BOS] (Beginning of String) and [EOS] (End of String) denote word boundaries in context-sensitive rewrite rules. In this study, they are part of the universal alphabet used in rule contexts. [defined in §3.4]

*Cascade (Cascading).* A sequence of rules where each rule's input is the output of the previous rule. In this study, cascade ordering determines the pipeline phase sequence: digraph mapping completes before glottal resolution, and glottal expansion feeds hiatus resolution. [described in §1.1 and §2.1]

*cdrewrite (Context-Dependent Rewrite Compiler).* A function in the Pynini library that compiles context-sensitive rewrite rules into finite-state transducers. In this study, cdrewrite is the compilation mechanism for all YAML-defined rules. [defined in §3.4]

*Circumflex Vowel.* A vowel marked with a circumflex accent (â, ê, î, ô) in the modern Meranaw orthography. In this study, a word-final circumflex vowel indicates the vowel followed by a glottal stop /ʔ/.

*Composition.* An operation that combines two finite-state transducers into a single transducer performing the work of both. In this study, composition chains the five pipeline phases into one machine. [defined in §2.1]

*Context-Free Mapping.* A rule that applies regardless of surrounding characters. In this study, context-free mappings are stored in TSV files. Example: "ph" always maps to /p'/.

*Context-Sensitive Rule.* A rule that applies only when specific left and right character contexts are satisfied. In this study, context-sensitive rules are stored in YAML files with cdrewrite notation. Example: â → aʔ only at a word boundary.

*Deterministic.* Producing the same output for a given input every time. In this study, the composed pipeline FST is deterministic: each Meranaw word produces exactly one IPA transcription. [described in §2.1 and §3.4]

*Digraph.* A pair of letters representing a single sound. In the modern Meranaw orthography, "ph," "th," and "kh" are digraphs representing the ejective consonants /p'/, /t'/, and /k'/.

*Ejective Consonant (Heavy Consonant).* A consonant produced by closing the glottis, raising the larynx, and releasing compressed air. In Meranaw, /p'/, /t'/, /k'/, and /s'/ contrast with plain /p/, /t/, /k/, /s/. The terms "ejective" and "heavy" are used interchangeably in this study, following Lobel and Riwarung (2009). [also described in §1.1 and §2.3]

*Exception Dictionary.* A direct lookup table of word-to-transcription pairs that bypasses the FST cascade. In this study, Phase 5 of the pipeline. [defined in §3.4]

*Finite-State Transducer (FST).* A computational model that maps one sequence of symbols to another through a network of states connected by labeled transitions. In this study, each pipeline phase is compiled into an FST and all phases are composed into a single transducer. [defined in §2.1]

*Glide Epenthesis.* The insertion of a transitional glide (/w/ or /y/) between adjacent vowels. In Meranaw, /w/ is inserted between /o/ and /a/; /y/ between /i/ and /a/ or /o/.

*Glottal Stop.* A consonant /ʔ/ produced by closing the vocal folds. In this study, a glottal stop follows a word-final circumflex vowel and is represented by the apostrophe in the modern Meranaw orthography.

*Gold Standard.* A reference set of word-pronunciation pairs validated by a domain expert. In this study, a 200-word stratified sample with expert-verified IPA transcriptions is used to evaluate the system. [defined in §3.6]

*Grapheme.* The smallest unit of a writing system; a written symbol. In this study, graphemes are the input characters to the G2P system. [defined in §1.1]

*Grapheme-to-Phoneme (G2P) Conversion.* The computational task of mapping a sequence of written symbols to a sequence of sound symbols. In this study, the system takes a Meranaw word as input and produces an IPA phonemic transcription. [defined in §1.1]

*Hiatus Resolution.* The process of resolving two adjacent vowels by inserting a transitional consonant. In this study, hiatus resolution is Phase 4 of the pipeline and uses glide epenthesis rules.

*International Phonetic Alphabet (IPA).* A standardized system of phonetic notation. In this study, the system output is a phonemic transcription in IPA. [defined in §1.3]

*Modern Meranaw Orthography.* The contemporary Meranaw writing system developed by Aleem Abdulmajeed Ansano, Senator Ahmad Domocao Alonto, and Shaiekh Abdul Azis Guroalim Saromantang in the 1970s and documented by Lobel and Riwarung (2009). It uses digraphs for ejective consonants, circumflex vowels for word-final glottal stops, and the letter "e" for the schwa /ə/. The input orthography accepted by the G2P system. [also described in §1.1, §2.3, and §3.4]

*Meranaw.* An Austronesian language (ISO 639-3: mrw) spoken by over one million people in Lanao del Sur, Mindanao, Philippines. The target language of this study. [also described in §1.1 and §2.3]

*OpenFst.* An open-source C++ library for weighted finite-state transducers, providing over twenty-five operations including composition, determinization, and minimization. In this study, OpenFst provides the underlying FST operations used through Pynini. [defined in §2.1]

*Orthography.* The set of conventions for writing a language, including its alphabet, spelling rules, and symbol-to-sound correspondences. In this study, the input orthography is the modern Meranaw orthography. [defined in §1.1]

*Phoneme.* The smallest unit of sound that distinguishes meaning. In this study, phonemes are the output symbols of the G2P system. [defined in §1.1]

*Phoneme Error Rate (PER).* An evaluation metric measuring the normalized edit distance (insertions, deletions, substitutions) between predicted and reference phoneme sequences. In this study, PER was not computed because expert corrections were provided at the word level. [defined in §3.6]

*Phonemic Transcription.* A representation of speech using phonemes rather than detailed phonetic realizations. In this study, the system output is a broad phonemic transcription; fine phonetic detail is excluded. [also described in §3.4]

*Pipeline.* The ordered sequence of processing phases. In this study, the five-phase pipeline comprises case folding, digraph and core phoneme mapping, glottal stop resolution, hiatus resolution, and exception lookup. [defined in §3.4]

*Pynini.* A Python library for weighted finite-state grammar compilation, wrapping OpenFst. In this study, Pynini provides cdrewrite for rule compilation and FST composition operations. [defined in §2.1]

*Regular Relation.* A mapping between two formal languages computable by a finite-state transducer. In this study, the G2P mapping from Meranaw text to phonemic transcription is treated as a regular relation. [defined in §2.1]

*Rewrite Rule.* A formal specification of the form `α → β / λ _ ρ`, meaning α is replaced by β when preceded by context λ and followed by context ρ. In this study, phonological rules from published literature are expressed as rewrite rules and compiled by cdrewrite. [defined in §2.1 and §3.4]

*Schwa.* The mid-central vowel /ə/, written as "e" in the modern Meranaw orthography. One of four phonemic vowels in Meranaw. [defined in §1.1 and §2.3]

*Sigma (Σ) / Sigma-star (`Σ*`).* Sigma is the universal alphabet containing every character the system may encounter. Sigma-star is the set of all possible strings over sigma (Kleene closure). In this study, sigma-star is a required argument to cdrewrite. [defined in §3.4]

*Text-to-Speech (TTS).* A technology that converts written text into spoken audio. In this study, TTS is a downstream application that depends on G2P conversion. [defined in §1.1]

*TSV (Tab-Separated Values).* A plain-text file format where columns are separated by tab characters. In this study, context-free mapping rules are stored in TSV files with input and output columns. [defined in §3.4]

*Word Error Rate (WER).* An evaluation metric measuring the percentage of words whose predicted transcription does not exactly match the reference transcription. The primary evaluation metric in this study. [defined in §3.6]

*YAML.* A human-readable data serialization format. In this study, context-sensitive rewrite rules are stored in YAML files with fields for input, output, left context, right context, and mode. [defined in §3.4]

#context {
  if state("ch-standalone", true).get() {
    bibliography("../reference.bib", style: "../apa.csl", title: "References")
  }
}

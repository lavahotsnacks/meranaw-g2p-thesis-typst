#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(3) }
#counter(heading).update(2)

= Methodology

This chapter describes the system's design, the materials used, the five-phase G2P pipeline, and the evaluation protocol applied against a 200-word expert-validated gold standard.

== Research Design

This study uses a developmental-evaluative design: a computational artifact is built and validated against an expert-reviewed gold standard. The methodology is documented so that another researcher with access to the same published literature can reproduce the system.

The system uses a rule-based finite-state transducer approach implemented with Pynini @gorman_pynini_2016, which wraps OpenFST @allauzen_openfst_2007. The rationale for these choices is discussed in Chapter 2. This chapter describes the system's construction, the evaluation corpus, and the validation protocol.

== System Architecture

The system maps a Meranaw word in the Lobel and Riwarung orthography to an IPA phoneme string. The input alphabet covers all orthographic characters: 26 lowercase letters, uppercase variants, the apostrophe, and four circumflex vowels. The output alphabet covers the 24 Meranaw phonemes documented by Lobel and Riwarung (2011). Together with two boundary markers (\[BOS\] and \[EOS\]), these form the universal alphabet, letting rules reference word boundaries in context specifications.

The conversion runs through five phases: case folding, digraph mapping, glottal resolution, hiatus resolution, and exception lookup. Each phase is compiled into a finite-state transducer; all five are composed into a single machine that behaves as if the phases ran sequentially but executes in one pass.

Compilation uses Pynini's context-dependent rewrite compiler (cdrewrite), which implements the replace operator of @karttunen_replace_1995. A rewrite rule takes the form "change X to Y when X appears between a left context and a right context." Before compilation, sigma (the set of every character the system may encounter) and sigma-star (all possible strings of those characters) are defined. The cdrewrite compiler takes four arguments: the mapping, the left context, the right context, and sigma-star.

Composition chains the phases into one transducer. Regular relations are closed under composition @mohri_finite-state_1997, so composing any number of transducers always produces another transducer.

Rules are stored separately from engine code. Context-free mappings are two-column tab-separated files; context-sensitive rules are YAML files with fields for input, output, left context, right context, and mode. A linguist can add, reorder, or disable rules by editing text files with no engine code changes. The pipeline records which rules fired and what intermediate forms were produced, making every output auditable.

The output is deterministic: each input produces a fixed output comparable to a reference. The pipeline is extensible: rules can be added as more is learned about Meranaw phonology without modifying the compilation engine.

== Materials

The study used three materials: published linguistic descriptions as rule sources, a digitized Meranaw lexicon as the evaluation sample source, and an expert validator for reference transcriptions.

=== Rule Sources

Phonological rules were drawn from Lobel and Riwarung @lobel_maranao_2009 @lobel_maranao_2011, who documented the heavy consonant contrast, the modern digraph orthography, and word-final glottal stop resolution. Supporting rules came from Lobel's phonological reanalysis @lobel_philippine_2013, Kaufman's description of clitic pronouns and the apostrophe as a glottal stop marker @kaufman_grammar_2010, and Aragon's grammar sketch confirming the vowel inventory and orthographic conventions @aragon_grammar_2023.

=== Lexical Dataset

The evaluation sample was drawn from a digitized Meranaw lexicon provided under a non-disclosure agreement by a faculty member of the College of Information and Computing Sciences at Mindanao State University. The original source is a Meranaw-English dictionary by a Maranao author. The dataset contains only headword, part-of-speech, and English definition tuples with no personal data. The raw source file will be destroyed after thesis completion per the agreement.

The raw RTF file was cleaned through multi-stage processing addressing four categories:

- Structural normalization: RTF header removal, hexadecimal character
decoding, Unicode normalization.
- Orthographic normalization: umlaut vowel conversion, spacing and
punctuation fixes, part-of-speech tag standardization.
- Language detection: NLTK-based classification by whether definitions
were in English or Meranaw, with lemmatization for inflected forms. Entries with predominantly Meranaw definitions were excluded.
- Deduplication and merging: exact duplicate removal and subsumption
merging of redundant definitions.

The result is approximately 4,700 cleaned entries. Full pipeline details are in the appendix.

The source dataset uses a practical orthography differing from the Lobel and Riwarung standard, with circumflex vowels (â, ê, î, ô) largely absent. The evaluation sample inherited these limitations.

=== Expert Validator

Reference transcriptions were validated by the Head of the Meranaw Orthography Team at Mindanao State University, a native Meranaw speaker with expertise in Meranaw phonology and orthography. The validator provided informed consent and was informed of the study's purpose and scope.

== Pipeline Specifications

The pipeline has five phases, applied in the order described below.

=== Phase 1: Case Folding

All 26 uppercase ASCII letters and four uppercase circumflex vowels (Â, Ê, Î, Ô) map to lowercase, normalizing input to a uniform character set so subsequent phases apply regardless of input casing. This phase is infrastructure, not phonology.

=== Phase 2: Digraph and Core Phoneme Mapping

Six context-free mappings apply everywhere in the word. Three encode the heavy consonant contrast @lobel_maranao_2009: "ph" maps to /p'/, "th" to /t'/, and "kh" to /k'/. The letter "z" maps to /s'/, "ng" to /ŋ/, and "e" to /ə/, consistent with the four-vowel system documented by @lobel_maranao_2011 and @lobel_philippine_2013. The mappings are compiled into one transducer applied simultaneously; no ordering dependency exists among them.

=== Phase 3: Word-Final Glottal Stop Resolution

In the Lobel and Riwarung orthography, a word-final circumflex vowel represents that vowel followed by a glottal stop /ʔ/ @lobel_maranao_2009. Four context-sensitive rules apply only at the word boundary:

- `â → aʔ / _ [EOS]`
- `ê → əʔ / _ [EOS]`
- `î → iʔ / _ [EOS]`
- `ô → oʔ / _ [EOS]`

A circumflex vowel elsewhere in the word is left unchanged. The apostrophe rule (`' → ʔ / _ [EOS]`) was disabled due to inconsistent apostrophe usage in the source dataset. This phase follows digraph mapping so that digraphs resolve to single phonemes before individual character-level rules operate.

=== Phase 4: Hiatus Resolution

Meranaw inserts a glide between specific adjacent vowel pairs @lobel_maranao_2011. Three context-sensitive insertion rules apply:

- `∅ → w / o _ a`
- `∅ → y / i _ a`
- `∅ → y / i _ o`

A fourth rule inserting /ʔ/ between any two adjacent vowels was disabled; the literature describes specific glide contexts, not a general glottal insertion. This phase follows glottal resolution because expanding a circumflex vowel (e.g., â to aʔ) creates new vowel adjacencies. Hiatus must see these new adjacencies for glide insertion.

=== Phase 5: Exception Dictionary

The exception dictionary bypasses the FST cascade. Listed words return their stored transcription directly. The dictionary was empty during evaluation and exists as infrastructure for irregular words or loanwords.

=== Scope Exclusions

Two rule files were present but disabled. Schwa epenthesis rules, optionally inserting /ə/ between consonant clusters, were described by @lobel_philippine_2013 but disabled due to uncertainty about the conditions under which epenthesis applies. Ambiguous consonant branching rules, which produce both plain and ejective pronunciations for consonants in the older orthography, require a probabilistic disambiguation layer not built in this study. Both files can be activated by toggling their entries in the pipeline manifest.

== Evaluation Protocol

The system was evaluated by comparing its transcriptions against a 200-word gold standard with expert-validated pronunciations.

=== Gold Standard Construction

The sample was drawn from the cleaned lexicon of approximately 4,700 entries through stratified bigram-frequency sampling. Each word was decomposed into bigrams (two-character sequences) and scored by the frequency of its rarest bigram across the full lexicon: a word containing a bigram that appears only once in the corpus receives the score 1. After scoring and sorting, the words were divided into three equal strata by rarity: Rare (scores 1 to 108), Medium (108 to 161), and Common (161 to 638). Sampling drew 67, 67, and 66 words respectively, totaling 200, with a fixed random seed of 42 for reproducibility. This method optimizes for orthographic coverage across the character-pair frequency spectrum. The sample is representative under the sampling methodology but not exhaustive, as it is bounded by what the source dataset contained.

=== Expert Validation Protocol

The validator reviewed each predicted transcription alongside the orthographic form, part-of-speech tag, and English definition. A blank correction field means acceptance: the validator confirmed the prediction as correct. A blank is deliberate confirmation, not missing data. A filled field provides the corrected transcription. The validator also identified whether errors were due to orthographic mistakes in the source, missing rules, or uncertain entries.

=== Glottal Rule Testing

The 200-word sample contained no circumflex vowels because the source dataset omits them. To verify the glottal rules independently, five attested circumflex words from Lobel and Riwarung (2011) were tested: endô, dî, watâ, batî, and kakâ. Their pipeline transcriptions were compared against expected pronunciations from the source.

=== Coverage Notes

The "z" to /s'/ mapping was exercised on one word in the sample. The pipeline supports branching via optional rules, but no words in the sample produced multiple paths; this infrastructure remained unevaluated.

=== Evaluation Metrics

The primary metric is word-level exact match accuracy: a prediction counts as correct if it matches the reference in every character. Overall accuracy includes all 200 words; adjusted accuracy excludes entries where the expert identified an orthographic source error, separating system performance from data quality issues. Phoneme error rate (PER) @gorman_sigmorphon_2020 was considered but is limited because the expert provided word-level corrections rather than phoneme-level alignments.

=== Error Categorization

Expert annotations were classified into five categories following the G2P evaluation principle that error source classification distinguishes system failures from data quality issues @gorman_sigmorphon_2020:

*Category 1: Orthographic source errors.* The orthographic form was misspelled in the dataset. The system transcribed the input it received correctly.

*Category 2: Previously undocumented rules.* The expert identified a phonological process absent from published literature and not encoded in the pipeline.

*Category 3: System rule corrections.* The input was lexically valid, but the output differed from the expert's expectation.

*Category 4: Uncertain entries.* The expert flagged the orthography, definition, or both as uncertain.

*Category 5: Non-lexical entries.* The entry was a name or title rather than a lexical Meranaw word. These were excluded from lexical error analysis.

== Ethical Considerations

The lexical dataset was provided under a non-disclosure agreement. It contains only headword, part-of-speech, and English definition tuples with no personal data. The raw source file will be destroyed after thesis completion.

The expert validator provided informed consent and was informed of the study's purpose, the validation task, and the use of the resulting annotations. The validator is credited by role (Head, Meranaw Orthography Team, Mindanao State University).

All phonological rules were derived from published literature. No rules were invented or inferred from the source dataset, which was used exclusively for evaluation sampling and expert validation.

The system source code, rule files, and evaluation corpus are released as open-source software for reproducibility and as a reference implementation for related languages.

#bibliography-guard()


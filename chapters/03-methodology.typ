#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard
#import "../lib/conceptual-framework.typ": g2p-framework

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(3) }
#counter(heading).update(2)

= Methodology

This chapter describes the conceptual framework, system architecture, materials, five-phase G2P pipeline, and evaluation protocol against a 200-word expert-validated gold standard.

== Research Design

This study uses a developmental-evaluative design: a computational artifact is built and validated against an expert-reviewed gold standard. The methodology is documented for reproducibility from published literature. The methodology is developmental-evaluative; the primary methods are finite-state transducer compilation, stratified sampling, and expert validation. A developmental-evaluative design was chosen because the study produces a computational artifact and validates it, rather than testing a hypothesis (experimental), cataloging phenomena (descriptive), or designing for generalizability (design science). The design separates construction from evaluation: the FST pipeline was built from published rules, then independently evaluated against an expert-validated gold standard.

The system uses a rule-based finite-state transducer approach implemented with Pynini @gorman_pynini_2016 (wrapping OpenFST @allauzen_openfst_2007). Rationale appears in Chapter 2. The implementation uses Python 3.14.3, Pynini 2.1.7, OpenFst (bundled with Pynini 2.1.7), and NLTK 3.9.4 for data cleaning.

== Research Locale

The study was conducted at Mindanao State University, Marawi City, Lanao del Sur. Portions of the manuscript were written on campus and at the author's residence in Barimbingan, Ditsaan-Ramain, Lanao del Sur. Expert validation sessions took place at the validator's office in the English Department, College of Social Sciences and Humanities, Mindanao State University. The validator completed the review at her own time and pace. All materials (published literature and the digitized lexicon) were obtained through document review and institutional agreements.

== Development Methodology

The system was built through iterative development. Each pipeline phase was compiled and tested individually on known words from Lobel and Riwarung (2009, 2011) before composing it with preceding phases. Errors were traced and rules refined before proceeding to the next phase. Two mid-course corrections occurred during development. The apostrophe-to-glottal rule was disabled after inspection revealed inconsistent apostrophe usage in the source dataset. The schwa epenthesis rules were disabled after published descriptions proved insufficient to define precise epenthesis conditions. The full pipeline was recompiled and retested after each modification.

== Conceptual Framework

#figure(
  caption: [Conceptual framework for the Meranaw G2P system, organized as an extended context-input-process-output (CIPO) model. The framework maps the four specific objectives (O1--O4) to system components. Solid arrows represent data flow; the dashed arrow represents the evaluation feedback loop.],
  g2p-framework(),
)

The conceptual framework in Figure 3.1 follows the input-process-output (IPO) model, extended with context and evaluation. The framework rests on the result of #cite(<kaplan_regular_1994>, form: "author"): an ordered set of context-sensitive rewrite rules defines a regular relation. The G2P mapping from Meranaw text to phonemic transcription is therefore a regular relation. The pipeline is extensible: rules are stored as text files separate from engine code; adding or reordering rules requires editing a YAML or TSV file, not Python source.

The context (Objective 1) consists of three knowledge sources: published phonological descriptions of Meranaw, a digitized Meranaw lexicon, and a native-speaker expert validator. These supply the linguistic knowledge that the process formalizes and the evaluation validates against.

The input is a Meranaw word in the Lobel and Riwarung orthography. The process (Objectives 2 and 3) formalizes linguistic descriptions into executable rewrite rules and compiles them into a composed FST. Context-free mappings are encoded in TSV files. Context-sensitive rules are encoded in YAML files specifying input, output, left context, right context, and mode. An exception dictionary provides direct lookup for words that bypass the cascade. The rules are compiled into individual FSTs and composed in the order specified by the pipeline manifest. The composed transducer handles all five phases in a single pass, with the exception dictionary applied as a final override. The output is a deterministic IPA phonemic transcription. Rule tracing records which files fired, which rules triggered, and what intermediate forms were produced at each phase.

The evaluation (Objective 4) compares the system's output against a stratified gold standard validated by an expert. Errors are classified by type, and corrections feed back into the process without engine code changes (shown as a dashed arrow in Figure 3.1). The cascade ordering is enforced by the pipeline manifest: digraph mapping must complete before glottal resolution because expanding a circumflex vowel creates new vowel adjacencies that hiatus must see.

== System Architecture

The system maps a Meranaw word to a phoneme string. The input alphabet covers all orthographic characters: 26 lowercase letters, uppercase variants, the apostrophe, and four circumflex vowels. The output alphabet covers the 24 Meranaw phonemes documented by Lobel and Riwarung (2011). Two boundary markers (\[BOS\] and \[EOS\]) form the universal alphabet, enabling word-boundary context references in rules.

Compilation uses Pynini's context-dependent rewrite compiler (cdrewrite), which implements the replace operator of #cite(<karttunen_replace_1995>, form: "author"). A rewrite rule takes the form "change X to Y when X appears between a left context and a right context." Before compilation, sigma (the set of all characters) and sigma-star (all possible strings) are defined. cdrewrite takes four arguments: the mapping, the left context, the right context, and sigma-star. Regular relations are closed under composition @mohri_finite-state_1997, so composing any number of transducers produces another transducer.

== Materials

The study used three materials: published linguistic descriptions as rule sources, a digitized Meranaw lexicon as the evaluation sample source, and an expert validator for reference transcriptions.

=== Rule Sources

Phonological rules were drawn from Lobel and Riwarung @lobel_maranao_2009 @lobel_maranao_2011 (heavy consonant contrast, the Lobel and Riwarung orthography, word-final glottal stop resolution), Lobel @lobel_philippine_2013 (phonological reanalysis), Kaufman @kaufman_grammar_2010 (clitic pronouns, apostrophe as glottal marker), and Aragon @aragon_grammar_2023 (vowel inventory, orthographic conventions).

=== Lexical Dataset

The evaluation sample was drawn from a digitized Meranaw-English dictionary by a Maranao author, provided under a non-disclosure agreement. The dataset contains headword, part-of-speech, and English definition tuples; no personal data are included. The raw source file will be destroyed after thesis completion per the agreement.

The raw RTF file was cleaned in four stages:

- Structural normalization: RTF header removal, hexadecimal character decoding, Unicode normalization.
- Orthographic normalization: umlaut vowel conversion, spacing and punctuation fixes, part-of-speech tag standardization.
- Language detection: NLTK-based classification by whether definitions were in English or Meranaw, with lemmatization for inflected forms. Entries with predominantly Meranaw definitions were excluded.
- Deduplication and merging: exact duplicate removal and subsumption merging of redundant definitions.

The result is 4,741 cleaned entries. The source dataset uses a practical orthography with circumflex vowels largely absent; the evaluation sample inherited this limitation.

=== Expert Validator

Reference transcriptions were validated by the Head of the Meranaw Orthography Team at Mindanao State University, a native Meranaw speaker with expertise in Meranaw phonology and orthography. The validator provided informed consent.

== Pipeline Specifications

The pipeline has five phases applied in order.

=== Phase 1: Case Folding

All 26 uppercase ASCII letters and four uppercase circumflex vowels (Â, Ê, Î, Ô) map to lowercase. Subsequent phases apply regardless of input casing.

=== Phase 2: Digraph and Core Phoneme Mapping

Six context-free mappings apply everywhere. Three encode the heavy consonant contrast @lobel_maranao_2009: "ph" maps to /p'/, "th" to /t'/, and "kh" to /k'/. "z" maps to /s'/, "ng" to /ŋ/, and "e" to /ə/, consistent with the four-vowel system @lobel_maranao_2011 @lobel_philippine_2013. All six compile into one transducer with no internal ordering dependency.

=== Phase 3: Word-Final Glottal Stop Resolution

A word-final circumflex vowel represents that vowel followed by /ʔ/ @lobel_maranao_2009. Four context-sensitive rules apply at the word boundary:

- `â → aʔ / _ [EOS]`
- `ê → əʔ / _ [EOS]`
- `î → iʔ / _ [EOS]`
- `ô → oʔ / _ [EOS]`

A non-final circumflex is left unchanged. The apostrophe rule (`' → ʔ / _ [EOS]`) was disabled due to inconsistent apostrophe usage in the source dataset. This phase follows digraph mapping so that digraphs resolve before per-character rules operate.

=== Phase 4: Hiatus Resolution

Meranaw inserts a glide between specific vowel pairs @lobel_maranao_2011:

- `∅ → w / o _ a`
- `∅ → y / i _ a`
- `∅ → y / i _ o`

A fourth rule inserting /ʔ/ between any adjacent vowels was disabled; the literature describes specific glide contexts only. This phase follows glottal resolution because expanding a circumflex vowel (e.g., â to aʔ) creates new vowel adjacencies that hiatus must see.

=== Phase 5: Exception Dictionary

The exception dictionary bypasses the FST cascade, returning stored transcriptions directly. It was empty during evaluation.

=== Scope Exclusions

Two rule files were present but disabled. Schwa epenthesis rules, optionally inserting /ə/ between consonant clusters, were described by #cite(<lobel_philippine_2013>, form: "author") but disabled due to uncertainty about epenthesis conditions. Ambiguous consonant branching rules (producing both plain and ejective pronunciations for the older orthography) require a probabilistic disambiguation layer not built here.

== Evaluation Protocol

The system was evaluated by comparing its transcriptions against a 200-word gold standard with expert-validated pronunciations.

=== Gold Standard Construction

The sample was drawn from the cleaned lexicon (~4,700 entries) through stratified bigram-frequency sampling. Each word was decomposed into bigrams (two-character sequences) and scored by the frequency of its rarest bigram across the full lexicon (a word whose rarest bigram appears once scores 1). Words were divided into three equal strata by rarity: Rare (scores 1 to 108), Medium (108 to 161), and Common (161 to 638). Sampling drew 67, 67, and 66 words, totaling 200, with random seed 42 for reproducibility. A sample size of 200 was chosen to balance coverage against the expert's review workload. At 4.2 percent of the cleaned lexicon (4,741 entries), the sample captures the most frequent orthographic patterns while remaining feasible for single-expert validation. Stratified bigram-frequency sampling was chosen over simple random sampling to ensure both rare and common orthographic patterns were represented, reducing the risk of evaluating only high-frequency word forms.

=== Expert Validation Protocol

The validator reviewed each predicted transcription alongside the orthographic form, part-of-speech tag, and English definition. A blank correction field means acceptance (not missing data). A filled field provides the corrected transcription. The validator classified errors as orthographic source mistakes, missing rules, or uncertain entries.

=== Glottal Rule Testing

The 200-word sample contained no circumflex vowels (the source dataset omits them). To verify the glottal rules independently, five attested circumflex words from Lobel and Riwarung (2011) were tested: endô, dî, watâ, batî, kakâ. Their transcriptions were compared against expected pronunciations.

=== Coverage Notes

The "z" to /s'/ mapping was exercised on one word. The pipeline supports branching via optional rules, but no words produced multiple paths; this infrastructure was not evaluated.

=== Evaluation Metrics

The primary metric is word-level exact match accuracy: a prediction is correct if it matches the reference in every character. Adjusted accuracy excludes orthographic source errors, isolating system performance from data quality. Phoneme error rate (PER) measures the normalized edit distance between predicted and reference phoneme sequences @gorman_sigmorphon_2020. PER was not computed; the expert provided word-level corrections, not phoneme-level alignments.

=== Error Categorization

Expert annotations were classified into five categories:

*Category 1: Orthographic source errors.* The orthographic form was misspelled in the dataset. The system transcribed the input it received correctly.

*Category 2: Previously undocumented rules.* The expert identified a phonological process absent from published literature.

*Category 3: System rule corrections.* The input was valid; the output differed from the expert's expectation.

*Category 4: Uncertain entries.* The expert flagged the orthography, definition, or both as uncertain.

*Category 5: Non-lexical entries.* A name or title, not a lexical Meranaw word. Excluded from lexical error analysis.

== Ethical Considerations

The lexical dataset was provided under a non-disclosure agreement. It contains headword, part-of-speech, and English definition tuples; no personal data are included. The raw source file will be destroyed after thesis completion.

The expert validator provided informed consent. The validator is credited by role (Head, Meranaw Orthography Team, Mindanao State University).

All phonological rules were derived from published literature. No rules were invented or inferred from the source dataset.

The system source code, rule files, and evaluation corpus are released as open-source software.

#bibliography-guard()


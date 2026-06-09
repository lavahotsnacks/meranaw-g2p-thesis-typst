#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(3) }
#counter(heading).update(2)

= Methodology

== Research Design

This study uses a developmental-evaluative design: a computational
artifact is built and evaluated against an expert-validated gold
standard. The methodology was designed so that another researcher with
access to the same published literature could reproduce the system.
Three methodological decisions require justification.

*Why rules over machine learning.* Data-driven G2P needs thousands of
word-pronunciation training pairs @bisani_joint-sequence_2008
@gorman_sigmorphon_2020. Meranaw has none. A rule-based approach needs
only a published phonological description, which exists in the work of
Lobel and Riwarung (2009, 2011) and Lobel (2013). For languages without
training data, rule-based FST systems are the standard
@mortensen_epitran_2018.

*Why finite-state transducers over string replacement.* Procedural
string replacement processes each rule as an independent pass over the
input. An FST compiles all rules into a single optimized state machine
before any input is seen. This provides formal guarantees: composition
ensures correctness for every possible input, not just tested examples
@mohri_finite-state_1997; regular relations are closed under inversion,
so the same transducer run backwards performs phoneme-to-grapheme
conversion with no code changes; and runtime depends only on input
length, not on the number of rules.

*Why Pynini.* Pynini @gorman_pynini_2016 wraps OpenFST
@allauzen_openfst_2007 and provides context-dependent rewrite rule
compilation (cdrewrite), universal alphabet construction, and automated
optimization. The cdrewrite mechanism implements the replace operator
of @karttunen_replace_1995. Building this from scratch is a separate
project. Pynini provides the low-level primitives; this study provides
the declarative rule format, compiler orchestrator, pipeline composer,
and tracing infrastructure.

== System Architecture

The system maps a Meranaw word in the Lobel and Riwarung orthography
to an IPA phoneme string. The input alphabet covers all orthographic
characters: 26 lowercase letters, uppercase variants, the apostrophe,
and four circumflex vowels. The output alphabet covers the 24 Meranaw
phonemes documented by Lobel and Riwarung (2011). Together with two
boundary markers (\[BOS\] and \[EOS\]), these form the universal
alphabet, letting rules reference word boundaries in context
specifications.

The conversion runs through five phases: case folding, digraph mapping,
glottal resolution, hiatus resolution, and exception lookup. Each phase
is compiled into a finite-state transducer; all five are composed into
a single machine that behaves as if the phases ran sequentially but
executes in one pass.

Compilation uses the context-dependent rewrite compiler (cdrewrite).
A rewrite rule takes the form "change X to Y when X appears between a
left context and a right context." Rules with empty contexts apply
everywhere. Rules with specified contexts apply only when those
contexts are met. Before compilation, sigma (the set of every character
the system may encounter) and sigma-star (the set of all possible
strings of those characters, including the empty string) are defined.
The cdrewrite compiler takes four arguments: the mapping, the left
context, the right context, and sigma-star. It was developed by
@karttunen_replace_1995 as an extension of the proof by
@kaplan_regular_1994 that ordered phonological rewrite rules define
regular relations.

Composition chains phases together. If transducer A maps input to an
intermediate form, and transducer B maps that intermediate form to
output, their composition maps input directly to output, eliminating
the intermediate step. Regular relations are closed under composition,
so composing any number of transducers always produces another
transducer. This guarantees that a pipeline of five phases remains a
single, verifiable machine.

Rules are stored separately from engine code. Context-free mappings
are written as two-column tab-separated files; context-sensitive rules
are written as YAML files with fields for input, output, left context,
right context, and mode. This separation lets a linguist add, reorder,
or disable rules by editing text files with no engine code changes.
The pipeline records which rules fired and what intermediate forms
were produced, making every output auditable.

Two properties follow. The output is deterministic, making the system
testable: each input produces a fixed output comparable to a reference.
The pipeline is extensible; rules can be added as more is learned about
Meranaw phonology without modifying the compilation engine.

== Materials

The study used three materials: published linguistic descriptions as
rule sources, a digitized Meranaw lexicon as the evaluation sample
source, and an expert validator for reference transcriptions.

=== Rule Sources

Phonological rules were drawn from Lobel and Riwarung
@lobel_maranao_2009 @lobel_maranao_2011, who documented the heavy
consonant contrast, the modern digraph orthography, and word-final
glottal stop resolution. Supporting rules came from Lobel's
phonological reanalysis @lobel_philippine_2013, Kaufman's description
of clitic pronouns and the apostrophe as a glottal stop marker
@kaufman_grammar_2010, and Aragon's grammar sketch confirming the
vowel inventory and orthographic conventions @aragon_grammar_2023.

=== Lexical Dataset

The evaluation sample was drawn from a digitized Meranaw lexicon
provided under a non-disclosure agreement by a faculty member of the
College of Information and Computing Sciences at Mindanao State
University. The original source is a Meranaw-English dictionary by a
Maranao author. The dataset contains only headword, part-of-speech, and
English definition tuples with no personal data. The raw source file
will be destroyed after thesis completion per the agreement.

The raw RTF file was cleaned through multi-stage processing addressing
four categories:

- Structural normalization: RTF header removal, hexadecimal character
  decoding, Unicode normalization.
- Orthographic normalization: umlaut vowel conversion, spacing and
  punctuation fixes, part-of-speech tag standardization.
- Language detection: NLTK-based classification by whether definitions
  were in English or Meranaw, with lemmatization for inflected forms.
  Entries with predominantly Meranaw definitions were excluded.
- Deduplication and merging: exact duplicate removal and subsumption
  merging of redundant definitions.

The result is approximately 4,700 cleaned entries. Some cleaning-stage
purges may have removed entries useful for evaluation. Full pipeline
details are in the appendix.

The source dataset uses a practical orthography differing from the
Lobel and Riwarung standard. Circumflex vowels (â, ê, î, ô) are largely
absent and some conventions differ. The dataset also contained
questionable entries which were purged during cleaning. The evaluation
sample inherited these limitations of the source dataset.

=== Expert Validator

Reference transcriptions were validated by the Head of the Meranaw
Orthography Team at Mindanao State University, a native Meranaw speaker
with expertise in Meranaw phonology and orthography. The validator
provided informed consent and was informed of the study's purpose and
scope.

== Pipeline Specifications

The pipeline has five phases, applied in the order described below.

=== Phase 1: Case Folding

All 26 uppercase ASCII letters and four uppercase circumflex vowels
(Â, Ê, Î, Ô) map to lowercase, normalizing input to a uniform character
set so subsequent phases apply regardless of input casing. This phase
is infrastructure, not phonology.

=== Phase 2: Digraph and Core Phoneme Mapping

Six context-free mappings apply everywhere in the word. Three encode
the heavy consonant contrast @lobel_maranao_2009: "ph" maps to /p'/,
"th" to /t'/, and "kh" to /k'/. The letter "z" maps to /s'/, "ng" to
/ŋ/, and "e" to /ə/, consistent with the four-vowel system documented
by @lobel_maranao_2011 and @lobel_philippine_2013. The mappings are
compiled into one transducer applied simultaneously; no ordering
dependency exists among them.

=== Phase 3: Word-Final Glottal Stop Resolution

In the Lobel and Riwarung orthography, a word-final circumflex vowel
represents that vowel followed by a glottal stop /ʔ/
@lobel_maranao_2009. Four context-sensitive rules apply only at the
word boundary:

- `â → aʔ / _ [EOS]`
- `ê → əʔ / _ [EOS]`
- `î → iʔ / _ [EOS]`
- `ô → oʔ / _ [EOS]`

A circumflex vowel elsewhere in the word is left unchanged. The
apostrophe rule (`' → ʔ / _ [EOS]`) was disabled due to inconsistent
apostrophe usage in the source dataset. This phase follows digraph
mapping so that digraphs resolve to single phonemes before individual
character-level rules operate.

=== Phase 4: Hiatus Resolution

Meranaw inserts a glide between specific adjacent vowel pairs
@lobel_maranao_2011. Three context-sensitive insertion rules apply:

- `∅ → w / o _ a`
- `∅ → y / i _ a`
- `∅ → y / i _ o`

A fourth rule inserting /ʔ/ between any two adjacent vowels was
disabled; the literature describes specific glide contexts, not a
general glottal insertion. This phase follows glottal resolution
because expanding a circumflex vowel (e.g., â to aʔ) creates new vowel
adjacencies. Hiatus must see these new adjacencies for glide insertion.

=== Phase 5: Exception Dictionary

The exception dictionary bypasses the FST cascade. Listed words return
their stored transcription directly. The dictionary was empty during
evaluation and exists as infrastructure for irregular words or
loanwords.

=== Scope Exclusions

Two rule files were present but disabled. Schwa epenthesis rules,
optionally inserting /ə/ between consonant clusters, were described by
@lobel_philippine_2013 but disabled due to uncertainty about the
conditions under which epenthesis applies. Ambiguous consonant
branching rules, which produce both plain and ejective pronunciations
for consonants in the older orthography, require a probabilistic
disambiguation layer not built in this study. Both files can be
activated by toggling their entries in the pipeline manifest.

== Evaluation Protocol

The system was evaluated by comparing its transcriptions against a
200-word gold standard with expert-validated pronunciations.

=== Gold Standard Construction

The sample was drawn from the cleaned lexicon of approximately 4,700
entries through stratified bigram-frequency sampling. Each word was
decomposed into bigrams and scored by the frequency of its rarest
bigram across the full lexicon; a word with a singleton bigram
(frequency = 1) receives the score 1. The scored words were sorted and
divided into three equal strata: Rare (frequencies 1 to 108), Medium
(108 to 161), and Common (161 to 638). Sampling drew 67, 67, and 66
words respectively, totaling 200, with a fixed random seed of 42 for
reproducibility. This method optimizes for orthographic coverage across
the character-pair frequency spectrum but does not guarantee every
phonological rule is exercised. Orthographic coverage was prioritized
because the system operates on surface orthographic forms. The sample
is representative under the sampling methodology but not exhaustive,
as it is bounded by what the source dataset contained.

=== Expert Validation Protocol

The validator reviewed each predicted transcription alongside the
orthographic form, part-of-speech tag, and English definition. A blank
correction field means acceptance: the validator confirmed the
prediction as correct. A blank is deliberate confirmation, not missing
data. A filled field provides the corrected transcription. Correction
formats varied; some provided corrected IPA directly, others a
corrected orthographic form. The validator also identified whether
errors were due to orthographic mistakes in the source, missing rules,
or uncertain entries.

=== Glottal Rule Testing

The 200-word sample contained no circumflex vowels because the source
dataset omits them. To verify the glottal rules independently, five
attested circumflex words from Lobel and Riwarung (2011) were tested:
endô, dî, watâ, batî, and kakâ. Their pipeline transcriptions were
compared against expected pronunciations from the source.

=== Coverage Notes

The "z" to /s'/ mapping was exercised on one word in the sample. The pipeline supports branching via optional rules, but no
words in the sample produced multiple paths; this infrastructure
remained unevaluated.

=== Evaluation Metrics

The primary metric is word-level exact match accuracy: a prediction
counts as correct if it matches the reference in every character.
Overall accuracy includes all 200 words; adjusted accuracy excludes
entries where the expert identified an orthographic source error,
separating system performance from data quality issues. Phoneme error
rate (PER) @gorman_sigmorphon_2020 was considered as a secondary metric
but is limited here because the expert provided word-level corrections
rather than phoneme-level alignments.

=== Error Categorization

Expert annotations were classified into five categories, applied
during evaluation rather than anticipated at design. This approach
follows the principle established by @gorman_sigmorphon_2020 that G2P
evaluation should categorize errors by their source to distinguish
system failures from data quality issues:

*Category 1: Orthographic source errors.* The orthographic form was
misspelled in the dataset. The system transcribed the input it received
correctly.

*Category 2: Previously undocumented rules.* The expert identified a
phonological process absent from published literature and not encoded
in the pipeline.

*Category 3: System rule corrections.* The input was lexically valid,
but the output differed from the expert's expectation.

*Category 4: Uncertain entries.* The expert flagged the orthography,
definition, or both as uncertain.

*Category 5: Non-lexical entries.* The entry was a name or title rather
than a lexical Meranaw word. These were excluded from lexical error
analysis.

== Ethical Considerations

The lexical dataset was provided under a non-disclosure agreement. It
contains only headword, part-of-speech, and English definition tuples
with no personal data. The raw source file will be destroyed after
thesis completion.

The expert validator provided informed consent and was informed of the
study's purpose, the validation task, and the use of the resulting
annotations. The validator is credited by role (Head, Meranaw
Orthography Team, Mindanao State University).

All phonological rules were derived from published literature. No
rules were invented or inferred from the source dataset, which was used
exclusively for evaluation sampling and expert validation.

The system source code, rule files, and evaluation corpus are released
as open-source software for reproducibility and as a reference
implementation for related languages.

#bibliography-guard()

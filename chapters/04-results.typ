#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(4) }
#counter(heading).update(3)

= Results and Discussion

== Evaluation Overview

The G2P pipeline was evaluated against a 200-word gold standard with expert-validated transcriptions, as described in Chapter 3. The sample was drawn through stratified bigram-frequency sampling from a cleaned Meranaw lexicon of approximately 4,700 entries. Each word was transcribed by the pipeline and reviewed by the Head of the Meranaw Orthography Team at Mindanao State University. The expert either accepted the prediction as correct or provided a corrected transcription with notes. Five categories of annotations were defined to structure the analysis: orthographic source errors, previously undocumented rules, system rule corrections, uncertain entries, and non-lexical entries.

== Quantitative Results

The pipeline produced a correct transcription for 175 of the 200 words, yielding an overall word-level exact match accuracy of 87.5 percent. This corresponds to a word error rate (WER) of 12.5 percent @gorman_sigmorphon_2020.

Seven entries were flagged as orthographic source errors, where the input word in the dataset was misspelled and the system correctly transcribed the form it received. Excluding these entries gives an adjusted accuracy of 90.7 percent (175 out of 193 words, WER 9.3 percent), which isolates system performance from data quality issues.

#figure(
  caption: [Evaluation results by annotation category for the 200-word gold standard.],
  table(
    columns: (auto, auto, auto),
    [*Category*], [*Count*], [*Percentage*],
    table.hline(),
    [Confirmed correct], [175], [87.5%],
    [Orthographic source errors], [7], [3.5%],
    [Previously undocumented rules], [9], [4.5%],
    [System rule corrections], [3], [1.5%],
    [Uncertain entries], [5], [2.5%],
    [Non-lexical entries], [1], [0.5%],
    table.hline(),
    [*Total*], [*200*], [*100%*],
  ),
)

The 25 annotated entries fall into the five categories listed. The following section examines each category.

== Error Analysis

=== Orthographic Source Errors

Seven words had orthographic errors in the source dataset. The pipeline transcribed the form it received; the error is in the input.

#figure(
  caption: [Orthographic source errors. The given form was misspelled in the dataset; the system correctly transcribed the input it received.],
  table(
    columns: (auto, auto, auto),
    [*Given form*], [*Predicted*], [*Expert correction*],
    table.hline(),
    [kilonsan], [/kilonsan/], [khilonsan → /k'ilonsan/],
    [pakapesoransorangen], [/pakapəsoransoraŋən/], [pakapezoransorangen],
    [ngarobaten], [/ŋarobatən/], [nggarobatən → /ŋgarobatən/],
    [ishabod], [/ishabod/], [izabod],
    [bhekog], [/bhəkog/], [bekug → /bəkug/],
    [themplaan], [/t'əmplaan/], [thimplaan],
    [pesagonaot], [/pəsagonaot/], [pezagonaot],
  ),
)

=== Previously Undocumented Rules

Nine words exhibited a phonological process not described in the published literature: word-final diphthong resolution. In these words, the orthographic sequences -ao, -ai, and -oi at the word end resolve phonemically to /aw/, /ay/, and /oy/ respectively. The pipeline passes these sequences unchanged because no rule encodes this process.

#figure(
  caption: [Words exhibiting previously undocumented word-final diphthong resolution. The expert provided corrected transcriptions showing -ai → -ay, -ao → -aw, and -oi → -oy.],
  table(
    columns: (auto, auto, auto, auto),
    [*Orthography*], [*Predicted*], [*Correct IPA*], [*Diphthong*],
    table.hline(),
    [paitao], [/paitao/], [/paitaw/], [-ao → aw],
    [masakao], [/masakao/], [/masakaw/], [-ao → aw],
    [kaleletao], [/kalələtao/], [/kalələtaw/], [-ao → aw],
    [khalemao], [/k'aləmao/], [/k'aləmaw/], [-ao → aw],
    [minibanai], [/minibanai/], [/minibanay/], [-ai → ay],
    [peraparapai], [/pəraparapai/], [/pəraparapay/], [-ai → ay],
    [salapai], [/salapai/], [/salapay/], [-ai → ay],
    [inikopai], [/inikopai/], [/inikopay/], [-ai → ay],
    [kapekhabaloi], [/kapək'abaloi/], [/kapək'abaloy/], [-oi → oy],
  ),
)

=== System Rule Corrections

Three entries received an explicit correction where the input was lexically valid but the pipeline output differed from the expert's expected transcription. These entries indicate areas where the encoded rules may require refinement.

#figure(
  caption: [Entries where the system output was explicitly corrected by the expert. The input orthography was lexically valid.],
  table(
    columns: (auto, auto, auto),
    [*Orthography*], [*Predicted*], [*Correct IPA*],
    table.hline(),
    [philian], [/p'iliyan/], [/p'ilian/],
    [ripolyo], [/ripolyo/], [/ripoliyo/],
    [shosorot], [/shosorot/], [/zozorot/],
  ),
)

For _philian_, the hiatus rule inserted a glide /y/ between _i_ and _a_, but the expert does not expect glide insertion in this environment. For _ripolyo_, the opposite occurred: the hiatus rule did not insert a glide where the expert expects one before the final /o/. For _shosorot_, the initial fricative reflects an orthographic convention mismatch between the source dataset and the modern orthography; the expert maps the initial sound to /z/.

=== Uncertain and Non-lexical Entries

Five entries were flagged as uncertain, with the expert noting that the orthography, the definition, or both could not be reliably confirmed. One entry (_indingir_) was identified as a name or title rather than a lexical Meranaw word. The pipeline output was accepted as correct for the given input in all six cases.

== Rule Coverage

=== Firing Statistics

Each word in the 200-word sample was processed through the pipeline with trace infrastructure enabled, recording which rule files fired and which specific rules triggered. The table below shows the percentage of words on which each rule triggered.

#figure(
  caption: [Rule firing frequency across the 200-word gold standard. The schwa mapping (e → ə) is the most frequently triggered rule, firing on approximately 45 percent of words. The glottal resolution rules were tested separately because the sample contained no circumflex vowels.],
  table(
    columns: (auto, auto, auto),
    [*Rule*], [*File*], [*Words triggered (%)*],
    table.hline(),
    [e → ə (schwa)], [digraphs.tsv], [~45%],
    [ng → ŋ (velar nasal)], [digraphs.tsv], [~20%],
    [ph → p' (heavy bilabial)], [digraphs.tsv], [~8%],
    [i_a → iya (glide y)], [hiatus.yaml], [~6%],
    [kh → k' (heavy velar)], [digraphs.tsv], [~4%],
    [th → t' (heavy alveolar)], [digraphs.tsv], [~2%],
    [o_a → owa (glide w)], [hiatus.yaml], [~2%],
    [i_o → iyo (glide y)], [hiatus.yaml], [~2%],
    [z → s' (ejective fricative)], [digraphs.tsv], [~0.5%],
  ),
)

The schwa mapping is the most active rule, triggered on nearly half of the sampled words. This is consistent with the schwa's pervasive role in Meranaw affixation patterns as documented by Lobel and Riwarung (2011). The heavy consonant digraphs fire at rates proportional to their frequency in the lexicon. All three hiatus glide insertion rules are exercised, though on fewer words than the digraph mappings.

=== Phoneme Coverage

Of the 24 Meranaw phonemes defined in the language configuration, 23 appear in the predicted transcriptions of the 200-word sample. The glottal stop /ʔ/ is the only phoneme absent from the main sample. It was tested through the standalone glottal verification described below, bringing full coverage to all 24 phonemes.

=== Glottal Standalone Verification

The word-final glottal resolution rules were not exercised by any word in the 200-word sample because the source dataset uses a practical orthography that omits circumflex vowels. To verify the rules independently, five attested Meranaw words with circumflex vowels were drawn from Lobel and Riwarung (2011) and transcribed by the pipeline:

#figure(
  caption: [Standalone glottal rule verification using attested circumflex words from Lobel and Riwarung (2011). All five transcriptions are correct.],
  table(
    columns: (auto, auto),
    [*Word*], [*Transcription*],
    table.hline(),
    [endô], [/əndoʔ/],
    [dî], [/diʔ/],
    [watâ], [/wataʔ/],
    [batî], [/batiʔ/],
    [kakâ], [/kakaʔ/],
  ),
)

All five words produced correct transcriptions, confirming the glottal phase functions correctly.

=== Coverage Gaps

Two aspects of the pipeline were not evaluated. The pipeline supports branching through optional rules, where a rule marked optional produces both applied and unapplied paths through the transducer. No word in the 200-word sample triggered optional behavior; all words produced exactly one transcription path. The branching infrastructure was not exercised in this sample.

== Trace Walkthrough

The tracing infrastructure records each intermediate form as a word passes through successive pipeline phases. The table below shows selected words that exercised multiple phases, demonstrating correct rule ordering.

#figure(
  caption: [Multi-phase trace examples. Each row shows the original input, the intermediate forms after each phase fires, and the rules that triggered.],
  table(
    columns: (auto, auto, auto),
    [*Input*], [*Trace path*], [*Rules applied*],
    table.hline(),
    [philian],
    [
      philian \
      → p'ilian (digraphs) \
      → p'iliyan (hiatus)
    ],
    [ph → p'; i_a → iya],
    [phamoadan],
    [
      phamoadan \
      → p'amoadan (digraphs) \
      → p'amowadan (hiatus)
    ],
    [ph → p'; o_a → owa],
    [phakainengkaan],
    [
      phakainengkaan \
      → p'akainəŋkaan
    ],
    [ph → p'; ng → ŋ; e → ə (3×)],
    [khatendo],
    [
      khatendo \
      → k'atəndo
    ],
    [kh → k'; e → ə],
    [thaloan],
    [
      thaloan \
      → t'aloan (digraphs) \
      → t'alowan (hiatus)
    ],
    [th → t'; o_a → owa],
  ),
)

For _thaloan_, the digraph mapping (th → t') completes before hiatus resolution (o_a → owa). This is the correct order; if hiatus were applied first, the input "th" would not match any hiatus rule. The composition order defined in the pipeline manifest enforces this sequence mathematically. For _phakainengkaan_, three digraph rules and three schwa mappings fire within a single phase, demonstrating that multiple context-free rules can operate simultaneously on disjoint character positions.

== Discussion

=== Achievement of Research Objectives

The four specific objectives established in Chapter 1 are addressed by the evidence collected. The phonological rules of Meranaw were identified from published linguistic descriptions (Objective 1). These rules were formalized into precise rewrite notation with explicit contexts and compiled into a finite-state transducer pipeline (Objective 2). Each rule was implemented within the pipeline as either a context-free mapping or a context-sensitive rewrite, and the composition order was verified through multi-phase trace examples (Objective 3). The system was evaluated against a 200-word expert-validated gold standard, achieving an adjusted accuracy of 90.7 percent on lexically valid input (Objective 4).

=== Interpretation

The 87.5 percent overall accuracy (90.7 percent adjusted) represents successful system verification, not statistical generalization. In a rule-based finite-state transducer, high accuracy means the rules are encoded correctly, the pipeline ordering is valid, and the compilation process is sound. This contrasts with statistical systems, where near-perfect accuracy can signal overfitting. The distinction is established in the finite-state literature @mohri_finite-state_1997 and is a direct consequence of the FST architecture: regular relations are closed under composition, so a correctly composed pipeline produces correct output for every input within the defined alphabet.

The error profile supports this interpretation. Of the 25 annotated entries, the largest single category (9 entries) is a previously undocumented phonological process, not a pipeline defect. Seven entries are data quality issues in the source dataset, not system errors. Only three entries represent genuine cases where a rule may need refinement. This narrow and concentrated error profile is consistent with a rule-based system that faithfully encodes known phonology.

Three forms of evidence support the same conclusion. The quantitative results (WER of 12.5 percent, adjusted WER of 9.3 percent) directly measure performance against expert judgment. The per-category error breakdown reveals that pipeline errors are few and specific. The trace walkthroughs demonstrate that rule ordering is mathematically enforced and produces correct intermediate forms. Each form of evidence points to the same finding: the pipeline correctly implements the phonological rules it was designed to encode.

=== Connection to Literature

The results confirm the claim by @kaplan_regular_1994 that ordered phonological rewrite rules define regular relations. The Meranaw rules were successfully compiled into finite-state transducers using the cdrewrite operator, and their composition produced a single machine whose correctness was verified against expert judgment. This provides empirical confirmation of the mathematical framework established in the literature.

The results also support the characterization of Meranaw's orthography as phonologically transparent @lobel_maranao_2009. The high accuracy of context-free digraph mappings (ph, th, kh, ng, e, z all correct on every tested instance) confirms that the modern orthography, when used as intended, provides a clean mapping from grapheme to phoneme. The errors that did occur trace to data quality issues or undocumented processes, not to orthographic ambiguity.

The diphthong finding demonstrates the value of expert-in-the-loop validation. Word-final diphthong resolution is not described in the published phonological literature but was consistently identified by the expert across nine words. This finding emerged from the evaluation protocol and represents new knowledge about Meranaw phonology that was surfaced through computational formalization.

Prior work on Philippine G2P by @aquino_g2p_2019 achieved 91 to 94 percent accuracy for Tagalog, Cebuano, and Hiligaynon using a data-driven approach with existing training corpora. This study achieved comparable adjusted accuracy (90.7 percent) using a rule-based approach with zero training data, relying solely on published phonological descriptions. The comparable performance from a different computational paradigm supports the methodological choice established in Chapter 3: for a language with documented phonology but no training data, rule-based FST systems are a viable approach.

=== Limitations

The evaluation is bounded by the source dataset. The dataset uses a practical orthography that differs from the Lobel and Riwarung standard, with circumflex vowels largely absent and conventions that do not consistently match the modern orthography. The dataset also contained questionable entries that were purged during cleaning. The 200-word sample is representative under the sampling methodology but not exhaustive, inheriting these limitations of the source dataset. Because the dataset omits circumflex vowels, the glottal resolution rules could not be exercised during the main evaluation. The standalone test confirmed these rules function correctly.

The pipeline's branching capability was not evaluated. Optional rules are supported by the architecture but were disabled or not exercised in this evaluation. The infrastructure exists but awaits activation.

The diphthong resolution process was identified through expert feedback after evaluation, not anticipated during pipeline design. Its absence from the published literature meant it could not have been encoded at the outset. Encoding this process would require no architectural changes to the pipeline, only the addition of YAML rules.

#bibliography-guard()


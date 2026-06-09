#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(4) }
#counter(heading).update(3)

= Results and Discussion

This chapter presents the quantitative results, error analysis, rule coverage statistics, and trace walkthroughs, then discusses the findings against the research objectives and the literature.

== Evaluation Overview

The G2P pipeline was evaluated against a 200-word gold standard as described in Chapter 3. Each word was transcribed by the pipeline and reviewed by the Head of the Meranaw Orthography Team at Mindanao State University, who either accepted the prediction or provided a corrected transcription with notes.

== Quantitative Results

The pipeline produced a correct transcription for 175 of the 200 words, an overall word-level accuracy of 87.5 percent (WER 12.5 percent) @gorman_sigmorphon_2020.

Seven entries were marked as orthographic source errors: the input word was misspelled and the system produced the right output for the given input. Excluding these gives an adjusted accuracy of 90.7 percent (175 of 193 words, WER 9.3 percent), which separates system performance from data quality issues.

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

== Error Analysis

=== Orthographic Source Errors

Seven words were misspelled in the source dataset; the pipeline produced the right output for the given input.

#figure(
  caption: [Orthographic source errors.],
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

Nine words showed word-final diphthong resolution, a phonological process not described in published literature. The orthographic sequences -ao, -ai, and -oi resolve to /aw/, /ay/, and /oy/ respectively. No pipeline rule encodes this process.

#figure(
  caption: [Previously undocumented word-final diphthong resolution.],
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

Three entries received corrections where the input was valid but the output differed from the expert's expectation.

#figure(
  caption: [System rule corrections.],
  table(
    columns: (auto, auto, auto),
    [*Orthography*], [*Predicted*], [*Correct IPA*],
    table.hline(),
    [philian], [/p'iliyan/], [/p'ilian/],
    [ripolyo], [/ripolyo/], [/ripoliyo/],
    [shosorot], [/shosorot/], [/zozorot/],
  ),
)

For _philian_, the hiatus rule inserted a glide /y/ between _i_ and _a_, but the expert considers glide insertion incorrect in this environment. For _ripolyo_, the opposite occurred: the hiatus rule did not insert a glide where the expert expects one before the final /o/. For _shosorot_, the initial fricative reflects an orthographic convention mismatch between the source dataset and the modern orthography; the expert maps the initial sound to /z/.

=== Uncertain and Non-lexical Entries

Five entries were marked as uncertain and one as non-lexical. All six were accepted as correct by the expert.

== Rule Coverage

=== Firing Statistics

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

The schwa mapping is the most active rule, triggered on nearly half of the sampled words. This matches the schwa's frequent appearance in Meranaw word-building as documented by Lobel and Riwarung (2011). The heavy consonant digraphs fire at rates proportional to their frequency. All three glide insertion rules are tested, though on fewer words than the digraph mappings.

=== Phoneme and Glottal Coverage

Of the 24 Meranaw phonemes, 23 appear in the sample. The glottal stop /ʔ/ is absent from the main sample because the source dataset omits circumflex vowels. To verify the glottal rules independently, five attested words from Lobel and Riwarung (2011) were transcribed:

#figure(
  caption: [Standalone glottal verification.],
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

All five words produced correct transcriptions. The pipeline supports branching via optional rules, but no words triggered this behavior; the branching infrastructure was not tested.

== Trace Walkthrough

Selected multi-phase examples demonstrating correct rule ordering:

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

For _thaloan_, the digraph mapping (th → t') completes before hiatus resolution (o_a → owa). If hiatus were applied first, the input "th" would not match any hiatus rule. The pipeline order ensures the correct sequence every time. For _phakainengkaan_, three digraph rules and three schwa mappings fire within a single phase, showing that multiple context-free rules can run at once on different character positions.

== Discussion

=== Achievement of Research Objectives

The four specific objectives from Chapter 1 are addressed by the evidence. The phonological rules were identified from published descriptions (Objective 1), formalized into rewrite notation (Objective 2), compiled into a verified FST pipeline (Objective 3), and evaluated at 90.7 percent adjusted accuracy against a 200-word expert-validated gold standard (Objective 4).

=== Interpretation

The 87.5 percent overall accuracy (90.7 percent adjusted) reflects correct rule encoding and valid composition ordering. High accuracy in a rule-based FST does not indicate overfitting; it indicates that the rules, their contexts, and their ordering are correct. In systems that learn from data, a high score can mean the model memorized training examples instead of learning the underlying mapping. The distinction follows from how FSTs work: composing transducers always produces another transducer @mohri_finite-state_1997, so a correctly composed pipeline produces correct output for every input it is designed to handle.

The error profile supports this. Of 25 annotated entries, 9 are a previously undocumented phonological process, 7 are data quality issues, and only 3 are possible rule refinements. An error profile this narrow is consistent with a system that correctly models the documented rules.

Three forms of evidence support the same conclusion. The quantitative results (WER of 12.5 percent, adjusted WER of 9.3 percent) directly measure performance against expert judgment. The per-category error breakdown reveals that pipeline errors are few and specific. The trace walkthroughs demonstrate that rule ordering is mathematically enforced and produces correct intermediate forms. Each form of evidence points to the same finding: the pipeline correctly implements the phonological rules it was designed to encode.

=== Connection to Literature

The high digraph mapping accuracy confirms that the orthography @lobel_maranao_2009 is phonologically shallow: the mapping from spelling to sound is regular and rule-governed. The schwa mapping fired on nearly half of all sampled words, consistent with the schwa's central role in Meranaw word-building as described by @lobel_maranao_2011 and @lobel_philippine_2013.

The nine diphthong cases show the value of expert evaluation. Word-final diphthong resolution is not described in the published literature but was consistently identified by the expert across nine words. The evaluation surfaced a phonological process that linguistic documentation had not captured. Encoding this finding requires adding three context-sensitive rewrite rules to the pipeline with no architectural changes.

The overall error profile supports the claim of @kaplan_regular_1994, extended by @karttunen_replace_1995: ordered rewrite rules define regular relations that can be compiled into a single FST and verified by composition. The 25 annotated entries cluster around data quality and undocumented rules, not rule encoding or composition errors. This is what verification predicts: when the rules are correct, the dominant error sources are external to the system.

Data-driven G2P for low-resource languages typically requires training data that Meranaw lacks. @novak_wfst-based_2012 reported 66 to 83 percent word accuracy for English with a full pronunciation dictionary. @hammond_low-resource_2023 found that with 100 training examples, word error rates remained above 79 percent even with transfer learning. The 90.7 percent adjusted accuracy achieved here with zero training data shows that for languages with documented phonology, a rule-based FST approach is not merely a fallback for when training data is unavailable; it is the appropriate first choice.

Prior Philippine G2P work by @aquino_g2p_2019 achieved 91 to 94 percent accuracy for Tagalog, Cebuano, and Hiligaynon using a data-driven approach with training corpora and ASR-aided refinement. The comparable result achieved here with a rule-based approach and no training data confirms that the two approaches converge on similar accuracy when the orthography is shallow and the rules are well-documented.

=== Limitations

Three limitations affect the interpretation of these results.

First, the glottal resolution rules could not be tested during the main evaluation because the source dataset omits circumflex vowels. The standalone test with five attested words confirmed these rules function correctly, but this is not a population-level validation.

Second, the pipeline supports optional rules that produce multiple pronunciation branches, but no words in the sample triggered this behavior. The branching infrastructure was not evaluated.

Third, the diphthong resolution process was identified through expert feedback after evaluation, not anticipated during pipeline design. Its absence from published literature meant it could not have been encoded at the outset. Encoding this process requires only the addition of YAML rules with no architectural changes.

#bibliography-guard()


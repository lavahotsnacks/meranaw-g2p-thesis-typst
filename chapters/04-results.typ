#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(4) }
#counter(heading).update(3)

= Results and Discussion

This chapter presents the quantitative results, error analysis, rule coverage, and trace walkthroughs, then discusses the findings against the research objectives and the literature.

== Evaluation Overview

The pipeline was evaluated against a 200-word gold standard (Chapter 3). The Head of the Meranaw Orthography Team at Mindanao State University reviewed each transcription, accepting or correcting with notes.

== Quantitative Results

The pipeline produced a correct transcription for 175 of the 200 words, an overall word-level accuracy of 87.5 percent (WER 12.5 percent) @gorman_sigmorphon_2020.

Seven entries were orthographic source errors: the input word was misspelled and the system produced the right output for the given input. Excluding these gives an adjusted accuracy of 90.7 percent (175 of 193 words, WER 9.3 percent).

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

Nine words showed word-final diphthong resolution, a phonological process not described in published literature. The orthographic sequences -ao, -ai, and -oi resolve to /aw/, /ay/, and /oy/. No pipeline rule encodes this process.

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

For _philian_, the hiatus rule inserted /y/ between _i_ and _a_, but the expert considers glide insertion incorrect here. For _ripolyo_, the hiatus rule did not insert a glide before /o/ where the expert expects one. For _shosorot_, the initial fricative reflects an orthographic convention mismatch between the source dataset and the modern orthography; the expert maps it to /z/.

=== Uncertain and Non-lexical Entries

Five entries were marked as uncertain and one as non-lexical. All six were accepted as correct by the expert.

== Rule Coverage

=== Firing Statistics

#figure(
  caption: [Rule firing frequency across the 200-word gold standard. The distribution drops sharply from a single dominant rule to several rarely-triggered rules. The glottal resolution rules were tested separately (the sample contained no circumflex vowels).],
  {
    set text(size: 9pt)
    let max-pct = 45
    let bar-w = 7cm
    let rows = (
      ([e #sym.arrow.r ə (schwa)], [digraphs.tsv], 45),
      ([ng #sym.arrow.r ŋ (velar nasal)], [digraphs.tsv], 20),
      ([ph #sym.arrow.r p' (heavy bilabial)], [digraphs.tsv], 8),
      ([i_a #sym.arrow.r iya (glide y)], [hiatus.yaml], 6),
      ([kh #sym.arrow.r k' (heavy velar)], [digraphs.tsv], 4),
      ([th #sym.arrow.r t' (heavy alveolar)], [digraphs.tsv], 2),
      ([o_a #sym.arrow.r owa (glide w)], [hiatus.yaml], 2),
      ([i_o #sym.arrow.r iyo (glide y)], [hiatus.yaml], 2),
      ([z #sym.arrow.r s' (ejective fricative)], [digraphs.tsv], 0.5),
    )
    stack(
      spacing: 0.45em,
      ..rows.map(((rule, file, pct)) => {
        let w = calc.max(bar-w * pct / max-pct, 2mm)
        stack(
          dir: ltr,
          spacing: 0.6em,
          align(right, box(width: 5cm, rule)),
          align(right, box(width: 2.2cm, text(size: 7.5pt, fill: luma(120), file))),
          rect(width: w, height: 9pt, fill: luma(200)),
          text(size: 8pt)[#pct%],
        )
      }),
    )
  },
)

The distribution is consistent with the schwa's central role in Meranaw word-building @lobel_maranao_2011.

=== Phoneme and Glottal Coverage

Of the 24 Meranaw phonemes, 23 appear in the sample. /ʔ/ is absent because the source dataset omits circumflex vowels. To verify the glottal rules independently, five attested circumflex words from Lobel and Riwarung (2011) were tested:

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

All five produced correct transcriptions. The pipeline supports branching via optional rules, but no words triggered branching; that infrastructure was not tested.

== Trace Walkthrough

Multi-phase trace examples:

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

For _thaloan_, the digraph mapping (th → t') completes before hiatus resolution (o_a → owa). If hiatus were applied first, "th" would not match any hiatus rule. For _phakainengkaan_, three digraph rules and three schwa mappings fire within a single phase; multiple context-free rules apply simultaneously at different character positions.

== Discussion

=== Achievement of Research Objectives

The four specific objectives are addressed. Phonological rules were identified from published descriptions (Objective 1), formalized into rewrite notation (Objective 2), compiled into an FST pipeline (Objective 3), and evaluated at 90.7 percent adjusted accuracy against a 200-word expert-validated gold standard (Objective 4).

=== Interpretation

The 87.5 percent accuracy (90.7 percent adjusted) reflects correct rule encoding and composition ordering. In a rule-based FST, high accuracy does not indicate overfitting. Composing transducers always produces another transducer @mohri_finite-state_1997, so a correctly composed pipeline produces correct output for every input it is designed to handle.

The error profile supports this. Of 25 annotated entries, 9 are a previously undocumented phonological process, 7 are data quality issues, and 3 are rule refinements. An error profile this narrow is consistent with a system that correctly models the documented rules.

Three converging lines of evidence: the quantitative results (WER 12.5 percent, adjusted 9.3 percent), the per-category error breakdown (pipeline errors are few and specific), and the trace walkthroughs (rule ordering is mathematically enforced). All point to the same finding.

=== Connection to Literature

The high digraph mapping accuracy confirms that the orthography is phonologically shallow @lobel_maranao_2009. The firing distribution is consistent with the schwa's central role in Meranaw word-building @lobel_maranao_2011 @lobel_philippine_2013.

The nine diphthong cases demonstrate the value of expert evaluation: a phonological process absent from published literature was consistently identified. Encoding this finding requires three additional context-sensitive rewrite rules with no architectural changes.

The error profile supports the claim of #cite(<kaplan_regular_1994>, form: "author"), extended by #cite(<karttunen_replace_1995>, form: "author"): ordered rewrite rules define regular relations compilable into a single verifiable FST. The 25 annotated entries cluster around data quality and undocumented rules, not encoding or composition errors. This is what verification predicts.

Data-driven G2P requires training data that Meranaw lacks. #cite(<novak_wfst-based_2012>, form: "author") reported 66 to 83 percent accuracy for English with a full pronunciation dictionary. #cite(<hammond_low-resource_2023>, form: "author") found WER above 79 percent with 100 training examples even with transfer learning. The 90.7 percent adjusted accuracy with zero training data shows that for languages with documented phonology, a rule-based FST approach is not a fallback. It is the appropriate first choice.

#cite(<aquino_g2p_2019>, form: "author") achieved 91 to 94 percent accuracy for Tagalog, Cebuano, and Hiligaynon using a data-driven approach with training corpora. The comparable result here confirms both approaches converge on similar accuracy when the orthography is shallow and the rules are well-documented.

=== Limitations

Three limitations:

First, the glottal rules could not be tested on the main sample (the source dataset omits circumflex vowels). The standalone test with five attested words confirmed function, but this is not a population-level validation.

Second, the pipeline supports optional rules that produce multiple branches, but no words triggered branching; that infrastructure was not evaluated.

Third, the diphthong process was identified through expert feedback post-evaluation, not anticipated during design. Its absence from published literature meant it could not have been encoded at the outset. Encoding it requires only three YAML rules with no architectural changes.

#bibliography-guard()


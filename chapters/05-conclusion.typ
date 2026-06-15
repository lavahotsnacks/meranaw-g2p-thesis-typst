#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(5) }
#counter(heading).update(4)

= Conclusion and Recommendations

This chapter summarizes the findings, states the conclusions, and recommends practical actions and future research directions.

== Summary of Findings

This study designed, implemented, and evaluated the first rule-based grapheme-to-phoneme conversion system for Meranaw.

The evaluation confirmed that the pipeline correctly encodes the phonological rules it was designed to implement. The system achieved 87.5 percent word-level accuracy on the 200-word sample and 90.7 percent when orthographic source errors were excluded. Of 25 annotated entries, 9 involved a previously undocumented phonological process, 7 were data quality issues, and 3 required rule refinement. The accuracy is consistent with Meranaw's shallow orthography @lobel_maranao_2009 and the formal guarantees of the FST framework @kaplan_regular_1994.

== Conclusions

*The phonological rules governing Meranaw G2P were identified from published descriptions.* The heavy consonant contrast, the four-vowel system with schwa, word-final glottal stop resolution, and glide epenthesis are documented by #cite(<lobel_maranao_2009>, form: "author") and #cite(<lobel_maranao_2011>, form: "author"). These were synthesized into an ordered five-phase framework.

*The identified rules were formalized into rewrite notation.* Six context-free mappings encode digraphs, schwa, velar nasal, and ejective fricative. Four context-sensitive rules encode word-final glottal resolution. Three context-sensitive rules encode hiatus resolution. Each rule specifies its input, output, left context, and right context.

*The formalized rules were compiled into an FST pipeline.* Compilation used Pynini's cdrewrite function. The five phase transducers were composed in order, producing a single deterministic machine that applies all rules in a single pass. Trace walkthroughs confirmed that cascading rules execute in the correct order: digraphs resolve before glottal expansion, and glottal expansion feeds hiatus resolution.

*The system was evaluated against a 200-word expert-validated gold standard.* The evaluation produced 90.7 percent adjusted accuracy on correctly spelled input. Expert feedback surfaced a previously undocumented diphthong resolution process across nine words. The narrow error profile, with the largest error source being an undocumented rule rather than a system failure, confirms that the pipeline correctly implements the rules it encodes.

== Recommendations

The recommendations are divided into practical actions for the current system and directions for future research.

=== Practical Recommendations

*Encode word-final diphthong resolution.* The expert identified that word-final -ao, -ai, and -oi resolve to /aw/, /ay/, and /oy/. This finding was not described in published literature. Three context-sensitive rewrite rules for this process can be added to a new YAML file and inserted into the pipeline manifest. No modifications to the engine code are required.

*Populate the exception dictionary.* The expert marked three entries (philian, ripolyo, shosorot) where the system output differed from the expected transcription despite valid input. These can be added to the exception dictionary for direct lookup while rule refinements are investigated.

*Verify the apostrophe-to-glottal rule.* The rule mapping the apostrophe to /ʔ/ was disabled due to source dataset limitations. With a validated set of attested words using the apostrophe in the Lobel and Riwarung orthography, this rule can be activated and tested.

=== Future Research

*Sentence-level phonology.* The current system processes words in isolation. Extending the transducer to connected speech would move the system from word-level to sentence-level capability.

*Loanword processing.* Words borrowed from non-native languages often violate Meranaw phonotactics. A dedicated loanword module, applied before native rules, would handle these systematically rather than relying on the exception dictionary.

*Probabilistic disambiguation for legacy orthography.* Texts written before the Lobel and Riwarung orthography do not explicitly mark heavy consonants. Activating the ambiguous consonant branching rules and adding a language model to rank candidate pronunciations would extend the system to older texts.

*Integration with speech data.* The Philippine Languages Database #cite(<guevara_philippine_2024>, form: "author") provides speech recordings for several Philippine languages. The G2P system can serve as the pronunciation component for Meranaw text-to-speech and automatic speech recognition if such data become available.

#bibliography-guard()


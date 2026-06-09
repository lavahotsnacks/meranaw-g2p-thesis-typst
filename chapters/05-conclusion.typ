#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(5) }
#counter(heading).update(4)

= Conclusion and Recommendations

== Summary of Findings

This study designed, implemented, and evaluated the first rule-based grapheme-to-phoneme conversion system for Meranaw. The work proceeded in four stages. First, the phonological rules of Meranaw were identified from published linguistic descriptions. Second, these rules were formalized into precise rewrite notation with explicit contexts. Third, the rules were compiled into a finite-state transducer pipeline using the cdrewrite compiler. Fourth, the pipeline was evaluated against a 200-word gold standard validated by a Meranaw language expert.

The evaluation confirmed that the pipeline correctly encodes the phonological rules it was designed to implement. The system achieved 87.5 percent word-level accuracy on the full sample and 90.7 percent when orthographic source errors were excluded. The error profile is narrow: of the annotated entries, the largest category was a previously undocumented phonological process identified by the expert during validation. Only three entries required refinement of encoded rules. The high accuracy is consistent with Meranaw's phonologically transparent orthography @lobel_maranao_2009 and with the formal guarantees of the FST framework @kaplan_regular_1994.

== Conclusions

The four specific objectives of the study are addressed as follows.

*Objective 1: Synthesize the linguistic aspects of Meranaw.* The phonological rules relevant to grapheme-to-phoneme conversion were identified from the published descriptions of Lobel and Riwarung (2009, 2011), Lobel (2013), Kaufman (2010), and Aragon (2023). These rules cover context-free digraph mappings, context-sensitive word-final glottal stop resolution, and glide epenthesis during hiatus.

*Objective 2: Formulate the G2P mapping rules.* The identified rules were formalized into precise rewrite notation. Context-free mappings were specified as "ph" → /p'/ and similar substitutions. Context- sensitive rules were specified with left and right contexts, boundary markers, and mode specifications, as described in the pipeline specifications of Chapter 3.

*Objective 3: Implement the rules into a finite-state transducer system.* The formalized rules were compiled into finite-state transducers using the cdrewrite compiler and composed into a single pipeline. The composition order enforces correct rule sequencing: digraph mapping before glottal resolution, and glottal resolution before hiatus resolution. Trace walkthroughs in Chapter 4 confirmed that multi-phase transformations execute in the correct order.

*Objective 4: Evaluate the developed system.* The pipeline was evaluated against a 200-word expert-validated gold standard. The evaluation produced an adjusted accuracy of 90.7 percent on lexically valid input. Expert feedback surfaced a previously undocumented diphthong resolution process, demonstrating that the evaluation protocol successfully identified gaps between the system and linguistic knowledge.

== Recommendations

The recommendations are divided into immediate practical actions that can be applied to the current system and directions for future research.

=== Practical Recommendations

*Encode word-final diphthong resolution.* The expert identified that word-final -ao, -ai, and -oi resolve to /aw/, /ay/, and /oy/ respectively. This finding was not described in published literature and is a direct outcome of the expert validation. Three context- sensitive rewrite rules encoding this process can be added to a new YAML file and inserted into the pipeline manifest. No modifications to the engine code are required.

*Populate the exception dictionary.* The expert flagged three entries (philian, ripolyo, shosorot) where the system output differed from the expected transcription despite valid input. These entries can be added to the exception dictionary for direct lookup while the underlying rule refinements are investigated.

*Verify the apostrophe-to-glottal rule.* The rule mapping the apostrophe to the glottal stop was disabled due to inconsistent apostrophe usage in the source dataset. With a validated set of attested words using the apostrophe in the modern orthography, this rule can be activated and tested.

=== Future Research

*Sentence-level phonology.* The current system processes words in isolation. Extending the transducer to handle sandhi effects and phrasal phonotactic processes across word boundaries would move the system from word-level to sentence-level capability.

*Loanword processing.* Words borrowed from Arabic, Spanish, and English often violate native Meranaw phonotactics. A dedicated loanword sub-transducer, applied before native rules, would handle these systematically rather than relying on the exception dictionary.

*Probabilistic disambiguation for legacy orthography.* Texts written before the Lobel and Riwarung orthographic reform do not explicitly mark heavy consonants. Activating the ambiguous consonant branching rules and adding a language model to rank candidate pronunciations would extend the system to older texts.

*Application to related languages.* The parser, compiler, and pipeline composer are language-agnostic. Creating a G2P system for another Philippine language requires only a language configuration file and rule files. Languages such as Tausug, Maguindanaon, and Iranun share phonological features with Meranaw and could reuse portions of the existing rule set.

*Phonologically stratified evaluation.* The current sampling methodology optimizes for orthographic coverage. A rule-aware stratified sampling approach, where words are selected to exercise each active rule, would provide more comprehensive evaluation coverage.

*Integration with speech data.* The Philippine Languages Database @guevara_philippine_2024 provides speech recordings for several Philippine languages. The G2P system can serve as the pronunciation frontend for developing Meranaw text-to-speech and automatic speech recognition systems as Meranaw speech data becomes available.

#bibliography-guard()


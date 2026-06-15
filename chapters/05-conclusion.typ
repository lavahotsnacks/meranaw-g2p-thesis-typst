#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(5) }
#counter(heading).update(4)

= Conclusion and Recommendations

This chapter summarizes the findings, states the conclusions, and recommends practical actions and future research directions.

== Summary of Findings

The study built the first computational G2P system for Meranaw. Four outcomes correspond to the research objectives.

First, the phonological rules governing Meranaw pronunciation were synthesized from published literature. The heavy consonant contrast, the four-vowel system, glottal stop resolution, and glide epenthesis were organized into a five-phase framework.

Second, the rules were translated into executable rewrite notation. Context-free mappings and context-sensitive rules were encoded in TSV and YAML format, specifying input, output, left context, and right context for every rule.

Third, the rules were compiled into a composed finite-state transducer pipeline. All five phase transducers were combined into a single deterministic machine through composition.

Fourth, the system was evaluated against expert-validated reference transcriptions. The evaluation confirmed that the pipeline correctly encodes the documented rules and surfaced a previously undocumented word-final diphthong resolution process.

== Conclusions

*Phonological documentation is sufficient for G2P.* The published descriptions of Meranaw phonology #cite(<lobel_maranao_2009>, form: "author") #cite(<lobel_maranao_2011>, form: "author") provided enough detail to build a working computational system without requiring a pronunciation lexicon or training data. This confirms that linguistic documentation, when it captures phonological contrasts and processes, can serve as the sole source for a rule-based G2P pipeline.

*Rewrite notation bridges prose description to computation.* The TSV and YAML rule format proved sufficient to encode both context-free mappings and context-sensitive processes. The separation of rules from engine code allows linguists to modify the system without programming, and the format is replicable for other languages with documented phonology.

*FST composition enforces verifiable rule ordering.* Composing five individual phase transducers into a single machine confirmed the theoretical guarantee (#cite(<kaplan_regular_1994>, form: "author") #cite(<karttunen_replace_1995>, form: "author")) that ordered rewrite rules define a regular relation. The deterministic output ensures that the pipeline produces the same transcription for a given input every time, making the system auditable and reproducible.

*Rule-based evaluation generates linguistic knowledge.* The expert validation not only verified the system's accuracy but also surfaced a word-final diphthong resolution process not described in published literature. This bidirectional benefit -- evaluation validates the system while surfacing gaps in linguistic documentation -- is an inherent advantage of rule-based approaches over data-driven methods that lack interpretability.

== Implications

=== Theoretical Implications

This study demonstrates that a multi-phase FST cascade can encode a complete phonological system without hand-coded transitions between phases. Each phase in the five-phase pipeline was independently verifiable, and composition preserved determinism across all phases. This supports the broader claim that FST-based phonology scales from theoretical formulation to full-language implementation through systematic composition.

=== Practical Implications

For NLP practitioners, the rule-based approach demonstrates that low-resource languages with documented phonology can build functional G2P systems without requiring large training datasets or speech corpora. The system provides a template for languages that have linguistic documentation but lack the digital resources necessary for data-driven approaches.

=== Methodological Implications

The study contributes a replicable methodology for constructing G2P evaluation resources for under-documented languages. The stratified bigram-frequency sampling approach ensured that both rare and common orthographic patterns were represented in the evaluation sample. The expert validation protocol, where a native speaker with linguistic expertise reviews each transcription alongside orthographic and semantic context, provides a template for evaluating systems in languages without existing pronunciation dictionaries.

== Limitations

The study has three limitations that affect the interpretation of its conclusions.

First, the glottal resolution rules could not be tested on the main evaluation sample because the source dataset omits circumflex vowels. While the standalone verification confirmed their function, the conclusion that the system correctly implements all documented rules rests on separate evidence for one of five pipeline phases.

Second, the expert validation relied on a single reviewer. This limits confidence in the accuracy conclusions: inter-reviewer agreement could not be assessed, and individual-judgment variance remains unknown. Replication with additional reviewers would strengthen the conclusions.

Third, the diphthong resolution process was identified after evaluation. The conclusion that the pipeline correctly encodes the documented rules holds, but the evaluation also demonstrates that published documentation may not fully describe a language's phonology. Rule-based systems should be paired with expert validation to surface undocumented processes.

The recommendations are divided into practical actions for the current system and directions for future research.

=== Practical Recommendations

*Encode word-final diphthong resolution.* The expert identified that word-final -ao, -ai, and -oi resolve to /aw/, /ay/, and /oy/. This finding was not described in published literature. Three context-sensitive rewrite rules for this process can be added to a new YAML file and inserted into the pipeline manifest. No modifications to the engine code are required.

*Populate the exception dictionary.* The expert marked three entries (philian, ripolyo, shosorot) where the system output differed from the expected transcription despite valid input. These can be added to the exception dictionary for direct lookup while rule refinements are investigated.

*Verify the apostrophe-to-glottal rule.* The rule mapping the apostrophe to /ʔ/ was disabled due to source dataset limitations. With a validated set of attested words using the apostrophe in the Lobel and Riwarung orthography, this rule can be activated and tested.

=== Future Research

*Sentence-level phonology.* The current system processes words in isolation. Extending the transducer to connected speech would move the system from word-level to sentence-level capability. (Addresses the word-level scope of the current system.)

*Loanword processing.* Words borrowed from non-native languages often violate Meranaw phonotactics. A dedicated loanword module, applied before native rules, would handle these systematically rather than relying on the exception dictionary. (Addresses the exception dictionary's limited coverage of non-standard forms.)

*Probabilistic disambiguation for legacy orthography.* Texts written before the Lobel and Riwarung orthography do not explicitly mark heavy consonants. Activating the ambiguous consonant branching rules and adding a language model to rank candidate pronunciations would extend the system to older texts. (Addresses the single-path limitation; would also test the unevaluated branching infrastructure.)

*Integration with speech data.* The Philippine Languages Database #cite(<guevara_philippine_2024>, form: "author") provides speech recordings for several Philippine languages. The G2P system can serve as the pronunciation component for Meranaw TTS and ASR if such data become available. (Addresses the reliance on written-only evaluation; speech data would enable phonetic-level validation.)

The completion of this G2P system for Meranaw marks the language's entry into the computational speech technology ecosystem. With a working pronunciation model, Meranaw can now progress from linguistic documentation to practical language tools. The system's architecture, deliberately language-agnostic, provides a template for other Philippine and Austronesian languages that wait at the same threshold.

#bibliography-guard()


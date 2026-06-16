#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(2) }
#counter(heading).update(1)

= Review of Related Literature

This chapter reviews three bodies of literature: finite-state transducer theory (2.1), existing G2P approaches and Philippine applications (2.2), and Meranaw phonology and orthography (2.3). Section 2.4 synthesizes these themes to identify the gap.

== Finite-State Transducers in Language Processing

A finite-state transducer (FST) maps one sequence of symbols to another @mohri_finite-state_1997. A network of states connected by labeled transitions defines the mapping. Each transition reads an input symbol and writes an output symbol. A path through the transducer from a start state to a final state produces a complete input-output pair: a G2P transducer might read "cats" and write "/kæts/", mapping spelling to pronunciation.

The mapping between an input language and an output language is a regular relation: it can be computed with a fixed amount of memory. The transducer tracks only which state it is in, never the full input history. Computation time depends only on input length, not transducer size @mohri_finite-state_1997.

A weighted FST assigns a numerical score to each transition @allauzen_openfst_2007. Weights may encode probabilities, penalties, or any quantity accumulating along a path @mohri_weighted_2002. Scores come from a semiring (a set of values with two operations): one for combining scores along a path, one for choosing between paths. For deterministic G2P, the tropical semiring is used: minimum for choosing, addition for combining. Each valid path has cost zero; all others have infinite cost. The transducer finds the unique correct output or, when multiple outputs exist, the lowest-cost one.

Regular relations are closed under composition: composing two FSTs produces another FST @mohri_finite-state_1997. If the first maps I to M and the second maps M to O, the composed transducer maps I to O directly. The intermediate form M vanishes: the composed machine encodes both steps in a single pass. This guarantee means any cascade of transducers can collapse into one. The result is never more complex than the inputs.

Composition uses a state-pair construction @mohri_weighted_2002: for each state pair from the two input FSTs, the composed machine has a combined state. A transition exists where both FSTs share the same intermediate symbol. @mohri_weighted_2002 describe composition as "the transducer operation for combining different levels of representation" (p. 73).

In a G2P pipeline, composition chains rule phases together. Without composition, each phase produces a separate intermediate string. With composition, the entire cascade becomes one transducer.

=== Compiling Phonological Rules into FSTs

#cite(<kaplan_regular_1994>, form: "author") proved that an ordered set of context-sensitive rewrite rules defines a regular relation and can be modeled by an FST. An ordered set means rules fire in sequence: each rule's input is the output of the previous one. A context-sensitive rule takes the form "change X to Y when X appears between L and R": it applies only in a specific environment, not everywhere. They wrote: "a single finite-state transducer whose behavior simulates the whole set can therefore be constructed by composing the transducers corresponding to the individual rules" (p. 331). This proof establishes the foundation for G2P systems: any set of phonological rewrite rules, regardless of complexity, can compile into one FST.

Their example uses two rules for an abstract nasal N. Rule 1 changes N to m before labial consonants (p, b, m). Rule 2 changes remaining N to n @kaplan_regular_1994. Applied in order, N before labials becomes m, elsewhere becomes n. Reversed, N becomes n everywhere and Rule 1 never fires. The ordering matters. Composing the two transducers produces one machine that handles both cases correctly in a single pass, matching sequential application exactly.

#cite(<karttunen_replace_1995>, form: "author") defined a general "replace operator" that compiles rewrite rules directly into FSTs. A rule takes the form `α → β / λ _ ρ` (α is the target, β the replacement, λ the left context, ρ the right context). The operator uses six steps: markers bracket the target (InsertBrackets), are constrained to appear within the specified contexts (ConstrainBrackets, LeftContext, RightContext), trigger replacement (Replace), and are removed from output (RemoveBrackets). Together these steps ensure the rule applies precisely where the context matches and nowhere else. Four orientations control behavior. The upward orientation applies all replacements at once. Right and left orientations apply directionally, modeling processes like vowel harmony (p. 21). Karttunen notes the operator is a "close relative" of the rewrite operator in #cite(<kaplan_regular_1994>, form: "author"). It is the direct algorithmic predecessor of the context-dependent rewrite compiler (cdrewrite), the function Pynini supplies for compiling rules in this study.

=== FST Software Libraries

OpenFst @allauzen_openfst_2007 is a C++ library providing weighted FST representations and over twenty-five operations (composition, determinization, minimization, shortest path, inversion, projection, union, concatenation, Kleene closure). It is templated for different weight and label types and supports boolean, probability, log, tropical, and string semirings. Lazy evaluation means transducers are built incrementally: states and transitions are created only when visited during traversal. If only part of a transducer is explored, the rest costs no memory.

Pynini @gorman_pynini_2016 extends OpenFst with Python bindings and grammar compilation functions. `cdrewrite` compiles context-dependent rewrite rules into FSTs. `string_map` builds compact prefix-tree representations of pronunciation lexicons from tab-separated files. `optimize` removes epsilon transitions, merges identical arcs, makes the transducer deterministic, and finds the smallest equivalent machine. @gorman_pynini_2016 note: "Pynini takes advantage of Python's substantial standard library, expressive syntax, and tools for debugging, linting, and interactive development" (p. 76). Pynini was chosen because its compilation functions translate linguist-friendly rule files (YAML, TSV) into executable FSTs without raw finite-state code.

=== Why FSTs for Meranaw

These theoretical foundations have direct implications for Meranaw G2P. The language requires cascading rule order: one rule must finish before the next starts because the output of the first changes what the second sees. Digraph mapping must complete before glottal resolution. Expanding a circumflex vowel (e.g., â to aʔ) creates new vowel adjacencies invisible in the original orthography. If hiatus ran before glottal resolution, it would miss these adjacencies. Composition enforces the order mathematically: each phase compiles into its own FST, and composing them in sequence ensures the cascade applies as defined @lobel_maranao_2009 @lobel_maranao_2011.

`cdrewrite` handles context-sensitivity through left and right context specifications. A rule like "â resolves to aʔ at the end of a word" uses an explicit right context. Rules like "insert w between o and a" use explicit left and right contexts. The function applies the rule only where the contexts match, unlike simple string replacement.

The theoretical framework is mature; the libraries are available. The gap is domain-specific: Meranaw's documented phonological rules @lobel_maranao_2009 @lobel_maranao_2011 have not been formalized into an executable FST pipeline. Prose descriptions cannot be executed by a computer.

== Grapheme-to-Phoneme Conversion: Approaches and Systems

Grapheme-to-Phoneme conversion has two broad approaches: rule-based (a linguist writes explicit rules) and data-driven (a model learns from word-pronunciation pairs). Rule-based systems need linguistic descriptions but no training data; data-driven systems need training data but no hand-written rules.

=== Rule-Based Approaches

#cite(<bouma_finite_2000>, form: "author") presented an early finite-state G2P approach combining hand-written rules with statistical data. FSTs handled the rules; data-oriented methods resolved ambiguous pronunciations.

#cite(<mortensen_epitran_2018>, form: "author") developed Epitran, a multilingual G2P system covering 61 languages. Each language uses a three-stage pipeline: a preprocessor (context-sensitive rewrite rules), a mapping table (greedy longest-match grapheme-to-phoneme substitution), and a postprocessor (additional context-sensitive rules on the phonemic output). Map files are two-column CSV files (orthography, phonemes). Preprocessors and postprocessors use Python regular expressions. They considered FST libraries (XFST, Foma) but chose Python to minimize dependencies, keep the map format lightweight, and handle metathesis more easily. Epitran covers Tagalog and Cebuano but not Meranaw.

#cite(<pine_g_i2p_i_2022>, form: "author") released G_i2P_i, a rule-based G2P engine in pure Python (MIT license). It uses index-preserving string operations: each output character traces back to a specific input character, making every rule change auditable. The engine ships with mappings for 30 languages, with a web-based IDE and REST API. Meranaw is not supported.

=== Data-Driven Approaches

#cite(<bisani_joint-sequence_2008>, form: "author") introduced joint-sequence models for G2P. Each word-pronunciation pair is a sequence of joint units (grapheme subsequence paired with phoneme subsequence). Unlike one-to-one models, joint-sequence models allow many-to-many alignments: "igh" can map to "AY," or a single grapheme to two phonemes. The model learns co-occurring pairings by counting across a training dictionary. It requires a pronunciation lexicon and produces probability scores for each transcription. High accuracy requires large dictionaries; the model cannot learn unseen correspondences.

#cite(<novak_wfst-based_2012>, form: "author") introduced Phonetisaurus, a WFST-based G2P toolkit on OpenFst. Three stages: (1) sequence alignment matches graphemes to phonemes via expectation-maximization (EM), an iterative algorithm that alternates between guessing alignments and updating the model until stable, learning mappings like "igh" → "AY"; (2) aligned pairs become a joint n-gram model predicting the next grapheme-phoneme pair based on preceding pairs; (3) a new word is composed with the model FST and the best path extracted from the resulting lattice (a compact FST encoding weighted pronunciation paths). On English test sets, accuracy ranges from 66 to 83 percent. Training takes approximately 13 minutes.

#cite(<lee_massively_2020>, form: "author") introduced WikiPron, a tool for mining pronunciation data from Wiktionary. They created a database of 1.7 million word-pronunciation pairs across 165 languages, validated by training G2P models. Philippine languages include Tagalog (1,391 entries) and Cebuano (266 entries). Meranaw has no pronunciation entries on Wiktionary.

#cite(<gorman_sigmorphon_2020>, form: "author") organized the SIGMORPHON 2020 shared task on multilingual G2P across 15 languages. Primary metric: word error rate (WER), the percentage of words where the prediction differs from the reference. Secondary: phoneme error rate (PER), the normalized edit distance (insertions, deletions, substitutions) between predicted and reference transcriptions. PER is more forgiving because partially correct words contribute correct phonemes. Three baselines were provided: a pair n-gram model, an LSTM encoder-decoder, and a Transformer. Nine teams submitted 23 systems. Word error rates varied widely across languages even with the same training data (4,500 examples per language), relevant to low-resource settings where training data is limited.

#cite(<hammond_low-resource_2023>, form: "author") investigated low-resource G2P using Phonetisaurus (hidden Markov model over joint grapheme-phoneme state pairs). Transfer data, pronunciations from a related language, was added to supplement scarce training data. The approach filters to pairs whose phonetic sequences share bigrams with the target language (a phonetic bigram is two consecutive phonemes appearing in both languages). Phonetic bigram overlap was the best predictor of successful transfer. With 100 training pairs, adding phonetically filtered transfer data reduced WER from 79.55 to 75.69 percent. Without transfer data, WER exceeded 79 percent with 100 pairs. Data augmentation, creating new examples by recombining legal sub-sequences from existing ones, further improved results without new data.

=== G2P for Philippine Languages

#cite(<aquino_g2p_2019>, form: "author") developed a phonetic transcription system for Tagalog, Cebuano, and Hiligaynon. Three stages: (1) a Phonetisaurus G2P converter produces word-level phonemic transcriptions; (2) a Kaldi ASR system processes audio and returns recognized phones; (3) the Needleman-Wunsch algorithm aligns G2P and ASR transcriptions, correcting the G2P output where the ASR detects allophones. The G2P component achieved 91.10 to 94.13 percent accuracy. Models trained on pronunciation dictionaries derived from speech corpora require text transcriptions, audio recordings, and linguist-verified phonetic transcriptions. The study demonstrated G2P plus ASR can produce transcriptions "at-par with human transcribers" but highlighted the dependency on training data.

#cite(<guevara_philippine_2024>, form: "author") presented the Philippine Languages Database, a corpus of over 454 hours from more than 1,000 speakers across 10 languages: Filipino, English, Cebuano, Kapampangan, Hiligaynon, Ilokano, Bikolano, Waray, Tausug, and Pangasinense. It includes read speech (news, medical, education, tourism) and spontaneous speech, collected from 2011 to 2014. Meranaw is not included.

=== Evaluation Metrics

The standard G2P metrics are word error rate (WER) and phoneme error rate (PER) @gorman_sigmorphon_2020. WER is the percentage of words whose prediction does not exactly match the reference. PER is the total phoneme insertions, deletions, and substitutions across all words divided by total reference phonemes, measured as Levenshtein distance. PER forgives partial matches: a word with a small error still contributes partially correct phonemes.

== Meranaw Phonology and Orthography

Meranaw (ISO 639-3: mrw) is spoken by over one million people in Lanao del Sur and Lanao del Norte, Mindanao @lobel_maranao_2009 @aragon_grammar_2023. It belongs to the Danao subgroup of Greater Central Philippine languages with Maguindanaon and Iranun @lobel_philippine_2013. The language has received linguistic attention since the early 20th century @mckaughan_maranao_1996, but its distinctive feature, the plain-heavy consonant contrast, was overlooked for nearly a century.

=== The Heavy Consonant Contrast

#cite(<lobel_maranao_2009>, form: "author") documented a phonemic contrast between plain and heavy (ejective) obstruent consonants. An ejective is produced by closing the glottis, raising the larynx, and releasing compressed air. Meranaw's ejectives are /p'/, /t'/, /k'/, /s'/; each contrasts with /p/, /t/, /k/, /s/. This contrast was missed by every previous researcher, including the dictionary of #cite(<mckaughan_maranao_1996>, form: "author"), Bible translators, and earlier grammars. The first author worked on Meranaw for three years before noticing it.

A writing system properly representing the heavy consonants had already been developed. Three Maranao writers, Aleem Abdulmajeed Ansano, Senator Ahmad Domocao Alonto, and Shaiekh Abdul Azis Guroalim Saromantang, developed an orthography in the 1970s using digraphs to mark the heavy consonants @lobel_maranao_2009: "ph" → /p'/, "th" → /t'/, "kh" → /k'/, "z" → /s'/. First published in 1974, it became the orthography "favored by virtually all native Maranao writers" and used in the Maranao Qur'an translation, local publications, and music media.

=== Phonological Description

#cite(<lobel_maranao_2011>, form: "author") published a phonological sketch with audio recordings. Meranaw has four phonemic vowels (/a/, /i/, /o/, /ə/, the schwa written as "e") and a consonant inventory including ejective stops /p'/, /t'/, /k'/, /s'/, the velar nasal /ŋ/ (written "ng"), the glottal stop /ʔ/, and the flap /r/.

The syllable structure is relatively simple: consonant clusters have been "greatly reduced" @lobel_maranao_2011. Historical clusters were assimilated, simplified, or merged into heavy consonants, patterning with western Mindanao, Sabah, and northern Sulawesi languages @lobel_philippine_2013. Only four vowels are phonemic; raised and tensed variants are allophones predictable from the preceding consonant.

Meranaw has "one of the richest morphologies of any Philippine language" @lobel_maranao_2011, with complex prefix, infix, suffix, and circumfix verb formation. A G2P system encounters derived words, not just roots. Recordings were made with the second author, a native speaker and researcher at the Mamitua Saber Research Center, using professional audio equipment.

=== Historical Documentation

#cite(<mckaughan_maranao_1996>, form: "author") produced a dictionary of over 18,500 entries with English definitions. First published in 1967 (revised 1996), it is the most extensive Meranaw lexicographic resource. It includes example sentences for over 3,000 entries, plant and animal names, and a grammatical sketch. The dictionary notes /ʔ/ and /ŋ/ but uses an older orthography that does not mark the heavy consonant contrast @lobel_maranao_2009. Earlier orthographies "failed to represent the heavy consonants, and sometimes added an extra vowel phoneme in an attempt to compensate" @lobel_maranao_2011.

=== Supporting Linguistic Studies

#cite(<kaufman_grammar_2010>, form: "author") analyzed clitic pronouns in Maranao. Clitics appear in second position; Maranao distinguishes three pronoun cases (nominative, genitive, oblique), each mixing clitic and free forms. #cite(<lobel_philippine_2013>, form: "author") confirmed the four-vowel system and heavy consonant inventory with comparative evidence from Maguindanaon and Iranun.

#cite(<aragon_grammar_2023>, form: "author") produced a grammar sketch confirming two coexisting orthographic systems: the 20-letter system (dictionaries and literacy materials, derived from #cite(<mckaughan_maranao_1996>, form: "author")) and the modern Meranaw orthography ("ph," "th," "kh," "z") used by native writers. "No dictionaries, grammar, or instruction books have ever been written in this writing system" @aragon_grammar_2023, although it more closely reflects the phonological system.

=== Phonotactic Rules Relevant to G2P

The phonological rules a Meranaw G2P system must encode fall into three categories.

*Context-free mappings.* These apply regardless of surrounding sounds. "ph," "th," "kh," "z" map to /p'/, /t'/, /k'/, /s'/ @lobel_maranao_2009. "ng" maps to /ŋ/. "e" maps to /ə/ @lobel_maranao_2011.

*Context-sensitive rules.* These apply only at specific positions or boundaries. Word-final glottal stop resolution: a circumflex vowel (â, ê, î, ô) at the end of a word represents that vowel followed by /ʔ/ @lobel_maranao_2009. A non-final circumflex does not trigger insertion. The apostrophe also represents a word-final glottal stop @kaufman_grammar_2010.

*Hiatus resolution.* Adjacent vowels with no consonant between them trigger glide insertion @lobel_maranao_2011. /w/ is inserted between /o/ and /a/; /y/ is inserted between /i/ and /a/ or /o/.

=== Orthographic Depth

Orthographic depth refers to how consistently graphemes map to phonemes. Shallow orthographies (Spanish, Tagalog) have predictable mappings. Deep orthographies (English) have inconsistencies: "ough" in "tough," "through," "though."

The modern Meranaw orthography is deliberately shallow @lobel_maranao_2009. The digraph system eliminates orthographic ambiguity: "p" is always /p/, "ph" is always /p'/. No single letter maps to multiple phonemes, and no single phoneme has multiple spellings. The orthography "more closely resembles the actual phonological system" @aragon_grammar_2023. The G2P task for Meranaw is therefore not resolving ambiguity but encoding multi-step, context-sensitive, ordered processes the orthography alone does not express.

== Synthesis

The three bodies of literature converge on a single gap. FST theory establishes that ordered context-sensitive rewrite rules define regular relations compilable into a single transducer @kaplan_regular_1994 @karttunen_replace_1995, and Pynini and OpenFst provide the implementation @gorman_pynini_2016 @allauzen_openfst_2007. Existing G2P approaches demonstrate that both rule-based and data-driven methods achieve high accuracy for languages with documented phonology @mortensen_epitran_2018 @aquino_g2p_2019, but data-driven methods require training data that Meranaw lacks @hammond_low-resource_2023. Meranaw's phonological rules are documented in detail @lobel_maranao_2009 @lobel_maranao_2011 but remain in prose rather than computational notation.

No G2P system covers Meranaw. The language has a shallow orthography, documented phonological rules, and no training data. A rule-based FST approach is the appropriate choice: it requires only the published descriptions, not a pronunciation lexicon. What is missing is not knowledge but execution. The documented rules have not been formalized into rewrite notation, compiled into transducers, or composed into a verifiable pipeline.

This study addresses that gap by building the first executable G2P system for Meranaw. The three themes map to the research objectives: the phonological rules are synthesized from the literature (Objective 1), formalized into rewrite notation (Objective 2), implemented as an integrated finite-state transducer pipeline (Objective 3), and evaluated against reference transcriptions (Objective 4).

#bibliography-guard()

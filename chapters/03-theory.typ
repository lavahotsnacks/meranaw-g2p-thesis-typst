#import "../lib/chapter-setup.typ": apply-setup, apply-standalone, bibliography-guard
#import "../lib/conceptual-framework.typ": g2p-framework

#apply-setup()
#show: body => apply-standalone(body)

#context { state("ch-number").update(3) }
#counter(heading).update(2)

= Theoretical Framework

This chapter presents the finite-state transducer theory that underpins the G2P system (3.1--3.4), explains why FSTs are appropriate for Meranaw (3.5), and maps the theoretical principles to the study's design through the conceptual framework (3.6).

== Finite-State Transducers

A finite-state transducer (FST) maps one sequence of symbols to another @mohri_finite-state_1997. Each transition reads an input symbol and writes an output symbol. A path through the transducer from a start state to a final state produces a complete input-output pair: a G2P transducer might read "cats" and write "/kæts/".

The mapping between an input language and an output language is a regular relation: it can be computed with a fixed amount of memory. The transducer tracks only which state it is in, never the full input history. Computation time depends only on input length, not transducer size @mohri_finite-state_1997.

A weighted FST assigns a numerical score to each transition @allauzen_openfst_2007. Weights may encode probabilities, penalties, or any quantity accumulating along a path @mohri_weighted_2002. Scores come from a semiring (a set of values with two operations): one for combining along a path, one for choosing between paths. For deterministic G2P, the tropical semiring is used: minimum for choosing, addition for combining. Each valid path has cost zero; all others have infinite cost. The transducer finds the unique correct output or, when multiple outputs exist, the lowest-cost one.

=== Regular Relations and Composition

Regular relations are closed under composition: composing two FSTs produces another FST @mohri_finite-state_1997. If the first maps I to M and the second maps M to O, the composed transducer maps I to O directly. The intermediate form M vanishes: the composed machine encodes both steps in a single pass. Any cascade of transducers can collapse into one, and the result is never more complex than the inputs.

Composition uses a state-pair construction @mohri_weighted_2002: for each state pair from the two input FSTs, the composed machine has a combined state. A transition exists where both FSTs share the same intermediate symbol. #cite(<mohri_weighted_2002>, form: "author") describe composition as "the transducer operation for combining different levels of representation" (p. 73).

In a G2P pipeline, composition chains rule phases together. Without composition, each phase produces a separate intermediate string. With composition, the entire cascade becomes one transducer.

=== Compiling Phonological Rules into FSTs

#cite(<kaplan_regular_1994>, form: "author") proved that an ordered set of context-sensitive rewrite rules defines a regular relation and can be modeled by an FST. Rules fire in sequence: each rule's input is the output of the previous one. A context-sensitive rule takes the form "change X to Y when X appears between L and R": it applies only where the context matches, not everywhere. They wrote: "a single finite-state transducer whose behavior simulates the whole set can therefore be constructed by composing the transducers corresponding to the individual rules" (p. 331). This proof establishes that any set of phonological rewrite rules, regardless of complexity, can compile into one FST.

Their example uses two rules for an abstract nasal N. Rule 1 changes N to m before labial consonants (p, b, m). Rule 2 changes remaining N to n @kaplan_regular_1994. Applied in order, N before labials becomes m, elsewhere becomes n. Reversed, N becomes n everywhere and Rule 1 never fires. The ordering matters. Composing the two transducers produces one machine that handles both cases correctly in a single pass, matching sequential application exactly.

#cite(<karttunen_replace_1995>, form: "author") defined a general "replace operator" that compiles rewrite rules directly into FSTs. A rule takes the form `α → β / λ _ ρ` (α is the target, β the replacement, λ the left context, ρ the right context). The operator uses six steps: markers bracket the target (InsertBrackets), are constrained to appear within the specified contexts (ConstrainBrackets, LeftContext, RightContext), trigger replacement (Replace), and are removed from output (RemoveBrackets). Together these steps ensure the rule applies precisely where the context matches and nowhere else. Four orientations control behavior. The upward orientation applies all replacements at once. Right and left orientations apply directionally, modeling processes like vowel harmony (p. 21). Karttunen notes the operator is a "close relative" of the rewrite operator in @kaplan_regular_1994. It is the direct algorithmic predecessor of cdrewrite, the function Pynini supplies for compiling rules in this study.

=== FST Software Libraries

OpenFst @allauzen_openfst_2007 is a C++ library providing weighted FST representations and over twenty-five operations (composition, determinization, minimization, shortest path, inversion, projection, union, concatenation, Kleene closure). It supports boolean, probability, log, tropical, and string semirings. Lazy evaluation means transducers are built incrementally: states and transitions are created only when visited during traversal. If only part of a transducer is explored, the rest costs no memory.

Pynini @gorman_pynini_2016 extends OpenFst with Python bindings and grammar compilation functions. `cdrewrite` compiles context-dependent rewrite rules into FSTs. `string_map` builds compact prefix-tree representations of pronunciation lexicons from tab-separated files. `optimize` removes epsilon transitions, merges identical arcs, makes the transducer deterministic, and finds the smallest equivalent machine. @gorman_pynini_2016 note: "Pynini takes advantage of Python's substantial standard library, expressive syntax, and tools for debugging, linting, and interactive development" (p. 76). Pynini was chosen because its compilation functions translate linguist-friendly rule files (YAML, TSV) into executable FSTs without raw finite-state code.

== FSTs for Meranaw G2P

The language requires cascading rule order: one rule must finish before the next starts because the output of the first changes what the second sees. Digraph mapping must complete before glottal resolution. Expanding a circumflex vowel (e.g., â to aʔ) creates new vowel adjacencies invisible in the original orthography. If hiatus ran before glottal resolution, it would miss these adjacencies. Composition enforces the order mathematically: each phase compiles into its own FST, and composing them in sequence ensures the cascade applies as defined @lobel_maranao_2009 @lobel_maranao_2011.

`cdrewrite` handles context-sensitivity through left and right context specifications. A rule like "â resolves to aʔ at the end of a word" uses an explicit right context. Rules like "insert w between o and a" use explicit left and right contexts. The function applies the rule only where the contexts match, unlike simple string replacement.

The gap is domain-specific: Meranaw's documented phonological rules @lobel_maranao_2009 @lobel_maranao_2011 have not been formalized into an executable FST pipeline. Prose descriptions cannot be executed by a computer.

== Conceptual Framework

#figure(
  caption: [Conceptual framework for the Meranaw G2P system, organized as an extended context-input-process-output (CIPO) model. The framework maps the four specific objectives (O1--O4) to system components. Solid arrows represent data flow; the dashed arrow represents the evaluation feedback loop.],
  g2p-framework(),
)

The conceptual framework in Figure 3.1 follows the input-process-output (IPO) model, extended with context and evaluation. The framework rests on the result of @kaplan_regular_1994: an ordered set of context-sensitive rewrite rules defines a regular relation. The G2P mapping from Meranaw text to phonemic transcription is therefore a regular relation.

The context (Objective 1) consists of three knowledge sources: published phonological descriptions of Meranaw, a digitized Meranaw lexicon, and a native-speaker expert validator. These supply the linguistic knowledge that the process formalizes and the evaluation validates against.

The input is a Meranaw word in the modern Meranaw orthography. The process (Objectives 2 and 3) formalizes linguistic descriptions into executable rewrite rules and compiles them into a composed FST. The output is a deterministic IPA phonemic transcription.

The evaluation (Objective 4) compares the system's output against a stratified gold standard validated by an expert. Errors are classified by type, and corrections feed back into the process without engine code changes (shown as a dashed arrow in Figure 3.1).

The theoretical principles in this chapter establish that FST-based G2P is both theoretically feasible and practically implementable for Meranaw. Chapter 4 describes how these principles were translated into a working system.

#bibliography-guard()

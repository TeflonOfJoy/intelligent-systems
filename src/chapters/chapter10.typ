#import "@preview/frame-it:1.2.0": *

#let (
  theorem,
  proposition,
  lemma,
  corollary,
  definition,
  example,
  remark,
  note,
  exercise,
  algorithm,
  claim,
  axiom
) = frames(
  theorem: ("Theorem", rgb("#c5283d")),
  proposition: ("Proposition", rgb("#96aee1")),
  lemma: ("Lemma", rgb("#90c6b7")),
  corollary: ("Corollary", rgb("#c34dd1")),
  definition: ("Definition", rgb("#ff851b")),
  example: ("Example", rgb("#8dc159")),
  remark: ("Remark", rgb("#797979")),
  note: ("Note", rgb("#797979")),
  exercise: ("Exercise", rgb("#68b3ff")),
  algorithm: ("Algorithm", rgb("#9b64b4")),
  claim: ("Claim", rgb("#4a9952")),
  axiom: ("Axiom", rgb("#82c2e1"))
)

#show: frame-style(styles.boxy)

= Propositional Logic

The syntax of propositional logic defines the allowable sentences. The *atomic sentences* consist of a single proposition symbol, *Complex sentences* are constructed from simpler sentences, using parentheses and operators called logical connectives.

There are two proposition symbols with fixed meanings: True is the always-true proposition and False is the always-false proposition.

There are five connectives in common use: 

- not $not$
- and $and$
- or $or$
- implies $arrow.r.double$
- if and only if $arrow.l.r.double.long$

#figure(image("../img/6153669a-f5ff-4e2d-879a-51fd9ff47265.png"))

This it the knowledge base of an hypothetical system, If I then consider the sentence: $"PIOVE" and "VENTO"$ can I say if it’s true or false? No, the knowledge base is not sufficient

== Model Checking

*Sentences*: composed by a finite set of symbols 

With $n$ propositional symbols we can construct $2^n$ models, if the knowledge base $\KB$ grows the number of models to verify will grow exponentially

Model checking works but is not optimal, an alternative is verifying the logical entailment without having to enumerate all the possible models.

How? Using inference, it allows more efficient proofs

#figure(image("../img/Untitled_Notebook-2.jpg"))

== Deduction theorem

#theorem[Theorem][For any sentences R and Q, $R models Q$ if and only if the sentence ($R arrow.r.double Q$) is valid or a tautology.]

How can I know if $R arrow.r.double Q$ is valid?

Let us assume that $R arrow.r.double Q$ is a tautology, then  $not(R arrow.r.double Q)$ must be a contradiction

$
  not(R arrow.r.double Q) equiv not(not R or Q) equiv R and not Q
$

We can thus prove that KB logically entails S if we can prove that $\KB and not S$ is a contradiction

To prove a contradiction we will use inference rules

== Proof by resolution

The resolution rule is the one that yields a complete inference algorithm when coupled with any complete search algorithm

#figure(image("../img/Untitled Notebook-2.jpg.png"))

To apply the resolution rule it is necessary for the knowledge base to be in what we call conjunctive normal form or *CNF.*

Where the propositional logic is reduced to one where a sentence can be expressed as with only $not$ and $or$

Any KB can be translated to an equivalent KB that is in CNF, we now describe a procedure for converting to CNF:

$
"Grammar for CNF" cases(
  "CNFSentence" arrow.r "Clause" and ... and "Clause"_n,
  "Clause" arrow.r "Literal" or ... or "Literal"_n,
  "Literal" arrow.r "Symbol" divides  not "Symbol"
)
$

1. Eliminate bi-implications $S_1 arrow.l.r.double.long S_2 equiv S_1 arrow.r.double S_2 \ \land S_2 arrow.r.double S_1$
2. Eliminate implications $S_1 arrow.r.double S_2 equiv not S_1 or S_2$
3. CNF requires $not$ to appear only in literals so we need to “move  $not$ inwards” by repeatedly applying De Morgan rules

We will now translate to CNF the knowledge base introduced in the previous lecture

#figure(image("../img/Untitled_Notebook-3.jpg", height: 60%))

== Ground resolution theorem

If a set of clauses is unsatisfiable, then the resolution closure of those clauses contains the empty clause.

#figure(image("../img/ground-theorem.jpg"))

#figure(image("../img/wind.png"))

== Modus Ponens

A type of reasoning that is much more natural from a human point of view but cannot be applied to any KB

Modus Ponens can only be applied to a KB that is made of Horn clauses ( a subset of clauses )

#proposition[Proposition][A Horn clause is a disjunction of literals of which at most one is positive]

$"Are horn clauses:" \ not B \ not B or C \ not A or not B or C$

$"Are not horn clauses:" \ A or B \ not A or B or C$

Every horn clause can be transformed to an implication $not B or C arrow.r B arrow.r.double C$

The left part of a horn clause is called the *body* while the right part is called the *head*

The true element of a horn clause such as $C$ is called a *fact*

== Reasoning strategies

Using Modus Ponens we can realize two inference algorithms:

- Forward-chaining
- Backward-chaining

Both are very efficient in their execution, example: forward-chaining has a linear complexity equal to the number of horn clauses that make up the KB

This type of reasoning is constrained: we have to prove if a certain Q is true or not with a given KB and some premises or facts.

The KB is only made of definite horn clauses, a horn clause is definite when it contains *exactly one* positive literal

*Forward chaining* is an example of the general concept of data-driven reasoning: reasoning in which the focus of attention starts with the known data

#figure(image("../img/forward-chaining.jpg", height: 70%))

Every implication is used only once, if more than one implication can be used they will be utilized concurrently since the algorithm does not know which one could prove the goal state

And since every implication can be used only once its temporal complexity will be calculated on the number of implication used and will be linear: $O(n)$

If the algorithm runs out of possible implications before Q appears as a fact

#figure(image("../img/backward-chaining.png"))

*Backward chaining* also works on definite horn clauses, but is instead a form of goal-directed reasoning: it is useful for answering specific questions such as “What shall I do now?” and “Where are my keys?”

Often, the cost of backward chaining is much less than linear in the size of the knowledge base, because the process touches only relevant facts.

Types of logic: 

- Chronological
- Epistemic
- Deontic
- Three value
- Fuzzy

Aside from Fuzzy these are all forms of first order logic
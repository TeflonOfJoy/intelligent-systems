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

= First Order Logic

Concerns itself with the representation of relations or properties and is more expressive compared to propositional logic

#figure(image("../img/fol.jpg"))

#figure(image("../img/fol2.png"))

#figure(image("../img/fol3.png"))

#figure(image("../img/fol4.jpg"))

The labels we chose for an individual or a relation are completely irrelevant, what matters is the interpretation (the mapping between label and individual or relation represented)

Generally Model Checking in first order logic is impossible, as in there are domains where the number of models is infinite this happens because functions can be recursive

So in first order logic it is then necessary to use inference to produce some reasoning

In first order logic variables can exist only in the scope of a quantifier, there are two: universal and existential

I can expand a universal quantifier as a conjunction of sentences that contains all the possible values for the constants in the domain

#figure(image("../img/fol5.jpg"))

And by the same logic I can also expand an existential quantifier but as a disjunction instead

#figure(image("../img/fol6.jpg"))

We can have more than one quantifier in a sentence, the order of two nested quantifiers of the same type is irrelevant

However when they are different the order becomes crucial

#figure(image("../img/fol7.jpg"))

#figure(image("../img/fol8.png"))

This is an example of a *complex sentence*

== Database semantics

Database semantics makes three assumptions

- the *unique-names assumption*: every constant symbol refer to a distinct object
- the *closed-world assumption*: atomic sentences not known to be true are in fact false
- *domain closure*: each model contains no more domain elements than those named by the constant symbols

Database semantics is also used in logic programming systems such as PROLOG

== Queries in first order logic

There are two types of queries:

- ASK(KB, KING(John))  Ground → TRUE or FALSE
- ASK(KB, KING(x)) Variable → $ exists x  "KING(x)"$ TRUE or FALSE? x = ?

#figure(image("../img/substitution.jpg"))

#claim[Claim][Substitutions are used to ground sentences
]

#figure(image("../img/universal.jpg"))

When modifying a KB through using the Existential instantiation rule, the new KB will be different than the old, in particular we say that: KB new is satisfiable only if KB old was

== Herbrand theorem

#theorem[Theorem][If a sentence is the entailment of a KB FOL then starting from KB LP there exists a finite proof for it]

Or: a sentence S  containing only existential quantifiers is provable (valid) in first-order logic if and only if a disjunction composed of substitution instances of the quantifier-free sub-sentence of S is a tautology prepositionally derivable)

This is why we say FOL is semi-satisfiable

#figure(image("../img/herbrand.png"))

#claim[Claim][Propositional Logic is inefficient]
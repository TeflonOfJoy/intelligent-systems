#import "@preview/frame-it:1.2.0": *
#import "@preview/curryst:0.5.1": rule, prooftree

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

= Knowledge representation

Knowledge representation + Automatic reasoning

Tautology: if every “A” is a “B” and every “B” satisfies “P” then every “A” must also satisfy “P” → General reasoning schema

1. To standardize the assertions I need a knowledge representation language
2. I need reasoning rules that allow me to arrive to a → conclusion
3. I need an algorithm that knows how to utilize the rules and assertions expressed in the chosen language, and can thus arrive to a conclusion

== Different types of reasoning

- Deductive: the most frequently used by people (i.e Sherlock Holmes)
- Inductive: the most frequently used in machine learning (starts from data and induces from it regularities)
- Causal: used to find the effects of given actions
- Abductive: used to find the causes of some given effects
- Chronological: develops on the temporal dimension
- Deontic: Rules/Norms

== _Knowledge $eq.not$ Information $eq.not$ Data_

*Data:* perceived by sensors and meaningless

*Information:* known element extracted from the data, oriented to the problem that we want to solve

*Knowledge:* relations that bind information

The knowledge base is bound to change with time, the initial knowledge is called *background knowledge*

We can imagine multiple agents with their own background knowledge $\KB_o$ and with every experience that knowledge base grows $\KB_o+"PERC"(0)=\KB_1$

On the basis of $\KB_1$ the agent will decide on a certain action, it will then use the knowledge of having chosen that action to enrich the knowledge base $\KB_1+"ACTION"(0)=\KB_2$

== Declarative representation

The declarative approach is one where the programs express the logic of a computation but not the control stream

Logical approaches:

- Model
- Logical entailment
- Inference
- Inference algorithm

=== Model

A model can represent a “possible world”

Example: is the sentence $x+y=4$ true? Depends on the model

The model expresses the knowledge necessary to derive a conclusion: $x=1,y=3$ is a model $m_1$ that would make our sentence true, there are multiple models and not every one of them can make our sentence true.

We generally say $"m is a model of " alpha " or m satisfies "alpha$ when the sentence $alpha$ is true in model $m$

=== Logical entailment

Logical entailment is a relation between two sentences, the idea that a sentence *follows logically* from another sentence

In mathematical notation we write $A models B$ to mean that the sentence A entails the sentence B, this true when $forall m " that would make A true, m makes B true as well"$

A logical entailment has a direction, it can be true from A to B but this does not imply $B models A$

In a logical entailment it is always true that $"if " A models B " then" A subset B$, using the notation just introduced, we can write:

#lemma[Lemma][$A models B " if and only if " m(A) subset.eq m(B)$]

#figure(image("../img/Untitled_Notebook.pdf"))

\
\

Equivalence: $A equiv B " if and only if " A models B and B models A$

Validity: A is valid when it’s true in every model (i.e $"TRUE"$, $Q or not Q$), valid sentences are also known as tautologies, they are *necessarily* true

Contradiction: The opposite of a tautology is a contradiction, A is false in every model (i.e. $"FALSE"$, $Q and not Q$), A is then unsatisfiable

Satisfiable: A is satisfiable when $exists m "that makes it true"$

CSP → searching for a model that makes every constraint true

=== Inference

An elaboration of the knowledge base that relies only on the syntax (on the form of the sentence)

$
  "MAN"(X) arrow.r.double "MORTAL"(X) \
  "MAN(SOCRATES)" arrow.r.double "MORTAL(SOCRATES)"
$

We assume that the premises are true, and the fact that we assume that allows us to come to a conclusion

In mathematical notation we write $K\B tack.r F$ to mean that we can derive the sentence F from the knowledge base KB applying some inference "rules"

The best-known rule is called Modus Ponens and is written

#align(center)[
  #prooftree(
    rule($beta$, $alpha arrow.r.double beta$, $alpha$)
  )
]

=== Inference algorithm

#figure(image("../img/Untitled Notebook-3.jpg.png"))
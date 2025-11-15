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

= Inference rules lifting

Lifting means writing a version of inference rules that is adapted to work with FOL, we will study directly two inference rules in first order logic

== Generalized Modus Ponens

Generalized Modus Ponens is a lifted version of Modus Ponens (it raises Modus Ponens from ground propositional logic to first-order logic)

#align(center)[
  #prooftree(
    rule($"SUBST"(theta, q)$, $p'_1, p'_2, dots, p'_n$, $(p_1 and p_2 and dots and p_n arrow.r.double q)$)
  )
]

#example[Example][
  #align(center)[
    #prooftree(
      rule($"EVIL"("John")$, text(fill: orange)[$"KING"("John")$], text(fill: purple)[$"GREEDY"(y)$], $(text(fill: #rgb("#ff851b"), "KING"(x)) and text(fill: #rgb("#b10dc9"), "GREEDY"(x)) arrow.r.double "EVIL"(x))$)
    )
  ]
  
  $theta = {x slash "John", y slash "John"} arrow.r "KING"("John")  "GREEDY"("John")$
]

This is a type of deduction reasoning that goes from general $arrow.r$ specific

Lifted inference rules require finding substitutions that make different logical expressions look identical

This process we use to find a substitution $theta$ is called *Unification* and is carried through what we call Unification algorithms

This simple UNIFY algorithm takes two sentences and returns a unifier for them if one exists:

$
"UNIFY"("Knows"("John", x), "Knows"("John", "Richards")) = {x slash "Richards"}
$

$
"UNIFY"("Knows"("John", x), "Knows"(y, "Richards")) = {x slash "Richards", y slash "John"}
$

$
"UNIFY"("Knows"("John", x), "Knows"(y, "Mother"(y))) = {y slash "John", x slash "Mother"("John")}
$

$
"UNIFY"("Knows"("John", x), "Knows"(x, "Richards")) = "Impossible"
$

With $"UNIFY"(p, q) = theta$ where $"SUBST"(theta, p) = "SUBST"(theta, q)$

This rule is applied to a KB with FOL horn clauses, there are multiple types of horn clauses in FOL:

- $forall x "F"(x) "AVID"(x)$: Universal quantifier
- $"F"("const") "AVID"("John")$: Fact(Ground)
- $"King"(x) and "Avid"(x) arrow.r.double "Evil"(x)$ the antecedent has more than one positive literal but the result only 1

The variables are all universally quantified

=== Example

#note[Crime Problem][
  *Knowing that the law says it is a crime for a store to sell alcohol to a minor, and knowing that Mark is a minor, owns beer, and that such beer was sold to him by the convenience store called "7-Eleven" prove that the convenience store committed a crime*
]

The first thing we do is identify the constants in the domain:

- Mark
- 7-Eleven

What are the predicates? This is subjective and each property is subject to interpretation:

- SELLS(x,y,z) can be interpreted as: x sold y to z
- STORE(x) can be interpreted as: x is a store
- CONVENIENCE(x) can be interpreted as: x is a convenience store

In this domain we identified the following properties:

- Store
- Sells
- Alcohol
- Owns
- Beer
- Convenience store
- Crime

Let us then construct the following implications:

*Store x has committed a crime*

$"STORE"(x) and "SELLS"(x,y,z) and "ALCOHOL"(y) and "MINOR"(z) arrow.r.double "REUS"(x)$

*Mark owns a beer*

This one is a bit more complicated, for example: $exists x "OWNS"("Mark",x) and "BEER"(x)$ is not appropriate for generalized modus ponens but we can transform it with an existential instantiation:

$"OWNS"("Mark",B) and "BEER"(B)$ where B is the Skolem constant

Then both $"OWNS"("Mark",B)$ and $"BEER"(B)$ become facts

Let's now formalize this in a KB:

$
"STORE"(x) and "SELLS"(x,y,z) and "ALCOHOL"(y) and "MINOR"(z) arrow.r.double "REUS"(x)
$

$
"OWNS"("Mark", B)
$

$
"BEER"(B)
$

$
"OWNS"("Mark", x) and "BEER"(x) arrow.r.double "SELLS"("7-Eleven", x, "Mark")
$

$
"BEER"(x) arrow.r.double "ALCOHOL"(x)
$

$
"CONVENIENCE"("7-Eleven")
$

$
"CONVENIENCE"(x) arrow.r.double "STORE"(x)
$

$
"MINOR"("Mark")
$

We call a knowledge base without functions like the one above a *datalog*

We will now apply Forward Chaining in FOL

#note[Note][
  When a variable (e.g., *x*) appears in different clauses, it should be treated as a separate variable in each clause. This is because each clause operates in its own context, and the same name in different clauses refers to different entities. Normally, distinct variable names would be used to reflect this, but for simplicity, we reuse the same variable name across clauses.
]

In propositional forward chaining, we add facts directly to the knowledge base (KB) as we discover them. However, in First-Order Logic (FOL), we can't use the same approach.

For example, if we have two facts like *BROTHER(John, x)* and *BROTHER(John, y)*, in propositional logic, we would simply add both facts to the KB. In FOL, however, we only add a fact if it's *not redundant*—meaning the fact is not already in the KB, and it's not just a renaming of an existing fact.

$"Data"("facts") arrow.r.double "Goal"$

12.6, 12.7, 12.10 and 12.12 are facts, the goal is to prove REUS(7-Eleven)

$
"OWNS"("Mark", B)
$

$
"BEER"(B)
$

$
"OWNS"("Mark", x) and "BEER"(x) arrow.r.double "SELLS"("7-Eleven", x, "Mark")
$

We have to see if we can unify OWNS(Mark,B) and OWNS(Mark,x) on one side and BEER(B) and BEER(x) on the other

This is indeed possible with $theta = {x slash B}$ and it results in a new knowledge element SELLS(7-Eleven,B,Mark)

Doing this again with 12.7 and 12.9 and $theta = {x slash B}$ we conclude ALCOHOL(B)

With 12.10 and 12.11 with $theta = {x slash "7-Eleven"}$ we conclude STORE(7-Eleven)

We now have all the elements needed to utilize 12.5

$
"STORE"(x) and "SELLS"(x,y,z) and "ALCOHOL"(y) and "MINOR"(z) arrow.r.double "REUS"(x)
$

$
arrow.b
$

$
"STORE"("7-Eleven") and "SELLS"("7-Eleven",B,"Mark") \ and "ALCOHOL"(B) and "MINOR"("Mark") arrow.r.double "REUS"("7-Eleven")
$

With $theta = {x slash "7-Eleven", y slash B, z slash "Mark"}$ we have proven $"REUS"("7-Eleven")$ is true (not in general but for this theta)

We can say that forward chaining utilizing GMP is always correct inference algorithm and complete if and only if the KB is datalog

If instead the KB contains functions the algorithm cannot terminate if the goal is not logical entailment of KB

This is because first order logic is semi-decidable

As we have applied Forward chaining we can likewise use Backward chaining

$"Goal" arrow.r.double "Data"$

We must ask when can i prove REUS(7-Eleven)? Only when we have proved:

- STORE(7-Eleven)
- SELLS(7-Eleven,y,z)
- ALCOHOL(y)
- MINOR(z)

== Proof by resolution

This is the second inference rule we can use, it's a type of refutation reasoning and the KB must be in conjunctive normal form (CNF)

How can we transform a FOL KB in CNF?

Example: $forall x[forall y  "Animal"(y) arrow.r.double "Loves"(x,y)] arrow.r.double [exists y  "Loves"(y,x)]$ (All people that love animals are loved by someone)

We must take the following steps:

1. Remove all implications
    
    $forall x not[forall y "Animal"(y) arrow.r.double "Loves"(x,y)] or [exists y  "Loves"(y,x)] arrow.r forall x  not[forall y  not "Animal"(y) or "Loves"(x,y)] or [exists y  "Loves"(y,x)]$
    
2. Move the negations (Note: remember that $forall equiv not exists$ )
    
    $forall x  [exists y  "Animal"(y) and not "Loves"(x,y)] or [dots]$
    
3. Standardize the variables
    
    $forall x  [exists y  "Animal"(y) and not "Loves"(x,y)] or [exists z  "Loves"(z,x)]$
    
4. Skolemization - remove the existential quantifier
    
    $forall x  exists y  "Loves"(x,y) arrow.r forall x  "Loves"(x,Q(x))$
    
    $forall x_1, dots, x_n  exists y  P(x_1, dots, x_n,y) arrow.r forall x_1, dots, x_n  P(x_1, dots, x_n, F_s(x_1, dots, x_n))$
    
    Skolem functions are only used when an Existential quantifier is surrounded by an Universal quantifier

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

= Constraint Satisfaction Problems

The assignment of every variable has to be consistent with the constraints of the CSP

We start with an empty assignment for the starting state.

Different types of CSP:

- Discrete and Finite Domain: the domains of the variables are finite and enumerable  (i.e. Australia CSP)
- Discrete and Infinite Domain: the domains of the variables are infinite, the constraints are represented by using specific language.
    
    Let’s say I have an activity that has to start after 5 days from the one before it: $A_1+5 lt A_2$
    
- Continuous Domain: The constraints are represented by linear inequalities that represent convex regions

Different types of constraints:

- Unary: the simplest form that has 1 variable with 1 constant. (i.e age ≥ 18)
- Binary: they contain two variables, we already saw them in the Australia CSP (i.e WA $eq.not$ NT)
- Many Variables (more than 3): An example problem of this tipe is $"ALLDIFFERENT" (x_1,x_2,...,x_n)$ where every variable has to have a different value from all the others.
    
    One game that can be thought as $"ALLDIFFERENT"$ is Sudoku
    
    $"ATMOST" (n,a_1,...,a_k)$ where the sum of every variable has to be at most n

== Cryptarithmetic

For this see Appendix A.

== State representation

Representing the states requires to make decisions on:

- Which variables?
- Which domain?
- Which constraints?

Different answers will formalize different CSP!

== 8 Queens Problem

We will see two different formalization for the 8 queens problem and their implications in terms of time complexity 

The decisions on how we will represent the problem for each formalization will have an impact on the feasibility of the CSP 

We will use a brute force strategy: Generate And Test (G-A-T)

WHILE(!SOLUTION)

1. Generate a casual assignment
2. Verify its consistency
    1. If yes end
    2. if no continue

#figure(image("../img/8-queens.pdf"))
#figure(image("../img/8-queens.pdf", page: 2))
#figure(image("../img/8-queens.pdf", page: 3))
#figure(image("../img/8-queens2.jpg"))

== Backtracking Depth First Search

Due to the commutative property of a CSP, backtracking depth first search becomes the best search algorithm for this kind of problems.

CSP tend to have a limited depth but a very wide Breadth

#figure(image("../img/bdfs.png"))

== Interleaving Search and Inference in CSP

Inference typically means propagating knowledge, through the verification of some local properties

One of the simplest form of inference is called **forward-checking,** the 3 basic properties are:

- Node consistency
- Arc consistency
- Path consistency

Node Consistency is the property of a CSP that tells us that all unary constraints are respected

Arc Consistency is the property that tells us if every arc of the CSP is Arc Consistent

What is an Arc? A constraint is by default a bidirectional bond, the connection between two variables can however be seen as the sum of two arcs going in the opposite directions.

#figure(image("../img/Intelligent Systems-04.jpg"))
#figure(image("../img/Intelligent Systems-05.jpg"))
#figure(image("../img/Intelligent Systems-06.jpg.png"))
#figure(image("../img/Intelligent Systems-07.jpg"))
#figure(image("../img/Intelligent Systems-08.jpg"))
#figure(image("../img/CSP_Age_BLIND.png"))

== AC-3

The AC-3 algorithm is the most popular algorithm to enforce arc consistency

A CSP with binary constraints has at most $n^2$ arcs so the where n is the number of variables, so the temporal complexity of AC-3 is $O(n^2d^3)$ where d is the maximum number of values for a variable

#figure(image("../img/Intelligent Systems-09.jpg"))
#figure(image("../img/Intelligent Systems-10.jpg"))
#figure(image("../img/Intelligent Systems-11.jpg"))

== Consistency

=== Path Consistency

A stronger property than Arc Consistency, that works with triples of variables

A couple of variables is consistent in respect to $Z\neq x,y$  when for every possible  assignment of x and y consistent with the constraint $c_1$ exists an assignment of  $Z$ consistent in respect to  $c_2$  and  $c_3$

#figure(image("../img/Intelligent Systems-12.jpg"))

=== K-consistency

Node, Arc and Path consistency are all cases of what we call k-consistency, specifically:

- Node consistency, k = 1
- Arc consistency, k = 2
- Path consistency, k = 3

A CSP is k-consistent if for any set of k − 1 variables and for any consistent assignment to those variables,
a consistent value can always be assigned to any k-th variable.

A CSP is *strongly k-consistent* if it is k-consistent and is also (k − 1)-consistent, (k − 2)-consistent, . . . all the way down to 1-consistent.

It was proven that if a CSP is *strongly k-consistent*, it is then possible to find a solution while never backtracking.

The time complexity will then be $O(\nd)$

#figure(image("../img/csp-k-consistency-diagram.svg"))

#remark[Remark][One CSP can have multiple types of consistencies for different parts of it]

== Backjumping

Backjumping is a type of backtracking that can be described as “chronological” backtracking, because the most recent decision point is revisited first.

*Conflict set:* a partial consistent assignment that impedes the finding of a consistent assignment  for a X variables that is still unassigned

A conflict set can be minimal when: if removing one of its elements you do not obtain another conflict set.

Forward checking can be used to supply the conflict set

Backjumping is the best algorithm in terms of time complexity for this kid of problems

#figure(image("../img/Intelligent Systems-13.jpg"))

#figure(image("../img/Intelligent Systems-14.jpg"))

#figure(image("../img/Intelligent Systems-15.jpg"))
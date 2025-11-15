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

= Heuristics

$angle.l i, f_s, t_o, f_c angle.r + h(n)$ State space

$f(n)=g(n)+h(n)$

$g(n) arrow.r "cost estimate from i to n"$

$h(n) arrow.r "cost estimate from n to goal"$

$f(n) arrow.r "cost estimate from i to goal passing through n"$

What happens if $h(n)$ is a constant? i.e $h(n)=1$ 

- It could be admissible in certain cases if we only look at the optimality $forall n wide h(n) <= h^*(n)$
- However optimality is not sufficient for an heuristic function it should always be informative, it should allow a ranking of the solutions, as every heuristic function that just returns a constant cannot allow a ranking it is not informative and is thus not admissible

Heuristic functions can be admissible but can also be consistent (a slightly stronger property)

A-star is optimal when:

Tree: cost > 0 + h is admissible

Graph: cost > 0 + h is consistent

A-star is optimally efficient when it's proven that there are no alternative optimal algorithms expanding a lower number of nodes

The chosen heuristic has a strong impact on the time it takes to find a solution

== Heuristic functions

In general for every problem p there are a multitude of heuristics h.

Choosing a good heuristic can allow us to use it to solve many instances of the same problem.

We can see this in the 8-puzzle, ordinarily an extensive tree search for it contains $3^(22)$ nodes.

=== Study of admissible heuristics

We need to confront multiple heuristics to find the most suitable.

- $h_1(n)$ : number of misplaced tiles
- $h_2(n)$ : the Manhattan distance (the sum of the distances of the tiles from their goal positions. Because tiles cannot move along diagonals, the distance is the sum of the horizontal and vertical distances.)

$h_1(n) = 8 wide "and" wide h_2(n)=18$ how can we evaluate them?

==== "Theoretical" evaluation

Let's assume $h_1(n)$ and $h_2(n)$ are both admissible

If i can prove that for all n $h_2(n)$ always returns values higher than $h_1(n)$ we say that $h_2(n)$ is dominant, which means that it is more informative because it's the closest to the real cost $h^*(n)$

$forall n wide h_1(n) <= h_2(n) <= h^*(n)$

What can we do when neither $h_1(n)$ or $h_2(n)$ is not dominant?

If $h_1(n)$ and $h_2(n)$ are admissible but $h_1(n)$ does not dominate $h_2(n)$ and $h_2(n)$ does not dominate $h_1(n)$, then I can construct an heuristic function $h_3$ that uses them both

$h_3(n)=max(h_1(n),h_2(n))$

==== "Experimental" evaluation

Let's assume we developed a family of search problems (for example different instances of the 8-puzzle where the depth d of the solution is variable)

We construct a set of problems where there is a climbing in difficulty

We then apply a-star with $h_1(n)$ once and a-star with $h_2(n)$ once

This creates trees with different breadths, we can have a tree with $N_(h_1(n))$ nodes and on the same problem have another tree with $N_(h_2(n))$ nodes, the tree with the smaller number of nodes is better $N_(h_1(n))>N_(h_2(n))$

This is called effective branching factor b-star.

b-star: branching factor of a uniform tree of depth d that contains N+1 nodes

$b^* = root(d, n)$

The ideal $b^*$ is 1, impossible to attain but we can conclude that the closer $b^*$ is to 1 the better is the heuristic

Comparison between ID and $A^*$ with $h_1(n)$ and $h_2(n)$

Search cost

#table(
  columns: 4,
  align: center,
  [d], [ID], [$A^* wide h_1(n)$], [$A^* wide h_2(n)$],
  [2], [10], [6], [6],
  [4], [112], [13], [12],
  [...], [...], [...], [...],
  [8], [6384], [39], [25],
  [...], [...], [...], [...],
  [12 (max of ID)], [3+ million nodes], [227], [73],
  [...], [...], [...], [...],
  [24], [undefined], [39135], [1641]
)

Effective branching factor

#table(
  columns: 4,
  align: center,
  [d], [ID], [$A^* wide h_1(n)$], [$A^* wide h_2(n)$],
  [2], [], [], [],
  [4], [], [], [],
  [...], [...], [...], [...],
  [8], [], [], [],
  [...], [...], [...], [...],
  [12 (max of ID)], [2.78], [1.42], [1.24],
  [...], [...], [...], [...],
  [24], [undefined], [1.48], [1.26]

)
#note[Note][This course will not delve too much into the field of heuristics and its intricacies however if you're interested in the bibliography you can find a reading recommendation @pearl1984heuristics]

To find heuristics I must relax the bounds of the problem at hand

Example: in the 8-puzzle we can relax the bound of having to slide tiles, like using a straight line distance that would not be possible normally 

There are algorithms that are used for constructing heuristics:

Absolver II : can receive a description of a problem and re elaborate it to construct admissible heuristics

It found the first admissible heuristic for the Rubik problem, it found the best heuristic for the 8-puzzle

Variants of A-star:

- RBFS : recursive best-first search (uses depth first search without backtracking)

== Adversary search strategies

Type of problems we encountered until now:

- Static problems
- Mono-agent
- Deterministic

What we will see:

- Static problems
- Two agents, both have their own goals however the goals are in conflict with each other
- Competitive environments

This is most seen in games, there are two types of games:

- Perfect information: every information necessary to decision making in available to all players
- Imperfect information: only partial information is available

Games are influenced both by Information provided to the players and Consequences of the actions of the players

#table(
  columns: 3,
  align: center,
  [], [Perfect information], [Imperfect information],
  [Deterministic], [Chess, checkers, Tic-tac-toe], [Mastermind],
  [Stochastic], [Monopoly], [Poker, RisiKo]
)

We will only consider turn based games
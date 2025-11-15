#import "@preview/lovelace:0.3.0": *

= Problem solving

A problem solving agent is an agent that plans ahead and considers which sequence of actions to take to form a path to a goal state

== Finding Solutions Through State Space Search

- We can give the system some knowledge in a declarative way → standard form
- We can use a general algorithm

Reality → abstraction → {states}

The process of removing details from a representation is called **abstraction**

The problems have to abide by this:

$angle.l i, f_s, t_o, f_c angle.r$

$i$: the point from which starts "the" solution we're searching

$f_s$: successor function, given the couple $angle.l s, a angle.r arrow.r s'$ the function can tell us if the action is possible and if there is a next state $s'$

#table(
  columns: 4,
  align: center,
  [], [$a_0$], [$a_1$], [$a_2$],
  [$s_0$], [$S'_(0 0)$], [..], [..],
  [$s_1$], [..], [$S'_(1 1)$], [..],
  [$s_2$], [..], [..], [$S'_(0 0)$]
)

$t_o$: test objective, is s a goal state?

T: target / goal

$f_c$: cost function, determines the cost of a path, but to do this it has to know the cost of the transaction between states $angle.l s, a, s' angle.r arrow.r c$

== Toy Problem

Blocks World

The 15th problem, similar to 2024, order a 4x4 grid using an empty space

The standard formulation of the 15-puzzle is this:

- {States} → they specify the location of each of the tiles
- *i* → Any state can be designated as initial state
- {Actions} → The simplest way of describing the actions in this environment is of thinking of the blank space being the moving piece instead of the tiles, with the following possible actions {Left, Right, Up, Down}
- *$f_s$* → Map a state and action to a resulting state
- $t_o$ → check if the state is the Goal state
- *T* → Any state can be the can be the Goal state
- *$f_c$* → each action costs 1

Vacuum World, figure 3.2 on the book

The eight queens problem

Algorithms: Trees / Search Graphs

$G = angle.l {n_i}, {e_(i j)} angle.r$

$n_i$: nodes (nodes are not states)

$e_(i j)$: $n_i arrow.r n_j$

$e_(i j)$: $c_(i j)$

$e_(i j)$ does not imply $e_(j i)$

Let's assume $e_(i j)$ and $e_(j i)$ this does not imply the costs for both are the same $c_(i j) eq.not c_(j i)$

A node is not a state, a state contains the characteristics of the environment, a node has also the connections to other nodes, the cost. A node can be said to "contain" a state". Multiple nodes can contain the same state

== Search scheme strategy

#pseudocode-list(booktabs: true, numbered-title: [Search-Tree Algorithm])[
  + *Input:* Problem
  + *Output:* Solution | Failure
  + FRONTIER $arrow.l$ {$i$}
  + *if* FRONTIER is empty *then*
    + *return* FAILURE
  + *else*
    + GET NEW NODE FROM FRONTIER
    + *if* NODE contains GOAL *then*
      + *return* SOLUTION
    + *else*
      + EXPAND NODE, ADD NEW SUCCESSORS TO FRONTIER
]

Performance evaluation of an algorithm:

1. Completeness: is it guaranteed to find a solution where there is one and to report failure where there isn't?
2. Cost optimality: Does it a the solution with the lowest cost?
3. Space Complexity: How much memory does it need?
4. Time complexity: How long does it take to find a solution?

Complete:

A search strategy is complete when it returns a solution (if it exists), first solution found

Optimal:

A search strategy is optimal if it returns an optimal solution (if it exists), where optimal means of minimal cost
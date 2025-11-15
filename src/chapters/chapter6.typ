#import "@preview/lovelace:0.3.0": *

= Optimal Decision Theory

#table(
  columns: 4,
  align: center,
  [], [Bull market], [Stable market], [Bear market],
  [Investment fund 1], [40], [45], [5],
  [Investment fund 2], [70], [30], [-20],
  [Investment fund 3], [55], [40], [-10]
)

The values are called payoffs in gain or in loss

Three strategies

- MAXIMAX (optimistic)
- MAXIMIN (pessimistic)
- MINIMAX REGRET

== MAXIMAX

It checks the table for every row and it highlights the max gain

#table(
  columns: 4,
  align: center,
  [], [Bull market], [Stable market], [Bear market],
  [Investment fund 1], [40], [45], [5],
  [Investment fund 2], [*70*], [30], [-20],
  [Investment fund 3], [55], [40], [-10]
)

It then chooses the absolute maximum and suggests to buy fund 2, it's a choice purely based on maximals of maximals

== MAXIMIN

It checks the table for every row and it highlights the min loss

#table(
  columns: 4,
  align: center,
  [], [Bull market], [Stable market], [Bear market],
  [Investment fund 1], [40], [45], [*5*],
  [Investment fund 2], [70], [30], [-20],
  [Investment fund 3], [55], [40], [-10]
)

It then choses the absolute minimum loss and suggest to buy fund 1, it's a choice purely based on maximals of minimums

== MINIMAX REGRET

It minimizes regret, using a regret table

#table(
  columns: 4,
  align: center,
  [], [Bull market], [Stable market], [Bear market],
  [Investment fund 1], [40], [45], [5],
  [Investment fund 2], [70], [30], [-20],
  [Investment fund 3], [55], [40], [-10]
)

Let's assume we decided to buy fund 1, if the market is then bullish this choice will not be the best one, causing regret: maximum gain/loss - actual gain/loss

#table(
  columns: 4,
  align: center,
  [], [Bull market], [Stable market], [Bear market],
  [Investment fund 1], [30], [0], [0],
  [Investment fund 2], [0], [15], [25],
  [Investment fund 3], [15], [5], [*15*]
)

It highlight the maximum regret for every choice and it then chooses the option with the least maximum regret, fund 3

== Decisions in multiplayer games

The games are multiplayer and turn-based, deterministic and have imperfect information

Two players:

- Max
- Min

The algorithm must suggest to max and only max the next move, let's assume it's max's turn, to suggest the next move the algorithm has to:

- Use the knowledge of the game rules
- Exploring alternatives (so simulating the game starting from this turn)
- Assume Min's goal is to win the game

=== The minimax algorithm

Minimax assumes Min is a perfect player (will always choose the move with the biggest advantage).

Minimax works by building a tree, with as root a node that captures the current situation of the game called frontango, and this tree is explored depth-first.

This is not a search tree because it is not possible to find a solution without knowing Min's moves, the algorithm can at most suggest a strategy to win, this is called a game tree

The minimax-value(n) of a node n is an evaluation divided in three cases:

- The next move is the end of the tree, UTILITY(s, MAX) is then used for the terminal nodes
    - UTILITY(s, MAX) can be 1 for win, -1 for loss, 0 for draw
- $max_(a in "Actions"(s)) "MINIMAX"("RESULT"(s, a))$ when we are in a MAX node
    - The evaluation of a node needs the evaluation of its successors
- $min_(a in "Actions"(s)) "MINIMAX"("RESULT"(s, a))$ when we are in a MIN node

#pseudocode-list(booktabs: true, numbered-title: [MINIMAX-DECISION])[
  + *function* MINIMAX-DECISION(state) *returns* an action
  + $v arrow.l$ MAX-VALUE(state)
  + *return* action $in$ SUCCESSORS(state) with value $v$
]

#pseudocode-list(booktabs: true, numbered-title: [MAX-VALUE])[
  + *function* MAX-VALUE(state) *returns* a utility value
  + *if* TERMINAL-STATE(state) *then*
    + *return* UTILITY(state)
  + $v arrow.l -infinity$
  + *for* $(a, s) in$ SUCCESSORS(state) *do*
    + // $a$: action applicable in state
    + // $s$: known successor
    + $v arrow.l max(v, "MIN-VALUE"(s))$
  + *return* $v$
]

#pseudocode-list(booktabs: true, numbered-title: [MIN-VALUE])[
  + *function* MIN-VALUE(state) *returns* utility value
  + *if* TERMINAL-STATE(state) *then*
    + *return* UTILITY(state)
  + $v arrow.l +infinity$
  + *for* $(a, s) in$ SUCCESSORS(state) *do*
    + $v arrow.l min(v, "MAX-VALUE"(s))$
  + *return* $v$
]

=== Minimax with alpha-beta pruning

Every node is given two elements $alpha wide "and" wide beta$ alpha = $-infinity$ beta = $+infinity$

V always has to be in the interval between alpha and beta, so this becomes an admissibility interval for the node

#pseudocode-list(booktabs: true, numbered-title: [ALPHA-BETA-SEARCH])[
  + *function* ALPHA-BETA-SEARCH(state) *returns* action
  + $v arrow.l$ MAX-VALUE(state, $-infinity$, $+infinity$)
  + *return* $v$
]

#pseudocode-list(booktabs: true, numbered-title: [MAX-VALUE with alpha-beta])[
  + *function* MAX-VALUE(state, $alpha$, $beta$) *returns* a utility value
  + // $alpha$: captures the value of the best alternative in the path to reach state
  + // $beta$: does the same thing for player Min
  + *if* TERMINAL-STATE(state) *then*
    + *return* UTILITY(state)
  + $v arrow.l -infinity$
  + *for* $(a, s) in$ SUCCESSORS(state) *do*
    + $v arrow.l max(v, "MIN-VALUE"(s, alpha, beta))$
    + *if* $v >= beta$ *then*
      + *return* $v$
    + $alpha arrow.l max(alpha, v)$
  + *return* $v$
]

#pseudocode-list(booktabs: true, numbered-title: [MIN-VALUE with alpha-beta])[
  + *function* MIN-VALUE(state, $alpha$, $beta$) *returns* utility value
  + *if* TERMINAL-STATE(state) *then*
    + *return* UTILITY(state)
  + $v arrow.l +infinity$
  + *for* $(a, s) in$ SUCCESSORS(state) *do*
    + $v arrow.l min(v, "MAX-VALUE"(s, alpha, beta))$
    + *if* $v <= alpha$ *then*
      + *return* $v$
    + $beta arrow.l min(beta, v)$
  + *return* $v$
]
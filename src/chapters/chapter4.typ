#import "@preview/fletcher:0.5.8": *

= Search Strategies

- Uninformed also called Blind
- Informed

Uninformed strategies means the algorithm only uses the problem description $angle.l i, f_s, t_o, f_c angle.r$

Informed strategies use the problem description plus added knowledge $angle.l i, f_s, t_o, f_c angle.r + k$

Uninformed search strategies:

- Depth-first search with and without backtracking
- Breadth-first search
- Uniform cost search
- Iterative deepening
- Bidirectional search

== Uninformed search

- Breadth-first search:
    
    FIFO, complete only if b < $+infinity$
    
    Not optimal unless if the cost function is monotonous(every step has the same cost)
    
    Time complexity $O(b^(d+1))$
    
- Uniform-cost search:
    
    A variant of breadth-first search, it searches for optimal solutions
    
    Complete only if all the costs are > 0, actions of cost 0 would create a loop
    
    Optimal only if complete, then optimal only when c > 0
    
    Time complexity $O(b^(1+[C^* slash epsilon]))$
    
    b: branching factor
    
    $C^*$: cost of the optimal solution
    
    $epsilon$ : minimum cost of the action
    
    When all the actions have the same cost uniform-cost search becomes breadth-first search
    
    $C^*$ / $epsilon$ = $d$
    
- Depth-first search:
    
    Frontier: LIFO (stack)
    
    With backtracking: only one path in memory
    
    Without backtracking: many paths in memory but only one is explored
    
    Space complexity is linear $O(b times m)$ without backtracking, and $O(m)$ with
    
    is it complete? only if $b < +infinity$ and $m<+infinity$
    
    is it optimal? No, but we can make it better by introducing a depth limit *l* after which all nodes will not be expanded
    
    Time complexity is exponential $O(b^m)$
    
- Iterative Deepening:
    
    Solves the problem of picking a good depth limit *l* by trying all values incrementally
    
    Complete on any finite state space where we check nodes for cycles all the way to *i*
    
    Optimal only in cases where the cost function is monotonous
    
    Space complexity is linear with $O(b times d)$ when there is a solution or $O(b times m)$ when there isn't
    
    Time complexity is exponential with $O(b^d)$ when there is a solution or $O(b^m)$ when there isn't
    
    Compared to Breath-first search it saves memory at the cost of time
    
- Bidirectional search:
    
    Simultaneously searches forward from the initial state and backwards from the goal state(s), hoping that the two searches will meet. The motivation is that $b dot.op d slash 2 + b dot.op d slash 2$ is much less than $b dot.op d$
    

=== Tower of Hanoi

#figure(
  diagram(
    spacing: (15mm, 12mm),
    node-stroke: 1pt,
    edge-stroke: 1pt,
    node((0, 0), `([3,2,1], [], [])`, name: <a>),
    
    // Level 1
    node((−1, 1), `([3,2], [1], [])`, name: <b>),
    node((1, 1), `([3,2], [], [1])`, name: <c>),
    
    // Level 2 from B
    node((−2, 2), `([3], [1], [2])`, name: <d>),
    node((−1, 2), `([3], [2], [1])`, name: <e>),
    node((0, 2), `([3,2,1], [], [])`, name: <f>),
    
    // Level 2 from C
    node((1, 2), `([3], [], [2,1])`, name: <h>),
    
    // Level 3 - Selected paths
    node((−2.5, 3), `([1,3], [], [2])`, name: <j>),
    node((−1.5, 3), `([], [2,1], [3])`, name: <m>),
    node((−0.5, 3), `([], [2], [3,1])`, name: <n>),
    node((0.5, 3), `([1], [], [3,2])`, name: <v>),
    
    // Goal state
    node((−1, 4), `([], [], [3,2,1])`, name: <goal>, stroke: 2pt + blue, fill: blue.lighten(90%)),
    
    // Edges Level 0 to 1
    edge(<a>, <b>, "->"),
    edge(<a>, <c>, "->"),
    
    // Edges Level 1 to 2
    edge(<b>, <d>, "->"),
    edge(<b>, <e>, "->"),
    edge(<b>, <f>, "->"),
    edge(<c>, <e>, "->", bend: 20deg),
    edge(<c>, <h>, "->"),
    
    // Edges Level 2 to 3
    edge(<d>, <j>, "->"),
    edge(<e>, <m>, "->"),
    edge(<e>, <n>, "->"),
    edge(<h>, <v>, "->"),
    
    // Edges to goal
    edge(<m>, <goal>, "->", stroke: 2pt + blue),
    edge(<n>, <goal>, "->", stroke: 2pt + blue),
    edge(<v>, <goal>, "->", stroke: 2pt + blue),
  ),
  caption: [Tower of Hanoi state space]
)

== Informed or Heuristic Search Strategies

We must find a solution that is not only optimal but is also cost effective in terms of space and time complexity

Definition of the heuristic function:

$h(n) = "estimated cost of the cheapest path from the state at node" n "to a goal state"$

The objective of heuristic is to focus the search on the more promising paths

Types:

- Greedy best-first search
- $A^*$ search
- Recursive best-first search

=== Greedy best-first search

In greedy search the evaluation function is equal to the heuristic function: $f(n)=h(n)$

The algorithm chooses to expand the node with the lowest $h(n)$ value

To give an example of why greedy search is not always suitable let's assume:

$$
h_(s l d)(n_1) = 5 wide "and" wide h_(s l d)(n_2) = 10
$$

Where sld is straight-line distance, the search will always expand $n_1$ even though it could be worse than $n_2$ in terms of total cost

=== $A^*$ search

In $A^*$ search the evaluation function is a sum of $f(n) = g(n) + h(n)$ where $g(n)$ is the lowest of the costs of the paths that connect i with n

Pseudo-code of $A^*$:

- with $S$ as the initial state
- with $T$ as the collection of target nodes
- lets $S$ be an *open* node and finds $f(S)$
- selects the *open* node with the lowest $f(n)$
- if $n in T$, set n as *closed* and terminates
- else set $n$ as closed and apply $f_s$ to n (expand n)
    - find $f$ on every successor of $n$
    - set every successor that is not *closed* as *open*
    - set again as *open* the $n'$ successors that were set as *closed* but for which a lower values of $f$ was recalculated

#figure(
  diagram(
    spacing: (25mm, 15mm),
    node-stroke: 1pt,
    edge-stroke: 1pt,
    
    // Initial State
    node((0, 0), [Arad], name: <a>),
    
    // First level
    node((-1.5, 1), [Sibiu], name: <b>),
    node((0, 1), [Timisoara], name: <c>),
    node((1.5, 1), [Zerind], name: <d>),
    
    // From Sibiu
    node((-2.5, 2), [Fagaras], name: <e>),
    node((-1.5, 2), [Oradea], name: <f>),
    node((-0.5, 2), [Rimnicu Vilcea], name: <g>),
    
    // From Rimnicu Vilcea
    node((-1, 3), [Craiova], name: <h>),
    node((0, 3), [Pitesti], name: <i>),
    
    // Bucharest (goal)
    node((-0.5, 4), [Bucharest], name: <j>, stroke: 2pt + green, fill: green.lighten(90%)),
    
    // Edges with costs
    edge(<a>, <b>, "->", [140+253], label-pos: 0.3),
    edge(<a>, <c>, "->", [118+329], label-pos: 0.3),
    edge(<a>, <d>, "->", [75+374], label-pos: 0.3),
    
    edge(<b>, <e>, "->", [239+176], label-pos: 0.3),
    edge(<b>, <f>, "->", [291+380], label-pos: 0.3),
    edge(<b>, <g>, "->", [220+193], label-pos: 0.3),
    
    edge(<g>, <h>, "->", [366+160], label-pos: 0.3),
    edge(<g>, <i>, "->", [317+100], label-pos: 0.3),
    
    edge(<e>, <j>, "->", [450+0], label-pos: 0.3),
    edge(<i>, <j>, "->", [418+0], label-pos: 0.3, stroke: 2pt + green),
  ),
  caption: [$A^*$ search example (Romania map, values show g(n)+h(n))]
)

What is an admissible heuristic function?

An heuristic function $h$ is admissible when $forall n h(n) <= h^*(n)$ where $h(n)$ is the estimated cost and $h^*(n)$ is the real cost

$A^*$ is optimal:

- if $h$ is admissible
- if every action has cost $c > 0$
- $A^*$ is exploring a tree

#figure(
  diagram(
    spacing: (20mm, 15mm),
    node-stroke: 1pt,
    
    node((0, 0), [S], name: <s>),
    node((-1, 1), [n], name: <n>),
    node((1, 1), [$G_2$], name: <g2>),
    node((-1, 2), [G], name: <g>, stroke: 2pt + green, fill: green.lighten(90%)),
    
    edge(<s>, <n>, "->"),
    edge(<s>, <g2>, "->"),
    edge(<n>, <g>, "->", stroke: (dash: "dashed")),
  ),
  caption: [Proof of $A^*$ optimality]
)

$
cases(
  C^*: "cost of the optimal solution",
  \G_2: "suboptimal solution",
  h(G_2)=0,
  f(G_2)=g(G_2)+0>C^*,
  g(n)=g^*(n),
  h(n) <= h^*(n),
  f(n)=g(n)+h(n) <= g^*(n)+h^*(n),
  g^*(n)+h^*(n)=C^* ==> f(n) <= C^* < f(G_2)
)
$

Consistency of an heuristic function:

$forall h(n) wide h(n) <= c(n, a, n') + h(n')$
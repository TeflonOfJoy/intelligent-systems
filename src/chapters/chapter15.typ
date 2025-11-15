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

= Action Representation

Planning problems, where planning means detailing a certain sequence of action that takes us to a certain objective or goal

== Factored representation

Environment representation: the environment is described as a set of variables, usually using a language such as PDDL (Planning Domain Definition Language)

State: is a conjunction of ground atomic sentences or fluents where “fluent” means an aspect of the world that changes over time

Actions: are described in an action schema

== Situation calculus

Situation calculus is a logical representation where the knowledge is represented in 4 types of elements:

- Actions
- Situation
- Fluent
- Atemporal predicate

Fluent:

$"Next-to"("Car"_1,"Car"_2)$ let’s imagine two cars next to one another, since the cars are bound to move we cannot describe it with the previous representation, for fluent we will use $"Next-to"("Car"_1,"Car"_2,s)$ where s is the situation

A more correct but second order logic representation would be $"HOLDS"("Next-to"("Car"_1,"Car"_2),s)$

Situation:

A situation is not a state, a state is usually represented in terms of the properties that are true in that moment i.e RICH(Andrew)

If for example Andrew became rich through crime or he won the lottery or he invested well, the state would not care, the state in only interested in the fact that he is rich now

On the other hand a situation would be split in $s_1,s_2,s_3$ where every situation would be different, because the situation looks at the sequence of action and not the state

Actions:

Represented by functions because they represent what are called intangible objects, i.e. $"MOVE"(O, P_1, P_2)$

Time:

Counted by the application of actions

$S_0arrow.r{a_1}arrow.r{S_1}arrow.r{a_2}arrow.r{S_2}$

The DO function, is used to express the situation accomplished by applying a sequence of actions to a starting situation

$"DO"([ ],x)$ where [ ] is the empty sequence will be equal to S

$"DO"([a|"remains"],s)$ where remains is every other action after a will equal to $"DO"(["remains"],"Result"(a,s))$

There are two types of objectives:

- Achievement objectives: where we want to reach a certain goal from a starting situation
- Maintenance objectives: Where in every situation reached a certain property must be true i.e in a logistic setting a maintenance objective could be to not run out of fuel

Axioms $arrow.r$ applicability

#text("          ") $arrow.r$ effect

An applicability axiom tells us what precondition must hold in order to apply a certain action

An effect axiom tells us what post condition becomes true as a consequence of a certain action

Applicability: $forall "PARAMS",S "APPLICABLE(ACTION(PARAMS),S)" arrow.l.r.double.long "PRECOND(PARAMS,S)"$

GO(x,y): goes from x to y

The applicability axiom for this action will be: $forall x,y,s "APPLICABLE(GO(x,y),s)" arrow.l.r.double.long "AT"(x,s) and "NEXT_TO"(x,y)$

An effect axiom is $forall "PARAMS",S "APPLICABLE(ACTION(PARAMS),S)" arrow.r.double "EFFECTS(PARAMS,RESULT(ACTION(PARAMS),S))"$

GO

$forall x,y,s "APPLICABLE(GO(x,y),s)" arrow.r.double "AT(y,RESULT(GO(x,y),s))"$

== The blocks world

MOVE(x,y,z) where x is the object to move, y is the starting state and z is the goal state

#figure(image("../img/blocks.png"))

#axiom[Applicability axiom][
  $
    forall x,y,z,s "APPLICABLE"("MOVE"(x,y,z),s) arrow.l.r.double.long\ "CLEAR"(x,s) and\
    "CLEAR"(z,s) and\
    "ON"(x,y,s) and\
    (x eq.not z) and\
    (y eq.not z) and\
    (x eq.not "table")
  $
]

#axiom[Effect axiom][
  $
    forall x,y,z,s "APPLICABLE"("MOVE"(x,y,z),s) arrow.r.double\
    "ON"(x,z,"RESULT"("MOVE"(x,y,z),s)) and\
    "CLEAR"(y,"RESULT"("MOVE"(x,y,z),s))
  $
]

#definition[Frame Problem][We can’t infer the state of a block that has not moved]

Solutions to the frame problem:

1. Adding “Frame Axioms” for every action, $forall "fluent that is true in the situation s and that is not modified from an action then we can infer that fluent will be true in s' too"$This strategy in not efficient because it’s based on the enumeration on what changes
2. Successor state axiom
    
  Describes the modalities in which situations evolve
  
  If the action is applicable then a certain fluent will be true in the resulting situation if the action makes it true or if it was already true in the starting situation and the action didn’t make it false

== The Sussman Anomaly
In linear planning, we face a ke
y question: how do we manage complex goals? 

Let's examine this using the blocks world example.

Imagine three blocks—A, B, and C—placed side by side on a table. Our goal is to stack them into a tower with A on top of B, and B on top of C.

While connecting the initial and end states seems straightforward, the solution isn't simple.

Consider a different starting point: blocks A and B are on the table, with block C sitting on top of A. The goal remains the same.

We can split our main goal into two subgoals: first, placing A above B, and second, placing B above C.

Though we aim to achieve these subgoals to reach our final goal, finding the right sequence isn’t always obvious.

If we tackle "B above C" first, we end up with a tower ACB.

When we then try to achieve "A above B," we face a problem—we must undo our previous work.

What if we switch the order of our goals?

Getting A above B from our initial state takes two moves: C A B → C BA.

But we still hit a snag with our second goal—putting B above C would require dismantling the BA stack.

This demonstrates that sequentializing subgoals is not an efficient strategy. We call situations like this a Sussman Anomaly.

The solution is to allow the interleaving of actions from different subplans within a single sequence.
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

= Reinforcement learning

We want an agent to learn a certain *behaviour* $arrow.r$ doing certain actions following certain schemas or achieving certain goals

However it is difficult to write the right program, as such we want the agent to learn with experience

== Psychology

Ivan Pavlov $arrow.r$ Burrhus Skinner: giving the experiment subject a reinforcement, positive or negative

Skinner saw that working in this way it was possible to condition the subjects to attain certain behaviours that were not expressed before

Reinforcement theory *proposes that you can change someone's behaviour by using reinforcement, punishment, and extinction*

In our case the subject is the artificial agent, the relation between the agent and the environment is modified: the environment goes from a passive role to an active one

The agent receives a situation st, deliberates, and returns the environment an action at. The enviornment on the other hand receives the action and retuns a reinforcement

The agent is the one that decides and the evinronment evaluates

The agent decisions depend on what is called the policy, imagine having this table:

#figure(
  table(
    columns: 7,
    align: center + horizon,
    [], [$a_1$], [...], [$a_j$], [...], [$a_m$], [],
    [$s_1$], [], [], [], [], [], [],
    [...], [], [], [], [], [], [],
    [$s_i$], [], [], [], [$p-a_j$], [], [],
    [...], [], [], [], [], [], [],
    [$s_n$], [], [], [], [], [], [],
  ),
  caption: [Policy table showing action selection for different states]
)

$p-a_j$ is the probability that when in situation $s_i$ the agent decides on the action $a_j$

== Markov Decision Process

For this see Appendix C

#remark[Ending remark][Because RL was introduced at the end of the course this chapter is quite short ]
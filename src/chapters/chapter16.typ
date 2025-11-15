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

= Intelligent agents

Let us go back to the first thing we talked about in this course: agents

An agent should be rational, but what is rationality defined as?

An Agents rationality depends on 4 factors:

1. Available actions to the agent
2. Performance evaluation of the agent
3. Knowledge accessible by the agent
4. The agents perception

== Architectures

#definition[Definition][agent = architecture + program]

Here are 4 types of agent architectures:

- Simple reflex agents
    - The simplest kind of agents
    - No knowledge base
    - The agent selects actions solely based on the current percept, ignoring the percept sequence
    - Works only in fully observable environments
- Model-based reflex agents
    - Maintains an internal state that depends on the percept sequence
    - Has knowledge about how the world evolves and the effects of its actions
    - Uses both percept sequence and internal state to determine actions
    - Can work in partially observable environments
- Goal-based agents
    - In addition to tracking current state, these agents have goals that describe desirable situations
- Utility-based agents
    - These agents use a utility function to rank different choices
    - Can evaluate multiple actions that achieve the same goal using the utility function
    - They can be said to have two objectives: achieving the goal and maximising the utility function

These all take us to the last type of agent.

\
\
\
\
\
\

== Learning Agents

The knowledge base of a learning agent is not fixed like the others but is instead always changing

#figure(image("../img/agent.png"))

The Critic acts as a performance standard that evaluates whether the agent's performance is satisfactory.

If the performance is unsatisfactory, it activates the performance element.

The learning process is guided by defined learning goals. To facilitate learning, a problem generator may be needed to encourage exploratory behaviour.

== Machine Learning

Let's focus on machine learning as it applies to a specific problem: classification.

Classification involves assigning a class label from a predefined set to a given instance.

The classification problem involves building an automatic system that can classify objects, where each object is represented as a tuple of values (an instance).

For example, an object might be represented by attributes such as material, colour, backrest, and dimension.

These instances are described using predefined attributes—for example, _\<Plastic,Yellow,No,50…>_

The attributes can contain different types of values.

These type of systems *learn by example*, as in they will have a number of instances that are already associated to their classes, instances + classes.

This is defined as a problem of supervised learning, instances are fed to the system in a file called *learning set*.

#table(
  columns: 6,
  align: center,
  [], [$A_1$], [$A_2$], [$...$], [$A_k$], [_Class_],
  [$i_0$], [#text("                  ")], [#text("                  ")], [#text("                  ")], [#text("                  ")], [#text("                  ")],
  [$i_1$], [#text("                  ")], [#text("                  ")], [#text("                  ")], [#text("                  ")], [#text("                  ")],
  [$...$], [#text("                  ")], [#text("                  ")], [#text("                  ")], [#text("                  ")], [#text("                  ")],
  [$i_k$], [#text("                  ")], [#text("                  ")], [#text("                  ")], [#text("                  ")], [#text("                  ")],
)

_Class = fz(A1,…,Ak)_

#figure(image("../img/learning.svg"))
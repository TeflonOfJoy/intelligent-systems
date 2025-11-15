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

= Automation

== Agent

#proposition[Proposition][Automation is not sufficient for intelligence]

Let’s talk about autonomy, intelligent agents:

What is an agent? *An agent is anything that can be viewed as perceiving its environment and acting upon that environment via actuators*

An agent is always in an environment, it utilizes perception then deliberates and then actuates

An agent can be both hardware or software, the only thing changing is the way it relates to the environment

The *Percept Sequence* is the complete history of everything the agent has ever *perceived*

#figure(image("../img/percept.png"))

The main focus in weak AIs is to develop what we call a *rational agent*

A *rational agent* is one that does the right thing

What does it mean to do the right thing? *Consequential*-*ism* we evaluate an agent’s behaviour by its consequences  

To develop autonomous systems (AS) it’s imperative to change the programming paradigm

A straight forward program isn’t opportune to the development of AS

Declarative code does not contain precise instructions, it doesn’t describe the *how* but instead the *what*

Automation:

- Industry standard
- Useful in cases where there is a lot of repetition

Autonomous:

- We describe a job and we tell the agent to solve it

A rational agent should be autonomous

== Environment

*P* erformance

*E* nvironment

*A* ctuators

*S* ensors

#figure(image("../img/peas.png"))

Task environment for an automated taxi driver

Sensors + Actuators = Architecture → Architecture + Program = Agent

3 examples of automatic and/or autonomous systems:

- The Underground → automatic (the environment is highly repetitive and easily predictable, the agent has no need for autonomy)
- The rover → partially autonomous (radio signal to and from mars has an average delay of 14 min, the agent needs a degree of autonomy to explore)
- The self-driving car → autonomous (very complex and unpredictable environment, the agent needs to be completely autonomous)

AI is unnecessary when:

There is already a precise mathematical model or algorithm available 

It is instead necessary when:

The problem is non deterministic

The knowledge base is large and incomplete
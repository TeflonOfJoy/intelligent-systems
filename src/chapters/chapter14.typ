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

= Knowledge Engineering

The real world is not made up of sentences, people typically reason in terms of individuals and objects by attaching them to categories.

The human mind functions with conceptualization.

Let's take for example a bottle, how can I represent it in a logical sentence?

We could use the fact BOTTLE(B) but it's not preferred. That is we can use the predicate or we can reify the category as an object BOTTLES: category of bottles. We can imagine it as the set of all those objects that can be seen as bottles.

In this type of knowledge representation the universe is divided in Categories and Instances, we could then say that Member(B, Bottles): B identifies a specific object that belongs to the Bottles category

IS_A(WaterBottles, Bottles): these are both categories so we are saying that all water bottles are bottles, this to say that WaterBottle is a subcategory of Bottles

#figure(image("../img/wb.png", height: 60%))

Categories organise knowledge through inheritance. If we say that all instances of the category Food are edible, and if we assert that Fruit is a subclass of Food and Apples is a sub-class of Fruit, then we can infer that every apple is edible.

#figure(image("../img/Ontology-02.jpg"))
#figure(image("../img/Ontology-03.jpg"))
#figure(image("../img/Ontology-04.jpg"))
#figure(image("../img/Ontology-05.jpg"))
#figure(image("../img/Ontology-06.jpg"))
#figure(image("../img/Ontology-07.jpg"))
#figure(image("../img/Ontology-08.jpg"))
#figure(image("../img/Ontology-09.jpg"))
#figure(image("../img/Ontology-10.jpg"))
#figure(image("../img/Ontology-11.jpg"))
#figure(image("../img/Ontology-12.jpg"))
#figure(image("../img/Ontology-13.jpg"))
#figure(image("../img/Ontology-14.jpg"))

== Ontologies

- Extension
    
  O2 is an extension of O1 when O2 presents all concepts, relations, properties of O1 but the inverse is not true
    
- Weakly Translatable
    
  O1 is weakly translatable in O2 when it’s possible to translate expressions of O1 in O2 with information loss
  
  Example:

  #figure(image("../img/onto-weak.png"))

- Strongly Translatable:

  #figure(image("../img/onto-strong.png"))

  #note[Note][Extension and Strongly Translatable are not the same thing! In an extension the labels must also be the same in both ontologies]

- Approximately Translatable:
The weakest type of ontology, introduces inconsistencies, this means that one concepts can have two distinct and irreconcilable definitions

#example[Example][Prezzemolo $arrow.l$ Coriandolo (Spezia) $arrow.r$ Pepe]

=== Ontology applications

Ontologies can be applied in a variety of fields:

- Cultural heritage (Museums)
- Legal applications (International relations): every nation has it’s own legal context, for example the EU directives have to be translated in different legal context for every nation part of the union.
  Another example can be Study curricula, when going to an Erasmus there is a need to translate one university ontology into another

#note[Note][Differences between Ontologies and Databases, if in a database there isn’t a certain element we can conclude that it doesn’t exists. Instead if an element is missing in an Ontology we can’t conclude non-existance. databases are assumed closed world while ontologies are assumed open-world]
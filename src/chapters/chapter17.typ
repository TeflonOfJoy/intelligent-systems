= Classification

Object desc. + System $arrow.r.double$ Class labels

Instance: The system has a complex task, maybe even impossible to do with traditional programs

The idea is to apply an automatic process so that it will “construct” the program

Foundation: Construction of the learning set (the set of instances available for learning)

Learning set: set of instances + their class

$i_1$  has scales, has gills, swims | Fish

#text("           ") description #text("              ") class

#figure(image("../img/ls.png"))

A well-designed learning set should aim to find the simplest definition that correctly classifies instances.

For example, if a learning set contains only flowers, the system will simply output "TRUE ⇒ Flower" for everything.

However, we want the system to distinguish between flowers and non-flowers.

In other words, the system needs to separate positive instances from negative ones.

This is why the learning set must include both examples of the target class and counterexamples.

While examples help establish a general description, counterexamples serve to define the boundaries of generalisation.

Before using a model we have to evaluate it, the evaluation is usually done on a test set that resembles the learning set but is used in a different manner.

$i_1$ ——— | $C_1$                          We test instances one at a time and

$i_2$ ——— | $C_2$                      We check if the answer is the expected one

  …

If a model $M_1$ achieves an evaluation score of $90\%$, does this automatically mean it's a good model? The answer depends on the domain—in some fields, 90% accuracy isn't adequate, while in others, achieving 90% would be extraordinary.

The model becomes the heart of the classification system

== Models

Models are divided into two categories:

- Predictive
- Descriptive

In both cases models are always just tools to help decisions and are imperfect

== The Many Hands Problem

When an automatic system makes an error that causes damage, a critical question arises: who is responsible?

The responsibility becomes difficult to pinpoint due to multiple actors involved:

- The creator of the learning set (usually a company, sometimes an individual) might object, claiming their learning set was well-constructed and the algorithm failed.
- Looking at the algorithm adds more complexity: one team researched it, another implemented it, and they may have used third-party libraries.

== Evaluation

A simple tool to evaluate a model is the *confusion matrix:* a two dimensional table of counts of how often each category is classified or misclassified as each other category.

$"Ist". C_1: 20$ and $"Ist". C_2: 20$

#table(
  columns: 3,
  align: center,
  [], [$C_1$], [$C_2$],
  [$C_1$], [20], [0],
  [$C_2$], [0], [20]
)

The rows signify the real class and the columns the predicted class, above we see an ideal case where every instance was correctly classified

#table(
  columns: 4,
  align: center,
  [], [$C_1$], [$C_2$], [$C_3$],
  [$C_1$], [10], [10], [0],
  [$C_2$], [0], [5], [15],
  [$C_3$], [0], [0], [20]
)

This instead is a worse scenario, the class $C_3$ is correctly identified but $C_2$ causes a lot of confusion and gets misplaced as $C_3$, and $C_1$ gets confused for $C_2$ half of the time

=== Accuracy and error rate

Accuracy is calculated as the number of correct classifications over the total number of classifications

#table(
  columns: 3,
  align: center,
  [], [$C_1$], [$C_2$],
  [$C_1$], [$f_(11)$], [$f_(12)$],
  [$C_2$], [$f_(21)$], [$f_(22)$]
)

The correct classifications are those in the main diagonal so the formula will be $frac(f_(11)+f_(22), f_(11)+f_(22)+f_(12)+f_(21))$

The error rate is similarly calculated but the cases where there is a miss-classification will be on the opposite diagonal so the formula is $frac(f_(12)+f_(21), f_(11)+f_(22)+f_(12)+f_(21))$

=== Cost matrix

We can associate a cost to a certain type of error (i.e. a misclassified medical exam)

#table(
  columns: 3,
  align: center,
  [], [Sick], [Healthy],
  [Sick], [0], [100],
  [Healthy], [1], [0]
)

There could be a need to modify the LS, for example if it wasn't well constructed and there are significantly more instances of a class (unbalanced)

== Rote learning

This is a strategy to memorise the instances and use them when the system is called to identify a class for a new instance.

The idea is if my LS is big enough I'll search for an instance with a corresponding class.

#table(
  columns: 5,
  align: center,
  [$A_1$], [$A_2$], [$A_3$], [$A_4$], [$C$],
  [a], [b], [c], [d], [c1],
  [b], [e], [c], [d], [c2]
)

We are given the instance $b wide e wide c wide a$, apart from the last element the second instance in the LS is the same.

We now introduce the concept of distance: the more similar two instances are the closer they are, we will then search for the most similar instance in the LS and when found we return its class

There could be a case where two or more instances are identically distant from the given instance, for that we include a voting mechanism: every instance has a "vote", then most "voted" instance as in the instance that appears the most will win

The votes are then weighed on the basis of their distance. this strategy called *k-nearest neighbours*, but most times a model will be the better alternative

=== Balancing

If we have a test set with 9990 A instances and 10 B instances the model IF(TRUE) THEN A will have an accuracy of 99%, basically perfect. This is obviously inadequate and it's important to pay close attention to the numbers when working with test sets

== Overfitting

For this see Appendix B
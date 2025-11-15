#import "@preview/physica:0.9.7": *

= Decision trees

Decision trees are a tool used to solve classification problems, still supervised learning.

The learning set contains everything needed to solve the problems (instances correctly labelled with their class)

In the tree the internal nodes will be tests and the leafs will be classes

== Hunt algorithm

Data: $D_t$ learning set subset

#h(1cm) $t$ identifies a node in the decision tree

#h(1cm) $y={y_1,...,y_n}$ labels that identify the classes

if $t$ is the root then $D_t equiv "LS"$

The steps are two, one is the base case and one is the recursive step:

1. If all instances $in D_t$ are in the same class $arrow.r.double t$ will be a leaf and the class of the instances belonging to $D_t$ will be associated to $t$
2. Otherwise we choose a descriptive attribute and we create a child node of $t$ for every value represented in $D_t$. Each child node will be associated to one of those values and a subset of the instances of $D_t$ (every instance for which the chosen attribute has the value of our node)

Exceptions:

1. It can happen that a certain $t$ will have the same combination of values associated to different classes. To distinguish between them we would need information that is not in the LS, so a test that permits to separate the two does not exist. In this case $t$ will become a leaf despite the fact that their $D_t$ contains elements of different classes, if so $D_t$ will be called *impure*. A strategy to solve this could be returning the most represented class, otherwise another approach would be returning just the probabilities for each class, still the problem is not perfectly solvable.

2. It can happen that when we use a decision tree to classify an instance, the latter won't correspond to any path in the tree. Some tools will introduce a default class to solve this problem: if class can't be found then the system will return the default class, the default class is chosen based on the domain it's not chosen at random

How does Hunt's algorithm select the optimal attribute for splitting?

The selection of attributes is crucial for building an efficient decision tree. For example, when classifying furniture like chairs and tables, we have attributes such as material, colour, and number of legs. However, choosing these attributes randomly or in an arbitrary order could lead to an unnecessarily large and inefficient tree.

The ideal strategy is to progressively reduce impurity in the dataset. We aim to split the learning set into increasingly pure subsets, ultimately reaching leaf nodes that contain instances of a single class.

Attributes can be categorised as:

- Binary
- Nominal
- Ordinal
- Continuous

For binary attributes, each split will have exactly two values. This occurs because either both values are present, or if only one value exists, it becomes a leaf node rather than a split node.

Nominal attributes contain multiple possible values, and the algorithm can perform two types of splits:

- Multi-value split: Creates a separate node for each value
- Binary split: Groups values by comparing them against a chosen reference value—either one value versus all others, or some values versus others

Ordinal attributes have multiple values with an inherent order (e.g., clothing sizes). Like nominal attributes, they can use:

- Multi-value split
- Binary split

The split must maintain the value ordering. For example, with clothing sizes and binary splits:

$"SM MED assigned to" I_1$ and $"LA XLA assigned to" I_2$

$forall x in I_1 forall y in I_2, x < y$ has to be true

Continuous attributes (as in the iris dataset) are unique because their values are calculated rather than predefined. The algorithm must determine a threshold value for splitting.

When working with decision trees, choosing the right attributes is crucial, as some attributes are more significant than others.

For example, when classifying chairs and tables, the presence of a backrest is a highly effective attribute.

== Occam's Razor

Given equal assumptions, the simplest explanation is always preferable

In this context, "explanation" refers to a model, while "assumptions" refer to the learning set and performance

== Entropy

$ "Entropy"(t) = -sum_(i=0)^(c-1) p(i|t) log_2 p(i|t) $

$c$ is the number of classes

$p(i|t)$ is the probability that a given instance $t$ will be of class $i$

Where confusion is high entropy will be high, on the other hand if confusion is low entropy tends to 0, we assume that $0 log_2 0 = 0$

To prove this let's consider this case:

We have two classes $c_1$ and $c_2$ if $forall "instances" in c_1 arrow.r.double p(c_1|t) = 1 "and" p(c_2|t)=0$

#table(
  columns: 2,
  align: center,
  [$c_1$], [$c_2$],
  [1], [0],
  [0], [1],
  [0.5], [0.5]
)

Let's consider the first row, then $-(p(c_1|t) log_2 p(c_1|t) + p(c_2|t) log_2 p(c_2|t)) = 0$ this is the best case scenario with no entropy

Now let's consider the last row, then we'll have that $-(p(0.5|t) log_2 p(0.5|t) + p(0.5|t) log_2 p(0.5|t)) = 1$ this is the worst case scenario with maximum entropy

While entropy is useful it is not sufficient to choose a split, for this we will need another formula, gain (of a hypothetical split):

$ Delta = I("Parent") - sum_(j=1)^k (N(v_j))/(N) I(v_j) $

$Delta$ is the gain

$I$ is the impurity of a node

$j$ represents the $j$ successor of the current node on the basis of a certain descriptive attribute

$I(v_j)$ is then the impurity applied on the given node

$"Parent"$ is the node we need to split

$N = abs(D_("parent"))$

This function when applied to entropy is called *information gain*

$ Delta = "Entropy"("Parent") - sum_(j=1)^k (N(v_j))/(N) "Entropy"(v_j) $This formula has defects that would be solved with helper formulas but those are outside the scope of this course.

A decision tree can be transformed in a series of if-then rules, if we have n leafs every leaf will permit the generation of a rule, this IF rule will have all the attributes needed to reach that leaf in conjunction (i.e $"IF"(A_1 = v_1 "and" A_2 = v_2 dots)$)
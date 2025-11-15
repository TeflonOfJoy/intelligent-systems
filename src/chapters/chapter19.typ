#import "@preview/physica:0.9.7": *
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

= Neural Networks

These kinds of methods are often biologically inspired, more specifically from human neurons.

A neuron receives signals through dendrites and sometimes emit signals through axons

#figure(image("../img/neuron.png"))

So we will talk about artificial “neurons”, inspired from human neurons but completely mathematical.

== Perceptron

A perceptron is made of a small memory plus the capacity of calculating an activation function $f$

#figure(image("../img/perceptron.png", height: 30%))

Perceptrons can be used in classification problems where the instance will be given as $angle.l x_1,x_2,...,x_n angle.r$

$f$: does it learn? if so what? does it have limits?

$y=f("NET")$ where NET is the sum of the inputs times the weights

$f$ was historically the step function (a discontinuous function that after a certain values "shoots" the perceptron), this function since its discontinuous and cannot be derived has fallen in disuse

Today the sigmoid function is used (a continuous function that gradually goes from 0 to 1)

$ y=f("NET")=(1)/(1+e^(-alpha("net"-theta))) $

Where $alpha$ is the step parameter and $theta$ is the threshold

If we interpret geometrically the work of a perceptron they define a hyperplane in the input space, the input space is a space of n-dimension where n is the number of inputs (remember that inputs are all numerical values).

Then the $angle.l v_1,v_2,...,v_n angle.r$ n-uple will define the coordinates of a point in a space of n-dimensions in which every dimension corresponds to a descriptive attribute (if we use it for classification)

The perceptron divides the space, it returns 1 for inputs that correspond to points that are geometrically above the traced hyperspace and instead 0 for those below, this is why we say that a perceptron codifies a linear test

Modifying the codified linear test $arrow.r$ changing the position/inclination of the hyperplane

The only thing that can change are the weights, they are the persistent knowledge of the perceptron and they are what distinguishes a perceptron from another.

Weights are constructed through learning, initially they are random and then the perceptron goes through a supervised learning with a LS of just two classes, 1 or 0

The function that allows us to gradually change the position of the hyperplane is:

$ w_j^(k+1) = w_j^k + alpha(d-o)x_j $

d: desired value

o: obtained value

$alpha$: learning rate

$alpha in [0,1]$ interprets the speed of learning (how much it takes into account the value of the next instance)

Learning epoch: elaborating one time all instances that belong to the LS

#proposition[Limits of a single perceptron][If the points are in an enclosed region the perceptron is unable to divide them]

#example[Example][XOR, a perceptron is unable to learn the exclusive or function

#table(
  columns: 3,
  align: center,
  [A1], [A2], [XOR],
  [0], [0], [0],
  [0], [1], [1],
  [1], [0], [1],
  [1], [1], [0]
)

If we plot this on a graph we would see that it’s physically impossible to separate correctly the plane with one line]

== Multi-layer perceptron

#figure(image("../img/mlp.png"))

It’s important to have a rule so that the values of the given instance follow a precise order

Let’s suppose we have to use the neural network to learn to distinguish a certain n of different classes

n = 2, we want to codify the class of belonging

One possibility is to use a single output neuron

One other alternative is to use two output neurons for each class C1 and C2

The number of output neurons and their values highly depend on the function we want to capture 

Apart from the input all neurons are perceptrons and they all calculate the same function, the only thing we can change are the weights.

Since the weights are the only thing changing any error of the mlp will depend on them

Let’s suppose the weight matrix is a point in a space with multiple dimensions

Error = $E(vb(w))$ where E is the error function and w is the matrix

I want to learn how to modify the matrix so that E trends downwards

We will see some error functions that have a derivable analytic form, and from its gradient we derive the formulas used to train the neural network

The technique used is aptly named: gradient descent

$ Delta w_(j i) = -lambda pdv(E(vb(w)), w_(j i)) $

Gradient: measure that points the direction of maximum change of a function

$ grad E = (pdv(E, w_1), pdv(E, w_2), dots, pdv(E, w_n)) $

Greedy technique

Distributing the merit or demerit of a result between all neurons, not uniform
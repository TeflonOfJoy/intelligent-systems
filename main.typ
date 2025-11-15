#import "@preview/orionotes:0.1.0": orionotes
#import "@preview/cetz:0.4.2"

#show: orionotes.with(
  title: [Intelligent Systems],
  authors: ("Nibizi Emanuel",),
  professors: ("Baroglio Cristina",),
  date: "2024/2025",
  university: [University of Turin],
  degree: [Computer Science],
  // If you want it insert and image object
  front-image: figure(
    cetz.canvas({
      import cetz.draw: *
      
      // Neural network parameters
      let input-nodes = 3
      let hidden-nodes = 4
      let output-nodes = 2
      let layer-spacing = 4
      let node-spacing = 1.8
      let node-radius = 0.45
      
      // Layer colors
      let input-color = rgb("#ff851b")  // Orange
      let hidden-color = rgb("#96aee1")  // Blue
      let output-color = rgb("#8dc159")  // Green
      
      // Helper function to draw a layer of nodes
      let draw-layer(x, count, layer-color) = {
        let start-y = -(count - 1) * node-spacing / 2
        for i in range(count) {
          let y = start-y + i * node-spacing
          circle((x, y), radius: node-radius, fill: gradient.radial(white, layer-color.lighten(30%), center: (30%, 30%)), stroke: layer-color)
        }
      }
      
      // Helper function to draw connections between layers
      let draw-connections(x1, count1, x2, count2, conn-color) = {
        let start-y1 = -(count1 - 1) * node-spacing / 2
        let start-y2 = -(count2 - 1) * node-spacing / 2
        for i in range(count1) {
          let y1 = start-y1 + i * node-spacing
          for j in range(count2) {
            let y2 = start-y2 + j * node-spacing
            line((x1 + node-radius, y1), (x2 - node-radius, y2), stroke: (paint: conn-color.lighten(50%), thickness: 0.8pt))
          }
        }
      }
      
      // Draw connections
      draw-connections(0, input-nodes, layer-spacing, hidden-nodes, input-color)
      draw-connections(layer-spacing, hidden-nodes, layer-spacing * 2, output-nodes, hidden-color)
      
      // Draw nodes
      draw-layer(0, input-nodes, input-color)
      draw-layer(layer-spacing, hidden-nodes, hidden-color)
      draw-layer(layer-spacing * 2, output-nodes, output-color)
      
      // Add layer labels
      content((0, -(input-nodes * node-spacing / 2) - 1.2), text(size: 11pt, fill: input-color)[Input Layer])
      content((layer-spacing, -(hidden-nodes * node-spacing / 2) - 1.2), text(size: 11pt, fill: hidden-color)[Hidden Layer])
      content((layer-spacing * 2, -(output-nodes * node-spacing / 2) - 1.2), text(size: 11pt, fill: output-color)[Output Layer])
    })
  ),
  preface: [I believe that at the end of the century the use of words and general educated opinion will have altered so much that one will be able to speak of machines thinking without expecting to be contradicted. \ ―   Alan Turing, Computing machinery and intelligence ],
  appendix: (
    enabled: true,
    title: "Appendices",
    body: [
      = Cryptarithmetic

        Let us say that $"SEND+MORE=MONEY"$

        We must then find a number to switch with every letter so that the equation is valid

        $S=\{1,...,9\}$

        $E=\{0,...,9\}$

        If we imagine SEND as a base 10 number we can then apply this transformation:

        We pose S as thousands, E as hundreds, N as tens and D as ones

        Which will then bring us to this equation:

        $(S*1000 + E*100 + N*10 + D) + (M*1000 + O*100 + R*10 + E) = (M*10000 + O*1000 + N*100 + E*10 + Y)$

        A constraint is always a condition that must be rigidly applied, we cannot say: I have satisfied the 99% of constraints for this problem so my solution can be valid

      = Classification and Overfitting

        Overfitting is a fundamental problem that can arise when using classification systems.

        *What does overfitting mean?* 
        The constructed model becomes too specialized to the training data, but this specialization is difficult to detect because the model performs exceptionally well on the learning set (LS).

        *Why does overfitting occur?*
        Overfitting arises because learning algorithms are *greedy* in nature—they aim to maximize a reward function. In their pursuit of maximum gain, when the algorithm encounters a non-leaf node, it evaluates the potential gain for every available attribute and selects the most significant ones.
        The algorithm calculates this gain based on its impact on the current dataset $D_t$.

        *The core problem*
        While the model will correctly classify instances from the learning set, this high performance does not guarantee that it is a good model overall.
        A model's true "goodness" depends on how well it generalizes the definition of classes beyond the training data, which in turn depends on the quality and representativeness of the learning set itself.

      == Situations that lead to overfitting

        There are multiple scenarios where overfitting can occur:

        *Inadequate learning set*

        - The learning set does not contain representative data that reflects what we want the model to recognize in practice

        *Corrupted or mislabeled data*

        The learning set contains incorrect data, such as:

        - *THREE* labelled as $3,3,3,E$
        - *ONE* labelled as $1,i,I,!$

        When faced with such inconsistent labeling, the model attempts to accommodate these contradictions by becoming extremely specialized, leading to overfitting.

      == Understanding overfitting effects

        Overfitting means that while the model may constitute a definition of the classes of interest, it incorporates generalization errors that hurt its performance on new data. Essentially, overfitting is a direct consequence of constructing an erroneous or inadequate learning set.
      
      == Solutions to overfitting

        1. *Data improvement*
        Working directly on improving the quality, consistency, and representativeness of the training data.
        2. *Testing strategies*
        Implementing robust testing methodologies to detect overfitting before deployment.
        3. *Learning strategies*
        Applying techniques during the learning process itself:
            1. *Decision tree approaches*
              For decision trees, there are two main alternatives:
                  1. *Pre-pruning(before tree construction):*
                      1. Tree construction is terminated when a certain threshold is reached—essentially a brute force strategy
                      2. This results in nodes containing instances of multiple classes that are forced to become leaves
                      3. Classification becomes probabilistic rather than deterministic, based on the distribution of instances that reach each node
                  2. *Post-pruning (after tree construction):*
                      1. Starts with a fully constructed tree and systematically removes highly specialized branches
                      2. Targets very specific cases that are suspected to be products of overfitting
                      3. Helps eliminate nodes that perform well on training data but poorly on new data

      = MDP

        A finite MDP is defined as:

        $
          S: "set of states" \
          A: "set of actions" \
          P_(a s s): "transition probability" \
          R_(a s s): "expected value of the next reward"
        $

        Evaluation function $V^pi (s)$ is an estimate of the goodness of the state s if the agent uses the policy $pi$

        $
          V^pi (s) = sum_(k=0)^infinity gamma^k
        $
    ]
  ),
  bib: bibliography("src/bib.yaml")
)

// Here goes the body of your notes
#include "src/chapters/chapter1.typ"

#include "src/chapters/chapter2.typ"

#include "src/chapters/chapter3.typ"

#include "src/chapters/chapter4.typ"

#include "src/chapters/chapter5.typ"

#include "src/chapters/chapter6.typ"

#include "src/chapters/chapter7.typ"

#include "src/chapters/chapter8.typ"

#include "src/chapters/chapter9.typ"

#include "src/chapters/chapter10.typ"

#include "src/chapters/chapter11.typ"

#include "src/chapters/chapter12.typ"

#include "src/chapters/chapter13.typ"

#include "src/chapters/chapter14.typ"

#include "src/chapters/chapter15.typ"

#include "src/chapters/chapter16.typ"

#include "src/chapters/chapter17.typ"

#include "src/chapters/chapter18.typ"

#include "src/chapters/chapter19.typ"

#include "src/chapters/chapter20.typ"
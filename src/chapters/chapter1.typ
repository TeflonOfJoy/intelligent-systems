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

#let individual-frame = frame(
  "Disclaimer",
  rgb("#ff851b"),
)

#show: frame-style(styles.boxy)

= Introduction

#individual-frame[Disclaimer][Throughout this course I experimented with different notetaking methods, including writing by hand, as such a large portion of these notes is comprised of embedded images]

This course covers the fundamental concepts of Artificial Intelligence. The book used throughout these notes, which will allow for a better understanding of the content hereafter, can be found in the bibliography @russell2020artificial.

#proposition[Question][Is automation intelligence?]

For example lets take the Turing test as it was administered in the 1950s:
Turing Test 1950:

Q: Please write a sonnet on the subject of the Forth Bridge

A: The machine can’t (imitates a human answer)

Q: Please add 34566 to 889024

A: The machine pauses for a moment and then answers (imitates a human answer)

Q: Do you play chess?

A: Yes

The machine passed the Turing test even if it is not really “intelligent”.

The term “Artificial Intelligence” was born in 1956 thanks to John McCarthy at Dartmouth College.

Another interesting experiment is the famous Chinese Room by John Searle:

- A program is instructed to answer to some Chinese ideograms with other corresponding ideograms ( a table of possible questions and related answers)
- The outside perception is that the program understands Chinese, when it really doesn’t.
- Now let’s remove the computer and put in its place a person that doesn’t understand Chinese: nothing changes.
- It’s simple pattern matching: “Instantiating a computer program is never by itself a sufficient condition of intersectionality”

From now on we will divide AI in two categories:

- Strong AI: Tries to reproduce human intelligence, how people behave. Has applications mostly in behavioural sciences.

- Weak AI: Task-oriented, tries to solve problems that require human intelligence.
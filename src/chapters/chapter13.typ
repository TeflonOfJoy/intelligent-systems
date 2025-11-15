#import "@preview/curryst:0.5.1": rule, prooftree

= Refutation reasoning in FOL

== Skolem functions

$forall x  exists y   "HOME"(y) and "LIVES"(x,y)$

We want to remove the existential quantifier without losing information in the sentence, that would happen if we were to use the Existential Instantiation → the sentence would become $forall x  "HOME"(K) and "LIVES"(x,K)$

That would mean that everyone lives in the same home, to solve this problem we apply a more general rule of which Existential Instantiation is a particular instance

$forall x  exists y   "HOME"(text(fill: #rgb("#ff69b4"), y)) and "LIVES"(x,text(fill: #rgb("#ff69b4"), y))$

#text(fill: rgb("#ff69b4"),"y: fz(x)") it is crucial that the y is tied to the x, a thing that would not be possible without using skolem functions

$forall x   "HOME"(f_z(x)) and "LIVES"(x,f_z(x))$

$forall x_1,x_2  F(x_1,x_2,f_x(x_1,x_2))$

When using a skolem function the variable y is commuted into a function of x

$
forall x_1,dots,x_n  exists y  F(x_1,dots,x_n,y)
$

$
arrow.b
$

$
forall x_1,dots,x_n  F(x_1,dots,x_n,f_z(x_1,dots,x_n))
$

fz: skolem function

Note: a skolem function is needed for every existential quantifier that's removed

== Binary resolution

#align(center)[
  #prooftree(
    rule($l_1 or dots or l_(i-1) or l_(i+1) or dots or l_k or m_1 or dots or m_(j-1) or m_(j+1) or dots or m_n$, $l_1 or dots or l_i or dots or l_k$, $m_1 or dots or m_j or dots or m_n$)
  )
]

Substitution with $theta$ as unifier of $l_i$ and $not m_j$

Example:

1. everyone who loves animals is loved by someone
2. everyone who kills animals is not loved by anyone
3. Jack loves all animals
4. Either Jack or Curiosity killed the cat whose name is Tuna
5. Did Curiosity kill the cat?

As a first order logic knowledge base:

$ forall x  [forall y  "Animal"(y) arrow.r.double "Loves"(x,y)] arrow.r.double [exists y  "Loves"(y,x)] $ <a>

$ forall x  [exists z  "ANIMAL"(z) and "KILLS"(x,z)] arrow.r.double [forall y  not "LOVES"(y,x)] $ <b>

$ forall x  "ANIMAL"(x) arrow.r.double "LOVES"("Jack",x) $ <c>

$ "KILLS"("Jack","Tuna") or "KILLS"("Curiosity","Tuna") $ <d>

$ "CAT"("Tuna") $ <e>

$ forall x  "CAT"(x) arrow.r.double "ANIMAL"(x) $ <f>

$ not "KILLS"("Curiosity", "Tuna") $ <g>

Now we will transform this KB from FOL to CNF:

$ "ANIMAL"(F(x)) or "LOVES"(G(x),x) $ <a1>

$ not "LOVES"(x,F(x)) and "LOVES"(G(x),x) $ <a2>

$ not "LOVES"(y,x) or not "ANIMAL"(z) or not "KILLS"(x,z) $ <b2>

$ not "ANIMAL"(x) or "LOVES"("Jack",x) $ <c2>

$ "KILLS"("Jack","Tuna") or "KILLS"("Curiosity","Tuna") $ <d2>

$ "CAT"("Tuna") $ <e2>

$ not "CAT"(x) or "ANIMAL"(x) $ <f2>

$ not "KILLS"("Curiosity","Tuna") $ <g2>

Note: Remember all clauses are in conjunction with each other (Definition of CNF)

To solve this we will use the Forward Chaining algorithm to deduce the absurd (the empty clause)

Let's start from the fact Cat(Tuna) and the clause ¬CAT(x) or ANIMAL(x)

1. $"CAT"("Tuna")    not "CAT"(x) or "ANIMAL"(x) arrow.r "ANIMAL"("Tuna")$ with $theta = {x slash "Tuna"}$

2. $"ANIMAL"("Tuna")    not "LOVES"(y,x) or not "ANIMAL"(z) or not "KILLS"(x,z) arrow.r not "LOVES"(y,x) or not "KILLS"(x,"Tuna")$ with $theta = {z slash "Tuna"}$

Now we need to use another clause

3. $"KILLS"("Jack","Tuna") or "KILLS"("Curiosity","Tuna")    not "KILLS"("Curiosity","Tuna") arrow.r "KILLS"("Jack","Tuna")$

The two reasoning trees are now converging

4. $not "LOVES"(y,x) or not "KILLS"(x,"Tuna")    "KILLS"("Jack","Tuna") arrow.r not "LOVEX"(y,"Jack")$ with $theta = {x slash "Jack"}$

5. $not "LOVES"(x,F(x)) and "LOVES"(G(x),x)    not "ANIMAL"(x) or "LOVES"("Jack",x) arrow.r not "ANIMAL"(F("Jack")) or "LOVES"(G("Jack"),F("Jack"))$ with $theta = {x slash "Jack", x' slash F("Jack")}$

6. $not "ANIMAL"(F("Jack")) or "LOVES"(G("Jack"),F("Jack"))    "ANIMAL"(F(x)) or "LOVES"(G(x),x) arrow.r "LOVES"(G("Jack"),"Jack")$ with $theta = {x slash "Jack"}$

Now our reasoning is practically over, we reduced it to two clauses constituted by a single symbol one positive and one negative:

$not "LOVEX"(y,"Jack")    "LOVES"(G("Jack"),"Jack") arrow.r square$ with $theta = {y slash G("Jack")}$

We have found the empty clause and thus proven the absurd
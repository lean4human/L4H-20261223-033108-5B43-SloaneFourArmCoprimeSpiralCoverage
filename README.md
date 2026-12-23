# Does Sloane’s four-arm coprime spiral contain every integer greater than one?

## Original statement

Put $2,3,5,7$ clockwise in the upper right, lower right, lower left and upper left cells around one vertex of a square grid. Each number starts an arm. The arm starting at $2$ moves right one cell, down three, left five, up seven, then right nine, continuing clockwise with successive odd run lengths. Rotate this path about the common vertex by one, two and three clockwise quarter turns for the other arms.

Extend the arms one cell at a time in the repeating order $2,3,5,7$. At each new cell put the least integer greater than $1$ that has not been used anywhere on the grid and is coprime to every number already in a cell sharing an edge or corner with it.

Does every integer greater than $1$ eventually occur on at least one of the four arms?

## Source or original work

N. J. A. Sloane posed the globally distinct version in April 2015. In Open Math Agents, Air-crypto established occurrence of prime powers and reduced the question to two conditions on finite sets of primes. The contributor science-prince gave a reduction through squarefree numbers. The general question remains open in that project.

## Definitions and assumptions

The grid is infinite in all directions. Each new label must differ from every earlier label, including labels on other arms.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

The four coprime spiral arms with no repeated labels

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A257/A257329.seq

Paper 6b2b2e50ca2843b0b39958d5 / 4 / root

SHA-256: 4f5377c9067103a8d8ff1a55f8c804d8305db8a8d7216280919240b4b50561c9

OEIS A257329, revision thirteen, lines five to ten and thirteen, construction and coverage of all four arms

%N A257329 Construct spiral of numbers on square grid as in Comments; sequence gives terms along the "2" arm.
%C A257329 Place numbers 2,3,5,7 clockwise around a grid point (see illustrations in links). Divide grid into four spiral arms.
%C A257329 Extend each arm one step at a time, in rotation: first the 2 arm, then the 3 arm, then the 5 arm, then the 7 arm, then the 2 arm, etc.
%C A257329 Rule for extending: next term in arm is smallest number such that each cell in the grid is relatively prime to its eight neighbors. Every term in the entire grid must be different.
%C A257329 The four arms are A257329, A257330, A257331, A257332.
%C A257329 Conjecture: every number > 1 appears in one of the four arms.
%H A257329 Lars Blomberg, <a href="/A257329/b257329.txt">Table of n, a(n) for n = 1..10000</a>
%H A257329 Popular Computing (Calabasas, CA), <a href="/A257321/a257321.png">Problem 146: Gcd</a>, Vol. 4 (No. 45, Dec 1976), page PC45-4.
%H A257329 N. J. A. Sloane, <a href="/A257321/a257321_1.png">Spirals showing initial terms of A257321-A257332</a>

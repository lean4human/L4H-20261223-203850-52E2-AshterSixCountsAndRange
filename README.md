# Counts and verification range for sums of two primes with different prime conditions

## Original statement

For a positive integer $n$ let $a(n)$ count the ordered pairs of primes $(p,q)$ such that
$$p+q=6n,\qquad 2p+1\ \text{and}\ 4q+1\ \text{are prime}.$$
The roles of the summands are fixed. They may be equal.

For every positive integer $n$, the following count equals $a(n)$. Scan the primes $q$ from $2$ through $6n-2$ and count each $q$ once if $6n-q$, $2(6n-q)+1$ and $4q+1$ are all prime.

The counts from $a(1)$ to $a(87)$ in row order are

$1,1,2,1,1,2,2,3,2,2,3,2,3,3,4$

$5,4,3,1,5,5,3,3,2,5,4,3,5,2,5$

$5,4,3,5,5,5,4,4,2,4,6,6,4,2,4$

$5,4,5,3,4,6,5,7,3,7,4,1,3,2,5$

$5,5,5,2,5,4,3,2,3,4,4,6,6,4,4$

$7,4,2,3,3,7,4,7,4,5,6,6$

The only pair for $6$ is $(3,3)$, giving the additional primes $7$ and $13$. For $18$ the complete list is $(11,7)$ and $(5,13)$. The additional primes are $23,29$ and $11,53$ respectively.

Ali Ashter reports that $a(n)>0$ for every integer $1\le n\le 22906492166$.

## Source or original work

Ali Ashter supplied the table, examples, programs and verification range in A397526. Jason Yuen adjusted the Mathematica output to print all 87 terms. Open Math Agents records finite existence checks through index 6000 by contributors including faddat, josephabickel, dogaozden and derek1403.

## Definitions and assumptions

The counting rule applies for every positive $n$. The table gives exact numbers through $n=87$. The reported existence check ends at $n=22906492166$, where the sum is $137438952996$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Representing multiples of six by primes with two different prime conditions

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A397/A397526.seq

Paper 6b2ba51848baa47a9b8b4393 / 5 / root

SHA-256: 601cfcb3ce92bb4da0e944e10cdcbdbbf789645c5ca1761a9e77f2d050f60346

Ali Ashter, OEIS A397526, revision twenty, lines two through twelve, table of counts, finite verification on line nine and examples for six and eighteen.

%S A397526 1,1,2,1,1,2,2,3,2,2,3,2,3,3,4,5,4,3,1,5,5,3,3,2,5,4,3,5,2,5,5,4,3,5,
%T A397526 5,5,4,4,2,4,6,6,4,2,4,5,4,5,3,4,6,5,7,3,7,4,1,3,2,5,5,5,5,2,5,4,3,2,
%U A397526 3,4,4,6,6,4,4,7,4,2,3,3,7,4,7,4,5,6,6
%N A397526 Number of ways to write 6*n as p + q, where p and q are primes such that 2*p+1 and 4*q+1 are also prime.
%C A397526 For p > 3, 2*p+1 prime forces p == 2 (mod 3), and for q > 3, 4*q+1 prime forces q == 1 (mod 3); hence p + q is a multiple of 6 whenever p, q > 3, which is why only multiples of 6 are considered.
%C A397526 Conjecture: a(n) > 0 for all n > 0.
%C A397526 The conjecture implies that there are infinitely many Sophie Germain primes (A005384) and infinitely many primes q with 4*q+1 prime (A023212): if either set were finite, the other would contain m - s for some fixed s for a positive proportion of multiples m of 6, contradicting the fact that the primes have density zero.
%C A397526 This has been verified for all n <= 22906492166.
%e A397526 a(1) = 1 since 6 = 3 + 3 with 3, 3, 7 and 13 all prime.
%e A397526 a(3) = 2 since 18 = 11 + 7 with 11, 7, 23 and 29 all prime; 18 = 5 + 13 with 5, 13, 11 and 53 all prime.
%t A397526 a[n_] := With[{m = 6 n}, Count[Prime[Range[PrimePi[m - 2]]], q_ /; PrimeQ[4 q + 1] && PrimeQ[m - q] && PrimeQ[2 (m - q) + 1]]]; Table[a[n], {n, 1, 87}]

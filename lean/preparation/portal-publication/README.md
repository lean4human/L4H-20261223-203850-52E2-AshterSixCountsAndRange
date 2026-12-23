# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counts and verification range for sums of two primes with different prime conditions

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

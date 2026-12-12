# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Burstein’s question on Wilf equivalence after appending a maximum

## Original statement

    Does the following implication hold for every pair of finite permutations $\alpha$ and $\beta$?
    $$
    \bigl[\forall n\ge 0,\ |\operatorname{Av}_n(\alpha\oplus 1)|=|\operatorname{Av}_n(\beta\oplus 1)|\bigr]
    \quad\Longrightarrow\quad
    \bigl[\forall B,\ |\operatorname{FRP}_B(\alpha)|=|\operatorname{FRP}_B(\beta)|\bigr],
    $$
    where $B$ ranges over Ferrers boards. Prove the implication or give two permutations satisfying its premise and a Ferrers board on which their avoidance counts differ.

## Source or original work

    Vincent Vatter, An Assortment of Problems in Permutation Patterns: Unimodality, Equivalence, Derangements, and Sorting, arXiv version two (2026). Section Three, page twelve. Alexander Burstein raised Question Three point Six at Permutation Patterns 2025, as reported by Vatter.

## Definitions and assumptions

    The direct sum $\pi\oplus 1$ appends a new maximum to $\pi$. The set $\operatorname{Av}_n(\pi)$ consists of the permutations of length $n$ having no subsequence in the same relative order as $\pi$.
    
    A full rook placement on a Ferrers board has exactly one rook in each row and column. It contains $\pi$ if the rooks in some selected columns, read from left to right, have the same relative order as $\pi$ and every intersection of those columns with the rows of those rooks belongs to the board. The set $\operatorname{FRP}_B(\pi)$ consists of the full rook placements on $B$ that avoid $\pi$.

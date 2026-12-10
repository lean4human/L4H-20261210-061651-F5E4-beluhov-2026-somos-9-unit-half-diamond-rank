# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Infinite half-diamond rank of the unit Somos sequence of order nine

## Original statement

    Let $s$ be the unit Somos sequence of order $9$. Is the half-diamond rank of $s\times s$ infinite? Equivalently, for every positive integer $k$, do admissible offsets of size $k$ exist for which $\det M\ne 0$, with $M$ as defined below?

## Source or original work

    Nikolai Beluhov, Diamond Determinants and Somos Sequences, arXiv:2602.24239v2 (17 June 2026). §10, printed and PDF p. 23, second paragraph, second question, unit-sequence clause.

## Definitions and assumptions

    The sequence $s:\mathbb Z\to\mathbb C$ has $s_0=\cdots=s_8=1$ and satisfies
    
    $$
    s_t s_{t+9}
    = s_{t+1}s_{t+8}+s_{t+2}s_{t+7}+s_{t+3}s_{t+6}+s_{t+4}s_{t+5}
    \qquad(t\in\mathbb Z).
    $$
    
    The seed and recurrence determine a unique sequence with no zero terms. Forward and backward recursion starting from the seed give positive real terms. The outer-product matrix $s\times s$ has entry $s_u s_v$ at $(u,v)$.
    
    For size $k$, choose integer diagonal offsets $d_0,\ldots,d_{k-1}$ and anti-diagonal offsets $e_0,\ldots,e_{k-1}$. Each list has pairwise distinct entries, and $d_i\equiv e_j\pmod{2}$ for all $i,j$. In at least one of the two lists all entries are congruent modulo $4$. These conditions define the admissible offsets. Their half-diamond submatrix $M$ has entries
    
    $$
    M_{ij}=s_{(d_i+e_j)/2}\,s_{(e_j-d_i)/2}.
    $$

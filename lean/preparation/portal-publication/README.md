# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A linear-weight pairwise maximin share barrier at surplus six with distinct strict rankings and full row rank

## Original statement

    Can one give an explicit family of strictly positive integer additive valuation profiles, one for each integer $n\ge 3$, on $n$ agents and $m=n+6$ indivisible goods, for which the optimal pairwise maximin share (PMMS) approximation factor is at most $\frac{78}{79}$? The same family must cover $n=4$ and $n=5$. Each agent must rank all goods strictly, the agents' rankings must be pairwise distinct, and the real weight matrix must have row rank $n$. The maximum item weight must be $O(m)$ with a constant independent of $n$.

## Source or original work

    Haoyu Wu, Zhe Hou and Jin Song Dong (2026), Sharp Nonexistence Threshold and Constant-Surplus Lifting for Pairwise Maximin Share, arXiv:2612.14349v1. Section 6, fourth open problem, final branch, PDF pages 7–8. The common ranking and rank conditions start on page 7. The surplus-six and score conditions are on page 8.

## Definitions and assumptions

    For agent $i$, write $w_{ig}$ for the positive integer weight of good $g$ and $v_i(S)=\sum_{g\in S} w_{ig}$ for the value of a bundle. An allocation $A=(A_1,\dots,A_n)$ is a complete labelled partition of the goods, with empty bundles allowed. For an ordered pair $i\ne j$, set $S=A_i\cup A_j$ and define the benchmark
    $$
    \mu_i^{(2)}(S)=\max_{T\subseteq S}\min\{v_i(T),v_i(S\setminus T)\}.
    $$
    The score of $A$ is the minimum of $\min\{1,v_i(A_i)/\mu_i^{(2)}(A_i\cup A_j)\}$ over ordered pairs with positive benchmark, taking the minimum of an empty collection as $1$. The optimal factor is the maximum of that score over all complete allocations.

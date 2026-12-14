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

## Source attribution

Authors: Haoyu Wu, Zhe Hou, Jin Song Dong

Location: Section 6, fourth open problem, final branch, PDF pages 7–8. The common ranking and rank conditions start on page 7. The surplus-six and score conditions are on page 8.

Wu, Hou and Dong posed this branch in the first arXiv version. Paul Gölz supplied the three-agent approximation counterexample, whose final two rows are reused. The fixed Trureturing theorem constructs the full family and proves its exact optimum.

Previous manuscript commit: `727ce5c2f8b4f836946a12e6f2cf52eff5772fec`

## 中文题面

能否给出一个严格正整数可加赋值的显式实例族，使得对于每个整数 $n\ge 3$，相应实例恰有 $n$ 名参与者和 $m=n+6$ 件不可分物品，而且最优两两最大最小份额（PMMS）近似因子至多为 $\frac{78}{79}$？同一实例族须覆盖 $n=4$ 和 $n=5$。每位参与者对全部物品的排序均为严格排序，任意两位参与者的排序不同，且权重矩阵在实数域上的行秩为 $n$。最大单件权重须为 $O(m)$，其中常数与 $n$ 无关。

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Liang–Sagan Question 8.6(a) on the middle order of ordered pinnacle fibres

## Original statement

    For every nonnegative integer $n$ and every attainable ordered pinnacle word $\sigma$, is the middle order restricted to $\operatorname{Pin}_n(\sigma)$ a distributive lattice?

## Source or original work

    Jinting Liang and Bruce E. Sagan. Log-concavity and log-convexity via distributive lattices. Order 43 (2026), Article 21. DOI 10.1007/s11083-026-09735-2. arXiv:2408.02782v2. §8.2, Question 8.6(a), printed and PDF p. 35. The ordered fibre is defined on p. 34, and §6 defines the inversion-top table and middle order on pp. 17–18.

## Definitions and assumptions

    A pinnacle of a permutation $\pi\in S_n$ is the value $\pi_i$ at an internal position with $\pi_{i-1}<\pi_i>\pi_{i+1}$. The ordered pinnacle word lists these values from left to right. The fibre $\operatorname{Pin}_n(\sigma)$ consists of the permutations with word $\sigma$. Attainability means this fibre is nonempty, and the empty word is allowed. For each value $v\in[n]$, let $\iota_v(\pi)$ count values smaller than $v$ to its right in $\pi$. The middle order is $\pi\preceq\tau$ if $\iota_v(\pi)\leq\iota_v(\tau)$ for every $v$. Joins and meets are taken within the fibre using this induced order.

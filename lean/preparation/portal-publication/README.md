# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kasel’s displacement ladder conjecture for the Erdős–Graham dyadic set

## Original statement

    For each integer $m\ge2$, let $S_m=S_A\cap[1,4^m]$ and $D=S_A\cap[1,16]=\{3,4,9,10,11,12,13,14,15,16\}$. For a normalized valid scheme on $S_m$, put $\delta(v)=s(v)-b(v)/2$. Let $L(m)$ be the minimum of $\max_{v\in D}\delta(v)$ over all such schemes. Is $L(m)=m-2$ for every $m\ge2$?

## Source or original work

    William Kasel, Structural rigidity in the Erdős–Graham two-set permutation problem, arXiv:2609.02939v1 (31 August 2026), DOI 10.48550/arXiv.2609.02939. Appendix B.4, “The displacement ladder”, printed p. 20. The opening display defines $L(m)$ and the final paragraph begins “The conjectured growth $L(m)=m-2$”.

## Definitions and assumptions

    For an integer $v\ge2$, the dyadic block index $b(v)$ is the unique integer $k\ge1$ with $2^{k-1}<v\le2^k$. The set $S_A$ consists of all values in blocks with even $k\ge2$. A scheme assigns a natural-number stage $s(v)$ and a natural-number position $r(v)$ within that stage to each $v\in S_m$. Positions are distinct within each stage. The concatenation orders values by increasing stage and then by increasing position. Validity requires that no three terms in position order form a strictly increasing or strictly decreasing arithmetic progression. Normalization means $s(v)\ge b(v)/2$ throughout $S_m$. The objective only bounds displacements on $D$. Equivalently, for each $m\ge2$ a normalized valid scheme has $\delta(v)\le m-2$ for every $v\in D$, and every normalized valid scheme has $\delta(v)\ge m-2$ for some $v\in D$.

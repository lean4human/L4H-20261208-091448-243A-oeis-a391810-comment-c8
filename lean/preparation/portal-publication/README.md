# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s OEIS A391810 Comment (C.8) on the last entry in each even row

## Original statement

    For each integer $m\ge 1$, define row $m$ of Hanna’s Laurent coefficient triangle by
    $$
    B_m=\left\lfloor\frac{m+1}{2}\right\rfloor^2,\qquad
    S_m(x)=\sum_{j\in\mathbb Z} x^j(1-x^j)^{m+j},\qquad
    T(m,k)=[x^{-k}]S_m(x)\quad(0\le k\le B_m).
    $$
    Expand at $x=0$ in the formal Laurent field $\mathbb Q((x))$ and sum coefficientwise. Negative integer powers use inverses in that field. The summand with $j=0$ is zero.
    
    Prove that for every integer $n\ge 1$, the last entry of row $2n$ satisfies
    $$
    T(2n,n^2)=(-1)^{n-1}n.
    $$

## Source or original work

    Paul D. Hanna posed (C.8) in OEIS A391810 under “Conjectural formulas for the terms of this triangle”. Haobo Ma and Wenlin Zhang later proved the full identity in Corollary 3 of their version 4 note. TrureTuring formalized it as the second conjunct of the theorem endpoints.

## Definitions and assumptions

    $m,n$ are positive integers and the column index $k$ is an integer in $[0,B_m]$. The entry in the claim has $m=2n$ and $k=n^2=B_{2n}$. All coefficients and the signed equality are interpreted in $\mathbb Q$.

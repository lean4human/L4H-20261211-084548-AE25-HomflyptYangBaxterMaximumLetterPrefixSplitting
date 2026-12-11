# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Splitting the Maximum-Letter Prefix Subcomplex in HOMFLYPT Yang–Baxter Homology

## Original statement

    For each integer $m\ge 1$, let $C_\bullet^m$ be the two-term HOMFLYPT Yang–Baxter chain complex over $k=\mathbb{Z}[y^2]$ on the ordered alphabet $X^{(m)}=\{v_1<\cdots<v_m\}$. Set $D_0^m=0$. For each $n\ge 1$, let $D_n^m=v_m C_{n-1}^m$ be the $k$-span of the length-$n$ basis words whose first letter is $v_m$. The remaining $n-1$ letters may be any letters of $X^{(m)}$, including further copies of $v_m$.
    
    Does the inclusion $D_\bullet^m\hookrightarrow C_\bullet^m$ split as a map of chain complexes for every $m\ge 1$? Equivalently, for each $m$ does there exist a single family of $k$-linear maps $p_n:C_n^m\to D_n^m$ for all $n\ge 0$ such that
    $$
    p_n\circ\iota_n=\mathrm{id}_{D_n^m}\quad(n\ge 0),\qquad
    p_{n-1}\circ\partial_n=\partial_n^D\circ p_n\quad(n\ge 1),
    $$
    where $\iota_n$ is the inclusion and $\partial_n^D$ is the restricted boundary?

## Source or original work

    Anthony Christiana and coauthors, Low Dimensional Homology of the Yang-Baxter Operators Yielding the HOMFLYPT Polynomial, 2025. Conjecture Five dot Seven, part one, on page eighteen of the first arXiv version.

## Definitions and assumptions

    Write $t=y^2$, an indeterminate over $\mathbb{Z}$. In degree $n$, the module $C_n^m$ is free on the length-$n$ words in $X^{(m)}$, with the empty word as the sole basis word in degree zero. On adjacent letters $a,b\in X^{(m)}$, the normalized operator acts by
    $$
    R^{(m)}(a\otimes b)=
    \begin{cases}
    (1-t)(a\otimes b)+t(b\otimes a),&a<b,\\
    b\otimes a,&a\ge b.
    \end{cases}
    $$
    For the left face $d_i^\ell$, apply this operator to successive adjacent pairs from positions $(i-1,i)$ down to $(1,2)$, then delete the first letter. For the right face $d_i^r$, start at $(i,i+1)$ and continue to $(n-1,n)$, then delete the last letter. If there are no crossings, use only the corresponding deletion. Extend the faces $k$-linearly and set
    $$
    \partial_n=\sum_{i=1}^n(-1)^i(d_i^\ell-d_i^r)\quad(n\ge 1),\qquad \partial_0=0.
    $$
    Prepending the maximum letter satisfies $\partial_n(v_m w)=-v_m\partial_{n-1}(w)$ for $n\ge 2$. The two faces agree in degree one, so $\partial_1=0$. Thus the ambient boundary restricts to $D_\bullet^m$.

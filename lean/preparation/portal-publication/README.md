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

## Source attribution

Authors: Anthony Christiana, Ben Clingenpeel, Huizheng Guo, Jinseok Oh, Józef H. Przytycki, Xiao Wang, Hongdae Yun

Location: Section Five dot One, page eighteen, Conjecture Five dot Seven, part one. Definitions One dot Five and One dot Seven on pages three and four give the normalized operator and face maps. Proposition Five dot Five on page eighteen gives the boundary identity for ordered concatenation.

Anthony Christiana, Ben Clingenpeel, Huizheng Guo, Jinseok Oh, Józef H. Przytycki, Xiao Wang, and Hongdae Yun posed this conjecture in the first arXiv version published in February 2025.

Previous manuscript commit: `b94a688cc891830e15145d496d21d4e96e3488b5`

## 中文题面

对每个整数 $m\ge 1$，设 $C_\bullet^m$ 为有序字母表 $X^{(m)}=\{v_1<\cdots<v_m\}$ 在系数环 $k=\mathbb{Z}[y^2]$ 上的二项 HOMFLYPT 杨–巴克斯特链复形。令 $D_0^m=0$。对每个 $n\ge 1$，令 $D_n^m=v_m C_{n-1}^m$ 为全部以 $v_m$ 起首的长为 $n$ 的基字在 $k$ 上的张成子模。余下的 $n-1$ 个字母可以取自整个 $X^{(m)}$，允许再次出现 $v_m$。

对每个 $m\ge 1$，包含映射 $D_\bullet^m\hookrightarrow C_\bullet^m$ 是否都在链复形层面分裂？等价地，对每个 $m$，是否存在一族同时对所有 $n\ge 0$ 定义的 $k$-线性映射 $p_n:C_n^m\to D_n^m$，满足
$$
p_n\circ\iota_n=\mathrm{id}_{D_n^m}\quad(n\ge 0),\qquad
p_{n-1}\circ\partial_n=\partial_n^D\circ p_n\quad(n\ge 1),
$$
其中 $\iota_n$ 是包含映射，$\partial_n^D$ 是限制到子复形上的边界？

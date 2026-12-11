# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Joint range of dimension and minimum weight for sum-free codes on the ternary plane

## Original statement

    Put $V=\mathbb F_3^2$. For a first-order sum-free map $h=(h_1,h_2)\colon V\to V$, let $C_1(h)$ be the kernel over $\mathbb F_3$ of the parity-check matrix with rows $1,x,y,h_1,h_2$ evaluated at every point $(x,y)\in V$. Let $k(h)=\dim_{\mathbb F_3}C_1(h)$ and let $d(h)$ be the minimum Hamming weight of a nonzero word of $C_1(h)$, valued in $\mathbb N\cup\{\infty\}$ with empty minimum $\infty$.
    
    Determine the joint range of $(k(h),d(h))$. The proposition to prove is that for every $k\in\mathbb N$ and $d\in\mathbb N\cup\{\infty\}$,
    $$
    \bigl(\exists\, h\colon V\to V,\ \operatorname{SumFree}_1(h)\land k(h)=k \land d(h)=d\bigr)
    \ \Longleftrightarrow\
    (k,d)\in\{(4,4),(4,5),(5,4)\}.
    $$

## Source or original work

    Xiang-Dong Hou and Shujun Zhao, Further Results on Sum-Freedom of Binary and q-ary Functions, arXiv:2609.31489v1, 2026. Section Four, subsection Two, printed and PDF page fourteen. The second unnumbered question immediately after Theorem Four dot Six asks for the ranges of dimension and minimum weight. This paired classification is the ternary-plane specialization formulated in the Trureturing dossier.

## Definitions and assumptions

    The field size, ambient dimension and order are fixed at $(q,n,s)=(3,2,1)$. The notation $\operatorname{SumFree}_1(h)$ means that $\sum_{t\in\mathbb F_3}h(a+tu)\ne 0$ for every $a\in V$ and $u\in V\setminus\{0\}$. All nine points, including the origin, index code coordinates. Every map satisfying the line-sum condition is allowed, including maps with an identically zero output coordinate.

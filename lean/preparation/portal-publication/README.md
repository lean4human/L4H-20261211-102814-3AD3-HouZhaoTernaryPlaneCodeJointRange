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

    Trureturing preregistration issue 43215 and the fixed dossier on dimension and minimum weight on the ternary plane. Hou and Zhao, Further Results on Sum-Freedom of Binary and q-ary Functions, first version, Section Four, subsection Two, posed the general range question.

## Definitions and assumptions

    The field size, ambient dimension and order are fixed at $(q,n,s)=(3,2,1)$. The notation $\operatorname{SumFree}_1(h)$ means that $\sum_{t\in\mathbb F_3}h(a+tu)\ne 0$ for every $a\in V$ and $u\in V\setminus\{0\}$. All nine points, including the origin, index code coordinates. Every map satisfying the line-sum condition is allowed, including maps with an identically zero output coordinate.

## Source attribution

Authors: Trureturing contributors

Location: The fixed Trureturing dossier on dimension and minimum weight on the ternary plane, Problem, Gap and Route. The exact instance was posed in preregistration issue 43215 and proved in pull request 43252.

Registration kind: `written-result`

Hou and Zhao posed the general parameter-range question in version one of Further Results on Sum-Freedom of Binary and q-ary Functions. ElonSG registered the precise ternary-plane problem for the Trureturing contributors and authored the merged classification. The fixed result establishes all three attainable pairs and excludes every other pair. Carlet, Ding and Yuan provide the classical distance-five construction credited by the dossier.

Previous manuscript commit: `ee649dcc5e20725529cfaae1a0f06e82417c5f54`

## 中文题面

令 $V=\mathbb F_3^2$。设 $h=(h_1,h_2)\colon V\to V$ 是一阶和自由映射。令 $C_1(h)$ 为如下校验矩阵在 $\mathbb F_3$ 上的核：五行分别为 $1,x,y,h_1,h_2$ 在所有点 $(x,y)\in V$ 上的取值。令 $k(h)=\dim_{\mathbb F_3}C_1(h)$，令 $d(h)$ 为 $C_1(h)$ 的非零码字的最小汉明重量，值域为 $\mathbb N\cup\{\infty\}$，空集的最小值约定为 $\infty$。

求 $(k(h),d(h))$ 的联合取值范围。待证命题为：对任意 $k\in\mathbb N$ 和 $d\in\mathbb N\cup\{\infty\}$，
$$
\bigl(\exists\, h\colon V\to V,\ \operatorname{SumFree}_1(h)\land k(h)=k \land d(h)=d\bigr)
\ \Longleftrightarrow\
(k,d)\in\{(4,4),(4,5),(5,4)\}.
$$

## 中文来源说明

Trureturing 第四三二一五号预注册及固定档案《三元平面上和自由码的维数与最小重量》。侯、赵的论文第一版第四节第二小节提出一般参数范围问题。

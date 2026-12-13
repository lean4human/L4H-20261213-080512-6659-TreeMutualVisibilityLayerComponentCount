# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Connected component counts of mutual-visibility layers in trees

## Original statement

    Can the active-branch decomposition yield a closed formula for the number of connected components of each fixed-cardinality mutual-visibility layer of a finite tree? Prove the following formula for the layer of size $k$ of $T$.
    
    $$
    [X^k]\left(1+X+\mathbf{1}_{\{|V(T)|\ge 2\}}X^2+
    \sum_{K}\prod_{v\in K}\sum_{j=a_K(v)}^{m_K(v)}
    \binom{m_K(v)}{j}X^j\right).
    $$
    
    Here $[X^k]$ extracts the coefficient of $X^k$, and $K$ runs over all nonempty vertex sets inducing a connected subgraph of $T$. For $v\in K$, let $N_T(v)$ be its neighbor set and put
    
    $$
    d_K(v)=|N_T(v)\cap K|,\qquad m_K(v)=|N_T(v)\setminus K|,\qquad
    a_K(v)=\begin{cases}
    3-d_K(v),&d_K(v)\le 1,\\
    0,&d_K(v)\ge 2.
    \end{cases}
    $$
    
    A sum with lower limit above its upper limit is zero. The indicator equals one when $T$ has at least two vertices and zero otherwise.

## Source or original work

    Julián A. Fresán-Figueroa, Ilán A. Goldfeder and Aldo Lozano-Piña, Reconfiguration graphs of mutual-visibility sets, arXiv:2610.24324v1 (2026). DOI 10.48550/arXiv.2610.24324. Section seven, final paragraph, opening question about using the active-branch decomposition to count the components of layers in trees.

## Definitions and assumptions

    Let $T$ be a finite nonempty simple undirected tree. A set $S\subseteq V(T)$ is a mutual-visibility configuration if, for each pair of distinct vertices $u,v\in S$, the unique $u$–$v$ path in $T$ has no internal vertex in $S$.
    
    For $k\ge 0$, the layer of size $k$ has all such $S$ of cardinality $k$ as vertices. Two configurations $S$ and $S'$ are adjacent if $S\setminus S'=\{x\}$ and $S'\setminus S=\{y\}$ for adjacent host vertices $x,y$. This slides one token to an unoccupied neighbor and preserves mutual visibility.
    
    Each isolated configuration counts as one component. The paper names layers for feasible sizes. In the formula, any size with no configurations is treated as an empty graph and contributes zero components.

## Source attribution

Authors: Julián A. Fresán-Figueroa, Ilán A. Goldfeder, Aldo Lozano-Piña

Location: Section seven, final paragraph, opening question about using the active-branch decomposition to count the components of layers in trees.

Fresán-Figueroa, Goldfeder and Lozano-Piña describe the connected component of a given configuration through the active-branch decomposition. Trureturing gives the coefficient formula for the total count by indexing all components using connected cores and neighbor choices.

Previous manuscript commit: `d1d66da5232c7816bb119bb17c84871d4148af38`

## 中文题面

能否利用活跃分支分解，求出有限树的各个固定基数互可见层的连通分支数？证明树 $T$ 的大小为 $k$ 的层的连通分支数由下式给出。

$$
[X^k]\left(1+X+\mathbf{1}_{\{|V(T)|\ge 2\}}X^2+
\sum_{K}\prod_{v\in K}\sum_{j=a_K(v)}^{m_K(v)}
\binom{m_K(v)}{j}X^j\right).
$$

其中 $[X^k]$ 表示提取 $X^k$ 的系数，$K$ 遍历在 $T$ 中诱导出连通子图的所有非空顶点集。对 $v\in K$，记 $N_T(v)$ 为其邻点集，并令

$$
d_K(v)=|N_T(v)\cap K|,\qquad m_K(v)=|N_T(v)\setminus K|,\qquad
a_K(v)=\begin{cases}
3-d_K(v),&d_K(v)\le 1,\\
0,&d_K(v)\ge 2.
\end{cases}
$$

下限大于上限时，内层和为零。当 $T$ 至少有两个顶点时，指示量取一，否则取零。

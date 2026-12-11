# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kumar–Sharma’s equality problem for total centred energy of connected regular graphs

## Original statement

    Let $G$ be a finite simple undirected graph with $n=|V(G)|\ge 2$ vertices and $m=|E(G)|$ edges. Write $A(G)$ for its adjacency matrix and $D(G)$ for the diagonal matrix of vertex degrees. For $0<\alpha<1$ define
    
    $$
    A_\alpha(G)=\alpha D(G)+(1-\alpha)A(G),\qquad C_\alpha(G)=A_\alpha(G)-\alpha\frac{2m}{n}I_n.
    $$
    
    The centred energy is $E_\alpha(G)=\|C_\alpha(G)\|_*$, where the trace norm of a real symmetric matrix is the sum of the absolute values of its eigenvalues, counted with multiplicity. Use the same definition for every induced deletion $G-v$, with the degree matrix and mean degree of $G-v$ itself. The total centred deletion energy is
    
    $$
    \ell^C_\alpha(G)=\sum_{v\in V(G)}\bigl(E_\alpha(G)-E_\alpha(G-v)\bigr).
    $$
    
    For regular $G$, Theorem 15 gives $\ell^C_\alpha(G)\le 2E_\alpha(G)$. Classify equality among connected regular graphs in the interior parameter range. The target is the assertion that for every finite connected regular graph $G$ of order at least two and every $0<\alpha<1$,
    
    $$
    \ell^C_\alpha(G)=2E_\alpha(G)\quad\Longleftrightarrow\quad |V(G)|=2.
    $$

## Source or original work

    Ravinder Kumar and Piyush Sharma, Local energy and vertex deletion for Aα-matrices, arXiv:2610.24517v1 (2026), DOI 10.48550/arXiv.2610.24517. §4 (Conclusion), printed p. 14 / PDF p. 14, second question in the paragraph beginning “The centred deletion bounds now have a complete equality classification”: “equality among regular connected graphs in the total centred bound for that range”. The parameter is strictly between zero and one. The definitions appear in §1, p. 2, and the bound is Theorem 15, equation (12), p. 11.

## Definitions and assumptions

    $G$ is finite, simple, undirected, connected, and $r$-regular for some integer $r\ge 0$. Its order satisfies $n\ge 2$. The real parameter satisfies $0<\alpha<1$. The average degree of a graph $H$ with at least one vertex is $\sum_{u\in V(H)}d_H(u)/|V(H)|=2|E(H)|/|V(H)|$. Each $G-v$ is induced on $V(G)\setminus\{v\}$. In particular, when $n=2$, both deletions are singletons with zero centred energy.

## Source attribution

Authors: Ravinder Kumar, Piyush Sharma

Location: §4 (Conclusion), printed p. 14 / PDF p. 14, second question in the paragraph beginning “The centred deletion bounds now have a complete equality classification”: “equality among regular connected graphs in the total centred bound for that range”. The parameter is strictly between zero and one.

Kumar and Sharma prove the total bound in Theorem Fifteen and strictness for connected nonregular graphs in Theorem Nineteen. Their conclusion asks for the remaining connected regular equality classification. The Trureturing project proves that equality in the interior parameter range occurs exactly for the complete graph on two vertices, as recorded in the fixed prior-solution reference.

Previous manuscript commit: `f95e43decad1699e4fa041bbcd8cb740d5aeac04`

## 中文题面

设 $G$ 为有限无向简单图，顶点数为 $n=|V(G)|\ge 2$，边数为 $m=|E(G)|$。记 $A(G)$ 为邻接矩阵，$D(G)$ 为顶点度数组成的对角矩阵。当 $0<\alpha<1$ 时，定义

$$
A_\alpha(G)=\alpha D(G)+(1-\alpha)A(G),\qquad C_\alpha(G)=A_\alpha(G)-\alpha\frac{2m}{n}I_n.
$$

中心化能量为 $E_\alpha(G)=\|C_\alpha(G)\|_*$，其中实对称矩阵的迹范数等于按重数计的特征值绝对值之和。对每个删点诱导子图 $G-v$ 也采用同一定义，使用该子图自身的度矩阵和平均度。定义总中心化删点能量

$$
\ell^C_\alpha(G)=\sum_{v\in V(G)}\bigl(E_\alpha(G)-E_\alpha(G-v)\bigr).
$$

对于正则图 $G$，定理 15 给出 $\ell^C_\alpha(G)\le 2E_\alpha(G)$。原题要求分类内点参数范围内达到等号的连通正则图。本题目标断言，对任意阶数至少为二的有限连通正则图 $G$ 及任意 $0<\alpha<1$，均有

$$
\ell^C_\alpha(G)=2E_\alpha(G)\quad\Longleftrightarrow\quad |V(G)|=2.
$$

## 中文来源说明

Ravinder Kumar 与 Piyush Sharma，《Local energy and vertex deletion for Aα-matrices》，arXiv:2610.24517v1（2026），DOI 10.48550/arXiv.2610.24517。第 4 节结论，印刷页码与 PDF 页码均为第 14 页，第二段“Further questions concern”列举的第二个问题，询问参数严格介于零与一之间时连通正则图总中心化能量界的等号情形。定义见第 1 节第 2 页，总能量界见第 11 页定理 15 的公式 (12)。

## Mathematical value

Theorem 19 establishes strictness of the total centred bound for connected nonregular graphs at parameters strictly between zero and one. The regular equality classification completes the connected case in this range and identifies the complete graph on two vertices as the unique connected extremal graph of order at least two.

## 中文价值说明

定理十九证明参数严格介于零与一之间时连通非正则图的总中心化能量界为严格不等式。正则图的等号分类补齐此范围的连通情形，并确定二阶完全图是阶数至少为二的唯一连通等号图。

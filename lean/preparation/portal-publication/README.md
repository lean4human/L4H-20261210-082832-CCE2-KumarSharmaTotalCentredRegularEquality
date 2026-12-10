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

    Ravinder Kumar and Piyush Sharma, Local energy and vertex deletion for Aα-matrices, arXiv:2610.24517v1 (2026), DOI 10.48550/arXiv.2610.24517. §4 (Conclusion), printed p. 14 / PDF p. 14, second question in the paragraph beginning “The centred deletion bounds now have a complete equality classification”: “equality among regular connected graphs in the total centred bound for that range”. The range is 0 < α < 1. The definitions appear in §1, p. 2, and the bound is Theorem 15, equation (12), p. 11.

## Definitions and assumptions

    $G$ is finite, simple, undirected, connected, and $r$-regular for some integer $r\ge 0$. Its order satisfies $n\ge 2$. The real parameter satisfies $0<\alpha<1$. The average degree of a graph $H$ with at least one vertex is $\sum_{u\in V(H)}d_H(u)/|V(H)|=2|E(H)|/|V(H)|$. Each $G-v$ is induced on $V(G)\setminus\{v\}$. In particular, when $n=2$, both deletions are singletons with zero centred energy.

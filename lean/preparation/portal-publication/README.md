# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mathar’s recurrence and D-finiteness conjecture for OEIS A001722

## Original statement

    Is the following joint conjecture true for the generalized Stirling numbers $[n+7,7]_5$ in OEIS A001722?
    
    For every natural number $n\ge 3$, the sequence $a(n)$ satisfies
    $$
    a(n)+3(-n-5)a(n-1)+(3n^2+27n+61)a(n-2)-(n+4)^3a(n-3)=0.
    $$
    The recurrence coefficients are computed in $\mathbb Z$. The sequence indices use natural subtraction.
    
    The ordinary series $G$ is D-finite over $\mathbb Q$. In other words, there exist $r\in\mathbb N$ and polynomials $p_0,\ldots,p_r\in\mathbb Q[z]$, with at least one $p_j\ne 0$, such that
    $$
    \sum_{j=0}^r p_j(z)D^jG(z)=0
    \qquad\text{in }\mathbb Q[[z]].
    $$
    The polynomials act via the canonical inclusion $\mathbb Q[z]\hookrightarrow\mathbb Q[[z]]$.

## Source or original work

    R. J. Mathar, OEIS A001722, FORMULA, 20 July 2026. Revision 25 adds the conjecture and revision 26 approves the entry. The sequence is specified by Borislav Crstici’s signed Stirling sum of 26 January 2004.

## Definitions and assumptions

    For natural numbers $N,K,n$, set
    $$
    s(N,K)=[X^K]\prod_{i=0}^{N-1}(X-i)\in\mathbb Z,\qquad
    a(n)=\sum_{k=0}^{n}(-1)^{n+k}\binom{k+2}{2}5^k\,s(n+2,k+2).
    $$
    Here $s(N,K)$ is the signed Stirling number of the first kind. The empty product is $1$ and the sum includes both endpoints. The binomial coefficients are natural numbers viewed in $\mathbb Z$. Let $G(z)=\sum_{n\ge 0}(a(n):\mathbb Q)z^n$ be the ordinary formal power series over $\mathbb Q$. Write $D$ for formal differentiation, with $D^0$ the identity.

# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Distinct eigenvalues of Àlvarez Montaner's Veronese determining matrix

## Original statement

    Let $p$ be prime and let $m,r$ be positive integers with $r+1<m$. Set $d=m-r-1$. For an integer $k$, let $M_{p,m}(k)$ be the coefficient of $z^k$ in $(1+z+\cdots+z^{p-1})^m$, with value zero for $k<0$ or $k>m(p-1)$. The determining matrix $U$ of the twisted Veronese construction is the $d\times d$ matrix with entries
    $$
    U_{ij}=M_{p,m}\bigl(r(p-1)+pi-j\bigr),\qquad 1\le i,j\le d.
    $$
    
    For every such $p,m,r$, are all the eigenvalues of $U$ distinct? Equivalently, do there exist pairwise distinct $\lambda_1,\ldots,\lambda_d\in\mathbb{C}$ such that
    $$
    \det(TI_d-U)=\prod_{i=1}^d(T-\lambda_i)
    \quad\text{in }\mathbb{C}[T]?
    $$
    An affirmative answer gives a diagonalization of $U$ over $\mathbb{C}$.

## Source or original work

    Josep Àlvarez Montaner, Generating functions associated to Frobenius algebras, Linear Algebra and its Applications 582 (2019), 310–326. DOI 10.1016/j.laa.2019.08.008. Locators refer to arXiv:1802.07096v2. §5, p. 15, final bullet. The determining matrix is defined in §4.3, p. 10.

## Definitions and assumptions

    $p$ is prime, $m,r$ are positive integers, and $r+1<m$.

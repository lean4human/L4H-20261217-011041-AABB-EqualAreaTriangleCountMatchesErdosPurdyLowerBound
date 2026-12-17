# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Apfelbaum and Sharir’s conjectural growth rate for equal-area triangles

## Original statement

    Let $g(n)$ be the maximum, over all sets of $n$ distinct points in the plane and all common areas $A>0$, of the number of triangles of area $A$ with vertices in the set. Apfelbaum and Sharir suggested that the growth could match the Erdős–Purdy lower bound. The conjectural order of growth is $$g(n)=\Theta(n^2\log\log n)\qquad(n\to\infty).$$ Equivalently, there are constants $c,C>0$ such that $c n^2\log\log n\le g(n)\le C n^2\log\log n$ for all sufficiently large integers $n$.

## Source or original work

    Roel Apfelbaum and Micha Sharir, An Improved Bound on the Number of Unit Area Triangles, arXiv:1001.4764v1 (2010), Section 2, final Discussion paragraph. This is a proposed growth rate for the planar question in Erdős Problems 1086.

## Definitions and assumptions

    Each triangle is an unordered three-element subset. The area of vertices $p,q,r\in\mathbb{R}^2$ is $\tfrac12|\det(q-p,r-p)|$. The point set may contain collinear triples, whose area is zero. Allowing zero as the common area would give the trivial maximum $\binom{n}{3}$ by taking all the points on one line. For each $A>0$, scaling every point by $A^{-1/2}$ multiplies areas by $A^{-1}$ and gives a bijection between the triangles of area $A$ and the unit-area triangles of the scaled set. Scaling back by $A^{1/2}$ is the inverse. Thus $g(n)$ is also the maximum unit-area triangle count over all sets of $n$ distinct points.

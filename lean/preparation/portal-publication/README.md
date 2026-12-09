# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Conjecture 5 on Hankel determinants of even Catalan powers at multiples of k+m

## Original statement

    Prove the following identity for all integers $n,k\ge 1$ and $m\ge -1$.
    
    $$
    (-1)^{n\binom{k+m}{2}}D_{2k+2m,-m}\bigl((k+m)n\bigr)=(n+1)^{k-1}.
    $$

## Source or original work

    Johann Cigler, Some experimental observations about Hankel determinants of convolution powers of Catalan numbers, arXiv:2308.07642v2 (2023), DOI 10.48550/arXiv.2308.07642. §2.1, p. 4, Conjecture 5, first identity in equation (18). Definitions are in §1, p. 1, equations (1)–(2).

## Definitions and assumptions

    Let $r$ and $N$ be nonnegative integers and $s$ an integer. Define the Catalan power coefficients and their shifted Hankel determinants by
    
    $$
    C(x)=\sum_{j\ge 0}\frac{1}{j+1}\binom{2j}{j}x^j,\qquad
    C_{r,j}=\begin{cases}
    [x^j]C(x)^r,&j\ge 0,\\
    0,&j<0.
    \end{cases}
    $$
    
    $$
    D_{r,s}(N)=\det\bigl(C_{r,i+j+s}\bigr)_{0\le i,j<N},\qquad D_{r,s}(0)=1.
    $$
    
    For $j>0$, Lean computes the coefficients using $\frac{r}{2j+r}\binom{2j+r}{j}$, and uses $C_{r,0}=1$. This extends to $r=0$ via $C(x)^0=1$. The shift $-m$ is an integer. Under the stated bounds $k+m$ and both exponents are nonnegative integers. In the boundary case $k=1,m=-1$, the order is zero, and the identity reads $D_{0,1}(0)=1$.

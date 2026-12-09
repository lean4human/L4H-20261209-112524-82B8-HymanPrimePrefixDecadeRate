# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hyman’s convergence rate for the first two digits of primes at powers of ten

## Original statement

    Let $\pi(N)$ count all primes $p\le N$. For $a\in\{10,\ldots,99\}$, let $\pi_a(N)$ count those primes whose first two decimal digits form $a$.
    
    Hyman asks for the convergence rate for two-digit prefixes. At the decade endpoints $N=10^j$, does every such $a$ have the exact rate
    $$
    \left|\frac{\pi_a(10^j)}{\pi(10^j)}-\frac{1}{90}\right|
    \sim \frac{|c_a|}{j}\qquad(j\to\infty,\ j\in\mathbb N)
    $$
    with the nonzero coefficient
    $$
    c_a=\frac{1}{90}\left(2+\frac19-
    \frac{(a+1)\log(a+1)-a\log a}{\log 10}\right).
    $$

## Source or original work

    Hyman, arXiv:2612.00674v1, §6.1, Open Problem 4, first question (p. 22). This formulation takes the decade-endpoint sequence from Corollary 2.2 as the two-digit analogue of the paper’s one-digit rate.

## Definitions and assumptions

    Work in base ten. Any one-digit prime contributes to $\pi(N)$ when it is at most $N$. A prime contributes to $\pi_a(N)$ only if it has at least two digits and its two most significant digits form $a$. All counts include the cutoff. The rate concerns natural-number exponents $j$ tending to infinity. The symbol $\log$ denotes the natural logarithm, and $\sim$ means that the quotient of the two sides tends to $1$.

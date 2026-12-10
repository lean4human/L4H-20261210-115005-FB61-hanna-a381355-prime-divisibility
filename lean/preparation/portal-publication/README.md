# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s prime-index divisibility conjecture (OEIS A381355)

## Original statement

    Show that a source series satisfying the conditions below exists. Hanna’s conjecture asserts that for every such series and every integer $n>1$, its coefficient $a(n)$ is an integer multiple of $p_n$. In other words, there is a $z\in\mathbb Z$ such that $a(n)=p_n z$.

## Source or original work

    Paul D. Hanna, OEIS A381355, revision 13, COMMENTS and NAME. The AUTHOR field dates the entry to March 11, 2025. OEIS A381353, revision 19, gives the source series in its NAME and its normalization in the PARI program.

## Definitions and assumptions

    Let $p_n$ be the $n$th prime in increasing order, with $p_1=2$. A source series is an ordinary formal power series $F\in\mathbb Q[[x]]$ satisfying
    $$
    [x^0]F=[x^1]F=1,\qquad [x^m]F^{p_m}=0\quad\text{for every integer }m>1.
    $$
    For each integer $n\ge 1$, define the A381355 term by
    $$
    a(n)=[x^n]\!\left(x\frac{F'(x)}{F(x)}\right)=[x^{n-1}]\frac{F'(x)}{F(x)}.
    $$
    Here $[x^k]$ extracts the coefficient of degree $k$ and $F'$ denotes the formal derivative. The constant coefficient $1$ makes $F$ invertible as a formal series.

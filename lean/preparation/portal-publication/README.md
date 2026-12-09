# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kimoto–Wakayama Conjecture 3.6 on normalized Apéry-like congruences (even weight, odd primes)

## Original statement

    For an odd prime $p$ and positive integers $m,n,s$ with $s\le mp$ and $s\le mp^{n-1}$, let $A_s(j)=\widetilde J_{2s+2}(j)$ denote the normalized even-weight Apéry-like numbers of Kimoto and Wakayama. The even-weight assertion of Conjecture 3.6 asks whether the two ratios are congruent modulo $p^n$ and whether the right-hand ratio is nonzero modulo $p^n$ for every such choice.
    
    $$\frac{p^{2sn} A_s(mp^n)}{p^{2s} A_s(mp)} \equiv \frac{p^{2s(n-1)} A_s(mp^{n-1})}{p^{2s} A_s(mp)} \not\equiv 0 \pmod{p^n}.$$

## Source or original work

    Kazufumi Kimoto and Masato Wakayama, “Apéry-like numbers for non-commutative harmonic oscillators and automorphic integrals”, arXiv:1905.01775v2 (2019). §3.5, p. 25, Conjecture 3.6, second displayed congruence (even weight). The normalized sequences are defined in §3.4, pp. 22–23.

## Definitions and assumptions

    For $s\ge 0$, set $A_s(0)=1$ at $s=0$ and $0$ otherwise. Set $A_0(1)=3/4$, $A_1(1)=1$, and $A_s(1)=0$ for $s\ge 2$. For $j\ge 2$ use the recurrence of §3.4, with $A_{-1}$ identically zero.
    
    $$4j^2 A_s(j)-(8j^2-8j+3)A_s(j-1)+4(j-1)^2 A_s(j-2)=4 A_{s-1}(j-1).$$
    
    For rational $x,y$, $x \equiv y \pmod{p^n}$ means that there exist $a,b\in\mathbb{Z}$ with $p\nmid b$ and $b(x-y)=p^n a$. Division uses Lean’s convention $x/0=0$ in $\mathbb{Q}$. If the common denominator is zero, the required noncongruence of the right-hand ratio fails.

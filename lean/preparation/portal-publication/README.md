# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Asymptotic count of generating triples of prefix reversals (Conjecture 1)

## Original statement

    Let $S_n$ be the symmetric group on $\{1,\ldots,n\}$. For $2\le \ell\le n$, let $r_\ell$ reverse the first $\ell$ positions and fix the remaining positions. Define
    $$
    f(n)=\#\{(m,k):2\le k<m<n,\ \langle r_n,r_m,r_k\rangle=S_n\}.
    $$
    Conjecture 1 asserts that for each $q\in\{0,1,2,3\}$ there exist a real $C\ge 0$ and a natural number $N$ such that for every natural number $n\ge N$ with $n\equiv q\pmod 4$,
    $$
    |f(n)-c_q n^2|\le Cn,\qquad
    (c_0,c_1,c_2,c_3)=\left(\frac{1}{13},\frac{1}{9},\frac{1}{10},\frac{1}{7}\right).
    $$

## Source or original work

    Saúl A. Blanco, Mikhail P. Golubyatnikov, Elena V. Konstantinova, Natalia V. Maslova, and Luka A. Nikiforov, Generating the symmetric group by three prefix reversals, Discrete Mathematics & Theoretical Computer Science 28(1), article 7 (2026), DOI 10.46298/dmtcs.16975, arXiv:2511.16959v3. §4.1, p. 17, Conjecture 1. The prefix reversal is defined in §1, p. 2, equation (1).

## Definitions and assumptions

    The indices $n,m,k$ are natural numbers. The prefix reversal $r_\ell$ sends position $i$ to $\ell+1-i$ for $1\le i\le\ell$. The constant $C$ and threshold $N$ may depend on $q$.

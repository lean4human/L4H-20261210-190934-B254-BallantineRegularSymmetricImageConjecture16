# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Regular elementary symmetric image counts (Ballantine et al., Conjecture 16)

## Original statement

    Decide whether the following universal claim holds. For every integer $n\ge 0$ and every $d\in\{2,3,4,5\}$, $r_{d,2}(n)-r_{d,3}(n)$ equals the printed entry below. The column for $d$ specifies a modulus $m$, and the row is the least nonnegative residue $a=n\bmod m$. Take the difference in the integers.
    
    $$
    \begin{array}{c|cccc}
    a & d=2\ (m=2) & d=3\ (m=6) & d=4\ (m=4) & d=5\ (m=10)\\
    \hline
    0 & \lfloor(n+2)/4\rfloor & 2\lfloor n/6\rfloor & \lfloor n/4\rfloor & 3\lfloor n/10\rfloor\\
    1 & 0 & \lfloor n/6\rfloor & \lfloor n/4\rfloor & 4\lfloor n/10\rfloor\\
    2 & & \lfloor n/6\rfloor+1 & \lfloor n/4\rfloor+1 & 3\lfloor n/10\rfloor\\
    3 & & 2\lfloor n/6\rfloor+1 & \lfloor n/4\rfloor+1 & 3\lfloor n/10\rfloor+1\\
    4 & & \lfloor n/6\rfloor+1 & & 3\lfloor n/10\rfloor+1\\
    5 & & \lfloor n/6\rfloor+1 & & 3\lfloor n/10\rfloor+2\\
    6 & & & & 4\lfloor n/10\rfloor+2\\
    7 & & & & 3\lfloor n/10\rfloor+2\\
    8 & & & & 3\lfloor n/10\rfloor+2\\
    9 & & & & 3\lfloor n/10\rfloor+3
    \end{array}
    $$

## Source or original work

    Cristina Ballantine, George Beck, Mircea Merca, and Bruce E. Sagan, “Elementary symmetric partitions,” arXiv:2409.11268v3 (2024), doi:10.48550/arXiv.2409.11268. Section 5, Conjecture 16 and its full table, printed and PDF p. 19.

## Definitions and assumptions

    A partition $\lambda=(\lambda_1,\ldots,\lambda_\ell)$ of $n$ has positive parts summing to $n$. The empty partition is allowed at $n=0$. Let $P_k(n)$ consist of the partitions of $n$ with at least $k$ parts. For $\lambda\in P_k(n)$, $\operatorname{pre}_k(\lambda)$ is the partition whose multiset of parts contains one product $\prod_{i\in S}\lambda_i$ for each $k$-element subset $S\subseteq\{1,\ldots,\ell\}$. Equal products retain their multiplicities. Let $\operatorname{Im}P_k(n)=\operatorname{pre}_k(P_k(n))$ be the set of distinct image partitions. An image partition is $d$-regular if $d$ divides none of its parts. Let $r_{d,k}(n)$ count the $d$-regular members of $\operatorname{Im}P_k(n)$.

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

## Source attribution

Authors: Cristina Ballantine, George Beck, Mircea Merca, Bruce E. Sagan

Location: arXiv:2409.11268v3, Section 5, Conjecture 16 and its full table, printed and PDF p. 19.

Ballantine, Beck, Merca, and Sagan posed Conjecture 16. The Trureturing contributors refute it in D5.S1.Recurrence.Partitions.BallantineRegularSymmetricImageRefutation.result at commit 5f1bb01d92f79c036c93b564d2a7931573620ef4, using d=5 and n=4.

Previous manuscript commit: `5ff595047f74476044661b628ebf35bb19c4ce40`

## 中文题名

正则初等对称像的计数差（Ballantine 等猜想 16）

## 中文题面

判断下列全称命题是否成立。对每个非负整数 $n$ 和每个 $d\in\{2,3,4,5\}$，$r_{d,2}(n)-r_{d,3}(n)$ 都等于下表中的对应值。每一列给出 $d$ 对应的模数 $m$，行号 $a=n\bmod m$ 取最小非负剩余。两计数在整数中相减。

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

## 中文假设

$n$ 的一个分拆 $\lambda=(\lambda_1,\ldots,\lambda_\ell)$ 由和为 $n$ 的正整数组成。$n=0$ 时允许空分拆。令 $P_k(n)$ 为 $n$ 的所有至少有 $k$ 个部件的分拆组成的集合。对 $\lambda\in P_k(n)$，$\operatorname{pre}_k(\lambda)$ 的部件多重集对每个含 $k$ 个元素的位置子集 $S\subseteq\{1,\ldots,\ell\}$ 包含一次乘积 $\prod_{i\in S}\lambda_i$。相同乘积保留重数。令 $\operatorname{Im}P_k(n)=\operatorname{pre}_k(P_k(n))$ 为不同像分拆组成的集合。若像分拆的每个部件均不被 $d$ 整除，则称该像分拆为 $d$-正则。$r_{d,k}(n)$ 统计 $\operatorname{Im}P_k(n)$ 中的 $d$-正则分拆。

## 中文来源说明

Cristina Ballantine, George Beck, Mircea Merca, and Bruce E. Sagan, “Elementary symmetric partitions,” arXiv:2409.11268v3 (2024), doi:10.48550/arXiv.2409.11268. 第 5 节猜想 16 及其完整表格，印刷与 PDF 第 19 页。

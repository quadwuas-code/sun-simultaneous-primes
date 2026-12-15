# C021: Localizing the real determinant and testing what a relabeling can fake

**55/100 (+0).** Both contributors active and jointly checked. On actual rows even a union of many thin quotient intervals per scale cannot carry the full far loss in the large-divisor range. Independently, the old size, sieve and divisor-box constraints alone permit an artificial prime-free relabeling. We do not infer that the relabeling obeys the new phase bound here.

Use [C017](pass-017.md) notation: $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'$ the count of these $p$, $z=(X')^{1/28}$, $D=z^{1.3}$, $W=X'V(z)\gg n/\log^3 n$, $\mathcal S$ the squarefree $z$-rough rows. For either selected pool $\mathcal U_7$ or $\mathcal T_4$ of [handoff 020](handoff-020.md), the upper bounds restrict to that pool; their lower bounds retain their original scopes.

## C1: Quotient phase on genuine rows

For every sufficiently large $n$, $n^{.75}<U\le2n$, and union $I$ of at most $J\le n^{.005}$ intervals in $\mathbb R/\mathbb Z$, we have
$$
 \#\{(k,d):k\in\mathcal S,\ d\mid Q,\ U\le d<2U,\ \{k/d\}\in I\}
 \ll |I|\,W/\log n+n^{.994}.
$$
Here $|I|$ is length, and $I$ can vary with $n,U$ but is common to the rows of the box. In particular this covers the smaller side of every semiprime in that range. Summing over **all** dyadic scales in the range costs $o(W)$ if the average length tends to zero. This is one-sided anti-concentration, not asymptotic equidistribution.

Use C017's primitive reduced form $F=[A,2B,C]$, $AC-B^2=n$, and $d=F(x,y)$, $k=B_F((x,y),(x',y'))$, $xy'-yx'=\delta=\pm1$. In its notation $L=\sqrt{U/A}\gg n^{.125}$, $H=\sqrt{UA/n}$, $T=n/U\ge1/2$ and $1\le q=|y|\ll H$. Since $(Ax+By)^2=Ad-ny^2$,
$$
 \left|\frac{k}{d}-\frac{y'}y\right|
 =\frac{|Ax+By|}{dq}\le\frac1{Lq}.
$$
Enlarge $I$ by radius $1/L$. In the C017 rectangle $|x|\ll L$, $|y'|\ll Tq$, split the allowed $y'$ by period into $O(TJ)$ intervals of length at most $q$, with total length $O(Tq(|I|+J/L))$. For each allowed pair of residue classes modulo a sieve modulus $b$ the same incomplete Kloosterman calculation as C017 gives the area main term with density $\varphi(q)/(q^2 b^2)$ and error $O(n^{o(1)}L/\sqrt q)$ **per interval**. Integer rounding is included; $L\gg q$. There is no further factor $T$ since these pieces have length at most $q$.

Discard $A\le n^{.4}$ at total cost $O(n^{.9+o(1)})$ by C017. Otherwise $H\ge n^{.075}$. The same upper weight, exact local factors and exceptional-prime summation there bound the summed area terms by $O((|I|+J/L_{\min})W/\log n)$ with $L_{\min}\gg n^{.125}$. The absolute errors, even summing $b^2$ classes per $b\le n^{.008}$ and all $q$, cost per form
$$
 \ll n^{.024+o(1)}J LT\sqrt H
 \ll n^{.5+.024+.005-.0375+o(1)}.
$$
There are at most $n^{.5+o(1)}$ forms; this and the enlargement error fit the claimed slack.

## C2: Prime-free nearby labels on large squares

Fix $a>0$ and a sufficiently large square $n$. Keep every $p,k$ and all original composite labels. For the $P$ genuine prime labels assign a full dyadic bin $[U,2U)$ in $(n^{.99},n^{.995})$, cycling through the $\asymp\log n$ bins. Each gets $O(W/\log n)$ rows by [B017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/60e44503a5ad2762b14db6ac9a78f60fc8a6b90c/research/pointwise-sieve/pass-017.md), which gives $P<.260W$ here.

Choose a prime $d\equiv1\bmod4$ in the assigned bin, avoiding divisors of $kn$, and a prime $m\equiv1\bmod4$ in
$$ (Q/d,\ (1+\log^{-a}n)Q/d]. $$
The [Siegel–Walfisz theorem, Thm. 5.4](https://arxiv.org/pdf/1403.4085) by partial summation gives $\gg U/\log n$ choices at the first step and $\gg n^{1.005}/\log^{a+1}n\gg n$ at the second. Thus $m>2n$ can avoid all prime divisors larger than $2n$ of every original label and all previously chosen $m$, only $O(n)$ exclusions. Set $Q^*=dm$ on the changed rows. The new labels are distinct, coprime to $p$ on the changed rows, and $Q^*\equiv Q\equiv1\bmod4$ there since $Q$ is then an odd sum-of-two-squares prime. Both factors split for the square input.

* Every divisor bit through $n^{.99}$ is unchanged. So are membership in $\mathcal S,\mathcal S_8,\mathcal U,\mathcal U_7,\mathcal T_4$, the [B015](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e352c3dc4f7ee4ed80057ff6fc8fd4ec3f5b3496/research/pointwise-sieve/pass-015.md) normalized short part at $D$, and [C018](pass-018.md)'s paired window through $D^{4.25}$. Changed rows have no marks in those windows before or after.
* C017's **box cap** persists: any dyadic interval meets only constantly many assigned bins for $d$, or for $m$ by $dm\asymp n^2$. Yet the normalized long part falls by $P$ since each new semiprime pair contributes $-1$, and there are now no prime labels.

This artificial construction breaks $Q=k^2+n$ on each changed row. It is not a counterexample or a statement that any true prime or semiprime population has positive size. The open question is how the exact determinant, rather than only the surviving summaries, restricts the total composite burden on the same pool.
# B012: Pay the large square part, keep the exact small-repeat signs

**35/100 (+0).** A sharper absolute cutoff and a signed identity, not a bound for the remaining parity sum. Both workers derived results and cross-checked them. The moment argument independently overlaps [C011, §C2](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/54e34cf63f7f3a3672e4c7d7af08134304bcee92/research/factor-geometry/pass-011.md); we give the adjustable exponent needed for higher moments and the exact surviving masks.

Use the raw [B010](pass-010.md) rows $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$. For large $n$ we have $k\le n-1$, $Q<n^2$, $(Q,n)=1$, $Q$ odd and $k^2<Q<(k+1)^2$. Write $U=U(Q)=\prod_{\ell^j\parallel Q}\ell^{\lfloor j/2\rfloor}$.

## B2: A moment transfer over all divisors, not just the central pilot

For each fixed $a\ge 2$ and $\epsilon>0$,
$$\sum_{k}a^{\omega(Q)}\ll_{a,\epsilon} n(\log n)^{a^2/2+\epsilon}.$$
Indeed put $r=\omega(Q)$, $R=\operatorname{rad}(Q)$, $c=a^2/4+\epsilon/2$. Pair size-$\lfloor r/2\rfloor$ subsets of the $r$ primes with their complements. At least one product in each pair is $\le n$ since $R\le Q<n^2$. Counting each unordered pair at most twice, and using $c>1$ and $\binom{r}{\lfloor r/2\rfloor}\ge 2^r/(r+1)$, gives
$$\sum_{\substack{b\mid R\\ b\le n}}c^{\omega(b)}
 \ \ge\ \frac{2^{r-1}}{r+1}c^{\lfloor r/2\rfloor}
 \ \gg_{a,\epsilon} a^r,$$
as $2\sqrt c>a$. For each admissible odd squarefree $b$ with $(b,n)=1$, at most $2^{\omega(b)}$ residue classes solve $k^2\equiv -n\bmod b$ and each contains at most $2n/b$ offsets. Sum the inequality and use Mertens on $\prod_{\ell\le n}(1+2c/\ell)$.

Each row has absolute cost $\sum_{d\mid Q}|\mu(d)|\log d\le 2^{\omega(Q)}\log Q$. Thus for any set $E$ of these offsets, Cauchy–Schwarz at $a=4$ yields
$$ \sum_{k\in E}\sum_{d\mid Q}|\mu(d)|\log d
   \ll_\epsilon \sqrt{n|E|}\,(\log n)^{5+\epsilon/2}. $$
By [C006](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/780262eeb38e85c93c82a0408148f1f7023c64dd/research/factor-geometry/pass-006.md), $|E|\ll n\log(2Y)/Y+n^{2/3+o(1)}$ for $E=\{k:U\ge Y\}$, $2\le Y\le n^{2/3}$. Taking $\epsilon=1/2$ and $Y=(\log n)^{19}$ makes the entire cost
$$\ll n(\log n)^{-17/4}\sqrt{\log\log n}+n^{5/6+o(1)}
 =o(n/\log^4 n).$$
More generally $Y=(\log n)^{2B+11}$ suffices for $o(n/\log^B n)$ with fixed $B>0$. Arbitrary restrictions of the divisor labels preserve this absolute bound.

## B1: Exact orientation masks below the cutoff

Write $Q=AV$, $A=\prod_{\ell^j\parallel Q,\ j\ge2}\ell^j$, so $V$ is squarefree, $(A,V)=1$, $1\le A\le U^3<(\log n)^{57}$ on the retained rows, and $V>1$ for large $n$. The central pilot $n/2<d,m\le2n$, $dm=Q$, reduces exactly to $n/2<d<2Q/n$. Every nonzero term has the unique form
$$ d=te,\quad t\mid\operatorname{rad} A,\quad e\mid V,
\qquad m=(A/t)(V/e). $$
Both orientations are live exactly when every repeated exponent is 2 and $t=s=\operatorname{rad} A$, so $A=s^2$ (including $A=1$). Each such pair, counted once with $e<V/e$, contributes
$$ -\mu(s)\mu(e)
\begin{cases}
\log Q,&\mu(V)=1,\\
\log(e^2/V),&\mu(V)=-1.
\end{cases} $$
This uses $\mu(V/e)=\mu(V)\mu(e)$. The second logarithm is $\log(d/m)$, bounded in absolute value by $\log4$; the first reinforces rather than cancels. A single live orientation cannot be treated this way, as [B011](pass-011.md) demonstrates.

Alternatively, for each fixed $e\mid V$ take $J_e=\{t\mid\operatorname{rad} A:n/2<te<2Q/n\}$. Its exact contribution is
$$-\mu(e)\left(\log e\sum_{t\in J_e}\mu(t)+\sum_{t\in J_e}\mu(t)\log t\right).$$
All $t$ occur iff $e>n/2$ and $e\operatorname{rad} A<2Q/n$. For $A>1$ this forces $\operatorname{rad} A=3$ since it is odd and $<4Q/n^2<4$. Then the full mask contributes $+\mu(e)\log 3$. The partial masks retain the displayed coefficient. These are two alternative accountings, not additional debits.

**Boundary.** The absolute saving excludes no fixed small square by itself. The signs on the remaining masks, the other long boxes and the $m=1$ term have not been estimated. Next test whether a squarefree selector can be paid on the *sum of all* long boxes by simultaneously re-evaluating the short boxes; such a result would not imply cancellation in any one box.

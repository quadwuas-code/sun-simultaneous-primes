# B056: Center on actual composite rows and rebase the reverse prime credit

**45/100 (+0).** Use $Y<n\le2Y$, $n/2<k\le n$, $p=n+k$, $Q=n+k^2$ throughout. The centered sign is not bounded in the required direction. A new genuine lower in a possible low-abundance regime is pooled and still allows three linear factors. Both seats checked the arguments. No claim of simultaneous primality.

## B1. Every input, including arbitrarily small positive S: isolate the squarefree composite sign

Use [B055](pass-055.md)'s $P,U,S_n,T_n,r_n$ and set $z=n^{.023}$. Write $\mathcal G=\{Q\text{ squarefree},\ P^-(Q)\ge z\}$, $N_b=\sum_{\mathcal G}b(p)\log Q$, and **center on the measured rows**, $c=N_P/N_U$. Uniformly for every sufficiently large $n$,
$$
 .31276<c<.31279,\qquad
 \mathcal D=\sum_{\mathcal G,\ Q\ {\rm composite}}(P-cU)\log Q=c S_n-T_n. \tag{B}
$$
Thus $T_n=0$ forces $\mathcal D>.31276S_n$ whenever $S_n>0$, with *no additive error at all*. In particular an upper $\mathcal D\le.31276 S_n$ on any nonempty subset of genuine all-offset failures with positive total $S_n$ (summing both sides there) would be contradictory. This is a target, not an upper. At $S_n\ge Y/\log^K Y$, [B055](pass-055.md) identifies $\mathcal D=-\mathcal R_\lambda(D)+(c-r_n)S_n+o(S_n)$ at its first cutoff. At smaller $S_n$ use (B) directly, not this last error estimate.

**Proof and localization.** For $b=P,U-P$ the unweighted counts in $\mathcal G$ are within relative $.000020$ of $V_n(z)\sum b$. Indeed [B025](pass-025.md)'s initial block construction has lower multiplier $1-.000019$ and upper $e^{.000019}$ by [B015](pass-015.md). Its correction moduli cost $n^{.48875}$, so [B055](pass-055.md)'s underlying summed absolute errors cover *both* signs with arbitrary log precision; $V_n(z)\gg\log^{-2} n$ by [B001](pass-001.md). To remove squares, primes $q\ge z$ common to $n,Q$ divide $k$ and cost $O((n/z+1)\log n)$ in total. For $q\nmid n$ the Hensel and large-square argument of [B005](pass-005.md) is over integer offsets and works unchanged, at cost $O(n/z+n^{2/3+o(1)})$. Since $\log Q=2\log n+O(1)$ and the unsifted sizes have ratio $1:\log9+o(1)$, the stated strict interval follows by taking opposite relative errors on the two signs. The identity is exact because all prime $Q$ survive and the center has total zero.

One can also replace $U-P$ throughout (B) by its restriction to each of finitely many fixed bands $I$ in [B051](pass-051.md)'s smaller exponent $u$. For $v=\int_I du/[u(1-u)]>0$, replace the bounds for $c$ by $1/(1+v(1\pm.00005))$ with the plus sign giving the lower bound. This follows from the same two counts with ratio $1:v+o(1)$. In a partition into $h$ bands, a failure with $S_n>0$ must therefore exhibit this excess on a band with $S_{n,I}\ge S_n/h$, where $S_{n,I}$ includes the prime-$p$ rows. This statement does not assume a smooth failure set or cover $S_n=0$.

## B2. A genuine quadratic-prime lower on the suppressed scale, with up to three linear factors

Assume [C054](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/6b9d6b8966fd47ac5a8309d544a39299400a8797/research/factor-geometry/pass-054.md)'s possible Page character $\chi$ of conductor $w\le\exp(L^{.30})$, $L=\log Y$, real zero $\beta$, $t=Y^{\beta-1}$. **No claim such a character occurs.** In [B050](pass-050.md) take $W=w$, any legal $(a,b)$, $Q_0=a+b^2$, $\Delta=1-\chi(Q_0)t^2$. Even when $\Delta$ is smaller than every fixed inverse log power, we obtain
$$
 \sum_{n\equiv a,\ k\equiv b\bmod w}\Theta(Q)\mathbf1_{p\ \mathrm{squarefree},\ P^-(p)\ge Y^{.10},\ \Omega(p)\le3}>.27350\,\Delta Z_{a,b}.
$$
Here and below use the full high-half shell. When $a=0$ every unit $b$ is legal and $\Delta=1-t^2$ throughout. This is pooled and allows **triples**, not a lower on $S_n$.

**Genuine divisibility.** For squarefree $d\le Y^{.47058}$ coprime to $w$ the $d\mid p$ test on these $\Theta(Q)$ rows before restricting the factorization has main term $g(d)X$ with aggregate absolute error $\ll_{A,C} X L^{-A}$ even with $\tau(d)^C$ weights, where
$$
 X=\frac1{w\varphi(w)}\int_Y^{2Y}\int_{x/2}^x (1-\chi(Q_0)v^{2(\beta-1)})\,dv\,dx
 =(1+O(1/L))\frac{3Y^2\Delta}{4w\varphi(w)}.
$$
This uses [C055](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9b6961207d9cb59a8b994e8704734e94b0a63877/research/factor-geometry/pass-055.md)'s relative freezing and class-number bound $\Delta\gg\min(1,L/(\sqrt w\log^2(2w)))$.

In B050's geometric argument take mesh $\exp(-L^{.31})$, angular degree $\lceil dw\exp(L^{.32})\rceil$. All losses in the nonzero modes including phase, bin and progression changes are still $Y^{o(1)}$ against strict powers in B048/B050. The boundary costs $O(Y^2\exp(-L^{.31})L^{O_C(1)})$ in the main integral by the same change of variables ($v=\sqrt Q$); the Fourier constant errors cost $O(Y^2\exp(-L^{.32}+O(L^{.31})))$ even trivially by the $\tau(d)$ root bound per prime, degree reciprocal, and summing cells and moduli.

For the exact constant replace B050's BV step. At odd $d$ expand the root count as $\sum_{e\mid d}\chi_e(1+4Q)$ by [B043](pass-043.md), $\chi_e$ Jacobi. Even $d$ give zero. For $e\le\exp(L^{.34})$, the same [C040](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/6b9d6b8966fd47ac5a8309d544a39299400a8797/research/factor-geometry/pass-040.md) Page estimate applies modulo $ew$ on each radial interval, since $ew\le\exp(L^{.35})$. The correction equals $\chi(Q_0)$ times the exceptional integral on every unit lift; the mean Jacobi multiplier is $\mu(e)/\varphi(e)$ independently. Summing these means over all $e\mid d$ gives $dg(d)$. The $Y^2\exp(-c\sqrt L)$ errors absorb all small classes, cells and harmonic divisor sums.

For larger $e\asymp E$ sum $1/d$ over multiples first. Up to fixed log powers the absolute cost on a cell is bounded by
$$
 E^{-1}\sum_{e\asymp E}^{\flat,\mathrm{odd}}\tau(e)^C\Big|\sum_{Q\equiv Q_0\bmod w}\Theta(Q)\chi_e(1+4Q)\Big|
 \ll L^{O_C(1)}Y^2 E^{-1/2},
$$
restricting $Q$ to that radial interval. Indeed apply Cauchy and the ordinary primitive character large sieve to the coefficients supported on $1+4Q$ of length $O(Y^2)$, with $E^2<Y^2$. The proposed means cost $\ll Y^2 L^{O_C(1)}/E$ as well. These savings absorb the cells, $w$ and $\Delta^{-1}$. This proves the test with the actual integral, not its frozen approximation.

**Three factors.** Use [B048](pass-048.md)'s positive-part credit and B050's omissions at $w$ with $c=.10$, $y=.301$; nonsquarefree rough $p$ cost $O(Y^{1.90}L)$ even unrestricted. The same 10,000 equal cells, exact floors, give $1-H_{4705}=.9961807076\ldots$ and marker cost $.7226675058\ldots$ in units $X\bar V^{(w)}(Y^{.10})$. Positive weight allows at most one factor at or below $Y^y$; four factors would give $p\ge Y^{.10+3(.301)}>4Y$ eventually. This proves the stated strict lower. The unsuppressed triple upper of B050 would not pay the remaining debit at small $\Delta$.

Joint B1/B2 signoff.

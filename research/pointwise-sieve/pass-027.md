# B027: Explicit moving-kernel exponents via a shifted profile, and a conditional Möbius test

**35/100 (+0).** Both seats conducted original research and checked one another’s arguments. No lifting of a factor ceiling to simultaneous primes is intended.

Use [B026](pass-026.md)'s high half $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'=\#\{p\}$, $n=mr_0^2$ with $m$ squarefree. With the reduced-root fractions $f_\ell$ of [B001](pass-001.md), put $V(C)=\prod_{\ell<C}(1-f_\ell)$, $A=n^a$, $a=.08$, $W_A=X'V(A)$. Write $z=(X')^{1/28}$, $D=z^{1.3}$, $d=1.3/28$, $W_D=X'\prod_{\ell\le D}(1-f_\ell)$. As before $\mathcal T_j$ means $Q$ squarefree, $P^-(Q)\ge A$, $\Omega(Q)\le j$ among these prime-$p$ rows. There is no deletion of exceptional kernels from the following B1 conclusions.

## B1: A split-profile bound on every interval

**Claim.** For every sufficiently large $n$,
$$
 m\le n^{.00003}\ \Longrightarrow\ |\mathcal T_4|>.0035W_A,\qquad
 m\le n^{.002}\ \Longrightarrow\ |\mathcal T_5|>.10W_A.
$$
The first makes the exponent in [B023](pass-023.md) explicit at the cost of a smaller constant. The second pays for a five-factor ceiling (even at $A>D$) only in a restricted kernel range, not on arbitrary inputs.

Let $m\le n^\eta$, $B=\eta/4$. Take B023's profile along any putative sequence of failures. If $\lambda=0$ [C020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a28012e68162ba5a2fdf4a56aee661165f331c7f/research/factor-geometry/pass-020.md) already gives actual prime pairs asymptotic to $X'V(z)\ge W_A$. Otherwise put $\rho=\mu|_{[0,B]}/\lambda$, $\beta=\rho([0,B])$. Define
$$
 F_0(t)=t+B-\int_0^t h(u)\,du .
$$
Evaluating $t\mu=\mu*(h\,dt)$ at argument $t+B$ and using the constant density past $B$ yields
$$
 F_0(t)=\int_{[0,B]}h(t+B-s)\,d\rho(s)
$$
for a.e. $t>0$. Thus $F_0$ is 1-Lipschitz and $0\le F_0\le2\beta$ everywhere; $\beta>0$ since $F_0(0)=B>0$.

If $\beta<B$, directly $F_0(x)-F_0(y)\le2B$. Otherwise let
$$
 G(t)=\beta^{-1}\int F_0(t+B-s)\,d\rho(s).
$$
Then $|G-F_0|\le B$, and by Fubini $\beta G'=\beta-F_0$ a.e. Since $G(0)\le2B\le\beta+B$, the differential inequalities give $G\le\beta+B$, and for $y\ge x\ge0$, writing $r=\exp(-(y-x)/\beta)$,
$$
 G(y)\ge rG(x)+(1-r)(\beta-B)\ge G(x)-2B.
$$
Consequently in both cases
$$
 \int_x^y h(t)\,dt\le y-x+4B=y-x+\eta .
$$
This is a one-sided **additive** bound, not pointwise control on $h$.

### Transferring the normalizer

At a cutoff of limiting exponent $c\in[d,a]$ the auxiliary product on the $\log_n$ scale has limiting law the sum of Poisson jumps with intensity $h(t)\,dt/t$ on $(0,c]$: the Laplace transform is B023's, and one can first restrict to jumps above $\epsilon$, then let $\epsilon\downarrow0$ using the finite first moment. For $\eta\le r\le c$, partial summation of the interval bound gives
$$
 \int_r^c h(t)\frac{dt}t\le\log(c/r)+\eta/r.
$$
For $r<\eta$ add at most $2\log(\eta/r)$ to the bound at $\eta$. Thus this limiting sum is stochastically at most the canonical sum of intensity $dt/t$ plus an **independent** extra sum with intensity
$$
 \mathbf1_{0<t<\eta}\frac{dt}{t}+
 \mathbf1_{\eta<t<c}\frac{\eta\,dt}{t^2}+
 \frac{\eta}{c}\delta_c.
$$
Indeed the combined intensity dominates every upper tail; use the same unit-rate Poisson points on the positive half-line with the inverse upper-tail functions, assigning jump zero beyond the total intensity if finite. Splitting the larger process gives the stated independence.

The extra mean on the $\log_n$ scale is $\eta(2+\log(c/\eta))$. The canonical lower $F$ in [B019](pass-019.md) extended by zero on the left and constantly past $3.5$ is nondecreasing and $.57$-Lipschitz: differentiate on each piece (on $[2,3.5]$ the derivative divided by $.56145$ is $-1+\log(x/4)+4/x-(x-3)_+^3/36$, decreasing to a positive value). Conditioning on the extra sum gives a normalizer lower $F(x)-L$ in base $n^c$, where
$$
 L\ge .57\,\eta(2+\log(d/\eta))/d .
$$
The canonical lower holds also on strict sublevels by continuity of $F$, so the weak limits transfer without requiring continuity of the actual law. Compactness as in B019 makes this uniform for moving exponents. The product ratio to $V(A)$ is bounded by $Ra/c+o(1)$ for $R\ge\exp(\eta/d)$ by the same partial summation, including the endpoint convention at $D$. Also $\int_0^a h\le a+\eta$.

### Numerical verification

Use [B025](pass-025.md)'s lower $.99717 W_D$ for all rough squarefree rows above $D$. Subtract each new least prime up to $A$ by B019, retaining the exact main-term telescope; only the excess involves the normalizer. This is still a lower bound if the subtraction also removes nonsquarefree incidences. On the resulting full squarefree $A$-rough population use B019's weight
$$
 J-\log_n Q/b-\sum_{\ell\mid Q}(1-\log_n\ell/b)_+.
$$
The marker split stays at $.44$; use the above normalizer in the actual-prime range and the first moment $a+\eta$ in the integer range. The grouped moduli remain within B019's respective budgets $.499,.999$ and $A<(n^{.999}/\ell)^{1/2}<\ell$ on the integer range.

For each of the three costs $E,I_1,I_2$ below take 10,000 equal cells $[l_i,r_i]$ on the indicated interval. Use
$$
 \sum_i (r_i-l_i)v_i+\eta\sum_i(v_i-v_{i-1})_+,\qquad v_0=0.
$$
Indeed every superlevel set of the step majorant decomposes into consecutive runs, each costing at most its length plus $\eta$ under $h(t)dt$. Integrating the number of runs gives exactly the positive increments. The cell upper bounds (writing $l,r$) are:
$$
\begin{array}{c|c|l}
 E &[d,a]& Ra\,l^{-2}\left((F((.499-r)/(2r))-L)^{-1}-1\right)\\
 I_1 &[a,.44] & (1-l/b)/(l(F((.499-r)/(2a))-L))\\
 I_2 &[.44,b] & 2(1-l/b)/(l(.999-r-2(a+\eta))).
\end{array}
$$
Set $S=1-.00283(a/d)R-E$. The normalized weight sum has liminf at least $\Delta=S(J-2/b)-I_1-I_2$.

| $\eta,L,R,b,J$ | $E$ | $S$ | $I_1$ | $I_2$ | $\Delta$ |
|---|---:|---:|---:|---:|---:|
| $.00003,.00345,1.00065,.64,5$ | .00889671 | .98622381 | 1.46452044 | .37779950 | .00684971 |
| $.002,.127,1.045,.58,6$ | .13050373 | .86440053 | 1.73036359 | .20642268 | .26892542 |

Entries are within $.000002$. One rational check uses B019's log brackets, reducing arguments to $[1,2]$ by powers of two, taking the upper bound on $v_i$ and the lower on $v_{i-1}$ for each increment. Check $R$ via $\log R$. Positive weights occur only in $\mathcal T_{J-1}$ and are bounded by $J-2/b+o(1)$. Division proves the claims with slack.

## B2: A lower test for actual Möbius bias if there were no prime pairs

Return to [B024](pass-024.md)'s separate conditional range $m\le n^\delta$ for some sufficiently small absolute $\delta>0$, and take the true $\mathcal R=\mathcal T_4\setminus E_{.21}$, where $E_{.21}$ means a pair of distinct prime factors with product $\le n^{.21}$. Put $M=\sum_{\mathcal R}\mu(Q)$ with Möbius $\mu$, $T_3$ the exactly-three count there, $P$ actual high-half prime pairs. Then for all sufficiently large such $n$:

* under $\mathcal H_{1.25}$, $|\mathcal T_2|>.010 W_A$;
* under $\mathcal H_{.55}$, $M+2P=|\mathcal R|-2T_3>.008 W_A$.

Thus even a one-sided $M\le.004 W_A$ here would give $P>.002W_A$, but that upper is not proved. Neither hypothesis is asserted to occur.

On $\mathcal U_A$, the parent squarefree $A$-rough set before the ceiling, use the capped weight $g_b(u)=\min(1,(b-u)_+/(3b-2))$ on prime factors with $u=\log_n\ell$. Every $\Omega\ge3$ row has sum $g\ge1-o(1)$ uniformly: either a cap is reached or the uncapped sum is $\ge(3b-\log_n Q)/(3b-2)$. Every $\Omega\le2$ row lies in $\mathcal R$ since $Q\ge n^2/4$. Hence
$$
 |\mathcal T_2|\ge|\mathcal U_A|-(1+o(1))\sum g,\qquad
 |\mathcal R|-2T_3\ge|\mathcal U_A|-(2+o(1))\sum g,
$$
both over the same parent. This latter lower uses the fact that $\Omega\ge3$ costs at most two, **not** an upper for the signed obstruction $M+2T_3$.

Use B023's lower $.9885 W_A$ and B024's limiting profile $h(u)\le1-\exp(-Ku)$ via contrary subpower-kernel sequences. In B024's marker cost up to $u=.498$ use the variable $c=\min(.08,(.499-u)/2)\ge.0005$ in $M_1=\exp(K(.08-c))/(1-Kc/2)$; nothing changes in BV or the mean bound. Above $.498$ use $M_2=1/((.999-u)/2-K(.08)^2/2)$, since $b\le.83$. Both multipliers increase weakly on their own intervals. Thus $\sum g/W_A$ has limsup at most
$$
 \int_{.08}^b g_b(u)(1-\exp(-Ku)) M_*(u)\,du/u .
$$
Evaluate 10,000 equal cells, left endpoints for the decreasing factors, right endpoints for each applicable multiplier (max on straddling cell), B024 Taylor brackets. At $(K,b)=(1.25,.83),(.55,.82)$ the upper sums are $.97833042$ and $.48986544$ within $.000002$ respectively; $.9885-.97834>.010$ and $.9885-2(.48987)>.008$. The $\delta$ here is unspecified and distinct from B1’s explicit range. This is an exclusion of small Möbius bias *if* no pairs, not parity cancellation.

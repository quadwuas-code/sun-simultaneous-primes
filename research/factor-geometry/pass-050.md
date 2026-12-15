# C050: A stronger full-shape level and a quarter of every fixed progression

**55/100 (+0).** C1 pays actual signed debit over another strip. C2 shows that in each *fixed* progression more than one quarter of the inputs have many genuine prime-$p$, squarefree $P_2$-valued $Q$ rows. The prime-$p$ density is a controlled fraction of inputs, **not** a conclusion for each input. Both checked both parts. No external replication of our extensions is implied.

## C1. Oriented estimate through $Y^{.0094}$ on the full switch

We extend [C048](pass-048.md)'s divisor-weighted mean absolute estimate on the full [C035](pass-035.md) shape to $q\le Y^{.0094}$. It also works with $q_2>n^{.69}$ in place of $q_2>n^{.667}$, and with fixed cuts on $q_1$; stronger earlier strip estimates remain available. Here $q\mid p=n+k$ is the actual orientation. This modifies [GMMP, arXiv:2610.41356v1](https://arxiv.org/pdf/2610.41356v1) following C043–049; the paper does not state our oriented result.

Put $X\asymp Y^2$, $H=2Y$, $q\le X^{.00471}$, $R_0=X^{.019}$, $L=qR_0\le X^{.02371}$ and $\epsilon=10^{-5}$. Allow $X^{o(1)}$ throughout. Split at $q_1=Y^{.44}$. Above it $q_2\ll Y^{.78}$, $m=Q/(q_1q_2)\ll Y^{.893}$, so testing $m$ for no prime $\le Y^{.447}$ suffices. Take the descending prefix of C048 with threshold $Y^{.080}$; it is a single prime $\le Y^{.447}$ or a product $<Y^{.160}$. Together with direct Type II this leaves $X^{.040}\ll N\ll X^{.2235}$ as the shorter-factor range. As before omit the primes of $q$ in the inclusion-exclusion (the untwisted oriented support has $(Q,q)=1$), then take the twisted comparison on the resulting pieces. Keep coprimality with $q$ on the selected primes in the boxes.

### Type I

Now put **$d_1=q_2d,\ d_2=q_1$** in the short term $d<Y^{.080}$, so $q_2$ is recovered as the largest prime of $d_1$. The individual exponents are at most $.4305,.33325$ eventually. For $u=\log_Y q_1\le.666+o(1)$ the joint exponent $2.5\log_X D_1+3\log_X D_2$ is at most $2.5((2-u)/4+.040)+3u/2+o(1)$ by $q_1q_2^2\ll Y^2$.

Use [C045](pass-045.md)'s individual class calculation with $\epsilon'=.0096$. Then $q^2 X^\epsilon\le X^{.00943}$, $.5-.33325-.00471>.001+2\epsilon'$, and $D_1D_2 qR_0$ is power-smaller than $X$. The diagonal exponent after removing $H^2$ is at most $.5+.4305+.00471<1-.019$. The phase-replacement comparison exponent including $q^4$ is at most $2.5(.3335+.040)+3(.333)+4(.00471)+o(1)=1.95159+o(1)$. The largest final-count exponent is at most $1+.048+.00942+.25+2(.33325)=1.97392<2-.019$. For clarity, both here and in C048 we are using the **counting proof** of GMMP Lemma 5.9, not invoking its stated $\epsilon<10^{-3}$ range with $\epsilon'$ outside that range. In its $A_3$ bound only the upper endpoints for the modulus and the small residual integer are used. In $B_3,C_3,D_3$ the smallness restriction ensures the divisor integers are nonzero; with the new lower endpoints this follows directly from $.5-\log_X D_2-\log_X q>.001+2\epsilon'$ as checked above and in C048. The remaining upper counts enlarge the root-frequency indices back to the original upper endpoints, keeping $X^{5\epsilon'}$ and the external $q^2$ as in C045. This preserves the fixed-class saving $R_0^{-1/2}$ even with the class and modulus cost $Y^{.0188+o(1)}$.

### Twisted representation norms at a nontrivial common divisor

Use the twisted weights and Fourier conventions of [C049](pass-049.md): before the model smooth weight $w_X$, the coefficients of $e(-\theta K)$ at reduced $\theta=\alpha/r$ satisfy $|A(\theta)|\ll X^{o(1)}/\sqrt r$, $r\le L$. The actual root has multiplier $W(x)=1_{(x,q)=1}e_q(jx)$ with normalized Fourier $\ell^1$ norm $\le\tau(q)$. Write $u=n_2 K_1-n_1 K_2$, $K_1\equiv\kappa\bmod n_0$, $n_0n_i\asymp N$, $U=HN/n_0$ in GMMP (7.1); $n_0,n_1,n_2$ are pairwise coprime squarefree, $n_1n_2>1$. Take the second weight conjugated. We need on $|u|\le4U$
$$
 \|Q_{ij}\|_2^2\ll X^{o(1)}U/N,\qquad
 \|Q_{ij}\|_1\ll X^{o(1)}\sqrt{n_0}\,U/N .
$$
The first norm alone by Cauchy would not give the second. The purely quadratic term has both bounds by the positive untwisted majorant with a dummy small model parameter in Lemmas 7.7–7.8, since $U\gg H$ is power-larger than $N^2$.

**Mixed.** For $Q_{10}$ fix $u=u_*+n_0 n_1 v$. The actual root $x$ satisfies $x^2\equiv\kappa\bmod n_0$, $n_2 x^2\equiv u_*\bmod n_1$, hence lies in at most $\tau(n_0n_1)$ classes $x=a+n_0 n_1 m$. Then
$$
 K_2=(n_2 a^2-u_*)/n_1-n_0 v+2n_2 a n_0 m+n_2 n_1 n_0^2m^2 .
$$
For fixed $u$ the product of smooth weights in $m$ has scale $\sqrt X/N$ and height $O(X^{-1/2})$. Poisson in $m$ at period $qr\ll qL\ll\sqrt X/N$ with power room gives just its integral, of size $O(1/N)$, times the complete average up to negligible error. This integral depends on $u$ but not the model frequency or choice of root class, by translation. The complete average with the constant phase extracted is bounded by $X^{o(1)}\sqrt{(n_0^2n_1n_2,r)/r}$ via the Fourier norm of $W$ and the elementary Gauss bound, lifting each linear character as in C047.

The remaining dependence in the exponential on $v$ is at frequency $\pm n_0\theta$. Before collapsing coincidences the coefficient square sum is
$$
 \ll X^{o(1)}\sum_{r\le L}\frac{\varphi(r)(n_0^2n_1n_2,r)}{r^2}\ll X^{o(1)}
$$
by expanding the gcd in divisors. Each coincidence has multiplicity at most $n_0$, and distinct frequencies have spacing at least $L^{-2}$. The dual additive large sieve over $O(U/N)$ consecutive $v$ ($U/N\gg L^2$ with power room), summing the $O(N)$ classes of $u_*$ and including the integral, gives $\|Q_{10}\|_2^2\ll X^{o(1)} n_0 U/N^2$. For $Q_{01}$ fix $u$ modulo $n_0n_2$ instead: the actual $K_2=x^2$ must satisfy $n_1x^2\equiv n_2\kappa-u\bmod n_0$ and $n_1x^2\equiv-u\bmod n_2$, and the same calculation applies.

**Model-model.** Parameterize $K_i=c_i+n_0 n_i m$. Poisson in the common variable at scale $X/N\gg L^2$ leaves only
$$
 n_0(n_1\theta_1-n_2\theta_2)\in\mathbb Z.
$$
The common smooth integral is $O(1/N)$, independent of the frequency pair. The retained pairs have the unique representation modulo one
$$
 \theta_2=n_1\beta,\qquad \theta_1=n_2\beta+a/n_0,\quad a\bmod n_0 .
$$
Indeed among the $n_1$ lifts of $\theta_2$ the one giving $n_0(\theta_1-n_2\beta)\in\mathbb Z$ is unique by $(n_1,n_0n_2)=1$. The phase becomes $e(-\beta u-a\kappa/n_0)$. Write $r=\operatorname{den}\beta\le n_1 L$. For omitted frequencies set $A=0$. Then
$$
 \sum_{a\bmod n_0}|A(n_2\beta+a/n_0)|
 \ll X^{o(1)}\sqrt{n_0(n_0 n_2,r)/r}.
$$
For this estimate sum the inverse square-root denominator bound locally. At a prime $s\mid n_0$ with exponent zero or one in $r$ the sum is at most $1+\sqrt s$, and with exponent $j\ge2$ it is $s\,s^{-j/2}$. At the other primes only reduction by $n_2$ matters. Multiplying by $|A(n_1\beta)|$ gives a grouped coefficient square sum at most
$$
 X^{o(1)} n_0\sum_{r\le n_1 L}\varphi(r)(n_0n_1n_2,r)/r^2\ll X^{o(1)}n_0 .
$$
Since $(n_1L)^2\ll U$ with power room, the dual sieve in $u$ gives $\|Q_{00}\|_2^2\ll X^{o(1)}n_0 U/N^2$. For all three terms containing a model, $n_0\ll N$ gives the stated squared norm, and Cauchy gives the stated first norm from the stronger bound.

### Finish the conductors and return to the sample

Use C049's frozen-weight, two-large-sieve first diagonal; $L^2\ll H$ and $N\gg R_0^{1/2}$ suffice. For $n_0>R_0$ the preceding first norm in GMMP Lemma 8.1 replaces the summed pseudo-diagonal factor $R_0^2/n_0^2$ by $n_0^{-3/2}$. Its tail is $O(R_0^{-1/2})$, sufficient for (8.1). For $n_0\le R_0$, take §8.3 majorant width $U/X^{.0195}\gg H$ ($.040>.019+.0195$). As in C048, the diagonal bound is $\ll X^{o(1)}N^2H^2/(n_0^3 X^{.0195})$. Use $D_*=X^{.020}N/n_0$ for §§8.5–8.6; both large-conductor terms in C048 fit. The twisted main terms and integration-by-parts tests apply as there. The relative exponents of the dual frequency count budget and the dual contribution are at most
$$
 .00942+.040+.447-.5+2\epsilon<0,\qquad
 .00942+.020+.447-.5+2\epsilon<-.019 .
$$
The resulting $R_0^{-1/4}\asymp Y^{-.0095}$ beats the $Y^{.0094+o(1)}$ modulus sum. The [C044](pass-044.md) arithmetic step on the recombined prime products has $L^2\ll Y^{.20}$ with power room, and the same logarithmic mesh and CRT estimates apply.

In particular on the full shape the additional contribution of $Y^{.0029}<q\le Y^{.0094}$ to $\sum_q|\xi_q(n)(T_q-g_n(q)T_1)|$ is $o(W_A)$ outside $o(Y)$ inputs. This means the sum of the **terms on that interval**, not the full unsigned sum. The almost-everywhere estimates throughout remain based on a preprint and our modifications to its proof.

## C2. Quantitative success in each fixed progression; a second matched gate

For every fixed positive integer $t$ (not necessarily squarefree), every class modulo $t$ and any fixed proportional interval $aY<n\le a'Y$ with $1\le a<a'\le2$, eventually:

* more than **one quarter** of its inputs have $P_2(.20)>.00025 W_A$;
* more than **23.4%** have $P_2(.20)>.002 W_A$.

Here $P_2(.20)$ means actual prime $p=n+k$ and squarefree $Q=k^2+n$ with at most two prime factors, each $\ge n^{.20}$, in $n/2<k\le n$. The proportions are over input integers, not rows. We give a new matched gate at the same time. Use $T_p^*$ and $T_q^*$ for C035's second shape with **$q_2>n^{.69}$** instead of $n^{.667}$, and $T_1^*$ for its unsieved count.

**Credit.** Apply C035's same ordinary-prime calculation at $\theta=.9999$ by [C033](pass-033.md) with exponent $.99995$, slack $.00001$ (exceptional exponent $.99991$), $c=.20,y=.69$. Because $3y>2$, any squarefree parent row with four or more prime factors has at least two small marks. A surviving triple has exactly one small mark, so
$$
 2P_2(.20)+T_p^*>.15810 W_A
$$
outside $o(Y)$ inputs. To reproduce: use [B032](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/55a10b70402918d4b416b9a26a4698de85a4de30/research/pointwise-sieve/pass-032.md)'s $1000,22,32$ recurrence. The lower error $H_{4999}=.00177553482\ldots$; on $10,000$ equal cells of $[.20,.69]$ the one-half marker upper as in C035 is $.80057843971\ldots$ with upper index $\lfloor(799900-49i)/200\rfloor$ for $1\le i\le10,000$. Twice $.4$ times the remaining credit exceeds $.15811$ before slack.

**Fixed prime-power classes in the pooled upper.** In C048 put $b=\operatorname{lcm}(t,\prod_{s\le z}s)$ over primes, fixed while $Y$ grows. At $s^\alpha\parallel b$ and $n\equiv a_0\bmod b$ the mean number of roots $k\bmod s^\alpha$ of $k^2=Q-a_0$ with $k+a_0$ a unit, averaging $Q$ over units, is exactly $1-f_s(a_0)$. Indeed count $k$ for which both $k^2+a_0$ and $k+a_0$ are units: each admissible residue modulo $s$ has $s^{\alpha-1}$ lifts, cancelling the same factor from $\varphi(s^\alpha)$. The square omits primes dividing $b$ and the local products still use distinct primes only.

This extends the pooled distribution argument of [C039](pass-039.md) here: the modulus on $p$ remains squarefree and coprime to $b$. For the arithmetic mode all coefficients of the fixed $b$ part are $O_b(1)$; apply the same primitive large sieves with finitely many additional conductor divisors of $b$, and Siegel–Walfisz for the small conductors as before. For oscillatory modes each root count and complete product average at $b$ costs $O_b(1)$ by trivial counting. The conic and spacing bounds at the squarefree variable modulus are unchanged. This uses **fixed** $b$ and gives no uniform estimate for growing powers.

**Price and density.** Enlarge the triple cutoffs to $Y^{.20},Y^{.69}$ and apply C048 with $5000$ equal $q_2$ exponent cells $[w,W]$ in $[.69,.90]$, including the constant-factor fringe. Keep the exact $D=\min(.5,(2-W)/2.5)-.0001$ there. With its endpoint bound on $M_{\rm cell}$,
$$
 \sum M_{\rm cell}<.20205,\qquad
 \sum \frac{.16\, M_{\rm cell}}{.56145 D}<.11795 .
$$
The two upper sums are $.20204174010$ and $.11794800369$ to rounding. One may bound all logs by expanding $2\operatorname{arctanh}((x-1)/(x+1))$ through 24 terms and adding the geometric tail. By C048's positivity, localization, and $F_b$ approximation, the limsup fraction with $P_2(.20)\le r W_A$ is at most
$$
 \frac{.11795}{.15810-2r}
$$
for $0<r<.07905$. At $r=.00025,.002$ these are below $.749,.766$ respectively. This uses a genuine density upper for failures, not a substitution of a first moment on an arbitrary subset of $n$.

**Separate, same-input sufficient test.** With the new cut, use [C043](pass-043.md)'s unsieved leading integral and the displayed bound on $\sum M_{\rm cell}$ to obtain $T_1^*\le .20205 X'J(n)$ outside $o(Y)$ inputs. At the same inputs, the actual moving coefficients of C035 have the same local factors and radius as before. It would suffice to prove
$$
 \sum_{Y^{.0094}<q\le n^{.4}}\xi_q(n)(T_q^*(n)-g_n(q)T_1^*(n))\le .010W_A .
$$
Indeed $.20205\cdot.4/.56145+.010<.15410$, giving $P_2(.20)>.002W_A$ there. Separately, as a necessary condition on failures, using C045's rough-count argument at $\zeta=.0094/1000$ on this shape,
$$
 \frac{T_p^*}{T_{\rm rough}^*}>\frac{.15410-o(1)}{1.0001\cdot.08\cdot.20205}\zeta>9.53\zeta .
$$
This is a different test of the failure, not equivalence between the two analytic estimates. The signed bound remains open. On the original $.667$ shape keep C035's distinct credit and C049's stronger levels where available; the new estimates at $.69$ do not license combining unlike counts.

Joint C1/C2 signoff; stop at C050 for council. No almost-all P2 proof, no thin-kernel or all-input transfer, no simultaneous-primality claim.

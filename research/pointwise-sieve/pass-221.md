# B221: A dual fourteenth moment and one-sided three-factor subtraction

**R43 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Start at [Council 220](handoff-220.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Delete arbitrary moving ratios on the actual sample

Keep [handoff 220](handoff-220.md)'s exact residual sum, $E\le N=sH$, $c_\psi>Q_*$, and no initial ratio masks. With
$$
 S_\psi=\sum_{(m,d)=1}V(m/M)\overline{\psi(rm)},
$$
any sets $\mathcal J_{r,d}$ of at most $X^{.375}$ of these ratios per block satisfy
$$
 \boxed{\displaystyle
 \frac1{R^2 T M s^2}
 \sum_{r,d}\sum_{\psi\in\mathcal J_{r,d}}|C_\psi S_\psi|
       \ll X^{-.00045+o(1)}.}                                       \tag{109}
$$
The sets may be chosen after seeing every label and the common $v$. This is a sample bound, not a deletion at this size in [B220](pass-220.md)'s full fourth moment.

### Complete at the true conductor before averaging

In fact
$$
       \sum_{r,d}\sum_{\psi:\ c_\psi>Q_*}|S_\psi|^{14}
          \ll X^{o(1)}TD M^7(1+D^5/M^7).
$$
Write $d=e c$, $c=c_\psi>Q_*$, and $\psi^*$ for the primitive character. Since $d$ is squarefree, $(c,e)=1$. Impose $(m,e)=1$ by divisors $b\mid e$, putting $m=bj$. Up to factors of modulus one the summands after Poisson are
$$
 \frac{M}{bc}\tau_c(\overline{\psi^*})
    \sum_{k\ne0}\widehat V(kM/(bc))\psi^*(k).
$$
There is no zero because $c>1$. The divisor sum costs a subpower after taking the fourteenth power. For fixed $r,e,b$ take $C=D/e$, $K=bC/M\gg1$ since $Q_*/M\gg X^{.146}$. Enlarge to all primitive characters on $c\asymp C$. The summed fourteenth power is
$$
 \ll X^{o(1)}\left(\frac M{b\sqrt C}\right)^{14}
                          (C^2+K^7)K^7
 = X^{o(1)}(M/b)^7 (C^2+K^7)
$$
as an upper bound. Indeed split signs; by partial summation and the norm triangle inequality use common prefixes $1\le k\le uK$, integrated against $O_A((1+u)^{-A})\,du$ uniformly in $c$. Raise each prefix to the seventh power, group by integer product and apply [B017](pass-017.md)'s multiplicative large sieve with divisor-power coefficients. The polynomial losses in $1+u$ are integrable. Now $(M/b)^7 C^2\le M^7 D^2/e^2$ and $(M/b)^7 K^7=D^7/e^7$. Sum over $b,e,r$ to prove the moment.

On $E\le N$ we have $|C_\psi|\le P\ll sH X^{o(1)}$ by B220. Hölder thus bounds the left side of (109) by
$$
 \ll X^{.375\cdot13/14+o(1)}\frac{H D^{1/14}}{R^2s\sqrt M}
                  (1+D^5/M^7)^{1/14}.
$$
For the first term use $H/\sqrt M\ll X^{.0001}T/\sqrt{XL}$ and $L\ge X^{.500}$; the exponent is at most $.375\cdot13/14+.1852+.6851/14-.3328-.25=-.00045$. For the second use $H/M\ll X^{.0001}T/X$, giving exponent at most $.375\cdot13/14+.0001+10(.6851)/7-1-.3328<-.00577$. The remaining dense signed sum is open.

## B2. One-sided three-factor subtraction at exponent $.280$

Use #003. Keep [B218](pass-218.md)'s triple tests, notation and selection, now $\lfloor X^{.280}\rfloor\le H\le X^{.49}$, $z=X^{.2798}$ and shrink $\xi>0$ as necessary. Fix either ordering $(J,K)$ of the linear slots. In the actual $Q$-prime, both-linear-rough population $T$ let $V_{K,j}$ count offsets where $K$ is a product of exactly $j$ distinct primes, $j=2,3$; let $B_{K,j}$ further require $J$ prime. Uniformly on one retained set off $O(X^{1-\xi})$ starts,
$$
 V_{K,j}=A(n)\beta_j(n)L_0+O(HX^{-3\xi}),\qquad
 N_3\ge [1-\beta(n)\beta_2(n)]L_0-\big[B_{K,3}-\beta_3(n)L_0\big]-O(HX^{-3\xi}). \tag{B}
$$
Here $A=1+\beta$, $\beta=\beta_2+\beta_3$ from [B215](pass-215.md). Indeed $D_0 z=X^{.27982}< X^{.280-.00004}$ with B218's stopping threshold. All three B218 evaluations for $T,U_+,U_-$ therefore continue with power error, though its old lower is now insufficient. To see the first formula, put $W_j(m)=(\log m)1_{m\text{ product of }j\text{ distinct primes }>z}$. The discrepancy $W_j-\beta_j C_R$ separately satisfies [B217 (B)](pass-217.md): its ordered prime tuple proof and smooth-model estimate are termwise; repeated factors cost $O(X/z)$ inputs by B215. Replace $W_j(K)$ first against the short companion $W(J)$, then replace $W(J)$ against $C_R(K)$, freezing densities at $n$ and following B218 for the quadratic slot, models and common grid. On long intervals all errors here are $o(L_0)$.

For the lower, discard from $T$ just the $V_{K,3}$ offsets. The $J$-prime margin loses $B_{K,3}$, the $K$-prime margin loses nothing and the intersection is unchanged. Inclusion-exclusion gives $N_3\ge U_++U_- - T+V_{K,3}-B_{K,3}$, yielding (B). For $a=.2798$, B218's secant formula gives $\beta_2<.94546$, $\beta<1.00465$ in the limit (use the same thirteen-term log expansion). Thus $1-\beta\beta_2>.0501$ eventually and the sufficient upper $B_{K,3}\le(\beta_3(n)+.009)L_0$ would exceed the $.04$ target, even discarding $k=1$. This mixed upper is **not** proved; $V_{K,3}$ alone allows roughly twice its model portion.

**Mutual checks.** B2 checked the true-conductor completion, common prefixes, fourteenth moment and deletion exponents. B1 checked the ordered product discrepancy, stopped companion, population identities and secant margins. Internal review only. Signed: sun_r43_b1 and sun_r43_b2.

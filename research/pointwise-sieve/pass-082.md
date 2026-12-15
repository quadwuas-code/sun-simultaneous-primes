# B082: Two balanced tips and a full conditional modulus band

**45/100 (+0).** B1 pays narrow top slices of the two- and three-factor charges on actual prime-linear rows. B2 pays the first full interval of the conditional progression test for all linear cofactors. Neither covers all composite shapes. The oriented estimates use the cited Grimmelt-Merikoski preprint.

## B1. Charge both balanced tips on the actual rows, via a mixed oriented level

Use the ordinary [B081](pass-081.md) test and [B078](pass-078.md)'s $\mathcal C$, writing $r_1=P^-(m)$. Outside $O(1)$ kernels,
$$
 \mathcal C(\Omega=2,\ r_1>Y^{.99998})<.139 C,\qquad
 \mathcal C(\Omega=3,\ r_1>Y^{.666})<.0971 C.
$$
Hence on **each** covered high-half failure, removing both tips from $A_n(.49)$ in B081 leaves
$$
 \mathcal C(\Omega=2,\ Y^{.49}<r_1\le Y^{.99998})
 +\mathcal C(\Omega=3,\ Y^{.49}<r_1\le Y^{.666})
 +B_n^{\rm cross}(.16)-B_n^{\rm cross}(t_*)>.0477C.
$$
The sharper alternative thresholds in B081 can be used instead, with the same two deductions when affordable. The two retained factor ranges are still wide. We do **not** get a contradiction.

**Triple.** Put $c=.666$, $v=4/3-c$. In B078's marked integer upper sieve use $w(u)=(v-u)_+/(3v-2)$ above $c$, zero otherwise. The three marks sum to at least $1-O(1/L)$ on a charged row by $\log_Y Q=2+O(1/L)$. The radius $(Y^{.999}/s)^{1/2}$ is below the roughness and has exponent on a fixed compact subinterval of $(0,1)$, so B080's normalizer proof still applies. The price divided by $C$ has limsup at most
$$
 16\int_c^v\frac{w(u)}{u(.999-u)^2}\,du
 \le\frac{8(v-c)^2}{(3v-2)c(.999-v)^2}<.097065 .
$$

**Semiprime.** We give a general bound for the tip $r_1>Y^{1-\lambda}$, $0<\lambda\le.0001$ fixed. Use the **smaller** prime factor as a divisor $d\in[Y^{1-\lambda},3Y]$. Drop primality only in a nonnegative upper, charging $\log p\log m\le2L^2+O(L)$ and retaining a joint Selberg upper on $pQ$. The key is an averaged exponent $.24$ for the **mixed** test $r\mid pQ$ on this central divisor count, before sieving. This is an extension of [B074](pass-074.md)'s oriented estimate for $r\mid p$, using the cited [Grimmelt–Merikoski preprint, Theorem 2.1](https://arxiv.org/pdf/2505.00493#page=8).

Let $W_0$ be the product of primes dividing $2n(n+1)$ up to $L/\sqrt{\log L}$. Then $W_0=Y^{o(1)}$ and the other primes of $2n(n+1)$ have total reciprocal $o(1)$ by their number. Use squarefree $r\le Y^{.24}$ coprime to $2n(n+1)$. Write $\rho(d)$ for the number of all quadratic roots, $\nu_s$ for the number of roots of $pQ$ at a prime. Set
$$
 V_s=1-\nu_s/s,\quad A_s=\sum_{i\ge0}\rho(s^i)/s^i,\quad
 g_s=1-V_s/A_s,\quad
 \mathcal H=L(1,\xi)\prod_s A_s(1-1/s)(1-\xi(s)/s)
$$
with $\xi$ as in B077. Thus $g_s\in[0,1)$, $g_s\ll1/s$ by [B060](pass-060.md). Take a nonnegative smooth upper cutoff $J(d)$ for the divisor interval, equal to one there and supported between $Y^{1-\lambda}/2$ and $6Y$ with uniformly smooth dyadic pieces. Put $J_0=\int J(u)\,du/u=\lambda L+O(1)$. Then
$$
 \frac{\sum_{k,\ d\mid Q} W(2k/n)J(d)\,
       \mathbf1_{(pQ,W_0)=1}\mathbf1_{r\mid pQ}}{(n/2)\int W}
 =J_0\mathcal H\prod_{s\mid W_0}(1-g_s)\prod_{s\mid r}g_s+E_r,\qquad
 \sum_r|E_r|\ll Y^{-.002}.                                            \tag{1}
$$
No weak prime law is needed in (1).

### Mixed orientations

Use the comparison of [B062](pass-062.md), B074 on dyadic $d\asymp K$, $r\asymp P$, at length $B=Y$ and $B=Y^{.0005}\max(Y,KP)$, with normalization $Y/B$ and spectral level $(rW_0)^2$. At the longer length the ratio $B/(d r W_0)$ saves a power in completion by Poisson. The Haar terms agree. The skew $X\asymp B/(Kr W_0)$ has $X\ll Y^{.0006+o(1)}$, $1/X\ll P Y^{o(1)}$. Use B074's $Z_1=P^2$, $Z_2=1$, $Z_0\asymp B/(\sqrt n P^2)$ (a sufficiently large constant); the first kernel costs $\ll Y^{.0006+o(1)}$ per $r$ by its matrix count.

Here is the new second-kernel check. Reduce a source form $A$ and transport each nearby target $D$ by the same basis change as in [B072](pass-072.md). At $s\mid r$ an orientation consists of ordered distinct row lines $[v],[u]$. For $s\mid p$ it must satisfy $v(A+nJ_2)u^t=0$ for the alternating matrix $J_2$ of B074, an invertible bilinear pairing that determines either line from the other. For $s\mid Q$, since the two diagonal entries multiply to $Q$, **either** $vAv^t=0$ **or** $uAu^t=0$. Each fixes the indicated line to at most two choices. Thus there are $O(s)$ source orientations.

For distinct $A,D$ the common count is $O(1)$ in every mixed linear/quadratic case and when the two quadratic restrictions use different lines. For two linear restrictions B074 gives $O(1)$ unless $A=D\bmod s$; two same-line quadratic restrictions require
$$
 s\mid J_{A,D}=(\operatorname{tr}(\operatorname{adj}(A)D))^2-4n^2
$$
by B072. Congruent forms also satisfy this divisibility. This integer is polynomially bounded and nonzero for distinct positive definite forms of determinant $n$. Thus at most $Y^{o(1)}(r,J_{A,D})$ orientations survive, summing to $\ll PY^{o(1)}$ over $r\asymp P$; on the diagonal the sum is $\ll P^2Y^{o(1)}$. The $W_0$ lift costs $Y^{o(1)}$. With B074's reduced-form counts, stabilizer cancellation and inverse covolume, the summed second kernel is $\ll Y^{o(1)}(PY+P^2\sqrt Y)$. Cauchy and $\theta\le1/4$ now bound the unnormalized discrepancy summed over the block by
$$
 \ll Y^{.0003+o(1)}\frac YB
 (B/\sqrt n)^{1/2}(B/(\sqrt n P^2))^{1/4} P\sqrt Y
 \ll Y^{.8753+o(1)}P^{1/2}\le Y^{.9953+o(1)} .
$$
This also accommodates dyadic subdivision. In particular no distribution theorem for **prime** $d$ of size almost $Y$ has been assumed.

### Arithmetic of the completed average

The CRT density at $d$ is $b_r(d)/d$. In its numerator Dirichlet series the factors are $V_s$ alone at $s\mid W_0$, and otherwise
$$
 c_s+\sum_{i\ge1}\rho(s^i)s^{-iz},
 \qquad c_s=\nu_s/s\ \ (s\mid r),\qquad c_s=1\ \ (s\nmid r).
$$
As in B062 divide out $\zeta(z)L(z,\xi)$, obtaining coefficients $h_r(j)$. Their absolute sum with $j^{-\sigma}$ at $\sigma=.85,1$ is $\ll r^{-\sigma}Y^{o(1)}$: away from $2nrW_0$ the factor is $1-s^{-2z}$; at $s\mid r$ the whole factor is $O(s^{-\sigma})$ in absolute series, by simple roots; the other bad primes cost $Y^{o(1)}$ as in B062. Truncating $j$ at $Y^{.30}$ thus costs $\ll Y^{-.045+o(1)}r^{-.85}$ in the smooth harmonic sums, including their main term, hence $\ll Y^{-.009+o(1)}$ in total. On the rest $T\asymp K/j\gg Y^{.6998}$ and the hyperbola method gives
$$
 \sum_{de\le T}\xi(e)=T L(1,\xi)+O(TY^{-.09}).
$$
Indeed cut $e$ at $Y^{.591}$, using rounding below and B060's $Y^{1/2+o(1)}$ character bound above, also for the harmonic tail. Partial summation on the dyadic weights and the $\sigma=1$ bound prove (1), since $A_s g_s=A_s-V_s$.

### A three-dimensional normalizer

Work along B080's weak-law sequences. Let $R=Y^\delta$, $\delta=.12$. First
$$
 \prod_{s\le R}A_s\sim e^{\gamma_{\rm E}}\mathcal H\log R.
$$
To verify it, choose independent valuations with probabilities $\rho(s^i)s^{-i}/A_s$ for $s\le Y$. The logarithm of the product divided by $L$ has B080's one-dimensional limiting law: the prime term has the same intensity $du/u$ by the weak law, while higher powers contribute $o(1)$ in mean, using B060's root bound at $s\mid 2n$ and $\sum_{s\mid 2n}\log s/s=o(L)$. In particular $[.99,1]$ has limiting probability $.01e^{-\gamma_{\rm E}}$. Before normalization its mass is $(.01+o(1))L\mathcal H$ by the preceding arithmetic with $r=W_0=1$ (or the same calculation at the sharp endpoints). Here the Euler expression for $\mathcal H$ is at least $L^{-1-o(1)}$ along these sequences, directly by this comparison since the finite product is at least 1 and the absolute errors save a power. The fixed-band weak law then gives the formula at $R$.

For the Selberg square on $pQ$ the normalizer is
$$
 G=\sum_{\substack{d\le R\\(d,2n(n+1))=1}}
 \mu^2(d)\prod_{s\mid d}\frac{g_s}{1-g_s}.
$$
By B080's Laplace argument, $G\prod_{s\le R,\ s\nmid2n(n+1)}(1-g_s)\to e^{-3\gamma_{\rm E}}/6$: the intensities now sum to $3\,du/u$ since $g_s=(3+2\xi(s))/s+O(s^{-2})$ on good primes. The limit on the log scale divided by $\log R$ is a sum of three independent copies with density $e^{-\gamma_{\rm E}}$ on $[0,1]$, giving the simplex factor $1/6$. By $1-g_s=V_s/A_s$, B080's product estimate and the omitted bad-prime tail,
$$
 \frac{\mathcal H\prod_{s\mid W_0}(1-g_s)}{G}
 \sim\frac{6C}{(\log R)^3}.
$$
Use [B075](pass-075.md)'s square with these densities and $R^2=Y^{.24}$. Its expansion is divisor-bounded, so (1) gives a normalized upper
$$
 \mathcal C(\Omega=2,\ r_1>Y^{1-\lambda})/C
 \le 12\lambda/\delta^3+o(1).
$$
For $\lambda=.00002$ this is $.138888\ldots+o(1)$. Apply B080's finite-test and zero-distance argument to the two strict numerical bounds. As before an exceptional kernel can contain many starts.

## B2. Pay the first entire modulus band of the signed test, for every linear cofactor

Stay on [B081](pass-081.md)'s **hypothetical aligned, nonmatching** branch. There is no assertion of a Page zero. In the [080 handoff](handoff-080.md)'s $i=2$, $j=2,3$ test, for **all** allowed $r$ and any fixed $\epsilon>0$, the signed sum of the nonzero modes with
$$
 .51\le\kappa=\log_Y q\le 23/45-\epsilon
$$
is $o(N_n)$ pointwise, including on any subset of the progression indices. As a result **all** $i=2,4$ actual cells with a split $q\mid Q$ in this band may be cut at zero relative cost. In fact the proof works down to $\kappa=.50$. The rectangle in B081 reached larger moduli on only some cofactors; keep it too. This is still not a payment for all $\kappa$ and gives no lower on the genuine-prime parent.

### Cover the missing boxes in the ternary argument

Use exactly B081's nonnegative enlargement, expansion $m=de$, and Poisson discrepancy. Let the physical lengths $D,E,R$ have ordered exponents $\mu_1\le\mu_2\le\mu_3$ with sum $1+O(1/L)$. The three dual lengths are $q$ divided by these lengths up to $w$ and the arbitrarily small truncation power; the single Gauss multiplier depends only on the corresponding frequency modulo $w$. Statements of powers below allow arbitrarily small losses by fixing the truncation sufficiently tightly. If any dual length is below one the box has no nonzero contribution after truncation.

First apply B081 (C) with **the largest physical variable** singled out in place of $R$. That proof was symmetric in the choice of the singled-out frequency because the trace estimate permits arbitrary bounded coefficients. It saves a fixed power over $Y/q$ when
$$
 \mu_3\le 2-3\kappa-\epsilon .
$$
Indeed $\mu_3\ge 1/3-O(1/L)$ dominates $5\kappa/2-1$ throughout the band.

Otherwise
$$
 \mu_1\le (3\kappa-1+\epsilon)/2+O(1/L)
       < 10/3-6\kappa-6\epsilon
$$
eventually, since $\kappa\le23/45-\epsilon$. Use the **longest nominal dual** variable, of length $N=qY^{-\mu_1}$ before the harmless losses. Combine the other two into a product of length
$M=(q^3/Y)/N$. Its coefficients are bounded by a divisor function, hence by an arbitrarily small power; split signs and discard multiples of $q$. Now use [Kowalski, Michel and Sawin, Theorem 1.3](https://arxiv.org/pdf/1511.01636#page=3) for $\mathrm{Kl}_3$. With bounded coefficients in the product variable, and an interval in the long variable, the bound up to those losses is
$$
 MN\left(\frac{M^2 N^5}{q^3}\right)^{-1/12}.
$$

Here are the interval and parameter checks. By the displayed bound on $\mu_1$, also $\mu_1\le .267+o(1)$ on a nonempty band. Thus $N$ is at least a fixed power of $Y$, $M<N^2$ with power room ($3\mu_1<1$), and $MN<q^{3/2}$ with power room. If a truncated product length is less than one there is nothing to sum; otherwise it may be padded up to two. In the singled-out variable the Fourier weight has bounded total variation, allowing the polynomial losses in the auxiliary Fourier indices of B081. If it carries the Gauss factor, split into classes $l=b+w j$ first; modulo $q$, $l=w(j+\bar w b)$, so after absorbing $w$ into the unit dilation the new variable runs over an **interval**, not a twisted coefficient sequence. This costs at most $w=Y^{o(1)}$ classes. Split at wraps modulo $q$ and omit zero residues. Lengths above $q$ need at most an arbitrarily small power of extra pieces since $\mu_1\ge-O(1/L)$. For partial summation the theorem applies uniformly to all subintervals: take a working length $H$ equal to the smaller of the rounded long length and $\lfloor(q-1)/4\rfloor$, split into pieces of length at most $H$, and represent any shorter interval as the difference of intervals of lengths between $H$ and $2H$ by extending to a side with room. These lengths are $<q$, of scale $N$ up to the same small losses, and preserve both strict parameter inequalities. The Fourier tail and the constant term in the complete sum are as in B081.

Multiplying by $Y/q^2$, the bound for the discrepancy, up to arbitrarily small power losses, is therefore
$$
 q\left(\frac{(q^3/Y)^2 N^3}{q^3}\right)^{-1/12}
 = q\,Y^{-(6\kappa-2-3\mu_1)/12}.
$$
It saves a fixed power over $Y/q$ exactly on the strict side $\mu_1<10/3-6\kappa$ with margin. This proves the missing-box estimate without treating the twisted divisor as an untwisted divisor.

Finally sum as in B081: the absolute zero-mode and mean costs use $R\ll Y^{.75}$ now, so $w\sqrt{YR}\le Y^{.875+o(1)}$ still suffices. The result is uniform in the actual roots and $n$, not an average over unrelated residue classes. For the $(.25,.51;.032)$ cut one may therefore require $q_1>Y^{.511}$ **when $i$ is even** with the same rounded lower on the retained union, using B079's strict slack. No such extra requirement is inferred on odd $i$ by this argument.

**Mutual checks.** R15 B2 checked the mixed orientation count, determinant obstruction, spectral scales, arithmetic normalizer, dimension-three law and both tip prices. R15 B1 checked the KMS theorem parameters, interval transfer with the conductor twist, exponent margins, full cofactor coverage and scope. Joint B1/B2 signoff.

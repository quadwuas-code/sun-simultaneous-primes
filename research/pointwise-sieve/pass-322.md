# B322: Local shift collisions and an actual two-level marked upper

**R56 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 320](handoff-320.md). Separate classical tests; no cross-credit.

## B1. All local degeneracies, including one shared endpoint

Use [B321 (268)](pass-321.md) on its original cells, each endpoint orientation separately. Put $S_k=\{(1-\epsilon)u_k,-\epsilon u_k\}$ and
\[
 R_{kk'}(d)=P^{-1}\sum_{x\bmod P}
      \prod_{v\in S_k}g(x+v)\prod_{v'\in S_{k'}}g(x-d+v').
\]
These are real traces; in products keep the two lists with multiplicity. At each $p\mid P$, [B281](pass-281.md)'s two distinct unit slopes after removing $f^{-2}$ give the affine maps $x\mapsto a_p(x+v),b_p(x+v)$ at every shift. They lie in $\mathrm{PGL}_2(\mathbb F_p)$, with equal maps only for the same slope and the same shift. [FKM, Corollary 3.3](https://arxiv.org/pdf/1405.2293#page=18) at even rank two, eight maps, twist zero gives $O(p^{-1/2})$ for the normalized sum whenever a map has odd multiplicity. The sign convention cancels in eight factors; changing the convention at zero, if needed, costs $O(1/p)$ on at most four points. Use $O(1)$ otherwise. CRT multiplies the local prices. For the four-map check in B321 the two shifts are distinct at every prime, so any local additive twist, including zero, is allowed.

Since $2L<p$ and $W\bar f$ is a unit, the two entries within a list are distinct. All multiplicities even requires the lists $S_k$ and $S_{k'}-d$ to match. Matching opposite ends requires $p\mid k+k'$ and is impossible. Matching like ends gives $p\mid d$, $k=k'$.

* At $d=0$ the equal indices cost $O(1/L)$ and the rest $O(P^{-1/2})$ by $\sum b_k^2\ll L^{-1}$ and $\sum b_k\le1$. For $P=pq$, $p\mid d$ but $q\nmid d$, the equal indices cost $\ll L^{-1}q^{-1/2}(1+q/H_1)$, exponent at most $-.1475+.1122-.0847=-.1200$ up to subpowers; interchange $p,q$ as needed. Indeed fixed-order differencing gives $|\widehat W_H(t)|\ll_A(1+H_1|t|_P/P)^{-A}$, and $f^2d$ runs through the same multiples. These separate checks are not added to B321's all-$d$ equal-index payment.
* Even a **single** shared shift at **either** prime is paid for $k\ne k'$: for fixed indices there are at most four residue classes of $d$ per prime, and the same transform bound holds on translated classes. Thus these cost $\ll P^{-1/2}(1+X^{.2244+o(1)}/H_1)\ll X^{-.0831+o(1)}$ in the pair shape, $O(P^{-1/2})$ in the singleton. This includes every nonunit $d$ since both lists contain zero before displacement.
* On all other distinct-index terms the tail $|f^2d|_P>P X^{.00002}/H_1$ costs $\ll(\sqrt P/H_1)X^{-.00002(A-1)}$; $A=8000$ suffices.

Hence the remaining signed test in squared units is
\[
 \sum_{f,c'}\nu(f,c')\mathbb E_{r_1,r_2}
 \sum_{k\ne k'\in J} b_k b_{k'}\!
 \sum_{d}^{*}\widehat W_H(f^2d)R_{kk'}(d)
                    \ll X^{-2s_*+o(1)},                         \tag{270}
\]
where the star requires the retained short range and disjoint lists at every local prime. The sum is real by swapping indices and negating $d$. The direct absolute estimate $\ll X^{o(1)}\sqrt P/H_1$ does not pay it; even the reconstructed four-map bound yields only $X^{o(1)}$. Neither local shape has been settled.

## B2. An absolute price on the actual marked population, by its small factors

Use exactly [B321 (269)](pass-321.md)'s $\mathcal J$, in particular genuine $P=n+k$ prime. For any bounded nonnegative Riemann-integrable symmetric weight $F$ of the log list of $g$ on each arity at fixed $\epsilon$, put
\[
 \mathfrak H(F)=\sum_{r\ge0}\frac1{r!}
  \int_{y_i>0,\ \sum y_i<1}F(y_1,\ldots,y_r)\prod_i\frac{dy_i}{y_i}.
\]
Use nonnegative extensions to the omitted range. Then
\[
             \limsup_{X\to\infty}\langle F\rangle_+
                        \le 1.565\,\mathfrak H(F).                 \tag{271}
\]
The left side retains the actual old bins, deletions, taper and multiplicities. The right side is an upper, **not** a factorization assertion about prime values. Thus on $r\le2$ the actual contribution to $M_{\rm abs}$ is at most $1.565(1/2+3/4+1/4)+o(1)$, with no need for a lower bound on the population.

**A deeper integer square.** Fix $e,g$ and impose $eg\mid Q$ on the unit roots as in [B314](pass-314.md). Put $R=X^{.00454}$, $B'=z^{12}$ and $u=.0024/.00454>1/2$. At odd primes off $eg$ forbid $p\mid P$ through $R$ and $p\mid Q$ through $B'$; these tests are true on $\mathcal J$. Use B314's normalized square with $s\le R$, the appropriate forbidden densities $\gamma_p$, and $1-\gamma_p=(1-1/p)(1-f_p1_{p\le B'})$. All exponent losses from CRT rounding, old taper variation, dyadic normalization, $L|c_e|$ and fixed-$\epsilon$ weights are covered by
$.8907+.0002+2(.00454)-.90=-.00002$
up to $o(1)$ in exponent. In the mean the original normalization $\varphi(D)/A_I$ on the old dyadic class gives $\varphi(D)/D=1/2$ after integration of the taper [as in B264](pass-264.md); $\Theta(P)\le(1+o(1))L$.

The fraction of the unrestricted normalizer $J$ retained at $R$ tends to
\[
 A=\frac{e^{-2\gamma}}{2u}
      \left(1-\int_u^1(1-v)^2\frac{dv}{v}\right)>.28175.
\]
Indeed the fraction is the probability that $\sum_p \log_R p$ over independently selected primes of probabilities $\gamma_p$ is $\le1$, a device **only for the square**. Omission of $eg$ costs $o(1)$ since all its primes exceed $X^\epsilon$ and their number is bounded. The limiting Laplace transform at $s>0$ is
\[
 \exp\left(\sum_{a\in\{1,u\}}\int_0^a(e^{-sx}-1)\frac{dx}x\right)
     =\frac{e^{-2\gamma}}{us^2}\exp(-E_1(s)-E_1(us)),\qquad
 E_1(t)=\int_t^\infty e^{-v}\frac{dv}v .
\]
This follows on fixed positive bands by [B306](pass-306.md), with the part $x\le\eta$ costing $O_s(\eta)$ by $\gamma_p\le3/p$ and the prime log sum. Use B321's integral at zero for the identity. To invert, $s^{-2}$ has density $x$ on $x>0$ and $E_1(as)$ has density $1_{x\ge a}/x$. Expand the exponential by convolution; the series converges absolutely with any positive exponential damping, so Laplace uniqueness identifies the limiting law (tight by bounded first moment). Through one only the constant and the negative single $u$ term have mass, since $2u>1$. There is no atom at one.

**Units.** The reciprocal truncated normalizer is $(1+o(1))\,2e^{-\gamma}V(B')/(A\log R)$ by Mertens; $V(B')/V_D\to(1.3/28)/.0024$ by B306. Multiply the unit-root density $\rho_{eg}/(eg)\le f_e f_g$ by the preceding mean and $L|c_e|=|A_e(q_e)|/(V_D\log q_e)$. The resulting common constant is
$e^{-\gamma}(1.3/28)/(.00454\cdot.0024 A)<8492$.
For $g$ the limiting harmonic cost is at most $\mathfrak H(F)$ by B306 at fixed $\epsilon$, using the unordered lists. For $e$ even the undeleted absolute sum costs less than $.00018417$ in the limit: use [B294](pass-294.md)'s mark integral with the minus two changed to plus two and no Euler prefactor. Explicitly sum
\[
 .001\cdot.0002\,
 \frac{2+(2-l)\log(b/.0464-1)}{l(.8905-b)(1.1093)}
\]
over $l=.504,.505,\ldots,.539$ and $b=l+.001$; B294's 40-term upper log rule gives $<.00018417$. The same rule on $\log(1/u)$ gives the stated bound on $A$ using B321. This proves (271). The whole high-arity integral of $K_g$ is not bounded by the first two differences alone uniformly in $\epsilon$. The signed core and the rest of (267) remain unpriced.

**Mutual checks.** B2 checked B1's FKM hypotheses, local coincidences and dyadic tail powers. B1 checked B2's physical integer square, Laplace inversion, mark and taper constants. Internal checks only. Signed: sun_r56_b1 and sun_r56_b2.

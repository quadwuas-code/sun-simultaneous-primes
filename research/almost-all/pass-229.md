# A229: A flatter far threshold and two curvature scales

## A1. Three competitors suffice under the smaller far ceiling

Assume the exact [A190 (1a)](pass-190.md) match with $L=\log Y$, $\Delta=L(1-\beta)\le48$, under all [A225 (1)](pass-225.md) conductor, height, cutoff and largest-prime hypotheses throughout $Y'=e^{yL}$, $1\le y\le1.05$. For sufficiently large fixed $J,R_*$ suppose at most three outer entries of the same primitive character, counted with multiplicities, satisfy
$$
 \begin{gathered}
 144<|\tau|\le R_*,\quad d\le\min(J,\Delta+f(v)),\\
 f(v)=8+(25/8)\log\min(v,v_0)+(25/16)\max(0,\log(v/v_0)),\\
 v=1+(\tau/150)^2,\qquad v_0=1+(10^4/150)^2.
 \end{gathered}
$$
Then classically on a set of $y$ of measure $\gg1$,
$$
 \boxed{\displaystyle\sup_{\text{allowed interval},\ |u|\le(\log\log Y')^C}
            \sum_D\mathcal T_D^4\gg\log Y'.}                         \tag{1}
$$
This is [Council 225](handoff-225.md)'s conditional $e=1$ test on the actual moving divisor strip with both original $.0005$ floors. Neither the match nor the count is asserted. It uses neither #003 nor #384, and gives no result for every Sun input.

### Transfer of the interior tests

By [A228](pass-228.md) it remains to treat four entries below deficit $75$. Rotate at a best wave, reflect if necessary and order their relative frequencies and excesses as $(-V,0,U,W)$ and $(r,0,s,t)$ respectively. Both endpoint losses $r,t$ exceed one and satisfy [A222](pass-222.md)'s gap-specific lower bounds. All [A221](pass-221.md) spacings apply. No assumption identifies the best wave with the match.

For each $y$ use [A227 (1)](pass-227.md)'s joint product inequality. The leading long and short RMS norms are bounded by $2+2e^{-.65}$ and $2+2e^{-.32}$ by triangle. Consequently the omitted product charge is at most
$$
 p(2+2e^{-.65})+q(2+2e^{-.32})+pq<.10534<.106.
$$
For the projection at $U$ with $s\le1$ in [A219](pass-219.md) and [A220](pass-220.md), use instead
$$
 p(1+3e^{-.65s})+q(1+3e^{-.32s})+pq,
$$
below $.089$ at $s=1$ with the same relative monotonicity. Thus **both** omitted budgets survive without a short-slot pointwise bound. No other ceiling input enters the following leading tests:

* A219's large-distance and opposed-slope tests followed by A220's three tilts and split atom leave $U,V<1500$, $W<10^6$. In the $W\ge10^6$, $s\le1$ subcase the remaining margin is at least $.2466-.1409-.089-.0061-.000001>.010$.
* [A223](pass-223.md)'s two lists exclude $W\ge3750$ with margins above $.016$. [A224](pass-224.md)'s accepted cubes have leading margin above $.114$ before its rounding allowance. Its other cubes lie in its two displayed boxes with $s<.6$, hence $U>307$.
* Use A225's unchanged eight masks there. An independent numerical check using ordinary sine, cosine and exponential on the same masks and all fifteen orders gave $59147$ and $190$ retained cubes, minima $.11438615$ and $.23242063$, respectively, at lower corners $(305,650,1210)$ and $(630,320,1015)$ with zero-based masks $7,2$. For error bounds use A225's original Taylor allowances, not library-function accuracy.

Every test has total variation at most one. Thus A228's smoothing, with loss below $.0003$ on the leading sum, still leaves more than $.005$ after the omitted cost and rounding (in the compact tests $.114-.106-.0003-.00002>.005$). Use A228's shell choice, bounded-density transfer and [A197](pass-197.md)'s signed sieve to conclude (1). This does not control a fourth competitor.

## A2. Use different scales for Cauchy and for incidence

With exactly [A228 (2)](pass-228.md)'s classical samples and parameters we obtain
$$
                    \boxed{\mathcal P(c,\sigma)\ll L X^{-.00473}.}       \tag{2}
$$
Thus the original weighted test at $L=\lfloor X^{.001}\rfloor$ costs $\ll X^{-.00033}$ even through $B_*=X^{.0034}$. This remains a selected-band result.

Keep $q=X^{-.01496}$, $d_0=X^{.00495}$, and put $Q=X^{-.01054}$, $u=X^{-.01411}$, $E_*=X^{-.02498}$. Here $Q$ is a **coarse curvature width**, and $\sqrt F/W\le X^{o(1)}u$. Remove the same high cells as in A228. On retained cells pay Cauchy only over bins of width $Q$ for $jU/(pJ)$. Inside a single bin square use the absolute difference $\Delta$ of these two curvature coordinates. Take the core $\Delta<q$ and dyadic shells $b\le\Delta<2b$ with $b\ge q$, $b\le Q$. Use $b=q$ for the core.

At each of these widths [A227 (2)](pass-227.md) holds with $b$ replacing $q$: the two approximation tests relax, the relative prime block length stays $o(b)$, and the integrated nonzero incidence cost is still $O(E_*)$. As in A228, pairs with derivative separation exceeding $bW$ everywhere on the enlarged sample cell cost arbitrary powers by parts. For other pairs the derivatives are within $O(bW)$ throughout. Thus, **summed over the coarse bins**, their normalized pair mass at this scale is
$$
                     \ll d_0(b^2 d_0+E_*).
$$
Indeed each first label occurs in just one bin, the same greatest joint count bounds its partners at every point of that cell, and $N\le2Cd_0$ there.

For a shell the second derivative difference has modulus $\asymp bF$ because the detector difference has this size while the bend difference is $O(K/H)=o(qF)$. As in [A219](pass-219.md), apply the second derivative test to the whole enlarged cell with smooth amplitude of scaled variation $X^{o(1)}$. This multiplies its pair mass by at most $X^{o(1)}u/\sqrt b$. The core instead costs its absolute mass. Including high cells and the single coarse Cauchy loss, summing the shells gives
$$
 \int|S_{st}|^2d\mu\ll X^{o(1)}\left[X^{-.02005}+Q^{-1}
 \left(q^2d_0^2+d_0E_*+uQ^{3/2}d_0^2+u q^{-1/2}d_0E_*\right)\right]
 \ll X^{-.00948+o(1)}.
$$
The first and third terms inside the inner parentheses are both $X^{-.02002}$; $d_0E_*=X^{-.02003}$. This restores $-.00474$ instead of $-.00253$ in A228's energy return with its errors unchanged. The same contraction and weight sum prove (2) and the stated consequence.

**Mutual checks.** A2 checked the four-entry interior transfer, both omission charges and compact mask margins. A1 checked the two-width partition, dyadic derivative and curvature estimates, Cauchy loss and projection exponents. Internal only. Signed: sun_r44_a1 and sun_r44_a2.

**Milestone 50/100 (+0).** A1 meets Council 225's conditional three-competitor target. A2 extends the classical wider-band weighted bound through $X^{.0034}$. No every-start conclusion.

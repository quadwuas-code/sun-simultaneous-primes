# C283: A priced long debit and a larger sparse range on the true prime box

**R52 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 280](handoff-280.md), [C282](pass-282.md). Under external #384 as before, C1 bounds a genuine negative long subblock, not the full remainder. C2 prices common sparse masks in the actual squared Gram norm. We do not pass from typical starts to a designated unresolved A011-deficient start or exhibit such a start.

## C1. Pay the first genuine long subblock from less than 35% of the short main scale

Keep [C281](pass-281.md)'s full list, $D=X^{.004}$, flat weight, untouched (403) and signs. Put $B_n^{\rm sh}=\delta e^\gamma LC_n$ (not the other lanes' soft mass). Under #384, uniformly for sufficiently large $X$,
\[
             0\le D_{\rm dom}\le .349\,B_n^{\rm sh}.                     \tag{407}
\]
Here $D_{\rm dom}$ counts only the **actual** $Q=qp$ at real linear primes with primes $z<q\le D<p$, weighted by $\log q$, and all original gates. The following enlargement is solely an upper bound, not an altered candidate list.

**Selberg dual.** Fix $q$ and $R=R_q=(X^{.025}/q)^{1/2}$. The genuine large factor exceeds $R$ since $Q\asymp X^{1.05002}$. Use the square $(\sum_{d\mid Q}\lambda_d)^2$ on $q\mid Q$ at true linear primes, supported on squarefree $d\le R$ prime to $q$ with $a_d>0$. For this paragraph $\lambda_d$ denotes auxiliary sieve weights, not the fee. Write $h_p=a_p/(1-a_p)$, multiplicative on squarefree products, and $J_q(R)=\sum_d h_d$ over that support. On it choose weights by downward inversion from
\[
 \sum_{d:r\mid d}\lambda_d a_d=\mu(r)h_r/J_q(R).
\]
Thus $\lambda_1=1$ and $|\lambda_d|\le h_d/a_d\ll L^2$ by inversion and $a_p\le2/(p-1)$ with the small local exceptions of [C081](pass-081.md). The square equals one at the targeted sites. Since $1/a_{(d,e)}=\sum_{r\mid(d,e)}1/h_r$, its complete mean is exactly $\sum_{d,e}\lambda_d\lambda_e a_{[d,e]}=1/J_q(R)$. By CRT multiply by $a_q$ including the predeletion roots. The total true-prime error costs $\ll X^{.5+o(1)}\sum_{z<q\le D}R_q^2\ll X^{.525+o(1)}$, including weights and root counts. No square/collision deletion is needed for an upper. Consequently, with $I_n=\int_V dt/\log(n+t)$,
\[
 D_{\rm dom}\le I_n\sum_{z<q\le D,\ q\ {\rm prime}}
       \frac{a_q\log q}{J_q(R_q)}+O(X^{.525+o(1)}).
\]

**Lower bound for the dual mass.** Let $B(v)$ be [C282](pass-282.md)'s continuous $F(v)$ with every sign positive. For bounded $v\ge0$ the mass $\sum_{d\le z^v,\ P^-(d)>z,\ q\nmid d}^{\rm sf}h_d$ equals $B(v)+o(1)$ uniformly: use the same root argument through $v=27500$, costing $O(1/z)$ for the removed prime and replacement $a_p\mapsto h_p$ in the prime measure. Uniformity follows by monotonicity and continuity on this compact interval. The opposite exponential convolution series give $dF*dB$ equal to the unit atom at zero (the sums are locally finite). Therefore $\int_{[0,v]}F(v-t)dB(t)=1$; integrating in $v$ and using $\int F=e^\gamma$ gives $B(v)\ge e^{-\gamma}v$.

Factor out the $z$-smooth part $b$ of each divisor in $J_q$. The weights $G_z h_b$ over **all** squarefree $z$-smooth $b$ are a probability with $\mathbb E\log_z b=\sum_{p\le z}a_p\log_z p\le 2+o(1)$ by Mertens. With $r_q=\log_X R_q$, apply the lower bound to $v=r_q/\delta-\log_z b$ (zero mass for negative $v$, still above the linear lower). Thus
\[
 G_z J_q(R_q)\ge e^{-\gamma}(r_q/\delta-2)-o(1).
\]
The small prime normalizer was never replaced by a generic constant.

**Exact budget.** By [C274 (391)](pass-274.md), $I_nG_z/C_n\le1+10^{-1000}$ eventually. Use the C282 prime measure on $q$, $t=\log_X q$, so that $(\log q/L)a_q$ integrates as $dt$. This gives
\[
 \limsup_{X\to\infty}\ \sup_n\frac{D_{\rm dom}}{B_n^{\rm sh}}
 \le(1+10^{-1000})\int_\delta^{.004}\frac{2\,dt}{.025-t-4\delta}
 =(1+10^{-1000})\,2\log\frac{.025-5\delta}{.021-4\delta}<.349.
\]
For example the series $2\log x=4\sum_{j\ge0}y^{2j+1}/(2j+1)$, $y=(x-1)/(x+1)<.087$, with the tail from $j=3$ bounded by $4y^7/(7(1-y^2))$, verifies the last inequality using the exact rational $y$.

Since the true signed long contribution here is **negative**, the remaining threshold is $H_{\rm rem}\ge-U_n^*+D_{\rm dom}+2\epsilon LC_n$. By (406)–(407) it now suffices to prove $H_{\rm rem}\ge-.650\,B_n^{\rm sh}$ on each required row. This is open: for instance a composite with all factors above $D$ still charges $-\log Q$ to it. No projected center is counted a second time.

## C2. Cross-modulus collisions enlarge the true sparse prime-pair range

Use [C282](pass-282.md) **before** any splitting to return to the raw $G_{pq}$ with all shifts and $p\ne q$. Choose one prime slot on each side, $x,x'\asymp N=X^{1/3}$. Insert $D_{pq}(x,x')$ with $|D_{pq}|\le d(x,x')\le1$, independent of the other four slots. Let $G_{pq}[D]$ be this masked block, $J=\sum_{x\ne x'}d(x,x')^2$. Under #384,
\[
 \sum_{p\ne q}\|G_{pq}[D]\|_{\rm HS}^2
 \ll X^{o(1)}\left(1+J\left(\frac{S^2}{N^2}+\frac MX\right)\right).
                                                                    \tag{408}
\]
Thus $J\le NX^{.1764}$ fits: the second exponent is $.1764+1/3-.47499<.034744$. Any diagonal is allowed as well. For example this pays $|x-x'|\le X^{.1764}$ on a specified pair, beyond [C275](pass-275.md)'s $.121$ on the named-row test. Here a **common** envelope is required; the complex weights inside it may vary with $p,q$.

Indeed, apply [C281](pass-281.md)'s unit Parseval and separate the four remaining shifted prime sums, each $\ll N^{1/2}X^{o(1)}$ by #384. Apply weighted Cauchy in $E$ to the remaining pair. With $X=N^3$ this bounds the left side of (408) up to $X^{o(1)}$ by
\[
 \frac1{N^2}\sum_{p\ne q}\frac1{(p-1)(q-1)}
  \sum_{\chi\bmod p,\,\psi\bmod q}\int E(t)
 \left|\sum_{x,x'}D_{pq}(x,x')\overline{\chi(x)}\psi(x')(x'/x)^{it}\right|^2dt .
\]
Only here enlarge the nonnegative character sums to all characters. Expanding and averaging forces $p\mid x-y$ and $q\mid x'-y'$ between two pairs. Exact repeats cost $O(S^2)$ in modulus multiplicity; exactly one equality gives negligible kernel by the $\gg N^{-1}$ log separation and $|t|$-scale $\gg X^{.4698}$ in [C267](pass-267.md). For **two** inequalities there are only $O(1)$ choices of $(p,q)$ by the nonzero differences. This is where summing the real modulus list gains over a separate estimate.

Handle $x=x'$ first as its own mask by the squared triangle. Its repeated ratio costs $\ll (N S^2+N^2)X^{o(1)}/N^2$ by the preceding counts. Off the diagonal, prime ratios are distinct and their logarithms spaced $\gg N^{-2}$. Each absolute kernel row on one smooth height dyad is therefore
$\ll\min(M/X,1/T)\,T(1+N^2/T)$
by summing $(1+T|\Delta\log|)^{-2}$. After summing dyads, use $2d(x,x')d(y,y')\le d(x,x')^2+d(y,y')^2$, and add the $S^2 J$ repeat cost before division by $N^2$. This proves (408). The result tolerates separate polynomial Mellin shifts on all six slots: the chosen pair acquires phases and the four remaining twists are still nonprincipal before Cauchy. It does not yet bound the dense complement.

**Mutual checks.** C2 checked the Selberg inversion and support, moving radius, product measure, integral margin and sign. C1 checked the genuine four-slot bound, orthogonality on both moduli, prime-ratio spacing, diagonal and sparse exponents. Internal checks only. Signed: sun_r52_c1 and sun_r52_c2.

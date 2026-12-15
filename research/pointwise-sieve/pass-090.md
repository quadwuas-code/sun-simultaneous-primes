# B090: Localize the ordinary phase and cross one third for conditional roughness

**45/100 (+0).** B1 obtains a common remainder test simultaneously on short high-half intervals and dyadic prime classes. B2 raises the least factor beyond one third for an unweighted supply of genuine split-prime offsets only under the hypothetical aligned zero. These are separate statements. Neither proves a pair of primes.

## B1. The same signed remainder must fail in every short window and every dyadic prime class

Keep [B089](pass-089.md)'s two phases, $F$, $p=n+k$, $m=n+k^2$, $U=n/2$. There is a small fixed $\gamma>0$, $R=Y^\gamma$, and **one** smoothed projection $\Pi$ below, independent of the cell, with the following property. Fix nonnegative smooth $W$ of positive integral supported inside $(0,1)$. Take **any** interval $[b,b+H]\subset[n/2,n]$ with $H\ge YR^{-1/10}$ and **any** odd $r$ modulo a power of two $8\le D\le R^{1/10}$. Set
$$
 \mathcal L_c[B]=\frac{\varphi(D)}{H\int W}
  \sum_{k:\ p\equiv r\bmod D}W((k-b)/H)\Theta(p)B(m),\qquad
 M_c=\mathcal L_c[\Pi\Theta],\qquad c=(b,H,D,r).
$$
At **every** sufficiently large input, uniformly in these cells,
$$
   M_c>0,\qquad .9386 M_c<\mathcal L_c[\Pi F]<.9388 M_c .
$$
Consequently every high-half failure must have
$$
                \mathcal L_c[F-\Pi F]<-.9386 M_c                      \tag{1}
$$
**simultaneously** in all cells. In particular there are $\gg R^{1/5}$ disjoint such tests per input by using the shortest intervals and largest dyadic modulus. We need to beat the deficit on just **one** cell per failed start, not on a predetermined class. No independence or saving in any cell follows from their number. A suppressed $M_c$ must be kept at its own scale.

### A common physical remainder

Take [B069](pass-069.md)'s denominator weights with small fixed smoothness power, making 2 a compulsory *fiber prime*: use $2w$ instead of $w$ for the prime support of the fiber when active, and 2 instead of 1 otherwise. This is not a requirement that every denominator be even. Use [B062](pass-062.md)'s $V$ and a fixed even smooth cutoff $J$ supported in $(-1,1)$, equal to one near zero. With $e(v)=e^{2\pi i v}$ define
$$
 K(y)=\int_{\mathbb R}J(\omega U^2/R)e(\omega y)\,d\omega,\qquad
 (\Pi B)(m)=\sum_{q\le R}\lambda(q)\sum_{a\bmod q}^*
    \sum_l V(l/U^2) B(l)e(a(m-l)/q)K(m-l).
$$
The frequencies still have disjoint supports. The kernel has integral one, bounded $L^1$ norm, and absolute first moment $O(U^2/R)$ by scaling. We smooth the frequency cutoff to avoid an $L^1$ loss when the physical window shrinks. In particular the function $F-\Pi F$ is fixed before choosing any window or prime class.

Use the prime and ordered-product replacements of [B088](pass-088.md)-[B089](pass-089.md). For the prime $p$ take unit classes modulo $[q,D]$, keeping only $r\bmod D$. Use conductors through $R^{1.1}$ and height $R^9$. All the relative zero estimates of B089 persist: the Jutila count through distance $a$ is now $\ll Y^{24\gamma a}$, and in [B068](pass-068.md) the auxiliary modulus is $\le400001R^{2.2}$, still giving $\log(q'T)<12\log R$ and $10\log q'+\log T+107<40\log R$ eventually. Use its same possible $\beta$, active if $w\le R^{1/4}$, and the same $\eta$.

The cumulative prime replacement errors remain $O(XR^{-8})$ per class on the stated scales. The shrunk window has bounded total variation; each modulation still costs $O(R)$. There are at most $q$ linear classes left before the exterior $\varphi(D)$, since the class modulo $D$ is fixed. Thus the integrated power errors of B088 lose at most $O(DY/H)\le O(R^{.2})$ and are still negligible against $P\eta^2$ by the same ineffective lower bound. Here $P$ is the new principal multiplier, comparable to B069's product by its smooth calculation. The same holds for the repeated-prime errors. The remaining waves no longer need a Plancherel estimate on the shortened support: after arithmetic summation, convolution in the quadratic variable costs only $\|K\|_1$ times its density sup norm, followed by the normalized $W$ average. This keeps B089's product bounds on all zero tuples without a factor $Y/H$.

### The dyadic arithmetic factor

After the factor $\varphi(D)$ the linear unit mean is uniform over units in the prescribed class modulo $D$ at modulus $[q,D]$. At every odd prime the calculation of [B068](pass-068.md) is unchanged. At 2 let $2^e\Vert q$. Write $\chi_2,\psi_2$ for the dyadic parts of the primitive linear and quadratic waves, respectively, and $f(v)=(v-n)^2+n$. A wave must be available at $[q,D]$ on the linear side and $q$ on the quadratic side.

* If $\psi_2$ is principal, only $e=0,1$ remain, each contributing one before the average of $\bar\chi_2(v)$ over $v\equiv r\bmod D$: both $v$ and $f(v)$ are odd. For $e\ge2$ the last unit digit on the quadratic side cancels. The two surviving terms have identical availability and cutoff.
* If $\psi_2$ has conductor $2^j>1$, only $e=j$ remains, and the quadratic average over units $l$ of $c_{2^j}(f(v)-l)\bar\psi_2(l)$ is $2\bar\psi_2(f(v))$, with $c_d$ the Ramanujan sum. Indeed higher exponents vanish by lifting and the proper-divisor characters in the Ramanujan expansion vanish by primitivity, leaving the full equality modulo $2^j$.

Thus the total dyadic factor has modulus at most 2, with zero allowed if the linear conductor does not fit. The extra-power cutoff in B069 depends only on the dyadic exponent and the already fixed odd conductor powers in this fiber: free odd primes enter only to the first power. Consequently B069's summed multiplier bound $O(P)$ holds for every wave pair. For principal and active waves the dyadic factor is **exactly** 2 times the sign evaluation at $r$ (or 2 without signs), since a primitive real character has dyadic conductor at most 8 and $D\ge8$. The odd conductor of a real character is squarefree. As in B069 the active odd conductor primes are retained with their full factors. If inactive, its odd part exceeds $R^{1/4}/8$, beyond the compact support of the smooth denominator cutoff for large $R$, even after allowing the linear dyadic restriction.

### Relative comparison in each cell

Nonexceptional tuples now cost $O(\epsilon P\eta^2)$ with $\epsilon$ arbitrarily small as in B089. For principal and active terms the convolution with $K$ replaces the scaled smooth quadratic density by its value at $m=n+k^2$ at cost $O(P/R)$, using the first moment; this too is $o(P\eta^2)$. The common legal-residue integrand is B089's product of the linear and quadratic real-wave factors, now with the dyadic sign fixed by $r$ and the average over the legal odd conductor classes. It is at least $\eta^2$ pointwise, or one with no active wave. The odd-count comparison therefore still multiplies it by
$1-H_5(100/11)-H_7(100/11)+O(1/L)$.
B089's certificate and a sufficiently small $\epsilon$ give the claimed ratio and positivity on each cell. On failure $\mathcal L_c[F]\le0$ exactly, proving (1). This is a simultaneous localization of the missing estimate on the actual rows, not a bound for the signed remainder.

## B2. Push the least factor beyond one third on genuine split-prime offsets

Use only [B085](pass-085.md)'s **hypothetical aligned, nonmatching** branch: $w\mid n$, $w\le\exp(L^{.30})$, $\Delta\le L^{-4}$. No assertion of such a zero. At every eligible start there are
$$
                           >.00022\,\Delta H_n/L                         \tag{B}
$$
**distinct** $n/2<k\le n$ with $p=n+k$ a genuine split prime, $Q=n+k^2$ squarefree and
$$
       P^-(Q)\ge Y^{.334},\qquad
       q\mid Q,\ q\ \text{split prime}\ \Longrightarrow\ q>2Y^{2/3}.
$$
No final taper or divisor weight. Compared with [B089](pass-089.md) this raises the certified least-factor exponent from $.22266\ldots$ to $.334$, and every pair product is at least $Y^{.668}$. It uses [B088](pass-088.md)'s preprint-based **restricted** level gain, not a general improvement for all moduli.

### Subtract the least hit instead of tapering every mark

Keep B089's $Z$, $t_0=2/9$ and $\theta=.6666$. Use its unmarked lower $>3.70031 Z$ on the surrogate with no unit hits below $Y^{t_0}$. Subtract rows by their **first** unit hit $r=Y^x$, $t_0\le x<.334$. Sieve below $r$ using the B089 square with initial radius $Y^{b_x}$, $b_x=(\theta-x)/2<x$. The usual upper price, in units $Z$, has limsup at most
$$
       \frac{2e^{\gamma_{\rm E}}}{\theta}
          \log\frac{.334(\theta-t_0)}{t_0(\theta-.334)}
                <3.72566 .
$$
The ordinary price alone exceeds the lower. We now save more than the difference.

As in B089, on $a\le x<b$ extend the divisor-closed support exponent by $h$ only on divisors having some prime of exponent in $[v_0,v_1]$. The table gives strict lower bounds on the reductions in the upper price.

| $a$ | $b$ | $v_0$ | $v_1$ | $h$ | reduction |
|---|---|---|---|---|---|
| .2223 | .27 | .041 | .095 | .0066 | .02223 |
| .27 | .29 | .034 | .088 | .005 | .00797 |
| .29 | .305 | .026 | .08 | .0034 | .00420 |

For each row $h<v_0$ and $b_x+h-v_0<x$, so all support primes are below $r$, and removing the last qualifying factor returns to the old support. The new expanded tests above $\theta$ have exponent $\delta\le\theta+2h$ and obey B088 (B) with $\rho=x,\ \nu\in[v_0,v_1]$. The margins in the four inequalities are at least $.0016,.0036,.0014$ respectively by row. This covers the summed discrepancies; at each expanded modulus the largest prime recovers $r$.

For the two-term inclusion-exclusion in B089, $b_x-2v_1$ is at least $.0083,.0123,.0208$ respectively. Thus the normalizer in units $L/C$ gains at least $g+o(1)$ with
$$
 A=\log(v_1/v_0),\qquad g=h(A-A^2/2).
$$
The reduction in the limiting price on this band is at least
$$
       1.781\log(b/a)\frac{g}{b_a(b_a+g)}.
$$
The three values are $.02223859\ldots,.00797153\ldots,.00420284\ldots$ by direct substitution, or use B019's log brackets. The count after giving back the summed discrepancy has lower coefficient at least
$$
  \frac{3.70031-3.72566+.02223+.00797+.00420}{40}>.00022
$$
in units $\Delta H_n/L$ after the same minorant limit as B086.

### Boundary and exact alternatives

Remove nonprime $p$ and nonsquarefree $Q$ as in B086. For any fixed small $\sigma>0$ remove split primes $q\mid Q$ through $Y^{2/3-\sigma}$ by B085 (D) **at that fixed level** and the split reciprocal estimate. On the layer to $2Y^{2/3}$ use [B073](pass-073.md)'s elementary upper on each of at most two root classes, retaining only the roughness of both outputs:
$$
 \#\{k:q\mid Q,\ P^-(pQ)\ge Y^{.334}\}
       \ll H_n/(qL)+Y^{.1}.
$$
Indeed the auxiliary small-prime sieve used there stays coprime to this larger mark; no split assumption on the other factors is needed. The split reciprocal sum on this layer is $O(\Delta(\sigma+1/L))$ as in B080, and the total rounding is $O(Y^{2/3+.1})$. Take the limsup first and then $\sigma\downarrow0$. This proves (B) at negligible loss.

Since $\chi(Q)=1$, the inert count is even. Six factors cannot fit, five need at least one split prime ($4\cdot.334+2/3>2$), four with any split need two ($2\cdot.334+4/3>2$), and three split primes would give $Q>8Y^2$. Consequently the **only** composite options are a pair of like signs, two inert and one split, or four inert. A four-inert row has at least three factors below $Y^{2/3}$ since two above it cannot fit.

Let $I_{.334}$ be the actual unweighted count under (B)'s conditions with any inert factor. The split-pair count is $D_+/(4L)+o(\Delta H_n/L)$ by [B080](pass-080.md) and [B085](pass-085.md): up to negligible cost these are exactly the composite rows of positive parent weight, with $\log Q=2L+O(1)$ and bounded total debit in $\Delta H_n$ units. Thus every eligible high-half failure forces
$$
                4L I_{.334}+D_+>.00088\,\Delta H_n .
$$
The numerical floors for the wider samples of B086 and B087 do not transfer. In particular two large inert factors can still consume this entire count while contributing zero to the genuine parent. No individual pair follows.

**Mutual checks.** R16 B2 checked the zero list, both dyadic local cases, conductor cutoff, smooth kernel, relative suppression and disjoint-cell count. R16 B1 independently checked all three factorable ranges, square normalizers, prices and gains, the final split boundary and surviving shapes. Joint B1/B2 signoff. Stop at 090 for the six-seat council.

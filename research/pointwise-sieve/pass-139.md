# B139: Localize the determinant upper and test sparse sets by weighted frequency levels

**R26. Team B 45/100 (+0).** The balanced upper retains the offset interval and its legal residue on every start. The short trace has a restriction estimate at the single-input quadratic scale, not yet for the two-input correlation.

## B1. Localize the balanced debit in the original offset and its legal residue

Take $X<n\le2X$, $J\subset[X/2,2X]$ any interval of length $H\ge X^{.999}$ (no requirement $k\le n$ here), $P=n+k,\ Q=n+k^2$. For $1\le m\le z=X^{.000001}$ and $t\bmod m$ legal, i.e. $\gcd(m,(n+t)(n+t^2))=1$, put
$$
 \nu_p(n)=\#\{i\bmod p:p\mid (n+i)(n+i^2)\},\qquad
       \pi_m(n)=\frac1m\prod_{p\mid m}(1-\nu_p(n)/p)^{-1}.
$$
With $S_z$ from [B137](pass-137.md) and any $0<\eta<10^{-4}$ we get the **pointwise** upper
$$
 \boxed{\displaystyle
 \sum_{\substack{k\in J,\ k\equiv t\bmod m\\ Q=ab,\ b\ge a\ge X^{1-9\eta}\\
                   a,b\ {\rm prime}}}\Theta(P)
       \ll (\eta+1/L)\,H\pi_m(n)S_z(n)/L .}                           \tag{A}
$$
The constant is absolute. By [B138](pass-138.md) one can use $S_*$ instead off $O(X^{.98})$ starts, with the **same** deletion for all these tests. This localizes the upper bound, not yet the signed lower.

### Slice before Fourier completion

Use [B136](pass-136.md)'s primitive forms and $U,V,T,A$. All coverage arguments still hold since $k\le2X$. The cusp allowance is unchanged. In each remaining box cut $[-U,U]$ into $N=\lceil X/H\rceil$ equal intervals (make endpoint choices disjoint). For each given $v$ and such interval use $a_0$ equal to $a$ at its midpoint, clipped to $[A,2A]$. At any contributing $u$,
$$
              |a-a_0|\ll A/N
$$
by differentiating the quadratic in B136, since $|\alpha u+\beta v|\ll \sqrt{A\alpha}$ throughout (A1) there. With $k_0$ the midpoint of $J$, the exact formula for $s/v$ consequently allows the replacement
$$
                  |s-vk_0/a_0|\le T' v,\qquad T'=C H/A
$$
for a sufficiently large absolute $C$: the correction is $\ll\sqrt{\alpha/A}/v\ll X^{-.249}$, and $X/N\le H$. Thus the centers may depend on the bin and on $v$, but **not the lengths**.

B136 (A2) holds in this new enlargement with $T'$ in the main term and error $O(d^2 X^{.452})$, now for **all** positive $d\le X^{.001}$. Indeed take $j$ to be the entire part of $d$ supported on primes of $v$, not merely $(v,d)$. With $c=d/j$ and $M=vj$ the proof is unchanged: $1+vr_0$ is a unit modulo $M$, $u_0$ is a unit modulo $j$, and $(c,M)=1$. The constant coefficient still uses
$$
     \varphi(vj)/\varphi(j)=v\prod_{p\mid v,\ p\nmid d}(1-1/p).
$$
Also $|G_d|=d^3\prod_{p\mid d}(1-p^{-2})$ by choosing a primitive first vector and a complement. The interval transform bounds are independent of the centers. Sum their errors over at most $2X^{.001}$ bins using $T'\ll T$, but sum the **main** lengths exactly to $2U$. This retains the interval share without multiplying the main term by $N$.

### Impose the class before the three-prime square

For $p^j\parallel m$, demand the prescribed $k$ and unit $a$ modulo $p^j$; $b,P$ will be units by legality. At odd $p$ the first column pays exactly $(p-\chi_p)/(p+1)$ as in B137, since every primitive vector modulo $p$ has the same number of lifts. Shearing the second column gives **uniform $k$ modulo $p^j$** whenever $a$ is a unit. Hence the class density is
$$
        \frac{p-\chi_p}{p+1}\,p^{-j}
           =\kappa_p\,\frac{p^{-j}}{1-\nu_p(n)/p},
$$
with $\kappa_p$ the B137 full survival. At two the same shear gives the upper $2^{-j}$ even if no odd first value is possible; this is at most the requested dyadic share.

Apply B137's square only at odd primes $\le z$ off $m$. The omitted local survival factors are now restored by the last display, with the additional product precisely $\pi_m(n)$ up to the allowed dyadic upper. Every combined level is $\le mD^2\le X^{.000801}$; the error over all square terms per form is
$$
                  \ll D^2(mD^2)^5 X^{.452}\ll X^{.458}.
$$
The main term uses $UT'V\ll (H/X)\sqrt X$. B137's form-count cancellation and dyadic sum therefore give (A); errors are absorbed since $\pi_m\ge1/m$, $S_z\gg1/L$ and $H\ge X^{.999}$.

This also bounds sites where instead $Q$ is merely free of primes through $z$ and has **some** divisor $a\in[X^{1-9\eta},\sqrt Q]$. Count with multiplicity for an upper. Indeed the same sieve majorizes these sites, and an imprimitive matrix cannot occur: a common prime of $a,b,k$ divides $n$ and thus $P$, while it is at most $k<P$.

This last observation and the short-interval slicing have a precedent in [B097 (2)](pass-097.md) and [C017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-017.md). Their determinant approach already supplies the older dyadic-cell upper for the original roughness. The point here is a common discrepancy on the **entire matrix class**, covering arbitrary legal prime-power restrictions, the power interval range and the displayed local density together.

## B2. A sparse exceptional set pays the full Gauss energy after one progression choice

The high-degree tail of [B138](pass-138.md) suggests testing against its own bad starts instead of taking a high moment of the trace everywhere. We prove a weighted variant of [Green and Sawhney, Claim 4.2](https://arxiv.org/pdf/2411.17448v2#page=10); the progression cost here is logarithmic in its **modulus**, not a fixed debit per coordinate.

Use $W=\exp(L^u)$ as in [B131](pass-131.md), $d=\lfloor\exp(\sqrt{\log L})\rfloor$ as in [B135](pass-135.md). Take any set $E$ of physical start indices $z$ of density $\ge W^{-K}$ in a full class cell, $K$ fixed. Put
$$
    \sigma=1/\log L,\qquad R_+=\exp(L^u(\log L)^3),\qquad
    D_+=L^u(\log L)^4.
$$
There exists a progression $z=z_0+Mt$ in the cell (all indices in that residue), $M\le W^{K\log L}$, with density $\delta\ge W^{-K}$ of $E$ on it. Write $I$ for its consecutive $t$ indices and $\widehat f(\theta)=\mathbb E_{t\in I} f(t)e(-\theta t)$. For **every** $|f(t)|\le1_E(z_0+Mt)$ and every set $\mathcal D$ of at most $L$ primes containing all primes $\le L^u$, we have for each fixed $J>0$
$$
 \boxed{\displaystyle
  \sum_{\substack{q\le R_+\\ \#\{\ell\mid q:\ell\ {\rm prime},\ \ell\notin\mathcal D\}>d}}
          \frac1q\sum_{a\bmod q}^{*}|\widehat f(a/q)|^2
                   \ll_J L^{-J}\delta^2 .}                             \tag{B}
$$
There is no squarefree condition. We allow complex phases depending on the entire test. The star means unit numerators. In particular any polynomial supported on these exact orders whose coefficients are $q^{-1/2}v_{a/q}$ has absolute mean against $1_E$ on this progression $\ll_J L^{-J}\delta\|v\|_2$, by taking the maximizing phases. The factor $q^{-1/2}$ is exactly the regular single-input quadratic Gauss saving. Establishing that saving on a **pair** of inputs is a separate issue.

### Weighted restriction lemma

Maximize the density on a nonempty residue progression of modulus $M$, multiplied by $M^{-\sigma}$. The trivial modulus gives the asserted bounds; larger moduli than indicated cannot improve the maximum. On $I$ the density on every further residue modulo $b$ is at most $\delta b^\sigma$. In particular on passing to that class and reindexing, the function $b^{-\sigma}f$ is one-bounded and its average absolute value on every further class modulo $c$ is $\le\delta c^\sigma$.

Let $\mathcal Q$ be any family of pairwise coprime prime powers $Q\le R_+$. For a function $h$ on $I$ with these same unit and average bounds, lift it to the product of the $\mathbb Z/Q$ by pushing forward $h$ times uniform probability and taking the density with respect to product probability. Denote this lift by $\tilde h$. Write $W_j$ for exact support level $j$ (nonconstant on exactly $j$ coordinates) and $T$ for the product operator multiplying each nonconstant frequency at $Q$ by $Q^{-\sigma}$. We claim for $0\le j\le j_*=\lceil\log_2 R_+\rceil$
$$
       \|W_j T\tilde h\|_2 \le \gamma_j
          :=\delta(10^6 D_+/j)^{j/2},\qquad \gamma_0=\delta .           \tag{B1}
$$
This works also after any initial reindexing of modulus $\le R_+$ with the above scaling, and during the induction after a further $j_*-j$ restrictions by members of $\mathcal Q$. The intervals still have length $X^{\eta+o(1)}$, since $(j_*+1)\log R_+=o(L)$ and the cell has that length. All lifts and complete norms here are formal; the full product period need not fit.

Induct on $j$, the mean being immediate. Put $H=W_j T\tilde h$. For a set of $k\ge1$ coordinates subtract the average in each and fix their values, in that order. For $k>j$ the result vanishes. For $k\le j$ its norm is at most $2^{k+1}\gamma_{j-k}$. Indeed take level $j-k$ on the others and expand the subtractions into $2^k$ terms. Each is the remaining noise operator applied to the lift of the restriction on a subset of the $k$ coordinates, times $\prod_{Q\ {\rm in\ all}\ k}Q^{-\sigma}$ and a relative interval-rounding factor $1+o(1)$. This follows directly by summing the defining pushforward on one class; any change of index on the remaining coordinates is an invertible affine map by coprimality. The displayed product pays **at least** the scaling required to apply induction. Therefore the bound is $\le(j/D_+)^{k/2}\gamma_j$ by $(j/(j-k))^{j-k}\le e^k$, with endpoint factor one.

Suppose $\|H\|_2>\gamma_j$. The preceding inequalities give the derivative-global hypothesis of [Green and Sawhney, Theorem 2.5](https://arxiv.org/pdf/2411.17448v2#page=6) with $r=\sqrt{j/D_+}$ and norm parameter $\|H\|_2$. Thus with $v=\lceil D_+/j\rceil$ and their noise parameter $1/(20\sqrt v)$ we have $\|H\|_{2v}\le(20\sqrt v)^j\|H\|_2$. The same bound holds for $TH$ by contraction. Its physical $2v$ moment differs from the complete one by $X^{-\eta+o(1)}$: there are $\le R_+^{2j}$ frequencies, each coefficient bounded by one, each period $\le R_+^j$, and $jv\log R_+=o(L)$. This applies on every reindexed interval just specified.

By self-adjointness and the lift definition,
$$
 \|H\|_2^2=\langle \tilde h, TH\rangle
 \le \delta^{1-1/(2v)}
         \left((20\sqrt v)^j\|H\|_2+X^{(-\eta+o(1))/(2v)}\right).
$$
The last summand in parentheses is $o(\delta)$ uniformly, since $D_+\log W=o(L)$. As $\delta^{-1/(2v)}\le e^{j/2}$ eventually and $v\le2D_+/j$, this contradicts $\|H\|_2>\gamma_j$. This proves (B1).

### Pay each distinct large prime, including all its powers

First restrict $t$ to a class modulo $b\le R_+$ supported on $\mathcal D$. Apply (B1) with $h$ the reindexed $b^{-\sigma} f$. At each prime $\ell\le R_+$ outside $\mathcal D$ independently choose the coordinate $\ell^e\le R_+$ with probability proportional to $e^{-2}$ over its allowed positive exponents. A prescribed exact-order denominator $a$ with $j$ such primes enters at least when every exponent is selected exactly. Hence for the squared Fourier sum at that order the expected multiplier is at least $\prod_{\ell^e\parallel a} (2e^2)^{-1}\ell^{-2e\sigma}$. On the other hand
$$
        2e^2\ell^{-e(1-2\sigma)}\ll L^{-u}
                   \qquad(\ell>L^u,\ e\ge1),
$$
uniformly by geometric decay. Thus the sum over orders $a\le R_+$ of this type, weighted by $1/a$, for the **unscaled** restriction, costs $\le b^{2\sigma}(C L^{-u})^j\gamma_j^2$.

Sum over all numerators on the $b$ component before bounding: Parseval modulo $b$ turns this sum into the average squared restricted transforms up to interval weights $1+o(1)$. The external numerators are permuted by multiplication by $b$ and translations give unit phases. This upper also covers just the exact $b$ frequencies. Summing with weight $1/b$ costs at most $\prod_{\ell\in\mathcal D}(1-\ell^{-1+2\sigma})^{-1}\le L^{O(1)}$: primes up to $L^2$ use Mertens and larger ones use the cardinality bound. Finally
$$
       \sum_{j>d}(C L^{-u})^j\gamma_j^2
             \le \delta^2\sum_{j>d}\left(C'(\log L)^4/j\right)^j
             \ll_J \delta^2 L^{-J}
$$
for every fixed $J$. This proves (B). The density choice is made on the bad set, **not** on any one numerator or mark. It has not yet given the missing estimate for $F-F_p$ against the entire quadratic gate.

**Mutual checks.** B2 checked interval slicing, the full power part of a level, uniform shearing on units, sieve error exponents and exclusion of imprimitive sites. B1 checked the progression density choice, restriction scaling, derivative bounds, Green–Sawhney noise parameters and the power-sampling weights. Signed: sun_r26_b1 and sun_r26_b2.

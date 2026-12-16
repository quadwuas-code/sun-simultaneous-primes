# C377: Reciprocal phase and two-prime spectrum audits

**R61 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [C376](pass-376.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation. Audit only after [C375](pass-375.md).

## C1. Audit the reciprocal phase at the sharp endpoints

For [C373 (584)](pass-373.md) the actual progression is $k\equiv a r\bar a-n\bmod ab$, where $\bar a$ is inverse modulo $b$. Thus the Fourier transform with negative sign gives the **positive** periodic phase and negative reciprocal term. As a regression, for $2\le a\le40,\ 2\le b\le31$ coprime, $0\le r<b$ and $n=1,2,10,37,128$, start $k=(-n\bmod a)$ and add $a$ until $(k+n)\bmod b=r$. For each $-7\le h\le7$ we checked
\[
            h(k+n-ar\bar a)\equiv0\pmod{ab}.                         \tag{592}
\]
All $705$ coprime pairs, $58,960$ progressions and $884,400$ phase checks passed. These are arithmetic unit tests only.

On [C374](pass-374.md)'s use, $P=n+k\asymp X$, $Q=n+k^2\asymp M^2$ and $j(Q)=1$ on $V$. At order $j\ge1$ the derivatives of $\log Q$ and $\theta$ cost $O_j(M^{-j})$ and $O_j(X^{-j}/L)$ respectively. The shoulder is smooth with uniform fixed-order derivatives; every index cutoff is independent of $k$ before the physical residue test. An **inward** taper of width $X^{.52491}$ suffices at either end, including the rounded last integer. Multiplicities at affected integers are bounded by a fixed power of the divisor function of $PQ$, so this incurs no factor $AD/M$.

**Independent exponent check.** Write $\alpha=\log_X A,\ \beta=\log_X D$ in C373. Throughout the extended boxes $\alpha\ge.450,\ \alpha+\beta\le.56910$ up to $o(1)$. Distinct reduced ratios differ by $\gg D^{-2}$, even if they have opposite signs. In the Fourier expansion of the unit-restricted periodic factor, Cauchy uses normalized coefficient norm at most one; a linear twist leaves the second derivative unchanged. The worst relative exponents before the outer square root are:

| Bound | Upper exponent |
|---|---:|
| $D\sqrt T/A$ for $T\ge A$ | $.11910+.47519/2-.450=-.093305$ |
| $1/\sqrt T$ | $-(1-.56910-.11910)/2=-.15590$ |
| $\sqrt{l/A}$, $l=[b,b']$ | $.11910-.450/2=-.10590$ |
| $l/A$ | $2(.11910)-.450=-.21180$ |

Hence $H X^{-.093/2}$ costs exponent at most $-.00221$. Equal ratios instead cost $\sqrt{H/D}$ with exponent at most $-.011905$. Both margins hold after dyadic summation. The argument needs the long **linear** index: none of these estimates applies with $a=1$ in [C375 (588)](pass-375.md).

## C2. Audit only: the second phase and all six product pairs

In [C373 (585)](pass-373.md) let $e'=W-T$ as before. For fixed $p\ne q$ and a unit numerator $r\bmod pq$, reconstruct
\[
 a=r\bar q\bmod p,\qquad b=-r\bar p\bmod q,\qquad
 rd+bp\ell\equiv aqd-bp e'\pmod{pq}.                              \tag{593}
\]
Thus both orientations have the same centers but need not have the same coefficient. At $\ell=0$ the sum over $r$ is a single Ramanujan sum. For $q\nmid\ell$ the multiplier through $b$ survives; it is one when $q\mid\ell$. At $d=0,\ell=1$ omitting it changes the unweighted sum from $-(p-1)$ to $(p-1)(q-1)$.

**Integer regression.** Used $S=13$, all six ordered pairs from $7,11,13$, all $0\le d<pq$ and centered representatives $|\ell|\le(pq-1)/2$. For each $d,\ell$ accumulated the histogram of $t=rd+bp\ell\bmod pq$ over unit $r$. The independent expected count in bin $t$ is the product of the counts of nonzero $a,b$ satisfying $da=t\bar q\bmod p$ and $(d-\ell)b=-t\bar p\bmod q$. There were 252 distinct centers, each twice. All 6,811,704 phase comparisons and 8,268,622 histogram bins agreed across 69,318 rows. Omitting $bp\ell$ changed 11,920 row histograms; equivalently exactly one of $d,d-\ell$ vanishes modulo $q$, giving $\sum_{p\ne q}2p^2(q-1)$ such rows. This tests the identities only.

**Masks.** In $R=U-d,\ W=U-h,\ T=U-h-d+\ell$ a forbidden $UR,WT,UT,WR$ slot pair fixes a class of $d$ once $U,h$ and the forbidden opposite prime are fixed. A forbidden $UW,RT$ pair fixes a class of $h$ at fixed $U,d$. These are all six pairs; the gcd is a special $UW$ cut. Multiplication by $D^{-2}$ leaves $XM/D=MV$ per fixed difference in the convolution bound. No saving for adding a dense family is implied, and the [C375](pass-375.md) comparison recombined every difference.

**Mutual checks.** C2 checked the progression phase and derivative grid margins. C1 checked the two-prime identity, histogram counts and six slot-pair cases. No shared credit. Signed: sun_r61_c1 and sun_r61_c2.

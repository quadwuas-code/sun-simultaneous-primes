# A351: Physical aperture, all six boundary strips and a high-layer star

**R59 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [A350](pass-350.md). Separate classical tests; no new prescribed start.

## A1. The true aperture and simultaneous smoothing loss

Keep [A331](pass-331.md)'s short guards and [A342](pass-342.md)'s completed slice, with [A345](pass-345.md)'s overlapping deletions paid once. Write $s=\log(Z/(pf))$ and $a_*=\log a,b_*=\log b,c_*=\log c$. Sum **all** represented $x=mfpQ$ on $0\le s<\log Y$, including zero multipliers; $p,f,Q$ are genuine primes and $a_k=W(k)\Theta(n+k)$. Each site is counted once here; the kernel
$$
 K_m(s)=1_{[0,a_*)}(s)-1_{[b_*,b_*+a_*)}(s)-1_{[c_*,c_*+a_*)}(s)
$$
itself counts negative overlap twice. Then
$$
 \sum_{\rm actual} a_k\ll J^2M_n,\qquad
 \sum_{\rm actual:\ \mathrm{dist}(s,\partial K_m)\le\epsilon}a_k=o(M_n)
 \quad(\epsilon=L^{-4}),                                      \tag{351.1}
$$
where the boundary means all six displayed ends, including coincidences.

Indeed [A341](pass-341.md)'s sieve with marks $mf$ never needed the lobe: all admissible $f$ have log exponents in $[.009-o(1),.010+o(1)]$, of bounded total $g_f$ by [A278](pass-278.md). Use its full seven-mark bound $O(J^2)$ and unique surviving true order of $p,Q$. For the boundary instead mark $dpf$ with $d=abcq_4q_5$ as in [A343](pass-343.md). Every true boundary event survives its square, including at equality. The five-mark mass is $O(J^2)$ since $C>T/3$ and both retained $r_i>1/2$; the other two primes are uniquely recovered on true sites. Each of the six centers depends only on these first marks. At fixed $d,f$ the $p$ intervals in log units have length at most $2\epsilon$, even after clipping to the original prime band. By A278 their summed density is
$$
 O(\epsilon/L+\exp(-c\sqrt{T_0})),\qquad T_0=L/(\log L)^2,
$$
since each endpoint atom is $O(X^{-.49})$. The complete square mean is at most one; [A280](pass-280.md) gives pooled arbitrary log savings through the original $R$. The boundary bill is therefore at most $O(IJ^2)$ times the last display plus $o(M_n)$, sufficient since $G(X^{.24995})\gg L^{-1.90}$. Thus convolution by the unit triangular bump of radius $\epsilon$ changes this signed sum by $o(M_n)$ **without** admitting new sites. No middle-frequency estimate follows yet.

## A2. Every high true unit has one common prime

From [A350](pass-350.md) keep $X^{.090}\le p'\le X^{.150}$ and exactly the layers $18\le j\le21$, $j\le\min(d_\rho,(N_o-N_e)_+)$ with $\chi=1$, in both signs, profiled or not. This partitions the existing true sum; it is not an extra charge. By [A347](pass-347.md) and [A348](pass-348.md) such a unit needs eight other primes, $p'<X^{.104805}$, no even split, and at least 18 distinct odd triples. They intersect pairwise by [A346](pass-346.md).

**Finite certificate.** Any intersecting triples on eight letters with no common letter number at most 16. If every two meet in at least two, fix a triple and count $1+3\cdot5$. Otherwise relabel two meeting in one as bit masks 7 and 25. Some triple omits their shared letter; by swapping sides and permuting within sides and the outside, its mask is 14 or 42. In each case start with the increasing list $C$ of all weight-three masks below 256 meeting all three seeds, excluding those seeds. The following exact recursion gives respectively $(|C|,m(C))=(28,13),(26,13)$:

```text
m(C):
    k = 0
    for i = 0,...,len(C)-1:
        if len(C)-i <= k: break
        k = max(k, 1 + m([y in C[i+1:] with (C[i] & y) != 0]))
    return k
```

The first selected mask partitions nonempty extensions; the break uses the remaining cardinality. Adding the three seeds proves the bound. Thus a true high unit forces a star through one prime, unique since two common letters allow at most six triples. This does not count occupied sites or bound the signed difference.

**Mutual checks.** A2 checked A1's full aperture, retained mark support and six absolute endpoint bills. A1 independently recomputed A2's two finite recursions, checked the reduction and true layer thresholds. Internal checks only. Signed: sun_r59_a1 and sun_r59_a2.

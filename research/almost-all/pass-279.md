# A279: Rough short parity balance and start-independent coefficients on native blocks

**R51 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A278](pass-278.md). A1 isolates which short composites can supply a negative contribution in an exact weighted count up to arbitrary log savings. A2 pays a one-sided restoration cost for offset-only cutoffs in the separate native graph. Neither proves the required signed bound.

## A1. A signed count on squarefree rough outputs, isolating the narrow cofactor band

Keep [A278](pass-278.md)'s short-row hypotheses. Put $T=L/(\log L)^2$, $w=e^T$, $Z=X^{.49995}$ (slightly below [A277](pass-277.md)'s $Z_1$). Write
$$
 A_Z(x)=\sum_{d\mid x,\ d\le Z}\mu(d),\qquad
 A_{<y}(x)=\sum_{d\mid x,\ d<y}\mu(d),\qquad a_k=W(k)\Theta(P).
$$
In the sums below restrict to the **actual** short sites with squarefree $x=Q$, $P^-(x)>w$; call these $\mathcal R$. Write $p=P^+(x)$ and $m=x/p$. Then for any fixed $B>0$ the true same-offset count with the indicated one-prime weight is
$$
 \sum_{k:Q\ {\rm prime}}a_k
 =-\sum_{\mathcal R:\ p\le Z}a_k A_Z(x)
  +\sum_{\mathcal R:\ p>Z,\ m>Z}a_k\mu(m)A_{<m/Z}(m)
  +O_B(H_s L^{-B}).                                                     \tag{279.1}
$$
Thus the second sum has **both** $p,m$ between $X^{.49995}$ and $4X^{.50005}$, with its complementary cutoff below $4X^{.00010}$. A single dominating prime with $m\le Z$ and $m>1$ creates no residual. This is a physical identity with a measured small error, not a replacement for the full multiplier comparison (276.2).

**Why the sharp low lcm can be subtracted even after roughness.** We claim $\sum_{\mathcal R}a_k A_Z(Q)\ll_B H_s L^{-B}$. First omit the squarefree restriction. Expand $1_{P^-(Q)>w}$ by inclusion-exclusion to even order $j=2\lceil C_B\log L\rceil$. The first omitted term majorizes the error in absolute value and is multiplied by $\sum_{d\mid Q,d\le Z}|\mu(d)|$. For each inclusion-exclusion divisor $e$ the relevant modulus is $[e,d]\le Zw^{j+1}\le Z_1$ eventually, all squarefree. Multiplicities cost at most $\tau([e,d])^2$, so A277 pays the combined errors, including the omitted term. Its complete main divided by $I$ is bounded by
$$
 \sum_{\substack{e\mid\prod_{\ell\le w,\ \ell\ {\rm prime}}\ell\\\omega(e)=j+1}}
                 g_e\!\sum_{d\le Z}^{\rm sf} g_{d/(d,e)}
 \ll L^{O(1)}\frac{(2\sum_{\ell\le w,\ \ell\ {\rm prime}}g_\ell)^{j+1}}{(j+1)!}.
$$
Indeed the shared part of $d$ costs $2^{\omega(e)}$. This is arbitrarily log-small by $\sum_{\ell\le w}g_\ell\le2\log L+O(1)$ over primes and a large enough $C_B$.

For each retained $e$, the signed main divided by $I$ before its inclusion-exclusion sign is
$$
        g_e\sum_{h\mid e}\mu(h)\sum_{b\le Z/h,\ (b,e)=1}^{\rm sf}\mu(b)g_b.
$$
The last sum is $O(e^{-c\sqrt T})$ by A272's harmonic hyperbola: $g_b=\rho_b/b$ there, the cutoff is still a fixed power or larger, and omitting all primes of $e\le X^{o(1)}$ preserves A262's weighted correction norm. The rest costs $\prod_{\ell\le w}(1+2g_\ell)\ll L^{O(1)}$ over primes.

For squarefree restoration the physical count of offsets with a square factor $p^2$, $p>w$, is $\ll H_s/w+X^{.35}+X^{.30+o(1)}$ by A273's root and determinant argument. On these rough sites $|A_Z(Q)|\le 2^{\Omega(Q)}\le\exp(O((\log L)^2))$ since every prime factor exceeds $w$. This price is $w^{o(1)}$, not just $X^{o(1)}$, so restores squarefreeness within the claimed error.

**Signs.** Every prime $x$ contributes $A_Z(x)=1$. If $p>Z$, $m>1$ then $A_Z(x)=A_Z(m)$, zero for $m\le Z$ and otherwise $-\mu(m)A_{<m/Z}(m)$ by taking complementary divisors in $m$. This proves (279.1), with strict inequality even at a cutoff equality.

The first sum's site coefficient on composites of at most four factors is nonnegative. There is no two-factor $x$ with $p\le Z$ since $x>Z^2$. For triples all pairs then exceed $Z$, giving coefficient $+2$; for four factors all triples exceed $Z$ and at most three pairs are $\le Z$ by complementary pairing, giving $3-\#\{\text{pairs}\le Z\}$. In the second sum a semiprime contributes $-1$, a triple contributes $0$ or $+1$ (both remaining primes cannot exceed $Z$), and four factors contribute at least $-1$ since $m$ has a prime exceeding $m/Z$ and its other two factors give a truncated sum of at most one. In particular the only negative sites **of at most three factors** are semiprimes with both factors above $Z$. The four-factor and higher terms must still be carried on $\mathcal R$; the A278 three-factor lower does not constrain their joint signed mass. The two sums in (279.1) have not been separated by a positive gap.

## A2. Start-independent small-divisor coefficients in only polylogarithmically many blocks

On the native [A271](pass-271.md) ledger an alternative to [A277](pass-277.md)'s all-shell absolute reduction freezes [A278](pass-278.md)'s two-small-divisor identity **independently of the start**. The price is one-sided per row, with exact restoration of the crossing edges before estimating them. This does not assert an absolute singleton error after summing many rows.

Put $B=\lfloor M/L^{10}\rfloor$. On each permitted ordered edge take $Z=B\lfloor\min(k,l)/B\rfloor$. There are $O(L^{10})$ possible cutoffs. At either endpoint $i=k,l$,
$$
                Z\le i<\sqrt{Q_i}<Z+2B
$$
eventually, since $H+X/M=o(B)$. Flag the edge if **either** output has a divisor in $(Z,Z+2B]$. On unflagged edges use
$$
 F_{i,Z}(n)=\sum_{\substack{d,e\le Z\\ [d,e]\mid n+i^2}}
             \mu(d)\mu(e)\log\frac{i^2}{de}.
$$
Thus the cutoff and coefficients are determined by the offsets, while divisibility and all original candidate and compatibility conditions are still tested on the actual row. No full-output Möbius factor occurs. Let $T_n^\flat$ sum $(K\lambda-F_{k,Z})(K\lambda-F_{l,Z})$ with the original weights on these unflagged edges.

**Uniform near-square count.** For a fixed $n$, at most $O(BL^2)$ offsets $i\in V$ can ever trigger a flag. In fact write $Q_i=de$ with $d$ a triggering divisor and $t=|e-d|\ll B$. Then
$$
             (d+e-2i)(d+e+2i)=4n+t^2 .
$$
For each $t$ at most $\tau(4n+t^2)$ positive offsets occur, by the two positive factors. Here $B\gg\sqrt n$; by the ordinary divisor hyperbola,
$$
 \sum_{0\le t\ll B}\tau(4n+t^2)
 \ll B\sum_{r\ll B} R_n(r)/r,\qquad
 R_n(r)=\#\{u\bmod r:u^2\equiv-4n\bmod r\}.
$$
Indeed the smaller divisor is $O(B)$ and each root costs $O(B/r+1)$. The final sum is $O(L^2)$ **uniformly**, even when $n$ has large square factors. For an odd prime $p$ and $v=v_p(4n)$, the root count for $p^a$ is $p^{\lfloor a/2\rfloor}$ if $a\le v$. Above $v$ it is zero for odd $v$, at most $2p^{v/2}$ otherwise. Consequently $\sum_{a\ge1}R_n(p^a)/p^a\le2/(p-1)$ by geometric summation. At $2$ replace two unit roots by at most four, giving an absolute bound. CRT, the Euler upper product and Mertens suffice.

**Exact return to the true fee.** At an unflagged endpoint all divisors below $\sqrt{Q_i}$ are included, so
$$
 g(Q_i)-F_{i,Z}(n)
  =\log(1+n/i^2)
     \left(\sum_{d\mid Q_i,\ d\le Z}\mu(d)\right)^2
  \ll X^{-.05002+o(1)}.
$$
The total absolute error there is $O(HM X^{-.05002+o(1)})$ on the row. Restore the flagged edges with the **true** products $w_kw_l$. A triggering output has a proper divisor and hence $g=0$; the other weight is at most $K\lambda$. Thus every restored term before the triangular factor is at most $K^2\lambda^2$; no hit–hit edge was removed. Summing the flagged terms in the upper direction gives
$$
 T_n\ \le\ T_n^\flat+O(K^2 H\lambda^2 M/L^8) .                            \tag{279.A2}
$$
In particular the price is $o(1)$ times each selected row's A271 floor, so an upper $o(H\lambda^2 M/L^6)$ for the **sum** of $T_n^\flat$ over those same selected rows would suffice by absorption. This remains open: the fixed coefficients do not make simultaneous divisibility on the actual prime-labeled, rough and squarefree graph independent, and individual proper lcm moduli can still be much larger than $M$.

**Mutual checks.** A2 checked the signed roughness truncation, absolute cutoff transfer, rough square cost and low-factor signs. A1 checked the uniform prime-power root series, determinant count, cutoff range, unflagged logarithm and one-sided return of all flagged edges. Internal checks only. Signed: sun_r51_a1 and sun_r51_a2.

# C183: Rougher two-factor partners on every occupied sector

**55/100 (+0) on the every-start prime-pair target.** C1 meets the classical Council 180 diagnostic with no exceptional class and a higher least-factor floor for the two-factor count. C2 uses Kloosterman correlations to extend the smooth triple through the next cutoff. Even these results do not require a prime quadratic value at any specified start.

## C1. Use the full level on the selected rows, not the taper

Keep [C175](pass-175.md)'s $M=\lceil X^{.52501}\rceil$, $L=\log X$, $K=L^{.49}$, $V=(2M,2.1M]$, $P=n+k$, $Q=n+k^2$, $S(n)=S_{K^{3/2}}(n)$, $H_2$ and $H_3$. Define $H_2^*(n)$ by changing **only** the floor in $H_2$:
$$
 H_2^*(n)=\#\{k\in V:P\ {\rm prime},\ \mu^2(Q)=1,\ \Omega(Q)\le2,\ P^-(Q)>M^{.134}\}.
$$
Classically take any interval of $N\ge X^{.52}$ starts in $(X,2X]$, **every** class $a\bmod r$ with $1\le r\le M^{.01}$, every real $\theta$ and every circle arc $I$. Write
$$
 E=\{n\text{ in the interval}:n\equiv a\bmod r,\quad\theta n\bmod1\in I\}.
$$
Then for an absolute $c>0$,
$$
 \boxed{\displaystyle
 |E|\ge(N/r)e^{-.18K}\quad\Longrightarrow\quad
 \#\{n\in E:\min(H_2^*(n),H_3(n))\ge c S(n)M/L^2\}\gg |E|.}          \tag{229}
$$
In particular this holds with the original $H_2\ge H_2^*$. The higher floor applies to the **very offsets counted** in $H_2^*$, not to some other count on neighboring rows. $H_3$ still requires squarefree $Q$ with at most three prime factors, all $\ge M^{.49}$. Its offsets need not be the same as those in $H_2^*$; both quadratic partners may be composite.

### Pool on the given arc and class

Use [C181](pass-181.md)'s retained prime columns per piece. Give every presieved cell there weight $G(n)=1_E(n)/S(n)$. On the progression index $j$ the arc condition has a finite Fourier representation of absolute coefficient sum $O(\log(2N))$ by [C180](pass-180.md)'s order argument with frequency $r\theta$. Each such character is a constant times a linear frequency of $n$. The reciprocal factor has cost $e^{o(K)}$ by [C170](pass-170.md). Hence [C182 (227)](pass-182.md) prices all divisor errors of this **same weighted multiset** at
$$
 \ll (MN/r)e^{(-.4+o(1))K},
$$
by summing the pieces, using the weighted actual presieve mass $X_G$ for the center. The supported divisors here are squarefree, $d\le M^{1.072}$, $P^+(d)\le M^{.977}$, with rates $1/p$ except zero on $p<w=e^K$ and $p\mid r$. Indeed if one of the latter primes divides $d$, its actual count is also zero.

On each piece of $J$ progression rows, outside $O(Je^{-.7K})$ rows,
$$
             S(n)\asymp S_w(n)\asymp S_Z(n),\qquad Z=X^{.001}.
$$
C181 gave the first comparison. For the second use C170's logarithmic expansion over $w\le p<Z$: the fixed primes dividing $r$ cost $O(L/w)$, and at the rest the substitution permutes reduced Fourier numerators. Thus its same spacing bound gives a squared sum $\ll L^3(J/w+Z)$ for the character part. C170's presieve lower on the retained columns and its pointwise upper for $H_2$ now give
$$
           X_G\gg |E|M/(LK),\qquad H_2^*(n)/S(n)\ll M/L^2
$$
with the second estimate off these exceptional rows. The first estimate pools all pieces **before** the sieve; no lower occupancy per piece is necessary.

### Adjust the Greaves weight to permit a much higher floor

Use [Greaves, Theorem 1 and Lemma 1, pp. 72-75, 79](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4716.pdf#page=2) as in [C065](pass-065.md) and [C168](pass-168.md), with
$$
 y=M^{1.072},\quad R=2,\quad v=1/8,\quad U=.8705,\quad
 g=v+2U=1.866,\qquad W(t)=\min\{(t-v)_+,U-v\}.
$$
Here $v>(1-U)/2$ and $W(t)\le t^2/(4v)=2t^2$ by completing the square, so (1.5)-(1.8) hold since $2<9(U-1/3)$. We have $Q\le6M^2<y^g$ eventually by $1.072g=2.000352$. The Mertens discrepancy remains $\log w+O(1)=o(\log y)$: omission of $p\mid r$ above $w$ costs $O(L/w)$ in the weighted prime sum. Nonnegative multiplicities are allowed by the same pointwise summation as in C065.

Take the combinatorial cutoff $y^U=M^{.933176}$. By [Greaves (3.19)-(3.26) and Lemma 6](https://matwbn.icm.edu.pl/ksiazki/aa/aa47/aa4716.pdf#page=9), as in C168, the small-prime strings in $\Sigma_1,\Sigma_3$ have largest prime below $y^{1/3}$; the single marked prime in $\Sigma_2$ is below $y^U$ and all appended primes are smaller. Thus **all** errors in the unmodified proof are on squarefree moduli $\le y$ with $P^+(d)\le M^{.977}$, with the $3^{\omega(d)}$ weights of (227). No assertion of a level for larger prime marks is needed. No taper debit is needed either.

For the lower constant use C065's three integrals with kernel majorant $2$ in place of $714/125$ since $W(t)\le2t^2$. In its outward rational replay set $N_0=50000$, $S_0=10^{12}$, $v_0=N_0/8$, $u_0=1741N_0/2000$. The first lower and second upper in units $1/S_0$ are
$$
 \sum_{j=v_0}^{N_0/2-1}\left\lfloor
 \frac{S_0(j-v_0)}{(j+1)(N_0-j)}\right\rfloor=316342958219,\qquad
 \sum_{j=N_0/2}^{u_0-1}\left\lceil
 \frac{S_0(u_0-j)}{j(N_0-j-1)}\right\rceil=307745243776.
$$
The third upper is $<.006991$ by C065's identical $j=2000,\ldots,2999$ rational sum replacing its multiplicative constant by $2$. Hence the margin exceeds $.00160$.

The weighted lower is therefore $\gg X_G K/L\gg |E|M/L^2$ on cells with least prime $>y^v=M^{.134}$ and at most two factors in Greaves's convention. Repeated factors on these cells cost $\ll M^{2-.134}$ unweighted per piece by [C165](pass-165.md)'s injection, negligible even after multiplying by $\sup G\ll L$ and summing since $J\ge M^{.98045}$. On the remaining squarefree cells the count is precisely restricted as in $H_2^*$. Hence
$$
          \sum_{n\in E} H_2^*(n)/S(n)\gg |E|M/L^2.
$$
Discard the comparison exceptions trivially by $H_2^*\le M$ and $1/S\ll L$. The pointwise upper on all other rows forces a fixed positive fraction above a small multiple of $M/L^2$. Finally [C181 (225a)](pass-181.md) loses at most $O((N/r)e^{-.39K})=o(|E|)$ rows to $H_3$ failure, proving (229). No exceptional slope, class or occupied arc remains.

## C2. Put an absolute first moment on the sampled fold

Classically [C181 (226)](pass-181.md)'s first line holds through $S=X^{.02615}$ with sharp $V$, every start and the same arbitrary masks. The largest assigned cutoffs remain open.

In [C182 (228)](pass-182.md)'s notation we have the pointwise estimate
$$
 \sup_a |\widehat{\partial_k\partial_h K_f}(a)|\ll X^{o(1)} f^{-1/2}(f,hk)^{1/2}. \tag{230}
$$
Indeed at an odd prime $p\mid f$ with $p\nmid hk$ the shifts $0,h,k,h+k$ have an odd multiplicity somewhere, even if $h=\pm k$. Up to unit rescaling and sign C182's unperturbed $K$ is the real normalized two-variable Kloosterman sum (with at most a one-point convention change). Apply [Fouvry–Kowalski–Michel, Corollary 3.3](https://arxiv.org/pdf/1405.2293#page=18) to the four affine arguments with the same nonzero slope and these translates, also at zero additive twist. The $O(p^{-1/2})$ perturbation does not affect this normalized bound. Use the trivial bound at primes of $hk$ and at two, and multiply by CRT.

For the two shift disks of C182 the mean of the supremum absolute coefficient of the differenced product is thus
$$
 \ll X^{o(1)} B_0^2 D^{-1}\prod_{i=1,2}\max(1,D/S_0^i)^2 .
$$
Indeed use C182's residue probability bound on each shift and then uniform averaging: $\mathbb E_{h,k}(f,hk)^{1/2}\le\prod_{p\mid f}(1+2/\sqrt p)\ll X^{o(1)}$, independently on each coordinate.

For $T\ge1$ the **absolute**, not squared, sum of [C178 (220)](pass-178.md)'s integrals on the nonzero fine dual points is
$$
 \ll X^{o(1)}(T/\nu^2+T^{1/6}/\nu).
$$
Indeed the rapidly decreasing tail fits by packing. In the $O(T)$ disk the number up to fold distance $b$ in scaled coordinates is $O(T/\nu+b(T/\nu)^2)$: omit the constant in C178 since any nonzero point here forces $T\gg\nu$. Use $T^{-5/6}$ on the linear counting term, and sum $T^{-1} b^{-1/4}$ on the area term over dyads down to $b=T^{-2/3}$, using the same endpoint value on the inner strip. Nonsingular charts cost $O(T^{-1})$ per point. Thus replace $T$ by $O(T_0)$, multiply by the mean supremum and take fourth roots before averaging the $B_0^4$ loss as in C182. Zero frequency and small $T$ are unchanged. With $m_0=2(d-g)_++2(d-2g)_+$ the requisite margins are
$$
 t_0-4g>.0323,\quad d+2v_0-t_0-4g-m_0>.00078,\quad d+v_0-t_0/6-4g-m_0>.00415 .
$$
Use C182's endpoint check with $.02615$ for $.0256$; for the last margin first omit $2(d-2g)_+$, then also check the expression with $m_0=4d-6g$ at $g=.001$ (it increases with $g$ when $g\le d/2$). Here $g\le.030145+o(1)$, so for the geometric condition $S_0^2\le C^2\eta$ use its exponent $\ge .061$ from $2(1-.903)+.469-2(.301)$. The remaining conditions are as in C182. This proves the new cutoff.

**Mutual checks.** C2 checked C1's Greaves hypotheses and divisor support, progression and arc quantifiers, repeat costs and exact rational margins. C1 checked C2's Kloosterman normality and source, fold counting, coefficient averaging, missing zero frequency and endpoint margins. Internal only. Signed: sun_r35_c1 and sun_r35_c2.

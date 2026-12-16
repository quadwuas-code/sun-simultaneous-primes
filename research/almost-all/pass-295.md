# A295: The balanced lower pair on every short placement and a common native signed sequence

**R53 Persistent. A 50/100 (+0) on genuine same-offset primes for every start.** [A294](pass-294.md), [Council 290](handoff-290.md). Separate classical tests. Neither part presumes a named unresolved row. This is a numbered pass only.

## A1. A vanishing upper at the large third-prime end, with a wider cut outside $m\le R$

Retain [A291](pass-291.md)'s actual short guards and signed edge. Write $J=\log\ell$ locally (not $J_n$), and set
$$
 \epsilon=J^{-3}\quad(m\le R),\qquad
 \epsilon=J^{-2}\quad(m>R).
$$
Include **both** placements $p\le R$ and $p,m>R$ in the second line. Uniformly on both $\delta$ choices the part of $T_{5,e}$ with $c\ge X^{.25-\epsilon}$ is at most $o(M_n)$. This also covers from above the sublist $f/c\le X^\epsilon$ of positive terms on each placement: indeed there $ab\le e^{10U}$, so $c^2\ge cf X^{-\epsilon}=m X^{-\epsilon}/(ab)>Z X^{-\epsilon}e^{-10U}$.

**Marks forced by the exact signs.** Here $c>v=m/Z$ since $v\le4X/Z^2<e^{5U}$. Thus (291.1) reduces to $-1_{1<v\le a}+1_{b<v\le ab}$ for $f\le Z$, zero above $Z$. A positive term has $b<v<e^{5U}$; for $m>R$ it also requires $b>\sqrt v>e^{U/2}$. Retain the signed contributions on these respective enlarged $b$ ranges ($t<b<e^{5U}$, or $e^{U/2}<b<e^{5U}$), not just positive counts. All excluded terms in the cut are nonpositive. Also $c<\sqrt m<X^{.25+\epsilon}$ eventually.

**Exact cofactor accounting.** For each range mark $E=abc$ with $t<a<b<c$ and the stated $b,c$ limits. Let $N$ be the $a_k$ mass over $E\mid x$ with $r=x/E$ free of primes through $X^{.24}$. Then $1\le\Omega(r)\le3$ by $x\asymp X$ and $X^{.25-\epsilon}\le E\le X^{.251}$ eventually. Every target incidence on this range survives since $p>f>c>X^{.24}$. Writing $N_j$ for the true arity-$j$ part, the signed contribution on these marks is
$$
 N-N_1-N_3-\sum_{r=fp\ {\rm surviving},\ f\le p}a_k(1-\theta_*).
$$
Here $\theta_*$ takes the signed value above only on $c<f<p$, $p,m>Z$, $m=Ef$ on the specified placement, and zero otherwise. Thus the two actual primes and all boundary subtractions are retained. Even the absolute contribution on these marks is at most $N$.

Use [A294](pass-294.md)'s upper with second level $X^{.248}$, endpoint $X^{.24}$, and the three marked primes omitted. Total support fits $X^{.499+o(1)}<X^{.49996}$, and $3.563\cdot .24995/.248<4$, so
$$
 N\le4I G(z)\sum_E g_E+o(M_n).
$$
The $a$ slot costs $O(J)$ by Mertens on $(t,e^{5U})$. The $b$ slot costs $O(J)$ on the first placement, $O(1)$ on the second. The $c$ slot costs $O(\epsilon)$ by [A278](pass-278.md)'s law. Thus each upper is $O(I G(z)/J)+o(M_n)=o(M_n)$.

These cuts are disjoint from [A294](pass-294.md)'s $E\le t^{3.01}$. With that choice, an upper $.03416M_n$ on the remaining signed edge still suffices eventually by the strict numerical slack there. That comparison is open, as are the other A290 terms including the separate $F_\delta$ and high-$J_n$ alternative.

## A2. One common signed opposite sequence, with measured spatial projections

Keep [A294](pass-294.md)'s actual $A_k,B_l'$, lags, $E$ and fee. In [A292](pass-292.md) choose $m=m_b$ uniformly by replacing $p$ in the **size test only** by $X^{.27}$; hence $m\ge165988$ and the same Pascal proof gives a new exact nonnegative $R_0$ on the original edges. Now use every retained squarefree $s=bd$, $Y<s\le X^{.2549}$, without a $p$ exclusion: on the actual graph $p\mid s$ is impossible at $s\mid y$. The [A294](pass-294.md) error argument applies unchanged to this new list. Thus
$$
 U(l)=\sum_{\rm retained}\mu(s)1_{s\mid y},\qquad
 V_l=B_l'\sum_{k:\ \sqrt H<|k-l|<H} w_{l-k} A_k,\qquad
 S_1=R_0+\sum_{n\in E,l}V_l U(l)+\mathcal E_0.                    \tag{295.A2}
$$
Here $k,l\in V$, $V_l\ge0$ includes both real linear labels and $|\mathcal E_0|\ll\#E\,H X^{.52496+o(1)}$. This **replaces**, not supplements, (294.A2).

For fixed $n$ write $\gamma_s=\#\{l\bmod s:n+l^2\equiv0\bmod s\}/s$, $J_0=\sum_{\rm retained}\mu(s)\gamma_s$. Partition the second sites, even after inspecting the data, into at most $X^{.2700}$ disjoint interval-progressions of $z$-smooth moduli. On each part $i$ let $\bar V_i$ be the **actual** average of $V_l$, including zeros. Then
$$
 \sum_l V_l U(l)=J_0\sum_l V_l+
 \sum_i\sum_{l\in i}(V_l-\bar V_i)(U(l)-J_0)+O(HX^{.5249+o(1)}).
$$
Indeed every modulus is coprime to $s$; the unweighted error on each part is at most $\sum_s 2^{\omega(s)}\ll X^{.2549+o(1)}$, and $\bar V_i\le H X^{o(1)}$. In particular on **every** interval of length at least $X^{.255}$ in $V$, the bare signed mean equals $J_0+O(X^{-.0001+o(1)})$.

The favorable bound $J_0\ge e^{-1760000}$ follows on [A293](pass-293.md)'s corresponding profile with $\gamma$ replacing $\beta$: $\gamma_r\le2/r$ and the same character law holds off $2n$. This is a different centering, still only outside possibly exceptional kernels. Keep exact $J_0$ on all rows. With $\mathcal E$ combining the two signed errors, the remaining summed covariance must be at least $-.00025D-R_0-\sum_{n\in E}J_0\sum_l V_l-\mathcal E$. This is open: the bare interval length is much larger than $H$, and the real within-part fluctuations cannot be dropped. A291's complement and separate flag return stand.

**Mutual checks.** A2 checked A1's two $b$ ranges, balanced-pair implication, survivor identities and mark costs. A1 checked A2's common parity cutoff, exact compatibility, smooth-modulus centering and error exponents. Internal checks only. Signed: sun_r53_a1 and sun_r53_a2.

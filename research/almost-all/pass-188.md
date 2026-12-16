# A188: Physical weights and residue centering

## A1. Keep the physical divisor and force a rough host

Use [A187](pass-187.md)'s slice and notation, $l=\log L$. Given any fixed $J>0$, choose sufficiently large fixed $a$, then $b$, and put $U=L/l^a$, $Z=\exp(L/l^b)$. At aggregate fourth-power **error** $O_J(L/l^J)$ the A187 residual may be restricted to
$$
             \boxed{P^-(P)\ge Z,\qquad m_*e^{-U}<m\le R_1}           \tag{1}
$$
with the following explicit smoothing. This is classical, and the two Gaussian norm floors and sharp product box stay in place.

Average each $R_i$ independently at $R_i e^{-v}$ with the same smooth probability density $U^{-1}\phi(v/U)$ supported in $(0,U)$. To keep both endpoints in Council 180's band, this is allowed at the lower end too since $Y^{.332}e^{-U}>Y^{.325}$. The two removed strips cost $\ll L l^{C-.01a}$ in aggregate fourth powers by [A185](pass-185.md) and the norm triangle inequality, so choose $a$ after $J$. In the averaged formula A187 insert a smooth factor $\theta(\log m)$ increasing from zero to one on $[\log m_*-U,\log m_*]$ with derivatives $O_j(U^{-j})$. This is valid by its arbitrary-coefficient deletion below $m_*$, **including** the transition there. Still $h=1$ on the enlarged support. The height integral in that formula simply restores $C_{e,\chi}(P/Y)$ of [A174](pass-174.md) in place of $U_{e,\chi}(t)$, within the same negligible tails.

### Pair even through a moving cutoff

For one retained character write $A=L\sup_{e,s}|C_{e,\chi}(s)|+Y^{-.005}$ and $F(P)$ for its new entry. Let $g\le G\le H$ be one plus the logs of the three least distinct primes of $P$, using [A184](pass-184.md)'s cap and substitution. We claim
$$
 |F(P)|\ll A l^{C+ka} 2^{\omega(P)}\prod_{i=1}^k (g_i/L),
 \qquad (g_1,g_2,g_3)=(g,G,H),\quad k=2,3.                            \tag{1a}
$$
Omit capped primes at constant cost; let $j$ count the remaining chosen primes with product $d$. Assume $(c,P)=1$ since otherwise the entry vanishes. Fix the part $m_0$ of the divisor coprime to $d$ and the rough mark $e\mid m_0$. At each endpoint $R$ consider
$$
    W(x,y)=\theta(y)\int H_{cm_0d}(R e^{-v-x})U^{-1}\phi(v/U)\,dv .
$$
The sum over the chosen primes acts on $W$ at $x=y=\log m_0$ by the product of
$$
  1+\frac{E_x}{p-1}-\frac{p E_x E_y}{p-1}
   =(1-E_x E_y)+\frac{E_x}{p-1}(1-E_y),
$$
where each $E$ translates its coordinate by $\log p$. Indeed a chosen prime can be absent, in the harmonic variable alone, or in $m$ but never in $e$. Terms with $h>1$ are already absent wherever $\theta$ is nonzero. Every derivative of total order $j$ on $x,y\ge0$ costs $O_j(L l^C U^{-j})$, by transferring the $x$ derivatives to the density. The product of differences thus gains $\prod_{p\mid d}(\log p)/U$ against the harmonic size. Sum the boundedly many rough marks per $m_0$ and use $m_0/\varphi(m_0),c/\varphi(c)\ll l^C$. This proves (1a), with $C$ independent of $a,b$.

### Remove even one tiny prime on the first edge

Using $2^{\omega(P)}\ll (L/H)\Delta_H(\operatorname{rad}P)$, (1a) at $k=3$ gives
$$
 |F(P)|\ll A l^{C+3a}(g/L) H\Delta_H(\operatorname{rad}P)/L .
$$
On $P^-(P)<Z$, $g/L\ll l^{-b}$. By [A185 (1b)](pass-185.md), summing also over the $O(l)$ bins, the first-edge sum over all physical dyads is $\ll AY L^{-2}l^{C+3a-b}$. On the other three corners (1a) at $k=2$ gives $\ll A l^{C+2a}g\Delta_G/L$ per edge. Thus [A184 (1b)](pass-184.md) bounds the other three together by $\ll A^3Y L^{-5}l^{C+6a}$ at each fixed first edge. This bounds the aggregate fourth power of the deleted matrix by $\ll A^4 L l^{C+9a-b}$. Sum by the fourth-norm triangle inequality with $\sum_\chi A\ll l^{25}$ from [A177](pass-177.md) and choose $b$ sufficiently large. This proves (1). It gives neither cancellation on the remaining rough hosts nor a fixed positive exponent floor.

## A2. Center the actual semiprime partner separately for each prime and residue

Use [A186](pass-186.md)'s sharp triple $F_3$, $V_*<p\le T$ with $T=X^{.2625+.50\epsilon}$. Put $Z=X^{.00008}$. Each prime $p$ can have its **own** positive integer $d_p\le Z$ and arbitrary $X^{o(1)}$-bounded coefficients $b_{p,a}$ for $a\bmod d_p$, fixed across the packet. Classically, at every $x$ and every original carrier,
$$
 C(n)=\frac23\log n\sum_{\substack{V_*<p\le T\\p\mid n}}b_{p,(n/p)\bmod d_p},
 \qquad
 \boxed{\displaystyle Q_G(C)\ll X^{-.00023}/M.}                      \tag{2}
$$
Consequently $Q_G(F_3)=Q_G(F_3-C)+O(X^{-.00011}/M)$ by [A174](pass-174.md)'s trivial norm and Cauchy. For example choose $b_{p,a}$ to be the exact average on $B/20<pv<20B,\ v\equiv a\bmod d_p$ of the indicator that $v=qr$, $V_*<q<r\le T$, primes different from $p$. In $F_3-C$ that indicator is now replaced by its **centered** version in every cell; each original triple occurs in exactly three $p$ slots. The centered remainder is not bounded here.

### The constant detector coefficient

Use A174's linear Poisson formula on the classes $n\equiv pa\bmod p d_p$, with the additional phase $e(-ka/d_p)$ at frequency $k/(pd_p)$. Its linearization errors remain negligible: each $n\asymp B$ has boundedly many contributing prime divisors, and the tails of the extended sums decay to arbitrary order. The zero frequency is absent. Every remaining reduced denominator is divisible by $p$ since $|k|/(pd_p)\ll T_0/B=o(1/Z)$. Thus frequencies from different primes never coincide, and distinct frequencies are separated by $1/(TZ)^2$. The integration by parts of A174 applies since $B/(TZ)^2\gg X^{.144}$ and $T_0/Y\le X^{.03+o(1)}$. At fixed $p,k$ the coefficient costs at most $X^{o(1)}/p$ after summing the classes. Hence
$$
 Q_1(C)\ll X^{o(1)}\sum_p (p d_p T_0/B)p^{-2}\ll X^{-.024+o(1)} .
$$

### Why a varying intercept does not cost another modulus factor

For $Q_{A_M}$ freeze and expand as in A174 on $0<h\le D X^{.00001}$ with its original smooth kernel. The diagonal costs $X^{o(1)}/(MD)$; the other errors there are unchanged. Assign the residues on both sides by their indices in $[0,Z]$, skipping missing indices. Fix both indices for now. The moduli $d=p d_p$, $d'=p'd_{p'}$ determine $p,p'$ uniquely, because $p,p'>Z$. Equal primes cannot occur as $h<V_*$. Thus $g=(d,d')\le Z$. The intercepts $a_0=pa$, $a'_0=p'a'$ on $n,n+h$ require
$$
       h\equiv a'_0-a_0\bmod g,\quad
       n/[d,d']\equiv a_0/[d,d']
          -\frac{h+a_0-a'_0}{g}\frac{\overline{(d/g)}}{d'/g}\pmod1 .
$$
The bar denotes the modular inverse. In particular each successive admissible shift advances the twist by exactly the old step.

Apply the paired estimate in [A182](pass-182.md) with $\eta=0$ and the old uniform upper limit $X^{.263+.50\epsilon}$ for each modulus. Here are the checks for arbitrary intercepts:

* In [A172](pass-172.md) the starting phase drops out of the geometric sum; the variation bound holds on a translated progression as $g<D$. Its extra single-divisor term uses $TZ$ in place of $T$.
* In [A177](pass-177.md) through [A180](pass-180.md) the linear twist supremum still suffices. Where Poisson on the shift mesh was used after dropping the twist, retain the mesh translation **per pair**, not a single translation per lcm. In detail, after bounding the fourth power of the supremum by the fourth integral times the degree, the shift sum against the smooth majorant for each term equals the continuous integral up to arbitrary power savings uniformly in the translation: nonzero modes acquire only phases, and $g\xi/B\ll X^{-.024}$. Only then bound lcm multiplicities and apply Poisson in the lcm.
* In [A181](pass-181.md) and A182 the rectangle disjointness uses differences of the twists, so neither intercept affects it or the exceptional inverse count. Exceptional pairs still cost $O(B/[d,d'])$ per admissible shift before normalization. No large-$g$ case occurs.

This costs $O(X^{-.0004+o(1)}/M)$ per index pair, including dyads and shift enlargement. Sum over $O(Z^2)$ pairs and restore the constant and diagonal terms to obtain (2).

**Mutual checks.** A2 checked the moving-cutoff pairing and derivative gains, third-prime first-edge estimate and aggregate losses. A1 checked the triple centering, Poisson phases, separation, translated progression averaging, gcd and residue costs. Internal only. Signed: sun_r36_a1 and sun_r36_a2.

**Milestone 50/100 (+0).** A1 forces a rough host, not cancellation on the remaining hosts. A2 removes adaptive periodic centers, not the actual centered square. Neither proves a prime pair for every start.

# B162: Price the medium conductors and track dyadic labels through the shifts

**R31 Persistent. Team B 45/100 (+0) on the all-start pair target.** A density estimate leaves only small inducing conductors in the new core test. On the separate short window, the selected residue can depend on many more low bits of the start. Neither the all-start prime-pair goal nor the unrestricted worst leaf is established.

## B1. Use zero density on the medium offset conductors

Keep the [B161](pass-161.md) notation, the external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22) **without #384**, and all the marks there. For each $v$ uniformly in $|v|\le n^{.002}$ let $A_\psi(v)$ denote the smooth linear prime sum, subtracting its continuous term for conductor one. Superscript $*$ below denotes primitive characters of conductor $f$. The following two bounds hold:
$$
 \sum_{f\le n^{.216}}\sum_\psi^* |A_\psi(v)|\ll n^{.994+o(1)},\qquad
 \sum_{f\asymp n^b}\sum_\psi^* |A_\psi(v)|^2\ll n^{1.75+.5b+.00375+o(1)}\quad(.216\le b\le.355). \tag{28}
$$
Put $T=n^{.003}$. The smooth explicit formula as in [A159](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c391e5ad083e80d0de52cf855d87f746b2b1ed19/research/almost-all/pass-159.md) gives
$$
 |A_\psi(v)|\ll n^{o(1)}\left(n^{.5}+\sum_{\rho=\beta+i\gamma,\ |\gamma|\le T} n^\beta\right).
$$
Indeed insert $w(P/n-1)e(vQ/n^2)/\log P$ against $\Lambda(P)$, removing higher powers at cost $n^{.5+o(1)}$. Shift the Mellin integral of $-L'/L$ to $-1/2$, taking heights tending to infinity separated from zero ordinates by $\gg1/\log^2(f(2+|t|))$ via the unit-interval zero count. The pole at one, if present, gives exactly the subtracted integral. The trivial term at zero and new line fit the error by the functional equation and Mellin decay $\ll_j n^\sigma(1+|t|/n^{.002})^{-j}$ from compact smooth support. This decay and zero counting pay the discarded tails with $j$ sufficiently large. All remaining nontrivial zeros have $\beta\le7/8$ by #003.

By [Heath-Brown, Theorems 1 and 2(3), pp. 231–232](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/7BEA17255131BE21F20DED8223306040/S0008414X00014942a.pdf/the-density-of-zeros-of-dirichlets-l-functions.pdf), the total primitive count at $f\le2n^b$, height $T$ and $\beta\ge\sigma$ costs exponent $(4b+.006)(1-\sigma)$ for $\sigma\ge11/14$, and $(2b+.0036)(20/9)(1-\sigma)$ for $1/2\le\sigma\le1$, up to $o(1)$. Slice in strips of width $1/\log n$. For the first bound at $b=.216$ the two maxima after adding $\sigma$ are $.98375$ and $11/14+(.432+.0036)10/21<.994$ on the upper and lower ranges respectively. Below the half line the trivial count gives at most $.5+2b+.003$. For squares add $2\sigma$ instead. The two maxima are $1.75+.5b+.00075$ and $11/7+(2b+.0036)10/21$, the former larger throughout the declared range and also above $1+2b+.003$. Cauchy within a character costs another $.003$ by the zero count. This proves (28).

Apply the [B161](pass-161.md) squared lift $n^{o(1)}D/f$ to the second estimate. Pairing with its error norm prices the part of B159 (22) for $n^{.216}<f<n^{.355}$ at most
$$
 n^{1.925+.875+.499/2-.216/4+.00375/2+.002-2+o(1)}=n^{.999375+o(1)}.
$$
Only $f\le n^{.216}$ remains in the Council 160 core test. The first bound alone does not control its numerator coupling or the full signed exterior.

## B2. Let the selected leaf depend on arbitrarily many fixed multiples of the low-bit budget

Use [B155](pass-155.md)'s hypotheses including #003, full $.0435<\eta\le.053$ and blocks of $U=\lceil HR^4\rceil$ starts. Fix $I=(0,H]$, $d=2^e$, $e=\lfloor\log_2 R\rfloor$. Write $E_j(n)=E(n;I,d,j)$ for the **absolute untruncated sign bias on genuine same-offset hits**, with the actual hit denominator and missing cost one. For any fixed $A,K>0$, after the same allowed deletion of blocks totaling $O_{\eta,A,K}(XW^{-c_\eta})$ starts, uniformly on each retained block,
$$
 \boxed{\displaystyle
  \sup_{q,\mathcal L}\ \mathbb E_{n\in\mathcal B}
              \max_{j\in\mathcal L(n\bmod q)} E_j(n)=o(1).}             \tag{B}
$$
Here $q$ is any power of two up to $W^A$ and each list has at most $K$ legal residues modulo $d$ (an empty maximum is zero). Period and lists can be chosen **after seeing the block**. This permits periods beyond every fixed power of $R$, compared with [B156](pass-156.md)'s $R^4$ ceiling. It does not permit all $d/2$ legal leaves at each start.

It suffices to prove this for one entry per list, with arbitrary omissions. The two labels $0,d/2$ cost $o(1)$ by B155 applied on each parity. For the others put
$$
 J=\lfloor R^{11/4}\rfloor,\quad S=\lfloor(3/2)\log_2 R\rfloor,
 \qquad v=v_2(j)<e-1,\quad m=2^{v+1}d,\quad \ell=d/2^v .
$$
Extend the period to a dyadic multiple, still called $q$, at least $2d^2 2^S$ and at most $W^{A+1}$. In a class $n\equiv a\bmod m$ let $Y$ be the subset of residues modulo $q$ assigned $j$, of relative density $\alpha$ in this class. The case $\alpha=0$ contributes nothing.

### Condition before Cauchy, lift afterwards

Take [B155](pass-155.md)'s normalized prime indicators $\pi$ with small fixed $\lambda>0$, and let $T_{j,a}$ be the average
$$
 \mathbb E_{\substack{n\in\mathcal B,\ n\equiv a\ (m)\\
                       k\in I,\ k\equiv j\ (d)}}
    1_Y(n) A_0(n)\pi(n+k)\pi(n+k^2)h_d(n-k)
$$
for an arbitrary one-bounded row phase $A_0$. We claim uniformly
$$
 |T_{j,a}|^2\ll
     \alpha L^3(1/J+2^{-S})+
     \alpha^2\big(\exp(-c/\sqrt\lambda)+o_{\lambda,A}(1)\big).           \tag{B1}
$$
Here and below $c$ may decrease. Shift $k\mapsto k+di$ for $1\le i\le J$ at fixed $Q=n+k^2$. This preserves $n\bmod m$ since $m\mid2kd,d^2$. Thus the weighted Cauchy of B155 applies on the indicated lattice with enlargements $O(HdJ)=o(U)$ in the start and $dJ=o(H)$ in the offset. The outer $\nu_Z(Q)$ mean is bounded by the same one-form calculation, since $m$ has the same prime support as $d$. The diagonal, differences one and all differences divisible by $2^S$ give the first term of (B1) by the trivial $O(L^3)$ bound on the three remaining weights and the first-row support of relative density $O(\alpha)$, since $q=X^{o(1)}$.

At positive difference $h$ with $2\le h<J$ and $s=v_2(h)<S$, put $t=dh$. The two rows are
$$
          n,\qquad n'=n-dh(2k+dh).
$$
Now lift $n,k$ to residues modulo $q$, retaining only pairs with both rows in $Y$. Each lift has its uniform weight up to a bounded factor, by the long lengths. For fixed $n,h$ with $k$ uniform modulo $q$ in $j\bmod d$, the second row is uniform subject to
$$
    n'\equiv n-mg(h)\pmod {m\ell 2^s},
       \qquad g(h)=h(j/2^v+\ell h/2),
$$
because the step in $n'$ is $-2d^2 h$. Thus the proportion $p_h$ of surviving pairs depends only on $h\bmod \ell 2^s$ here. The polynomial $g$ permutes residues modulo every power of two and preserves valuation: its difference quotient is odd since $4\mid\ell$. Averaging over the residue classes of valuation $s$ therefore samples $n'$ uniformly on the portion of $a\bmod m$ with $v_2((n-n')/m)=s$. The portion has relative size $2^{-s-1}$. Consequently
$$
 \sum_{s<S}\frac1{\ell 2^s}
       \sum_{\substack{u\bmod\ell 2^s\\v_2(u)=s}}p_u
 \le\alpha^2.                                                         \tag{B2}
$$
Indeed these portions are disjoint for each first row. This second density factor is needed before summing the labels.

### Uniform cancellation within each shift class

On each surviving lift use [B155](pass-155.md) sections 2–3 with reflected coordinate $M=n-k$, progression step $q$ for $M,k$ and translation variables, **but** $t=dh$. The lattice restriction on both rows is constant on the lift. The slopes and
$D=\operatorname{lcm}(2,2t-1,2t-2,2t)$ are unchanged. With $T=\lfloor H/(100qD)\rfloor$ we have $T\ge H/W^{A+3}$ eventually and all lengths exceed $X^{.04}$. In [B153 (B)](pass-153.md) use $C=A+4$ and a diagonal threshold tending slowly to zero at cost at most $XW^{-2A-8}$ bad anchors. As in B155, exclude blocks with over $UW^{-A-3}$ such anchors in the $5H$ enlargement. Their total cost fits (B), and the bad fraction on **every** lift is $o(1)$, since $q\le W^{A+1}$.

For each progression $h\equiv u\bmod\ell 2^s$ above there are $\gg R^{1/4}$ shifts. Over it the mean of the supremum over lifts of the absolute normalized difference correlation is
$\ll\exp(-c/\sqrt\lambda)+o_{\lambda,A}(1)$. To check this use [B154](pass-154.md)'s proof with $q$ in place of its lattice step and $dh$ in place of its shift. The excluded prime is still just two. For every odd squarefree divisor the progression step in $h$ is invertible, so the same root count and moment expansion hold with progression length in place of $J$. The large-prime tail remains negligible since $\log |B(dh)|=O(\log R)$ in B154 notation. The relevant lifts can vary arbitrarily with $h$: all local counts, CRT rounding costs, fixed-cutoff residue splits and anchor estimates are uniform in their locations. Hence one may take a maximizing lift before applying the averaged estimates. The duplicate linear weights and all six directions are exactly those of B155. Combining this bound with (B2), since each progression has $O(J/(\ell 2^s))$ shifts, proves (B1).

### Sum the labels and recover the actual denominator

Sum the square roots of (B1) over $j,a$ with weight $1/m$ (here $m$ depends on $j$). The total weighted density is at most one by disjointness of the assignments, and the total weighted square root of the density is at most $\sqrt d$. Thus the first term costs $o(1)$. The true proportions of the start classes differ from $1/m$ by at most $1/U$; using a bounded factor throughout is enough. Align $A_0$ with the true signed row sums, divide by $\lambda^2$ and send $\lambda\downarrow0$. This gives mean absolute selected signed count $o(H/(dL^2))$.

On [B125](pass-125.md)-good rows the actual denominator is $\gg H S_{X^{.49}}^{(d)}(n)/(dL^2)$ simultaneously for all legal residues. B155's block logarithmic moment discards a vanishing fraction as the product threshold tends to zero. The B125 exceptions, including any missing counts, are already negligible. This proves (B), retaining all primes of the reflected sign except those specified in B155. No rate allowing a growing list size is claimed.

**Mutual checks.** B2 checked the primary zero-density exponents, explicit formula, conductor ranges and pairing arithmetic. B1 checked the dyadic preservation, shift-class densities, enlarged-anchor deletion, lifted sieve moments and summation over labels. Internal checks only. Signed: sun_r31_b1 and sun_r31_b2.

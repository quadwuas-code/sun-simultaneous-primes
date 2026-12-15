# B088: Recenter the ordinary phase and pass two thirds on factorable conditional tests

**45/100 (+0).** B1 proves a large positive projection of the ordinary multiplicative phase, so its raw cancellation would require a substantial opposite contribution. B2 improves the conditional unit-root level on a restricted family, not on arbitrary prime moduli. No prime pair follows.

## B1. The bare phase has a large positive power-denominator component, not a zero center

Write $G(m)=2L\Re((-1-i)g_Y(m))$ from [B087](pass-087.md). Use [B062](pass-062.md)'s genuine-prime kernel $\mathcal I_n[G]$ with $U=n/2$, replacing **only** the quadratic prime weight by $G$. Write $\mathcal A_n[G]$ for the integral with [B069](pass-069.md)'s multiplier $A$, divided by $U\int W$. For a sufficiently small new fixed power $R=Y^\gamma$ and then $z'=R^\delta$ in that multiplier,
$$
 \mathcal A_n[G]>2.85 C_{z'}(n) \quad\text{on every sufficiently large input},\qquad
 \mathcal A_n[G]>2.80 C \quad\text{off }O(1)\text{ squarefree kernels}.       \tag{1}
$$
In particular B087's sufficient **raw** upper $\mathcal F_n[G]\le .799 C$ would need
$$
             \mathcal F_n[G]-\mathcal A_n[G]<-2 C
$$
on that same test, not merely cancellation of the complementary frequencies. This is a barrier to that strategy, **not** a disproof of the raw upper on actual failures. We give the details because factoring a twisted output into several primes changes the possible real-zero correction.

### Project ordered prime products

Put $t=.08$, $s(x)=1-(1-x/.64)_+/1.875$ for $x\ge t$, and $\phi_j=\Re((-1-i)e^{i\pi j/4})$. For $v$ near 2 define
$$
 B_j(v)=\frac{2}{j!}\int_{\substack{x_i\ge t,\ \sum x_i=v}}
                \prod_{i=1}^j\frac{s(x_i)}{x_i}\,dx_1\cdots dx_{j-1}.
$$
Use $x_j=v-\sum_{i<j}x_i$, and value zero on an empty domain. Each is continuous at 2 by bounded integration; the first coefficient $\phi_1$ is zero. At $m\asymp Y^2$ there are at most 25 factors for large $Y$. Replace each $j$-factor sum by ordered primes with weight $2L\phi_j/j!$ times the product of $s$'s. Repetitions cause at most $Y^{2-t+o(1)}$ error by the reciprocal-square sum. This is negligible in the normalized projection since the total arc measure is $\ll R^3/Y^2$ and the linear sum is $\ll YL$.

Use [B068](pass-068.md)'s primitive list through conductor $R$, height $T=R^9$, $\Re\rho\ge.8$, and its at most one exceptional real $\beta$ within $1/(200\log R)$ of one. For arbitrarily small fixed $\epsilon$, by taking $\gamma$ sufficiently small,
$$
 \sum_{\rho\ne\beta}Y^{-t(1-\Re\rho)}<\epsilon .
$$
Indeed [Jutila (1.8)](https://journals.msp.org/mscand/article/download/1943/1942/1974#page=2) gives count $\ll Y^{23.1\gamma b}$ through distance $b$ in real part. Sum in $1/L$ bins starting at $1/(200\gamma L)$ as in B068, now with decay $e^{-t}$ per bin. This use needs no relative saving.

For a fixed unit class of the product modulo $q\le R$ replace the ordered primes one at a time by [B067](pass-067.md)'s continuous unit-class densities, dividing by the prime logarithm. Indeed on a dyadic scale $X\gg Y^t$ the cumulative error for log primes from [Thorner-Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9) is
$\ll X^{.8}TL+XL^3/T+\sqrt X L^2\ll XR^{-8}$.
With all other variables fixed, their unit classes determine a **single** class for this replacement. The modulation by the arc shift has variation $O(R)$; the prime taper has bounded variation. The other modeled factors have absolute total density $O(dx/\log x)$ summed over classes by the zero bound; original factors can be counted trivially. Thus on the product scale the error per class is $\ll Y^2 R^{-7}L^{O(1)}$ including dyadic subdivisions. Summing classes and integrating, also replacing the linear side as in B068, saves a power since the normalized arc cost is $O(R^3)$ before the class and replacement losses.

The unit-class average at fixed product residue vanishes unless the $j$ chosen characters induce the **same** character modulo $q$: sum over the first $j-1$ free classes. The surviving character evaluates on the product, so [B068](pass-068.md)'s exact CRT multiplier and B069's summed multiplier apply without change. In exponent coordinates $x_i=\log_Y q_i$, changing the last coordinate to the product $m$ converts $2L\prod_i dq_i/\log q_i$ into $2\,dm\prod_i x_i^{-1}\,dx_1\cdots dx_{j-1}$. Each zero contributes a factor $-Y^{x_i(\rho_i-1)}$ in this integral. Its magnitude is bounded by $Y^{-t(1-\Re\rho_i)}$. Hence tuples containing any nonexceptional zero, including on the linear side, together cost $O(\epsilon C_{z'})$: apply B067's Plancherel bound with the bounded product density on the quadratic side, B069's $O(C_{z'})$ summed arithmetic multiplier **before** absolute values, and sum the products of wave bounds. The implied constant is fixed independently of the small powers, since the number of factors is bounded.

### Separate even and odd bulk, including a possible real wave

Put $E=\sum_{j\ {\rm even}}\phi_j B_j(2)$ and $D=\sum_{j\ {\rm odd}}\phi_j B_j(2)$. In the remaining terms all product waves are constant or all use the same $\beta$; in the latter case their product gives $(-1)^j m^{\beta-1}$. Replace $B_j(\log_Y m)$ by $B_j(2)$ on the compact scaled support with $o(C_{z'})$ error by continuity and the same Plancherel estimate. Extend these smooth real waves as in B068. B069 gives the same principal multiplier $P=(1+O(\delta)+o(1)) C_{z'}$ on the common conductor fiber, times its legal-residue average. If active, with $f(v)=(v-n)^2+n$, the resulting integrand for the normalized $W(x/U)$ average is
$$
 P\,\mathbb E_{\substack{v\bmod w\\(vf(v),w)=1}}
 (1-\chi_*(v)(n+x)^{\beta-1})
 \left\{ E(1+\chi_*(f(v))(n+x^2)^{\beta-1})
       + D(1-\chi_*(f(v))(n+x^2)^{\beta-1})\right\},
$$
where $D$ is the odd coefficient. Without an active wave use $P(E+D)$. The linear factor is nonnegative with mean $1+o(1)$: the largest odd conductor prime tends to infinity and at most two classes are deleted from its balanced linear sign, as in B069. The braces are at least $2\min(E,D)$ even if the quadratic sign is fixed. No existence of a real zero is assumed.

For explicit bounds multiply the simplex integrand at 2 by $\sum x_i/2$ and use symmetry, leaving $s(x_j)/(j-1)!$ times the other $j-1$ logarithmic measures with their tapers. Thus
$$
 B_2(2)\ge\int_t^1 s(x)\frac{dx}{x}>1.883,\qquad
 \sqrt2 B_3(2)\ge\frac1{\sqrt2}\left(\int_t^{.68}s(x)\frac{dx}{x}\right)^2>1.586 ,
$$
since the last coordinate on these boxes is at least $.64$. For $6\le j\le25$ the arithmetic-geometric mean and $x_i\le 2-(j-1)t$ give
$$
 B_j(2)\le
 \frac{\{\log(26-j)\}^{j-1}}{(j-1)!}
 \left(1-\frac{j-2/.64}{1.875 j}\right)^j .
$$
The sum of these bounds over even indices is $<.358$, over odd indices $<.081$ (use [B019](pass-019.md)'s log series after reducing by powers of two). Since $\phi_4=1,\ \phi_5=0$, $|\phi_j|\le1$ for even and $\le\sqrt2$ for odd, $E>1.525$ and $D>1.471$. Taking the errors small proves the first inequality in (1). On [B080](pass-080.md)'s weak-law sequences $C_{z'}/C\to1$ by the fixed-power product comparison; its finite-test and near-zero argument gives the second. The estimate survives any selection of covered failures but controls only the projection. It suggests centering the sign before seeking an upper on the remainder.

## B2. A level past two thirds for factorable tests at the split-prime surrogate

Continue only [B085](pass-085.md)'s **hypothetical aligned, nonmatching** branch and its $b(p),B,f_d,R_d$. Its (D) remains true, with the same arbitrary log savings, on this **additional family** of squarefree $d=r s v$, where $r,v$ are primes and
$$
 \delta=\log_Y d\in[.66,.685],\qquad \rho=\log_Y r\ge.025,\qquad
 \nu=\log_Y v\ge.025 .
$$
Require a fixed positive margin in all four inequalities
$$
 \rho-\nu>9\delta-6,\qquad \rho<3-4\delta,\qquad
 \nu>3\delta-2,\qquad \rho-\nu<8-11\delta.                            \tag{B}
$$
For example this covers the stated lower endpoint through $.675$ for $\rho\in[.223,.28],\ \nu\in[.03,.08]$, or through $.685$ for $\rho\in[.235,.25],\ \nu\in[.060,.065]$. This is **not** a $.685$ level for all moduli or a direct discrepancy bound for genuine primes. Its intended use is to improve the marked Selberg upper before clipping and removing nonprimes.

The input is [Grimmelt and Merikoski, Corollary 3.2, p. 9](https://arxiv.org/pdf/2508.17979v2#page=9), a Kloosterman correlation estimate. We do **not** apply their untwisted divisor asymptotic to $\lambda_\chi$.

### A common residue for the moving quadratic roots

Repeat B085's presieve. After fixing its $Y^{o(1)}$ factors $e,j$ with $p=ejm$ we need progressions of $\lambda_\chi(m)$ at smooth length $X\asymp n/(ej)=Y^{1-o(1)}$ with $(wej,d)=1$. A prime of $w$ has no unit root, a prime of $e$ cannot be a unit hit, and $j\mid e$. Write $d=q$ temporarily. Replace each unit-class sum by its mean over units:
$$
 \frac{X\int F}{q}L(1,\chi)\prod_{\ell\mid q}(1-\chi(\ell)/\ell)
    +O(Y^{1/2+o(1)}/q)
$$
for weight $F(m/X)$. Indeed sum $m=ab$ with weight $\chi(a)$ and $(ab,q)=1$. On $a\le\sqrt X$ the $b$ sum gives the coprime density $\varphi(q)/q$ and $O_F(\tau(q))$ rounding. The truncated coprime character harmonic sum has error $O(w\tau(q)/\sqrt X)$ by inclusion-exclusion and periodicity. For $a>\sqrt X$ sum the character in $a$ at each $b\ll\sqrt X$, costing $O_F(w\tau(q))$. Divide by $\varphi(q)$.

For the error take dyadic $r,s,v$ with $V<v\le2V$ and $q\asymp D=rsV$ at fixed $r,s$. We can use **one** unit $a_0$ simultaneously modulo every such $q$. At each prime $\ell$ with unit roots, choose one root for $p$ independently and uniformly; by CRT prescribe $a_0$ to be this root times $(ej)^{-1}$ modulo $\ell$. Ignore moduli with no roots. Summing absolute discrepancies over roots equals the expectation of the absolute discrepancy of that common choice times the root count at each modulus. This dominates the absolute discrepancy of the sum. The root count and all required divisor weights are $Y^{o(1)}$. We may choose a huge CRT representative: the cited estimate is uniform in this integer.

### Double Poisson and the character

Expand $m=ab$ in smooth dyadic boxes $a\asymp A_1$, $b\asymp A_2$, $A_1 A_2\asymp X$, weight $\chi(a)G(a/A_1,b/A_2)$, where $G$ is smooth with uniform seminorms and compact support away from zero. Poisson-sum with periods $qw,q$. Write $e_q(z)=e^{2\pi iz/q}$,
$S(c,d;q)=\sum_{x\bmod q}^*e_q(cx+d\bar x)$ and $c_q$ for the Ramanujan sum. The discrepancy from the unit mean is
$$
 \frac{A_1 A_2}{q^2}
 \sum_{h,k\in\mathbb Z}\widehat G\left(\frac{h A_1}{qw},\frac{k A_2}{q}\right)
 \frac{\mathfrak g(h\bar q;w)}{w}
 \left(S(h\bar w,a_0 k;q)-\frac{c_q(h)c_q(k)}{\varphi(q)}\right),
$$
where $\mathfrak g(y;w)=\sum_{b\bmod w}\chi(b)e_w(by)$. This follows by CRT on the first variable and $b\equiv a_0\bar a\bmod q$ on the second. The Gauss factor separates as $\chi(q)\mathfrak g(h;w)/w$ of modulus at most one. Both zero axes vanish in the difference. Truncate $0<|h|\le H$, $0<|k|\le K$ with $H=DwY^\epsilon/A_1$, $K=DY^\epsilon/A_2$, $\epsilon>0$ arbitrarily small, using rapid decay. If either length is below one there is no retained term. The mean part alone on this box costs $\ll Y^{O(\epsilon)+o(1)}/q$ since $\sum_{1\le h\le H}|c_q(h)|\le H\tau(q)$ for squarefree $q$.

Use the identity
$$
 S(h\bar w,a_0 k;q)=
 \sum_{f\mid(h,k,q)} f\, S(1,a_0\bar w(h/f)(k/f);q/f).
$$
For squarefree $q$ this follows by CRT: at a prime dividing both arguments the complete value is $\ell-1=-1+\ell$, otherwise scale by a unit argument. The inverse squares from splitting the modulus are absorbed by dividing both frequencies by $f$. For $f>Y^{.02}$ the Weil bound on the last sum and $O(HK/f^2)$ multiples give total per $q$
$$
 \ll Y^{O(\epsilon)+o(1)}\sqrt q\,Y^{-.03}.
$$
This saves a fixed power over $X/q$ since $3(.685)/2<1.03$.

### Average the short factor and recover the level

For $f\le Y^{.02}$ we have $f\mid s$. Use the normalized $\mathrm{Kl}_2(z;d)=S(1,z;d)/\sqrt d$ and put $S_0=s/f$. The common residue in the new sum is $a_0\bar w$ by another CRT choice, with an optional sign. Separate the two frequency signs. After grouping $b=|hk|/f^2$ the coefficient is divisor-bounded and can be made independent of $v$: apply two-variable partial summation in the common frequency rectangle first. Indeed on scaling by $D w/A_1,D/A_2$ the Fourier weight and its first and mixed derivatives have an integrable rapid-decay envelope uniform for $q\asymp D$. Use that envelope after interchanging the integrals and the absolute sum over $v$. Each rectangular partial sum has coefficients from $\mathfrak g(h;w)/w$ and the rectangle alone. The $q$-dependent phases and absolute values can be absorbed in bounded coefficients on $v$.

Take $N=HK/f^2$ (enlarge to 2 if necessary). By Corollary 3.2 the average with denominator $V$ of the absolute normalized Kloosterman sums with these grouped coefficients over $V<v\le2V$ is bounded, up to $Y^{o(1)}$, by
$$
 N^{3/4}(S_0^{1/8}V^{1/4}+r^{1/4})
      +N(V^{-1/2}+V^{-1/4}S_0^{-1/8}).
$$
Here $r,S_0$ are coprime, $S_0$ is squarefree and thus cube-free, $v$ is prime and coprime to the fixed modulus and residue. Any subset of allowed $v$ is permitted. Multiplying by $X\sqrt{Df}/D^2$ and substituting $N\ll D^2Y^{2\epsilon+o(1)}/(Xf^2)$ bounds the averaged discrepancy by
$$
 Y^{O(\epsilon)+o(1)}
 \left[
 X^{1/4}(s^{1/8}V^{1/4}+r^{1/4})+(rs)^{1/2}+r^{1/2}s^{3/8}V^{1/4}
 \right].
$$
All powers of $f$ in the four terms are nonpositive and $f\mid s$ costs only $Y^{o(1)}$ choices. The four comparisons with $X/D$ give exactly (B). Fix $\epsilon$ sufficiently small relative to the margins. Summing over $r,s$, dyadic scales, presieve terms and divisor weights still saves a power of $Y$; the $V$ factor for undoing the average is included since there are $O(D/V)$ pairs at fixed dyadic scales. Restoring the local factors and arbitrary-log presieve precision as in B085 proves the claim.

This new range prices a restricted family of **test moduli**, not all large prime factors of $Q$. Neither a semiprime debit nor the inert-or-split union has been bounded away by this calculation.

**Mutual checks.** R16 B2 checked the product-wave arithmetic, exceptional signs, integral scaling and numerical tails. R16 B1 checked Corollary 3.2, the common CRT root, dual-frequency grouping, large-gcd price and exponent margins; the Kloosterman splitting also matched on 252 squarefree-modulus tuples to within 3 times 10^-14. Joint B1/B2 signoff.

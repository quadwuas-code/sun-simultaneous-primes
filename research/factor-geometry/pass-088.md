# C088: A rootwise Gaussian progression level and a higher composite loss

**55/100 (+0).** In the medium square window the actual oriented divisibility tests now reach a fixed power on average, with absolute values taken separately for each root. On the longer window even the five-to-28-factor composites exceed the old absolute target on the refined sample. A sign-weighted upper sieve uses a legal mean, not a lower bound for the observed supply. No all-start prime-pair claim.

## C1. Average the oriented Gaussian progressions up to a power, with row signs inside

Use [C086](pass-086.md)'s medium square box and define
$$
 T_s=\sum_k W_2(k)\Theta(Q),\qquad
 b_s(q)=1_{(q,n(n+1))=1}/N_s(q),\qquad n=s^2.
$$
Our new estimate is, for all fixed $J,C_0>0$,
$$
 \boxed{\quad
 \sum_s\sum_{q\le X^{.03}}\tau(q)^{C_0}
 \left|\sum_{k:q\mid P}W_2(k)\Theta(Q)-b_s(q)T_s\right|
 \ll_{J,C_0} X L^{-J} . \quad}                                             \tag{39}
$$
The modulus is not restricted to primes or squarefree integers. In contrast to [A066 (2)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0bba38de3dfbf8922025582200ad046cefa06461/research/almost-all/pass-066.md), we put the absolute value **inside the root sum**, with a lower level and a different box. This is an internal deduction using the same FI Möbius input as C086. Its arithmetic gain comes from the parabola $k=-s^2$ in a Gaussian difference calculation. No uniform result on an arbitrary specified root is implied.

### Preparation, centering and linear terms

Only $(q,n(n+1))=1$ matters, since otherwise a common prime of $P,Q$ makes $\Theta(Q)=0$. Here $q$ is odd. Write $q=u d$ with $u$ its full powerful part (exponents at least two), $d$ squarefree, $(u,d)=1$. Restrict to $u,\tau(q)\le L^F$ for a large fixed $F$: the discarded absolute contributions are negligible to the desired log precision by $H/q+1\ll H/q$ offsets per root, $1/N_s(q)\ll L^{O(1)}/q$, the log-power bound for $\sum_{q\le X}\tau(q)^a/q$ at each fixed $a$, and convergence of $\sum_{u\ {\rm powerful}}\tau(u)^a/u^{3/4}$ by Euler product. For the divisor cutoff use one higher moment. We may now absorb the divisor weights by increasing the required log savings.

For signs $|a_{s,q}|\le1$ supported on these legal pairs, repeat C086 with the primitive representation weight
$$
 a_{s,q} W_2(k)
 \left(1_{q\mid s^2+k}-\frac{1_{(Q,q)=1}}{N_s(q)}\right)
$$
summed over $q$. On actual prime norms this centers exactly as in (39). Proper powers cost at most $X^{.53+o(1)}$ even counting every modulus. Use the [FI (7.4)](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=24) split now at $X^{.565}$ and $X^{.065}$.

For the linear sums, fix $q$ and split $s\bmod q$. On each such class subtract the average over the legal $k$-classes modulo $q$. Both the target and each comparator give a unit norm. Hence C086's zero-frequency cancellation applies with its $d$-divisor range now $X^{.630}$ (unrelated to the squarefree $d$ here). Truncate the common coordinate divisor at $h\le X^{.04}$. Its tail on all $q$, **before** paying for separating the classes of $s$, is $O(X^{.96+.03+o(1)})$ by the same absolute divisor bound. In the notation of that proof, $R=T q X^{.005}/U$ with $U=\sqrt X/h$. The cost per $h,m$ and pair of classes is
$$
 \ll X^{.008+o(1)} q^{1/2} T U^{1/2},
$$
directly from the large sieve expression there after multiplying by $RU/(qT)$. The $m$ here divides $h$. Since $\sum_{h\le X^{.04}}\tau(h)h^{-1/2}\ll X^{.02+o(1)}$, the cost including all moduli and $s$-classes and averaging the comparators is at most
$$
 X^{.008+.015+.630+.25+.02+.06+o(1)}=X^{.983+o(1)} .
$$

### Bilinear reduction

Use exactly C086's gcd split $h$ and Möbius inversion $r$ for the two norms. Their tails can still be cut at a sufficiently large fixed log power: on a contributing representation $P\asymp X$, and summing the absolute tests over $q$ costs at most $\tau(P)+L^{O(1)}$. To justify this additional factor rigorously, the total number of tail representations with absolute coefficients (without the new factor) is $O(X L^{-D})$ for arbitrarily large $D$ by C086's argument. On any one representation $s+ik$, all these transformations have multiplicity bounded by $O(L\,\tau(Q)^a)$ including coefficient sizes for some fixed $a$: each Gaussian divisor is chosen among $O(\tau(Q)^2)$ possibilities by factorization, and the rational divisor choices are divisor-bounded. Thus the weighted second moment of the additional factor is $O(X L^{O(1)})$ by Cauchy, $\sum_{s,k}\tau(Q)^j\ll X L^{O_j(1)}$ by two-square representations, and the same bound for $P$ by injectivity on this box (successive squares differ by more than its width). A further Cauchy pays the tails.

Use annulus scales $A,B$ for $Z,W$, enlarging the disc radius of $Z$ to $A$ and taking $B\le|W|\le2B$, with $s+ik=Z\bar W$ as in C086. Then
$$
 AB\asymp\sqrt X,\qquad B\gg X^{.0325}L^{-O(1)},\qquad
 V=4A/B\gg X^{.065}L^{-O(1)} .
$$
Separate the smooth bump as in C086. All fixed log-power congruences on $Z,W$ can be imposed by residue splits, and $W$ is primitive. Write $\alpha(Z)$ for the disc-difference Möbius coefficient in C086 after such a split and modulation $\xi$, so $|\alpha|\le1$ and for every fixed $j$,
$$
 \mathcal D_m(\alpha)\ll_j (1+|\xi|)^3 A^2 L^{-j}
$$
with the FI notation there. The other coefficient $\beta(W)$ costs $O(L)$ pointwise. All losses polynomial in $1+|\xi|$ are integrable against the smooth Fourier majorant.

The centering term is easy **after summing the moduli**. Expand $1_{(Q,q)=1}=\sum_{l\mid(Q,q)}\mu(l)$. Terms $l>L^D$ cost $O(L^{-D+O(1)}\tau(Q))$ per point before the bilinear multiplicity, by summing $L^{O(1)}/q$ over multiples of each $l$; take $D$ large. For smaller $l$ impose $l\mid Q$ by log-power residue splits. At each $l$ the sum of $a_{s,q}/N_s(q)$ over $l\mid q$ is just a log-bounded coefficient on $s$. Apply [FI Proposition 11](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=35) as in C086.

For the first term fix $u\le L^F$ and impose $u\mid P$ by residue splits. On a block $R\le d<2R$, the remaining row coefficients may depend on $d$. Before Cauchy insert $(|Z|^2|W|^2,d)=1$, automatic from legality and $d\mid P$. By Cauchy in $W$ and the integer $s=\Re(Z\bar W)$ as in FI (9.3), then in $d$, it suffices to show
$$
 \sum_{d\sim R}^{\rm sf}\mathcal E_d
 \ll_j (1+|\xi|)^3 A^3 B\, R^{-1} L^{-j}
 \quad\text{for each fixed }j,
$$
where $d$ runs over odd squarefree integers up to $X^{.03}$ and, with a smooth radial majorant $g(W)$ supported on $B/2\le |W|\le3B$ as in FI (9.4),
$$
 \mathcal E_d=\sum_W^* g(W)\sum_s
 \left|\sum_{\substack{Z\cdot W=s,\ (\lvert Z\rvert^2\lvert W\rvert^2,d)=1\\
        \Im(Z\bar W)\equiv-s^2\bmod d}}\alpha(Z)\right|^2.
$$
Indeed the total bound is then $\ll L B(AB)^{1/2}(R\sum\mathcal E_d)^{1/2}$, enough after the polynomial log losses. The coefficients $\alpha$ and the norm ranges at this step are **independent of $d$**. Only the first factor in Cauchy needs the varying row signs.

### Dispersion with a lifted parabolic constraint

Open the square. The diagonal contributes $\ll RA^2B^2$, negligible since $R^2\le X^{.06}$ and $V\gg X^{.065}L^{-O(1)}$. For primitive $W$ off the diagonal,
$$
 Z_1-Z_2=i c W,\quad 0<|c|\le V,\qquad d\mid c .
$$
The final assertion follows by subtracting the two oriented congruences and using $(|W|^2,d)=1$. Insert $\sum_{b\mid\gcd(\Re W,\Im W)}\mu(b)$ to remove primitivity **after** the substitution. Only $(b,d)=1$ contributes. Take $K=L^k$ with $k$ sufficiently large in terms of $j$. Discard $b>K$ or $|c|\le V/K$ at total cost $\ll A^3B/(RK)$: for each $b,c$ there are $\ll B^2/b^2$ possible $W$, and for each unit $W$ at most $d$ allowed $Z_1$ classes modulo $d$, hence $\ll A^2/d$ choices. Sum over multiples of $d$ for $c$ and over $d\sim R$.

For fixed remaining $b,c$ put $m=b|c|$. Then $Z_i=a+m x_i$ for a common residue $a\bmod m$ and $W=\pm b(x_1-x_2)/i$. Require $a$ a norm unit modulo $d$. The test on $x_1-x_2\bmod d$ is an invertible linear image of
$$
 \{(s,-s^2)\bmod d:(s(1+s^2),d)=1\}.
$$
Indeed multiplication by $a$, conjugation, and multiplication by the signed $b/i$ are invertible there. For an additive character of exact conductor $t\mid d$ its unnormalized Fourier coefficient has size $\le 4^{\omega(t)} d/\sqrt t$: CRT, at most $p$ for a trivial component, and at most $\sqrt p+3$ at each nontrivial component by the quadratic Gauss sum (or the zero linear sum), deleting at most three residues.

Write $S_l(\eta)$ for FI (9.15), the sum of squares of the mod-$l$ residue sums of $\alpha(Z)e(\eta\cdot Z)$, and $h_A(\eta)=(1+A^2|\eta|^2)^{-3/2}$. As in [FI (9.14)-(9.16)](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=34), the Fourier density for $g((Z_1-Z_2)/(ic))$ is bounded absolutely by $O(K A^2 h_A(\eta))$ since $V/K<|c|\le V$. Thus each such off-diagonal term costs at most
$$
 \ll K A^2 \sum_{t\mid d}\frac{4^{\omega(t)}t^{3/2}}d
        \int h_A(\eta) S_{mt}(\eta)\,d\eta .
$$
In detail, the Fourier expansion on $(\mathbb Z/d)^2$ divides by $d^2$. At each conductor $t$, enlarge the nonnegative squares to all frequencies modulo $t$ and use Parseval: this gives $t^2$ times the squares on the refined classes modulo $mt$. Summing over $a$ and dropping its unit restriction then gives the stated expression. It is important that $d\mid m$; the lift is to $mt$, not $[m,t]$.

### Sum the large and small lifted conductors

For $t>L^E$ use $mt\le KVR\cdot 2\ll A$, since $R\le X^{.03}$ and $B\gg X^{.0325}L^{-O(1)}$. The trivial lattice bound gives $S_{mt}\ll A^4/(mt)^2$ and $\int h_A\ll A^{-2}$. Hence the total is
$$
 \ll K A^4 L^{-E/2}\sum_{d\sim R}\frac{\tau(d)^3}{d}
             \sum_{\substack{V/K<|c|\le V\\d\mid c}}\sum_{b\le K}\frac1{b^2 c^2}
 \ll \frac{A^4}{VR}\,K^3 L^{O(1)-E/2}.
$$
Take $E$ sufficiently large after $k$.

For $t\le L^E$ the cost, apart from fixed log powers, is bounded by
$$
 \frac{A^2}{R}\sum_{t\le L^E}\ \sum_{V/K\le m\le KV}
        \tau(m)^2\int h_A S_{mt}.
$$
Indeed $b\mid m$ and $d\mid m/b$. Moduli $m$ with $\tau(m)>L^D$ can be dropped at any requested log saving by the same trivial lattice bound and $\sum_{m\le KV}\tau(m)^3\ll KVL^7$, taking $D$ sufficiently large. For the rest put $Y=KVL^E$, enlarge the index $l=mt$ to all $l\le Y$, and use $l\ge V/K$ before enlargement. It suffices to have
$$
 \int h_A(\eta)\sum_{l\le Y} l^2 S_l(\eta)\,d\eta
 \ll_M (1+|\xi|)^3 A^2 Y L^{-M}
$$
for every fixed $M$. Apply [FI Proposition 15 (10.4)](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=38) to $\alpha(Z)e(\eta\cdot Z)$ with $G=L^{2M+10}$ and $\varepsilon=.001$. Here $YG<A^{1-\varepsilon}$ by the lower bound on $B$. The error after integration is $\ll A^2 Y G^{\varepsilon-1}$; the small-modulus term is $\ll Y\sum_{l\le G}l^2\mathcal D_l(\alpha)$, giving the claimed saving by C086. Since $A^4/V\asymp A^3B$, this completes the dispersion bound and (39).

This uses true primality through Vaughan's identity and retains the orientation in both its linear and bilinear terms. It supplies no saving for tags above $X^{.03}$. Even an arbitrary-log error summed on the full square family is an absolute, not relative, exceptional guarantee.

## C2. Keep the outlier sign in the upper sieve and isolate a higher-factor loss

Keep the longer window at $.52501$ and the notation of [C086](pass-086.md), [C087](pass-087.md). The following counts use the same extra coverage, refined by finitely many bands. Write $U=hG_z(n)/L$. On this coverage we have
$$
 \#\{k\in\mathcal C_z^*:\Omega(Q)\ge29\}<.03367U,\qquad
 \#\{k\in\mathcal S:5\le\Omega(Q)\le28\}>.01396U.                           \tag{40}
$$
Thus even after setting **all** semiprimes, triples and four-factor composites aside, the higher orders alone defeat the $.012$ absolute target in units $a_n hG_z(n)$. This does not require a no-hit hypothesis or a common sign. In addition, on **all** sufficiently large starts without the extra tests the same argument below bounds the rejection at $\Omega(Q)\ge46$ by $.04538U$, so one may lower C085's universal cap from 46 to 45 on these offsets.

### Use more of the support constraint, with a short rational certificate

Set $t=.52501-35\delta$, $\delta=1/2200000$ and $x_p=\log_X p$. Split $(\delta,t]$ into 20 cells by $i t/20$ for $1\le i\le20$, numbered $0,\ldots,19$. The limiting upper masses for $f_p$ are
$$
 b_0=\log(t/(20\delta)),\qquad b_i=\log((i+1)/i)\quad(i>0)
$$
on the sequences (A) used in C087. Double these on arbitrary starts by Mertens. Every mark set contributing to [C084 (28)](pass-084.md) at the C085 radius has sum of cell indices $<20$. With $c=1$ on (A), $c=2$ in general, the upper on the count with $\Omega(Q)\ge r$, divided by $U$, is therefore
$$
 \frac{2.06}{(r)_j(t-1.05003j/r)}
 \sum_{k=0}^{19}[v^k]\left(c\sum_{i=0}^{19}b_i v^i\right)^j+o(1).
$$
The factorial counts unordered distinct marks; adding repeated terms to the upper polynomial only enlarges it. At $(c,r,j)=(1,29,11),(2,46,16)$ the constants are below $.033665,.045376$, respectively. For verification start with the vector $(1,0,\ldots,0)$, convolve $j$ times with
$$
 \begin{split}
 c\,10^{-8}(&1096386738,69314719,40546511,28768208,22314356,18232156,15415068,\\
             &13353140,11778304,10536052,9531018,8701138,8004271,7410798,\\
             &6899288,6453853,6062463,5715842,5406723,5129330)
 \end{split}
$$
and discard degrees $\ge20$ after each multiplication. These entries round up; to bound logs, divide the arguments by powers of two into $[1,2]$, put $v=(x-1)/(x+1)$ and sum $2v^{2i+1}/(2i+1)$ through $i=15$ with tail $\le2v^{33}/(33(1-v^2))$. Use C087's finite-band transfer. Now $.059-.03367-.01086-.0005=.01397$ using C085 supply, C087 and a **single** central deletion. This proves (40). The different cap 45 uses no assumption about the four-or-fewer bill on exceptional kernels.

### Price the weighted tails even with both signs present

At $X'=M^2$, $z_0=X^{10^{-8}}$, let $W(Q)=(\Pi_{z_0}g)(Q)$ as in C086. For an outlier in [C079](pass-079.md)'s projection with $w\le z_0$ set
$$
 B(k)=C(z_0)-\psi(Q)(X')^{\beta-1} C_w(z_0),\qquad
 \overline B=\mathbb E[B(k)\mid (PQ,w)=1],
$$
using uniform residues $k\bmod w$. Otherwise take $w=1$ and $B=\overline B=C(z_0)$. These are **legal means**, not the minimum $a_n$ and not empirical averages on the prime offsets. Put $b(k)=B(k)/\overline B$ on legal residues. We have $0<b(k)\le4$: if the sign is constant this is one; otherwise apply [C067](pass-067.md)'s sign bound and $0\le C_w\le C$. Moreover $(1-.0004)B(k)\le W(Q)\le(1+.0004)B(k)$ on all candidates eventually. Indeed the center is at least $\eta C(z_0)$ for $\eta=1-(X')^{\beta-1}$, moving $X'$ to $Q$ costs $O(\eta C(z_0)/L)$ and C079's errors are $\le .0003\eta C(z_0)+o(B(k))$ by [C077 (5)](pass-077.md) and its effective zero floor. An absent outlier term needs no suppression argument.

Both the first upper in (38) and both **rejection** uppers just proved hold unchanged with $b(k)$ inside the counts. To check this, split into classes modulo $w$ first, keeping the legal ones with weight $b(k)$. In the complete mean this contributes exactly
$$
 \frac{\varphi(w)}w\prod_{p\mid w}(1-f_p).
$$
In the C084 calculation omit the primes dividing $w$ from both small filters. All conditional block upper bounds still hold (same upper masses and survival bounds), and the displayed factor restores the omitted product. All marks are above $z>w$. The extra rounding cost is at most a factor $4w$ and $\theta-2\delta+10^{-8}<\theta$ in the C085 budget. In the C087 joint square omit $w$ primes from **both** labels: the lower denominator now has $\varphi(mw)/(mw)$ and $\prod_{p\mid mw}(1-f_p)$ in place of the old factors. Those for $w$ cancel exactly with the displayed density. The omitted terms in $S_b$ (where the subscript here denotes the old exponent) have total expected size $o(1)$ since $\sum_{p\mid w}f_p\log_X p=o(1)$ by splitting at $L^2$. Again $.525+10^{-8}<\theta$ for rounding.

In particular on the extra coverage the actual $\Theta(P)W(Q)$ sums, divided by $\overline B hG_z(n)$, are $<.01090$ through order 4 (including hits) and $<.03370$ at order 29 and above. No conjectural neutrality of the sign on genuine primes was used. This **does not** replace the minimum by the legal mean in the lower in (40). That would require information on the actual signed supply.

**Mutual checks.** C2 checked the FI dispersion, the $d\mid c$ constraint, the lifted modulus $mt$, the parabolic transform, tail multiplicities and the level exponents. C1 checked the rational log bounds, the two caps, the legal-sign normalizer and the omitted-prime costs in both upper sieves. The windows and exceptional allowances remain separate.

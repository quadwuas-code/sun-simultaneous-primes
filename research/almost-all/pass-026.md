# A026: Paying for two small factors in the restricted reverse sample

**Joint proposed deduction.** Keep [A024](pass-024.md)'s smooth weight, fixed positive squarefree $m$, $X<mr^2\le2X$, $1\le k\le H=\lfloor X^{.49}\rfloor$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$. Keep [A025](pass-025.md)'s exact $a_{r,k}=W_X\Theta(Q)$, $T=\sum a_{r,k}$, $V$, $Z=X^{.08}$, $y=X^{.319}$ and marker $J(P)=\sum_{Z\le p\le y,\ p\mid P}(1-\log_y p)$ over primes. In particular **$Q$ is genuinely prime** at every positive-weight point.

Inside the previous **$.009$** sample (squarefree $P$, least prime factor at least $Z$, $J(P)<1.70$), weight $>.018\,TV(Z)$ survives the following further restriction, for large $X$:
\[
 \text{Every product of two distinct prime factors of }P\text{ exceeds }X^{1/4}. \tag{1}
\]
The stronger mass follows by recalculating the lower bound on the same sample, not by borrowing the unrestricted $.078$ bound. All these $P$ have at most four prime factors. If there are four, the product of the smallest two is in $(X^{1/4},\sqrt{3X}]$, the complementary product is $<3X^{3/4}$, and A025's separate balanced split still holds. As in A025, the bounded row second moment gives $\gg_m H/L^2$ such offsets on a positive fraction of the rows (fix any one admissible $W$). The four-factor case is **not** eliminated.

## A2 and A1. Rechecking the norm-prime level and moving it to $.323$

**Local check (A2).** The $2$-part is needed even when the odd modulus is squarefree. In [A022](pass-022.md) the lattice $2M\mathcal O$ inside $M\mathcal O'$ has index $4/[\mathcal O:\mathcal O']$, and for even $M$ no nonidentity unit can be $1\bmod 2M\mathcal O$ (the norm of the difference is at most $4$). For the character expansion, $2\mathcal O\subset\mathcal O'$ suffices. On odd $p\nmid m$ the two coordinates are full coordinates. Put $\chi=(-m/p)$. The unit denominator is $(p-1)(p-\chi)$, and deleting $r=0$ and all roots $mr^2=-1$ from $k=-mr^2$ leaves $p-2-\chi$ units. Thus $b(p)=(p-2-\chi)/((p-1)(p-\chi))$; this includes zero when $p=3$ splits. Primes dividing $2m$ have $b(p)=0$.

The [A024](pass-024.md) finite character argument works for both a field and a product ring. The polynomial $U(U^2+1/m)$ is squarefree, so $f(0)=1$ and $f(\sqrt{-m}/m)$ any local unit can be prescribed simultaneously. A nontrivial character on the second ring stays nontrivial on $f(0)f(\sqrt{-m}/m)$. For the monic linear polynomial $f=U-r$ the factor is exactly $r(\sqrt{-m}-mr)/(-m)$. The nonprincipal degree-one sum is at most $2\sqrt p$ by the degree-two bound and [function-field RH as recalled in §4.1, (20)](https://arxiv.org/pdf/1903.05491#page=20); omitted Euler factors have unit-size inverse roots, and for $p=3,5$ already $p-1\le2\sqrt p$. This justifies retaining the full $q^{-3/2+\epsilon}$ bound up to fixed log powers in A024 (2) for any fixed $\epsilon>0$.

**Ideal and exponent check (A1).** Drop principal odd components on rational prime norms first. Only then pay for replacing prime norms by ideal von Mangoldt; for a level $X^\theta$ this costs at most $X^{1/2+1.5\theta+o(1)}$ by A024. The truncated convolution has at most six factors; a length above $X^{2/3}$ is smooth, otherwise a single or accumulated block and its complement have lengths $\gg X^{1/3}$ and $\ll X^{2/3}$ up to fixed constants. In the long case the original Poisson ratio saves the power $.49-1/6-\theta$. In the other case the two ideal class lattices need not be coprime to the modulus: local generators modulo each prime power and their reciprocal bases do give dual coordinates. Wedge links have bounded degree in both directions. The five nonconstant terms of A024 (4) now have exponents at most the following, up to $O(\epsilon)$:
\[
 -1/12+.005,\quad \theta/2-1/6+.005,\quad
 \theta/2-1/4+.01,\quad \theta-1/3+.01,\quad 1.5\theta-.49 .
\]
All are negative at each fixed $\theta<97/300$. The constant term is paid as before by taking the polylogarithmic split sufficiently high. Thus A024 (1) holds throughout that open range; below use $\theta=.323$. The improvement is small but the denominator of the marker estimate near $y$ is sensitive to it.

## A1. Where the longer moduli are and are not available

After grouping the characters in A024 by their odd nonprincipal support $q>1$, one can recombine the local factors for this group as
\[
 1_{\mathcal O'}(\alpha)1_{(\alpha,2q)=1}
 \prod_{p\mid q}\big(1_{p\mid P}-b(p)\big),
\]
with the discarded principal factors contributing the external $b(d/q)$. On each odd $p\mid q$ the additive zero frequency vanishes. For a nonzero frequency $(s,t)$ the parabola gives the complete sum of $e_p(-smr^2+tr)$ with at most three terms removed, where $e_p(x)=\exp(2\pi i x/p)$. This is $O(\sqrt p)$ by the quadratic Gauss sum (or linear cancellation). The $b(p)$ times unit sum costs $O(1)$ since the nonunits number at most $2p$. By CRT the complete additive coefficients are $O_\epsilon(q^{1/2+\epsilon})$. On the long-case ideal $\mathfrak b$ of A024 this applies unchanged by the residue isomorphism when coprime to $2q$, and otherwise the weight vanishes.

For $B=N\mathfrak b$, the number of nonzero vectors of the dual of $2q\mathfrak b$ of length $\le R$ is $O_m(Bq^2R^2)$ by the shortest-vector bound and packing. Hence the sum of $(1+X^{.49}|t|)^{-j}$ off zero is $O_m(Bq^2X^{-.98})$ for $j>2$. Combining with the Fourier prefactor $O_m(X^{.99}L/(Bq^2))$, summing the remaining ideal coefficients at $B\ll X^a$, and putting $q\asymp U$, the normalized long-block cost is
\[
 \ll_\epsilon X^{a-.98+\epsilon}U^{3/2}.
\]
This saves for $a=1/3$ even when $U=X^{.43}$, **only for the long block**. It does not improve the balanced block or pay for a prime-power replacement at that larger level.

A different, useful input for the next switch retains $W_X$ but removes $\Theta(Q)$. For primes $q\in[U,2U]$, $U=X^\beta$, and squarefree $d\le X^\delta$ coprime to $q$, count $q\mid P$ and $d\mid PQ$ over the two-dimensional integer lattice. With $\rho(p)=\#\{(r,k)\bmod p:p\mid PQ\}$ the main term is
\[
 \frac{\int_{\mathbb R^2}W_X(k+r\sqrt{-m})\,dr\,dk}{q}
 \prod_{p\mid d}\frac{\rho(p)}{p^2}.
\]
For any fixed divisor weight $C^{\omega(d)}$ the sum of absolute errors is $O_A(X^{.99}L^{-A})$ if $\beta>0,\ \delta\ge0,\ 1.5\beta+2\delta<.98$. Indeed on $q$ any nonzero frequency gives at most $\sqrt q$ for large $X$; on $d$ use $\rho(p)\le3p$ including primes dividing $2m$. Poisson as above costs $O(X^{.01}\sqrt q\,3^{\omega(d)}d)$ per pair for those frequencies. Nonzero dual frequencies with both integer numerators divisible by $q$ have length at least $1/d$, yielding arbitrary power savings since $\delta<.49$. This proves the assertion, also for any locally specified subset of the forbidden residues at primes dividing $d$ with its corresponding main term. For instance $\beta=.4,\delta=.189$ are admissible. A sieve price is still needed to return to genuine prime $Q$.

## A2. The actual two-factor debit

Use the increasing normalizer lower bound
\[
 A(x)=.561\begin{cases}x&0<x\le1,\\2v-1-v\log v&x>1,\quad v=\min(x,2.6).\end{cases}
\]
This is [A025 (1)](pass-025.md) with a strict numerical margin. Write $\mathcal U$ for its squarefree rough sample as in A025, and divide all the following masses by $TV(Z)$. Applying that pass's initial grouped sieve, least-factor subtraction, square deletion, and Selberg marker estimate at the new level gives
\[
 \begin{split}
 \liminf \operatorname{mass}(\mathcal U)&\ge
 3.996-\int_1^4\frac{dt}{A(.323t/.16-1/2)}>.839,\\
 \limsup\sum_{\mathcal U}\frac{a_{r,k}J(P)}{TV(Z)}&\le
 \int_{.08}^{.319}\frac{1-u/.319}{uA((.323-u)/.16)}\,du<1.203.
 \end{split}\tag{2}
\]
Here $t=\log_q Z$ in the least-factor term, $u=\log_X q$ in the marker term. In particular the initial mass of $1-J(P)/1.70$ on $\mathcal U$ has liminf $>.131$.

For two distinct primes $Z\le p<q$ put $s=\log_X(pq)$. If $s\le.25$ and $pq\mid P$, both primes are in the marker range and
\[
 (1-J(P)/1.70)_+\le h(s):=\frac{s/.319-.30}{1.70}.
\]
Thus from (2) we need only subtract the sum over those pairs of $h(s)$ times their rough incidence. We can enlarge each incidence to the full rough set. In A025 (2) use marker $pq$, main density $b(p)b(q)$ and radius $(X^{.323}/(pq))^{1/2}$. The Selberg divisors have primes $<Z$, so the two largest primes of the combined modulus recover the pair uniquely; the same divisor-weighted error bound applies. The debit has limsup at most
\[
 \int_{.16}^{.25}
 \frac{h(s)\log((s-.08)/.08)}{s A((.323-s)/.16)}\,ds <.113. \tag{3}
\]
Indeed Mertens gives $du\,dv/(uv)$ on the triangle $.08\le u<v$, $u+v\le.25$ for the exponents of $p,q$. The diagonal has limiting mass zero and $\int_{.08}^{s/2}du/(u(s-u))=\log((s-.08)/.08)/s$. Integrating the signed lower weight and subtracting only the positive part on the deleted points is valid even if a point is charged several times. Consequently the unweighted-in-$J$ surviving mass on $J(P)<1.70$ has liminf at least $.839-1.203/1.70-.113>.018$. No density for the remaining large products is asserted.

### Numerical check

For each integral take $1024$ equal intervals $[a,b]$ and sum the width times the following upper bounds, respectively:
\[
 1/A(.323a/.16-1/2),\qquad
 (1-a/.319)/(aA((.323-b)/.16)),\qquad
 h(b)\log((b-.08)/.08)/(aA((.323-b)/.16)).
\]
The first sum subtracted from $3.996$ exceeds $.83919$; the other two sums are below $1.20230$ and $.11294$. All logarithms can be bounded from above using the rational 24-term series and positive tail in A025 ($1\le v\le2.6$). For a denominator $A$ the upper logarithm gives the desired lower bound.

**Cross-checks.** A1 checked the finite character and suborder calculations, paired marker allocation, and debit; A2 checked the ideal decomposition, level exponents and additive Poisson bounds. Both calculations use the very same $J<1.70$ restriction.

**Milestone 50/100 (+0).** This removes a region of four-factor shapes on the actual sparse-row sample. It is neither a three-factor result nor a simultaneous-prime proof.

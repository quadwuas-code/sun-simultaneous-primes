# A031: A congruence-local reverse sieve before switching

**Proposed deduction.** Use [A030](pass-030.md)'s fixed squarefree $m>0$, any of its two-window rectangles, smooth weight $W_X$, $I_X=\int W_X\,dr\,dk$, $T=\sum W_X\Theta(Q)$, $L=\log X$, $X<mr^2\le 2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$. Independently reconstruct the level and lower sieve, now also allowing **any prescribed joint residue pair**
\[
 (r,k)\equiv(a,b)\pmod W,\qquad W\le L^A\text{ squarefree},\qquad
 ( (ma^2+b)(ma^2+b^2),W)=1.
\]
Here $A>0$ is fixed, $W=1$ recovers the unmasked case; the modulus $W$ is distinct from the real test function $W_X$. Write $N_Q(W),N_{PQ}(W)$ for the numbers of residue pairs modulo $W$ where respectively $Q$, or both $P,Q$, are units. Use $T_c$ for $T$ restricted to this single pair, and $b_c(p)=b(p)1_{p\nmid W}$ with $b(p)$ the [A023](pass-023.md) probability of $p\mid P$ **given** $p\nmid Q$; extend multiplicatively on squarefree numbers. Put $V_c(t)=\prod_{p<t}(1-b_c(p))$, $V=V_1$ for no mask.

## A1: Rebuilding the genuine-prime level with auxiliary residues

Uniformly in these choices, for fixed $B\ge 1$, $N>0$, $x=3X$, $\theta=.3232$,
\[
 T_c\sim \frac{c_m I_X}{N_Q(W)},\qquad
 \sum_{d\le x^\theta}^{\rm sf}B^{\omega(d)}
 \left|\sum_{c,\ d\mid P} W_X\Theta(Q)-b_c(d)T_c\right|
 \ll_{A,B,N,m,w} T_c L^{-N}. \tag{1}
\]
The sum with subscript $c$ is on the prescribed pair. Here are the details of the small losses in [A024](pass-024.md) and [A026](pass-026.md), including why the auxiliary modulus is allowed.

* Put $\mathcal O=\mathcal O_{\mathbb Q(\sqrt{-m})}$ and $M=\operatorname{lcm}(2,W)$. Each $Q$-legal pair modulo $M$ corresponds to exactly $4/[\mathcal O:\mathbb Z[\sqrt{-m}]]$ unit classes modulo $2M\mathcal O$: the index follows from $2\mathcal O\subset\mathbb Z[\sqrt{-m}]$, and $2\mid M$ ensures units. The lift count does not depend on the pair. The small-twist estimate of [A023](pass-023.md), with [Coleman–Swallow, Thm. 1](https://eprints.maths.manchester.ac.uk/298/1/BomVin.pdf#page=2), applies to every fixed logarithmic modulus range. Indeed the sector mesh $X^{-.01}L^{-C}$ gives $O(X^{.01}L^{2C})$ cells times error scale $X^{.98}L^{-2C}$ before arbitrary log savings. The weight variation costs $O(L^{A-C})$ per point; take $C$ large. All modulus norms, character counts here and $X^{.99}/I_X$ cost fixed log powers. This proves equal distribution among legal pairs up to arbitrary log savings, so CRT gives $T_c/T\sim1/N_Q(W)$ even for odd $W$. The **total** $T\sim c_m I_X$ is the fixed-ray assertion in [A022](pass-022.md), [A030](pass-030.md), not a moving-ray prime number theorem.
* Terms with $(d,2mW)>1$ vanish on both sides. Otherwise expand the mask modulo $2M\mathcal O$ and the centered divisibility condition on the units modulo $d\mathcal O$. At odd $p\mid d$, $\chi=(-m/p)$, the denominator is $(p-1)(p-\chi)$, the allowed count on $P=0$ is $p-2-\chi$. Centering eliminates **every** term whose odd components at $d$ are all principal, regardless of the character at $2M$. For a nonprincipal local component $\xi$, the curve sum is a unit scalar times the degree-one sum for $f\mapsto\xi(f(0)f(\sqrt{-m}/m))$ modulo $U(U^2+1/m)$. CRT at $U$ and the quadratic factor establishes nonprincipality even with one principal split component. Degree at most two and [function-field RH, (20)](https://arxiv.org/pdf/1903.05491#page=20) give $2\sqrt p$; induced missing Euler factors have inverse roots of modulus one, and $p=3,5$ also follow trivially. Divide by the unit count.
* Group by the product $q>1$ of the nonprincipal primes of $d$ and remove the remaining principal components **on prime norms first**. Their coefficients $b(d/q)$ sum with the divisor weight to a log power. Each remaining character has total absolute coefficient $\ll L^{O_B(1)}q^{-3/2+\epsilon}$ for $\epsilon=.00001$, on modulus $2Mq\mathcal O$. Use the above small-twist estimate up to $q\le L^D$ for any fixed $D$. Above it, the replacement by ideal von Mangoldt costs at most $L^{O(1)}X^{1/2+(3/2+\epsilon)\theta}$, since degree-two primes and higher powers cost $O_m(\sqrt X L^2)$ per character and there are $O(M^2 q^2)$ characters per $q$. The exponent is below $.985$.
* The ideal convolution in A024 follows by expanding $\Lambda_K*(1_{\rm id}-\mu_{\le(4X)^{1/3}}*\mathbf 1)^{*3}$, zero by support through $3X$. For a length above $X^{2/3}$ the other ideal product $\mathfrak b$ has norm $O(X^{1/3})$. The long factor is smooth; either $\mathfrak b$ shares a prime with the modulus and the twist vanishes, or all residue classes occur on its lattice. Poisson has zero constant term, with dual spacing $\gg_m1/(Mq\sqrt{N\mathfrak b})$ because the planar dual is the rotated lattice divided by covolume. The ratio of $X^{.49}$ to $Mq\sqrt{N\mathfrak b}$ is $\gg X^{1/7500}L^{-A}$, enough for arbitrary powers by a fixed high differentiation order, even with the window's logarithmic losses.
* Otherwise split into products of lengths $U_1,U_2\gg X^{1/3}$, $U_1U_2\asymp X$, by a single eligible length or first crossing. The squared masses are $O(U_i L^{O(1)})$ by the six-factor divisor bound. In each ideal class the lattices $\mathfrak c,\mathfrak c^{-1}$ in A024 account for each generator with unit multiplicity $|\mathcal O^\times|$, divided out once. Local reciprocal generators give dual residue bases modulo $2Mq$, even if the chosen class representative meets that modulus. In angular wedges of width $\Delta=X^{-.01}$, each wedge has boundedly many compatible partners. Orthogonality and packing cost at most
\[
 O_m(U_i\Delta+Mq\sqrt{U_i}+(Mq)^2)
\]
times the squared mass per wedge, by counting a translate of the scaled lattice in a rectangle $\sqrt{U_i}$ by $\Delta\sqrt{U_i}$. Fourier separation has integrated absolute cost a fixed log power from the moving bump. Apply Cauchy over characters and linked wedges **before** summing $q\asymp J$. The normalized bound up to log powers is
\[
 J^{-1/2+\epsilon}\prod_{i=1}^2
 (1+J^{1/2}U_i^{-1/4}\Delta^{-1/2}
   +J U_i^{-1/2}\Delta^{-1/2}).
\]
The constant term saves arbitrarily many logs by taking $D$ sufficiently large. The other five types have exponents at most
\[
 \epsilon\theta+\max\{-1/12+.005,\ \theta/2-1/6+.005,\
 \theta/2-1/4+.01,\ \theta-1/3+.01,\ 1.5\theta-.49\}<-0.0000634 .
\]
In the mixed term both $U_1U_2\asymp X$ and the lower bound on the length carrying the **full** $J$ are used. Thus the tiny margin is still a power saving, proving (1).

## A2: A bin sieve that removes the individual bad-marker split

Set $z=\theta/4=.0808$, $y=.210$, $Z=X^{.08}$. Let $a(P)$ be the sum of the nonnegative weights $W_X\Theta(Q)$ on the prescribed pair at index $P$. Each $P$ specifies at most one point: adjacent $mr^2$ are farther apart than $X^{.49}$. For any fixed exponent bin $E=[u,v)\subset[z,y]$, including the final endpoint in the last bin, form **one** nonnegative sequence
\[
 c_E(n)=\sum_{q\ {\rm prime},\,\log_X q\in E}a(qn),\qquad
 T_E=T_c\sum_{\log_X q\in E}b(q)\sim T_c\log(v/u).
\]
Its density is $b_c(d)$ and level $x^{\theta-v}$. Indeed, for squarefree $d$ up to this level and $q\nmid d$, use (1) at $dq\le x^\theta$ with multiplicity at most $\omega(dq)$. When $q\mid d$ the actual terms sum to
\[
 O_\eta\left(L X^{1+\eta}\sum_{q\ge X^z}q^{-2}\right)
\]
by $q^2\mid P$, uniqueness and the divisor bound. The modeled terms cost at most $T_c\sum_q b(q)^2\sum_{e\le x^\theta} b(e)\ll T_c L/X^z$, with $q$ in the bin and $e$ squarefree. Both save arbitrary log powers for small $\eta>0$. The first bound also removes repeated factors on the rough sample. Since $W$ has only smaller primes, it never contains any marker here.

Use [Matomäki–Zuniga-Alterman, Def. 2.4 and Lemma 2.5](https://www.cambridge.org/core/journals/mathematical-proceedings-of-the-cambridge-philosophical-society/article/weighted-sieves-with-switching/986429394BA969687D48224E177E2F1C). Zeroing the factors at $W$ only improves the dimension-one upper product condition. The unmarked lower function is $f(4)=e^\gamma\log(3)/2$; the bin upper function is $F(s)=2e^\gamma/s$ at the limiting $s=(\theta-v)/z\in(1,3]$. Because $q\ge X^z$, roughness below $X^z$ is equivalent on $n$ and $qn$. On squarefree rough $P$, charge $1/2$ per factor through $X^y$ and retain $(1-\ell/2)_+$ where $\ell$ counts those factors. In units $.08e^\gamma T_c V_c(Z)$ the lower bound minus half the marker upper bound is
\[
 \frac{2\log3}{\theta}-\int_z^y\frac{du}{u(\theta-u)}
 =\frac{\log(3(\theta-y)/y)}{\theta}=1.48719345\ldots .
\]
Here take $X\to\infty$ before refining fixed bins and use $V_c(X^z)/V_c(Z)\to.08/z$. This reproduces [A029 (L)](pass-029.md) without any separate good-marker uniformity assumption.

**Ledger.** The natural denominator is $T_c V_c(Z)\sim TV(Z)/N_{PQ}(W)$, because $N_{PQ}(W)=N_Q(W)\prod_{p\mid W}(1-b(p))$. This pass is **before** charging four and five factors. It permits up to five; no extension of A030's final three-factor statement to these residue pairs is inferred yet.

**Mutual checks.** A2 checked A1's auxiliary modulus and balanced exponents. A1 checked A2's common-divisor terms, dimension bound and normalization. Both sign the joint deduction; no external replication claimed.

**Milestone 50/100 (+0).** Localizing the starting pool does not settle either simultaneous primality or all-row coverage.

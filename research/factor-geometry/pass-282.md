# C282: A positive marked mean and the genuine intermediate-shift matrix

**R52 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 280](handoff-280.md), [C281](pass-281.md). Both parts assume external #384 (primitive Dirichlet GRH including modulus one). C1 evaluates the short signed sum; the long term needed on a true unresolved A011-deficient row remains open. C2 pays both paired-unit corrections and shift cuts in the common squared norm, not the central covariance. No qualifying row is exhibited.

## C1. The marked comparator has a positive fixed main term

On exactly [C281](pass-281.md)'s list and flat weight let $u=.004/\delta=8800$, $\kappa=1.05002$, and $T_n=G_z M/(10\log n)$. Under #384, uniformly for all sufficiently large rows,
\[
 \left|\frac{U_n^*}{LC_n}-\delta e^\gamma\right|\le10^{-5000},
 \qquad
 \left|\frac{U_n}{LC_n}-\delta e^\gamma\right|\le10^{-999}.                \tag{406}
\]
The constant $\delta e^\gamma$ is about $8.10\cdot10^{-7}$. These are fixed tolerances, not asymptotic equivalences with vanishing relative error at fixed $u$.

**Moving roots.** Place mass $a_p=\nu_p/(p-1)$ at $x=\log_z p$ for $z<p\le z^u$. On every subinterval the mass equals $\int dx/x+o(1)$ uniformly in $n$: away from $2n(n+1)$ use $1+\chi(p)$ with $\chi$ the primitive quadratic character of $\mathbb Q(\sqrt{-n})$, conductor $\ll X$. The #384 prime-log prefix bound $O(t^{1/2}\log^{O(1)} X)$ for the character and the same error from $t$ for the principal prime sum give this by partial summation from $z$ upward. Exceptional primes cost $O_\delta(1/z)$ and the replacement of $p-1$ by $p$ costs $O(1/z)$. No such replacement is made at $p\le z$.

Define, for $v\ge0$,
\[
 F(v)=\sum_{r=0}^{\lfloor v\rfloor}\frac{(-1)^r}{r!}
   \int_{x_i>1,\ \sum x_i\le v}\prod_i\frac{dx_i}{x_i},
\]
including the unit atom. The analogous signed divisor mass through $z^v$ in (405) tends to $F(v)$ for $0\le v\le u$: expand into ordered tuples, with repeats costing $o(1)$ by $\sum_{p>z}a_p^2=o(1)$. The number of integrals is fixed, and grids approximate each simplex and its first moment since the boundary has zero continuous mass. On $V$, $\log Q/L=\kappa+o(1)$ and $\log(n+t)/\log n=1+o(1)$. Thus by the first moment or integration by parts,
\[
 U_n^*/(LT_n)=(\kappa-\delta u)F(u)+\delta\int_0^u F(v)\,dv+o(1).
\]

**Sign and tail.** Multiplying each convolution by $\sum x_i$ and singling out one coordinate gives $v F'(v)=-F(v-1)$ for $v>1$, with $F=1$ on $[0,1]$. Hence $vF(v)=\int_{v-1}^v F(t)\,dt$ for $v\ge1$. A first zero is impossible; $F$ decreases thereafter, and $F(v)\le1/\lfloor v\rfloor!$. For $s>0$ the absolutely convergent integrated series gives
\[
 \int_0^\infty e^{-sv}F(v)\,dv
 =s^{-1}\exp\left(-\int_s^\infty e^{-t}\frac{dt}{t}\right)
 \longrightarrow e^\gamma .
\]
Indeed the logarithm tends by integration by parts to $-\int_0^\infty e^{-t}\log t\,dt=\gamma$: replacing $e^{-t}$ by $(1-t/N)_+^N$ gives $N(H_{N+1}-\log N)/(N+1)$ for the negative integral by elementary integration, with $H_j$ harmonic. The discarded integral beyond $u$ is at most $2/u!$, and $u!>10^{10000}$. Apply [C274](pass-274.md)'s fixed relative count error below $10^{-85000}$ for $C_n/T_n$ and then (405). This proves (406) without assuming cancellation at the fee scale. The negative first-shell add-back remains in the full (403) exactly once: the physical short mean is **not** a second projected credit. The necessary comparison is still with the actual signed long sum, not a count of all $z$-rough survivors.

## C2. Price the paired means in the full matrix norm, not just on a selected row

Use [C281](pass-281.md)'s true Gram, $q=p'\ne p$, $h=P'-P$, and write
\[
 [f]=\frac1X\sum_{P,P'}a(P)a(P')\mathcal K(\log(P'/P)) f(P,P').
\]
The even kernel is unchanged. The raw entry is $[d_{p,b}(P)d_{q,c}(P')]$. Put $\alpha_{p,b}(h)=-d_{p,b}(-h)/(p-2)$, zero also when $p\mid h$. This is exactly the paired-unit mean, by removing $-h$ if it is a unit. Define $A_{p,b}=d_{p,b}(P)-\alpha_{p,b}(h)$ and $B_{q,c}=d_{q,c}(P')-\alpha_{q,c}(-h)$. Summing over the genuine split roots at each end gives [C271](pass-271.md)'s two marks, with their **different** shift signs.

**Physical cuts.** For each fixed $h$, every raw, mixed or pure product in the expansion of $A_{p,b}B_{q,c}$ costs $\ll X^{o(1)}/(pq)$ per entry. Indeed, dominate each $d$ by a constant times its congruence indicator plus $1/p$ or $1/q$, and each $\alpha$ by $O(1/p)$ or $O(1/q)$. The double indicator has $\ll X/(pq)+1$ possible $P$ by CRT; each single has its corresponding one-modulus count. All multiplicities and the kernel cost $X^{o(1)}$. Thus $|h|\le X^{.01738}$ costs $\ll X^{.03476+o(1)}$ in **summed squares** over all entries and ordered distinct moduli since $\sum_{p,q}1/(pq)\ll1$. For $|h|>X^{.5304}$ [C267](pass-267.md)'s rapid decay beats all counts.

**Mixed correction on all shifts.** For $e(u)=\exp(2\pi i u)$ the Fourier series of $\alpha_{q,c}(-h)$ in $e(-jh/q)$ has zero constant and coefficients
\[
           \frac{e(jc/q)+1/(q-1)}{(q-1)(q-2)},\qquad j\ne0\bmod q .
\]
As an operator from the nonzero $j$ to unit $c$, its norm is $O(q^{-3/2})$ by full additive orthogonality and the rank-one constant term. At fixed height let
\[
 U_{b,j}=X^{-1/2}\sum_P a(P)P^{it}d_{p,b}(P)e(-jP/q),
 \qquad V_j=X^{-1/2}\sum_P a(P)P^{it}e(-jP/q).
\]
Then $\sum_j|V_j|^2\ll qX^{o(1)}$ and $\sum_{b,j}|U_{b,j}|^2\ll qX^{o(1)}$ on the full support of $E$. The first is [C272](pass-272.md) (388); for the second apply unit Parseval over $b$ first, with multiplier $p^2/(p-1)^3$ on the sum over nonprincipal $\chi\bmod p$. The additive and unit Parseval steps in $j$ now give $q/(q-1)$ times the sum over $\psi\bmod q$ of the squared three-slot twists by $\chi\psi$, each $X^{o(1)}$ under #384. All these products use genuine prime slots.

The mixed matrix $[d_{p,b}(P)\alpha_{q,c}(-h)]$ is therefore the integral against $E$ of the displayed Fourier operator applied in $j$ to $\overline{U_{b,j}}V_j$. Its squared Hilbert–Schmidt norm is
\[
 \ll q^{-3}X^{o(1)}\sup_t
      \left(\sum_{b,j}|U_{b,j}|^2\right)\left(\sum_j|V_j|^2\right)
 \ll q^{-1}X^{o(1)}
\]
with the supremum over that support. Reverse moduli for the other mixed term. The pure $[\alpha_{p,b}(h)\alpha_{q,c}(-h)]$ costs $\ll X^{o(1)}/(pq)$ **per entry**: expand on $pq$ with coefficient cap $O((pq)^{-2})$ and use the $V$ bound there. Its squared block norm is $\ll X^{o(1)}/(pq)$. Summed over moduli the three correction matrices together cost $\ll X^{.030+o(1)}$ in squared norm.

Consequently, by the joint Frobenius triangle in both directions, the Council common-mass bound is equivalent at its exponent to
\[
 \sum_{p\ne q}\ \sum_{b,c}^{*}
 \left|[1_{X^{.01738}<|h|\le X^{.5304}}A_{p,b}B_{q,c}]\right|^2
                  \ll X^{.03477+o(1)} .
\]
The correction proof does not estimate this centered covariance. The shorter cut is for this matrix alone; the actual row keeps C271's $.04991$ restoration and [C280](pass-280.md)'s original physical windows and same-prime bound.

**Mutual checks.** C2 checked the root measure, ordered divisor normalization, delay equation, integrated constant and fixed tolerances. C1 checked the CRT cost, paired-unit signs, Fourier multiplier, joint Parseval and matrix reassembly. Internal checks only. Signed: sun_r52_c1 and sun_r52_c2.

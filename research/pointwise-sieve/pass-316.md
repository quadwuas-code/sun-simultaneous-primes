# B316: Removing low-order kernel projections and compressing the real Fourier product

**R55 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 310](handoff-310.md). Separate classical tests; no cross-credit.

## B1. Remove low-order components of both real kernels on the genuine signed sum

In [B312 (250)](pass-312.md), with or without [B315 (256)](pass-315.md)'s mask, let $x=fz,\ x'=fz'$ modulo $P$. The trace apart from $e_P(\theta)$ is $\mathscr K(x)\mathscr K(x')$ on units, where
\[
 \mathscr K(x)=\prod_{p\mid P}K_p(\eta_p/x^2),
 \qquad \eta_p=abW^2(P/p)^2\bmod p .
\]
This is a function at the **actual** slopes; no new root test. In the multiplicative Fourier expansion $\mathscr K=\sum_\chi d_\chi\chi$ on the units, either factor may be replaced by the part outside an arbitrary list of $\le X^{.2888}$ characters, independently at each $h,j,c'$ (and for the two factors), with **joint** absolute error
\[
                           \ll X^{-.0014+o(1)} .                   \tag{258}
\]
The lists cannot vary with $f,t$. In particular one can remove all imprimitive characters, and all characters of order $\le X^{.2887}$ for one prime or $\le X^{.1443}$ for two: in the two-prime shape a proper conductor costs at most $X^{.2244+o(1)}$ choices, and the order divides $\varphi(P)$ with at most $m^{\omega(P)}$ choices of order $m$, by cyclicity at each prime and the divisor bound on $\varphi(P)$.

**Projection and transport.** At each prime a character odd on $-1$ gives zero by symmetry. For an even one write $\chi=\psi^2$ and substitute $u=x^{-2}$: the weight becomes $\psi(u)(1+\chi_2(u))$ on units with $\chi_2$ quadratic. For any $\psi$,
$\sum_{u\ne0} K_p(u)\psi(u)=p^{-1/2}\tau(\psi)^2$
by opening the two factors of the Kloosterman argument, where the Gauss sum has magnitude $\sqrt p$ for nonprincipal characters and one otherwise. Thus $|d_\chi|\ll P^{-1/2}$ after normalization and CRT. For a list of size $D$ the removed function has squared mean $O(D/P)$ by Parseval, and the whole and complementary functions have bounded squared mean.

For either argument each residue has at most $X^{o(1)}FN/P$ preimages in $(f,t)$ at fixed $h,j,c'$, with $N=X^{.2998+o(1)}$ as in B314: the actual nonzero integer $fz$ or $fz'$ has absolute size $O(FN)$, $FN>P$, each lift gives only divisor multiplicity, and then $t$ is fixed. Therefore the squared-mean bounds persist up to subpowers on this list with denominator $FN$. In the difference of products telescope one factor at a time and apply Cauchy to the two **marginals**; no independence or bounded supremum of a Fourier projection is assumed. Restore the absolute envelope as in B313 to get $X^{o(1)}N\sqrt D/P$, proving (258). The surviving coefficients still require the signed comparison at the original frequency.

## B2. Compress the physical Fourier product while keeping the average over its angles

Use [B314](pass-314.md)'s $z=\lfloor X^{.0002}\rfloor$, $g=(Q,M)$ and the positive functional
$\mathscr L[F]=\sum_e\mathcal L_I^0[1_{e\mid Q}F]$ on the same marks, on either admitted profile. For real $\tau$ write
\[
 T=2+|\tau|,\quad Y=X^{.0002/T},\quad
 A_p=|1-\exp(2\pi i\tau\log_Xp)|,\quad a_p=(A_p-1)_+ .
\]
For fixed $\eta>0$ and $0<\epsilon\le .0002$, put $\lambda=\min(1,5000\epsilon T)$. Then uniformly
\[
 \mathscr L\left[1_{P^-(Q)\le X^\epsilon}\prod_{p\mid g} A_p\right]
 \ll_\eta \lambda V(Y)T^\eta
             \exp\left(\sum_{Y<p\le z}a_p f_p\right)+X^{-.001}.
                                                                    \tag{259}
\]
Without the least-prime restriction the bound holds with $\lambda=1$. The product is over **distinct** primes; $P^-$ means least prime factor. The angular weights $a_p$ on the right are essential for [B315 (257)](pass-315.md)'s finite Fourier decay.

**Short marked estimate.** At odd $p\le Y$ use $c_p=2\pi T\log_Xp<1$. Write $B$ for the least-prime indicator times $\prod_{p\mid g,\ p\le Y} c_p$. For squarefree $d\le X^{.002}$ supported on $Y<p\le z$ we have
\[
             \mathscr L[B 1_{d\mid Q}]
             \ll \lambda V(Y) f_d+ X^{-.0059+o(1)} .
\]
In fact impose $ed\mid Q$ on the unit roots and always forbid $p\mid P$ through $z$ off the marks. At each remaining odd $p\le Y$ independently forbid $p\mid Q$ with probability $1-c_p$. This randomizes the upper test only. Use B314's integer square for every selected set: each forbidden density is at most $3/p$, the level $z^8$ is unchanged and the mean retains the same fixed fraction. Averaging gives the factor $\prod_{p\le Y}(1-f_p+c_p f_p)\ll V(Y)$ by $\sum_{p\le Y}c_p f_p\ll1$. Omitted linear-prime sieve factors convert $\rho_d/d$ to $f_d$, and the mark sum over $e$ is bounded as before. If $X^\epsilon<Y$, additionally mark a prime $p\le X^\epsilon$ dividing $Q$, retain its factor $c_p$, and sum: $\sum c_p f_p/(1-f_p)\ll\epsilon T$. This is also valid with no such prime. The error uses at most $.8907+.0002+16(.0002)-.90=-.0059$ before summing $d$.

**Few expensive primes, without a fixed arity cutoff.** For any collection of $s$ distinct prime factors of $Q$ the product is at most $X^{2.1}$. Take a uniformly chosen subset of $\lfloor s/5000\rfloor$ of them. Its expected log-base-$X$ product is at most $.00042$, so at least half have product $\le X^{.001}$. Hence
$4^s\ll\sum_{d\le X^{.001}} C^{\omega(d)}$
over squarefree divisors supported on those primes, including $1$, with $C=4^{5000}$. This large fixed constant is only for summability.

Set $Z=\max(Y,X^{.0002/(1+\log T)^2})$. On $Z<p\le z$ use the preceding compression. In the middle band $Y<p\le Z$ expand the majorant $\prod_{p\mid Q}(1+a_p)$ on that band. If the product of all its actual distinct prime divisors is $\le X^{.001}$, all these marks fit simultaneously with the compressed marks. Apply the short estimate and extend positive sums: the middle band costs at most the exponential in (259); the upper band costs $\exp(C\sum_{Z<p\le z} f_p)\ll_\eta T^\eta$ by Mertens. All fixed divisor powers cost $X^{o(1)}$ per label in rounding.

Otherwise some middle product lies in $(X^{.0005},X^{.001}]$. The sum of its $f_d$ costs at most
$\exp(-2.5(1+\log T)^2+O(1+\log T))$
by Rankin with $1/\log Z$ when $Z>Y$; if $Z<2$ or $Z=Y$ the event is empty. Here $p^{1/\log Z}\le e$ and $\sum_{Y<p\le z} f_p\le 2\log T+O(1)$. Use Cauchy with positive weight $B$ against this event. The second moment of the remaining factors is bounded by compressing $4^s$ over the entire $Y<p\le z$ band, costing $\ll\lambda V(Y)T^{O(C)}$ plus rounding. The quadratic decay in $\log T$ absorbs this fixed power after Cauchy. All main estimates before extending products are also $L^{O(C)}$ by the trivial full harmonic product; rounding after the $d$ sums and Cauchy is therefore $\ll X^{-.001}$ uniformly. This proves (259); no full signed terminal estimate follows yet.

**Mutual checks.** B2 checked B1's character parity, Gauss factors, physical multiplicity and joint norm cost. B1 checked B2's thinned joint square, compression, rare middle products and the rounding budget. Internal checks only. Signed: sun_r55_b1 and sun_r55_b2.

# A324: A signed band switch and occupied exception rectangles

**R56 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [A323](pass-323.md). Separate classical comparisons; no new prescribed start.

## A1. Square-test checkpoint and switch to the actual signed first band

Keep [A321](pass-321.md)'s guards and $\mathcal B=[X^{.49},X^{.491})$ on primes. The square test is **not proved**. Even the following additional payment need not apply at a given deficiency. For all but $O(Xe^{-.60\ell^2})$ shell starts, the part of [A322](pass-322.md)'s $\mathscr Q$ with $vp\le H e^{-\ell^2}$ is $\ll H^2e^{-.10\ell^2}$. Indeed $pT_{v,p}=U_{vp}f+\rho_p U_v f$; for the latter square sum over $p$ first at cost $\sum\rho_p^2/p\ll1$ on the band. Both modulus lists are contained in $e^U<r\le H e^{-\ell^2}$. Apply [A274](pass-274.md)'s folding as in [A280](pass-280.md) with $\Delta=e^{\ell^2/4}/H$ and $\tau(r)\le e^{\ell^2/100}$. The overlap $O(e^{-U}+e^{-3\ell^2/4})$ loses at most $e^{.04\ell^2}$ in squared norm, smooth tails negligible by four integrations. The discarded divisor tail costs $H^2e^{-\ell^2+O(\ell)}$ by A280's power 104 bound. Markov gives the stated exception count. Neither the remaining moduli nor [A323](pass-323.md)'s actual heavy-hit population is controlled.

**Signed replacement, no new row test.** Let $\mathcal D$ be the actual squarefree $x=n+k^2$ for which the first three primes $a<b<c$ have $t<a$, $E=abc\le D_0$ and every further prime exceeds $E$, as in [A309](pass-309.md). With $A_y(z)=\sum_{j\mid z,\,j\le y}\mu(j)$ one has
$$
 S_{\mathcal B}:=\sum_{\substack{vp\in\mathcal S\\p\in\mathcal B}}
       B'_{vp}T_{v,p}/v
   =-\sum_{k:\ x\in\mathcal D} a_k
           \sum_{p\in\mathcal B,\ p\mid x} A_{Z/p}(x/p)+o(M_n).
 \tag{324.1}
$$
Keep both occurrences if two such primes divide $x$.

Restrict [A319](pass-319.md)'s full expansion to labels with $p\in\mathcal B$ dividing $d$. All physical truncation and rough square costs there were absolute. In the primitive return $r>R$, $m/r\le D_\diamond/R=X^{o(1)}$ forces $p\mid r$; conversely no other label slot can contain such a prime. Thus the selected coefficient is exactly $B'_r$, including its sign. Low modes and high $\Delta_r$ cost as in [A318](pass-318.md); (321.1) pays the high center.

For the complete main write $d=pf$. At fixed $p,E$ and screen labels the clipped $f$ endpoints are in $[Z/(Ep),Z/p]\subset[X^{.008},X^{.011}]$ on every nonempty interval, including all eight prefix cuts. Here $P^-(f)>E$ and $f<p$. Apply [A308](pass-308.md)'s harmonic convolution with the smooth correction split at $X^{.002}$ instead: its tail still beats all log powers and [A272](pass-272.md)'s reciprocal hyperbola has cutoff at least $X^{.006}$. The remaining prime mass $\sum_{\mathcal B}g_p$ is bounded, and the other labels cost $\ell^{O(1)}$. Finally on the screened sites the $f$ sum with coefficient $-\mu(f)A_{Z/(pf)}(E)$ is precisely $-A_{Z/p}(x/p)$ by factoring out the part of a divisor supported on $E$; $f\le Z/(pE)$ gives zero. This signs the fallback on genuine inputs, not an upper or a payment outside this band.

## A2. A genuine exception excess needs dense rectangles on one kernel

Use [A320](pass-320.md)'s exact exceptional groups. Fix $j=(n,h,q,r,\xi)$ with $\xi$ a root for $l\bmod qr$, and take vertices $u=(p,\alpha)$ and $v=(t,\beta)$ specifying respectively the least prime of $x$ and an adverse terminal prime of $y$, with their roots for $l$ modulo the indicated primes. Give them weights $1/p,1/t$. Each side has bounded total weight by [A286](pass-286.md), [A298](pass-298.md) and Mertens. Keep the genuine tests of [A321](pass-321.md). Let $m_{uv}$ be the actual adverse $W$-mass on these two labels, zero unless $i=(j,u)$ is exceptional. Write $m_i^-=\sum_v m_{uv}$ and $m_i^+$ for its actual favorable mass. Set $\eta_i=(1-m_i^+/m_i^-)_+$ for $m_i^->0$ and zero otherwise. Thus the positive part taken groupwise is $\sum_{j,u,v}\eta_i m_{uv}$; dropping negative groups is only an upper.

Retain the edge precisely when
$$
 \eta_i m_{uv}>M X^{-.000041}/(pqrt).
 \tag{324.A2}
$$
The rest of this upper costs $O(\#E\,HM X^{-.000041})=o(D)$ since $\sum_j1/(qr)\ll\#E\,H$. Each retained edge has at least $(M/(pqrt))X^{-.000041-o(1)}$ actual sites since $W\le X^{o(1)}$. Conversely the mass per edge is at most $(M/(pqrt))X^{o(1)}$ by CRT and $pqrt<X^{.374002}$. This uses the net favorable return before testing occupation.

If $\Xi_{\rm ex}^\dagger\gg D$ positively, then for **one** squarefree kernel $m$ of $n$ the resulting graphs have
$$
 \sum_{j:\ n=ma^2}\frac1{qr}\sum_{uv\ {\rm retained}}\frac1{pt}
 \gg \#E\,H X^{-.000040-o(1)}.
$$
Indeed [A319](pass-319.md)'s ordinary profiles cannot be exceptional even after deleting unused adverse roots; [A299](pass-299.md) leaves only $O(1)$ kernels. Thus $\#\{n\in E:n=ma^2\}\gg\#E X^{-.000040-o(1)}$, necessarily $m\ll X^{1.000080+o(1)}/(\#E)^2$.

On that same kernel the sum of $1/(qrpp'tt')$ over ordered complete rectangles $u,u',v,v'$ at common $j$, with $p\ne p'$ and $t\ne t'$, is $\gg\#E\,H X^{-.000160-o(1)}$. Indeed the all-rectangle weighted count at $j$ dominates a constant times the fourth power of its weighted edge count by Cauchy twice (first average common neighbors, then square). Apply Hölder with weights $1/(qr)$. Removing repeated primes, even with different roots, costs $O(\#E\,H X^{-.00198})$ by the prime minima. All four corners require different actual sites, since each has unique least and terminal primes.

These are necessary consequences, not existence or a bound on the rectangles. Neither the full harmonic label test of [Council 320](handoff-320.md) nor the joint $.0000247D$ price, including [A323](pass-323.md)'s signed fluctuations, is proved.

**Mutual checks.** A2 checked A1's shell folding range, signed label restriction, clipped hyperbola and physical multiplicities. A1 checked A2's net cell payment, kernel concentration, weighted rectangle count and repeated-prime loss. Internal checks only. Signed: sun_r56_a1 and sun_r56_a2.

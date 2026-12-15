# A124: Sharpen the coupled-square floor and prove reflected excesses on two windows

## A1. A sharp new floor for coupled positive squares

There is extra room in [A070](pass-070.md)'s positive-weight test, because [A107 (2)](pass-107.md) proved a stronger mixed distribution estimate later. In the **same** full square box retain A070's squarefree, small-prime-presieved two-composite count $C(F)$ and independent model price
$$
 K(F)=1+T^2\|F\|^2-T\|F(0,\cdot)\|^2-T\|F(\cdot,0)\|^2,\qquad T=LV_w .
$$
Here $F=\sum_{e\mid P,d\mid Q}\lambda_{ed}$ as there, with $\lambda_{11}=1$, $|\lambda_{ed}|\le L^{10}$ and indices squarefree on primes $>w=L^{4000}$. Keep A070's **two axis** lcm budgets. Enlarge its mixed condition to
$$
            [e,e']^{3/2}[d,d']\le Y^{1-\epsilon}                       \tag{A}
$$
for every two supported indices, including equal ones. The norm lcm is to the **first** power. For each fixed slack $\epsilon>0$ we have
$$
 \boxed{C(F)=x-1+K(F)+o(1+T^2\|F\|^2),\qquad
        \liminf K(F)\ge23+6\log3=29.59167\ldots .}                     \tag{1}
$$
The floor is sharp as an infimum of limiting prices allowing arbitrarily small fixed slack. This improves 35 in the old, smaller class, not by contradicting A070 but by using a new region of genuine divisors.

**What this changes.** Choose the fixed parameters below so the limiting price is $<29.60$. Then $\liminf C(F)\ge28.88$ would give $\liminf x>.28$ and hence the **original unweighted** $63.23$ target by [A121](pass-121.md). Equivalently the [A123](pass-123.md) positive pattern mass is $C(F)+1-K(F)+o(1)$ on this choice. The price improvement is not itself a lower bound of $28.88$: even at the sharp infimum the calibrated zero-hit cost is about $28.59$.

### Transfer at the enlarged mixed level

Write $E=[e,e']$, $D=[d,d']$. In A070's square expansion the discrepancy for each distinct lcm pair is $O(Y^{o(1)}\sqrt E)$ by A107 (2) at one position: an intersection of a norm condition and a linear condition at the same prime costs only points, and a pure norm line keeps its Fourier restriction. Grouping the coefficients for that lcm pair costs divisor powers and logarithms. Sum over $E^{3/2}D\le Y^{1-\epsilon}$ to get $O(Y^{1-\epsilon+o(1)})$. Here the small-prime truncations have $Y^{o(1)}$ modulus cost and smooth box edges can use [A114](pass-114.md)'s logarithmic transitions. A070's two contractions, small-prime Bonferroni, independent-model coupling and squarefree deletion are unchanged. This proves the first assertion.

### Gain from an entire corner, not one extra rectangle

Let $H_s=H_{P,s},J_t=H_{Q,t}$ be [A069](pass-069.md)'s normalized sums through $Y^s,Y^t$ in the respective variables. They equal one at zero hits. For $s\le s'$,
$$
 \langle H_s,H_{s'}\rangle=\|H_{s'}\|^2=1/G_P(Y^{s'})\sim1/(Ts')
$$
and similarly for $J$. Use grids from $a=1/6$ to $1/3$ and $b=1/8$ to $1/2$, with respective nodes $s_i,t_j$ and mesh at most $\delta$. Put $D_i=H_{s_{i-1}}-H_{s_i}$, $E_j=J_{t_{j-1}}-J_{t_j}$. Consider the **model** root
$$
 F_\delta= H_a J_b-\sum_{1.5s_i+t_j<.5}D_i E_j .
$$
The increment products are orthogonal, and the inner product with $H_a J_b$ equals each increment product's own squared norm. They disappear on both contracted axes. Hence the gain from 35 is
$$
 \sum_{1.5s_i+t_j<.5}
   (1/s_{i-1}-1/s_i)(1/t_{j-1}-1/t_j)+o_\delta(1)
 \ \longrightarrow\
 \int_{1/6}^{1/4}\frac{8-1/(.5-1.5s)}{s^2}\,ds=12-6\log3 .
$$
Take $Y\to\infty$ first. For physical choices take a sufficiently fine **fixed** grid and move just its starting nodes slightly below $a,b$; keep the same selected cells. Continuity preserves the limiting price up to any requested tolerance. The axes then have strict slack and every term has $e^{3/2}d\le Y^{.5-\epsilon'}$ for some fixed $\epsilon'>0$, giving (A). The coefficients are bounded by a grid-dependent constant since those of each $H,J$ have modulus at most one.

### Why no other short square in the new class can do better

Use the orthonormal divisor basis of A070, with evaluation coefficients $\sqrt{h_P(e)h_Q(d)}$ at no hits. A070's overlap argument under (A) gives exponentially small in $L$ total evaluation **squared** weight for the supported pairs with $e^{3/2}d>Y^{1/2}$: every two satisfy $(e,e')^{3/2}(d,d')>Y^\epsilon$. The same argument on one coordinate makes the projected sets $e>Y^{1/3}$ and $d>Y^{1/2}$ negligible in their respective one-variable weights. The contracted high tails $e>Y^a$ in $F(\cdot,0)$ and $d>Y^b$ in $F(0,\cdot)$ are negligible by the old axis budgets. All support statements hold after passage to the basis because the change only takes divisors, with contraction performed first for the axis claims.

Write $R=F-F_\delta$. The model root adds nothing to any of these high sets. As in A070 (3), Cauchy gives
$$
 \|R(0,\cdot)\|^2\le(1/3+o(1))T\|R\|^2,\qquad
 \|R(\cdot,0)\|^2\le(1/2+o(1))T\|R\|^2 .
$$
Thus the quadratic cost of adding $R$ is at least $(1/6-o(1))T^2\|R\|^2$. Cross terms on the contracted axes are negligible: for example pairing $H_a$ with $R(\cdot,0)$ gives the evaluation restricted to $e\le Y^a$, divided by $G_P(Y^a)$, and the total evaluation is zero.

For $s\ge a,t\ge b$ with $1.5s+t\ge.5$ the pairing of $H_sJ_t$ with $R$ is $O(Y^{-c}\|R\|)$ for some $c>0$. Indeed the evaluation on the lower-left rectangle equals the full evaluation minus the two contracted tails plus the high-high tail; the latter has $e^{3/2}d>Y^{1/2}$. Cauchy with the preceding small weights proves the claim. Telescope **all** grid cells in $F_\delta$ and put back the omitted ones. The full telescope leaves
$$
 H_{1/3}J_b+H_aJ_{1/2}-H_{1/3}J_{1/2},
$$
all covered by this pairing bound. So is every omitted cell whose lower-left corner is on or above the line. The remaining cells intersect the line; by orthogonality their summed squared norm times $T^2$ is $O(\delta)+o_\delta(1)$, the mass of a strip of width $O(\delta)$ under $ds\,dt/(s^2t^2)$. The remaining cross term is therefore $O(\sqrt\delta)T\|R\|+o_\delta(T\|R\|)$. Absorb it in the quadratic cost to lose $O(\delta)+o_\delta(1)$, then let $\delta\downarrow0$. This proves sharpness. The argument cannot by itself control the physical composite excess above the calibrated price.

## A2. A positive same-start excess on two shorter windows, with exceptions

The centered reflected readout of [A122](pass-122.md) can be positive *at its true scale*, not just calibrated against an unknown main term. Here the offsets are much smaller than the middle third. The two following lower bounds import different genuine-pair results, not vice versa. In particular the exceptional starts and the cited preprint dependencies of those results remain.

Take $X<n\le2X$, $L=\log X$. Let $H$ be either of the two lengths below. Use **single** marks $m(k),B$ of A122 on $H^{.24}<\ell\le H^{.36}$ instead of its original band. For $r\le\exp(L^{.109})$, $j\bmod r$ and any $J\subset(0,3H]$ an interval, put
$$
 T_{p,r,j}(J)=\sum_{\substack{k\in J,\ k\equiv j\bmod r\\k\equiv n\bmod p}}
 d(k)(m(k)-B),\qquad \mathcal T_{r,j}(J)=
 \sum_{\substack{p\le H^{.001}\ {\rm prime}\\p\nmid2rn(n+1)}}T_{p,r,j}(J).
$$
As before $d(k)=C(-k)-C(k)$ reads just double-composite bits here. On every column $n-k>p$ and $p\mid n-k$.

* **Short.** Fix $.0475<\eta\le.053$, $H=\lfloor X^\eta\rfloor$. Off the $O_\eta(X\exp(-c_\eta L^u))$ exceptional scale in [B122 (B)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ab4b0994f75a357741a2187ba00b78438505bebe/research/pointwise-sieve/pass-122.md), simultaneously on all the above $r$ and all legal $j$ (both outputs units), for $J\subset(0,H]$, $|J|\ge H\exp(-L^{.110})$,
$$
 \boxed{\mathcal T_{r,j}(J)\ \ge\ .005\,(\log L)\, U_*(J,r,j).}          \tag{2}
$$
Here $U_*$ is the **joint** corrected scale in [B118 (B)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ab4b0994f75a357741a2187ba00b78438505bebe/research/pointwise-sieve/pass-118.md), even on a doubly suppressed class.
* **Long.** For $H=\lceil X^{.52501}\rceil$, $J=(2H,2.1H]$, every fixed $A>0$ and every interval of $D\ge X^{.65627}$ consecutive starts in the shell, outside $O_A(DL^{-A})$ of its starts,
$$
 \boxed{\mathcal T_{1,0}(J)\gg_A H/L^2.}                               \tag{3}
$$
The $\log L$ amplification here pays for the $\log L$ in the denominator of the genuine-pair lower of [C121–122](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c9aacee47a4424f7d1157f97e130568bf595f405/research/factor-geometry/pass-122.md).

### An inverse-fiber estimate that needs no prime distribution

Write $N_{p,r,j}(J)$ for the genuine hits on the two stated congruences. In *every* interval of $D\ge H^{.42}$ starts, outside $O(D H^{-.03})$ of them, we have $B>.4$ and simultaneously
$$
  \sum_p\max_{J\subset(0,3H]}|T_{p,r,j}(J)-B N_{p,r,j}(J)|\le H^{.95} \tag{4}
$$
for all stated $r,j$ (the sum uses their column primes). This is a local power estimate for the **calibration**, not for the lower bounds.

Indeed $B=\log(3/2)+o(1)+\sum_\ell(\frac{-n}{\ell})/\ell$ by Mertens, since anomalous primes dividing $2n(n+1)$ cost $O(L H^{-.24})$. The latter sum has mean square $\ll H^{-.24}+H^{.36}\log H/D$ by completing the off-diagonal primitive characters as in [A123](pass-123.md). Thus the $B$ assertion follows.

For (4) split longer start intervals into pieces of lengths $D$ between $H^{.42}$ and $2H$, reusing $D$ locally. All possible $P=n+k$ on the piece lie in a common interval $\mathcal I$ of length $O(H)$. Write $a(P)$ for the prime indicator; the next bound works for arbitrary one-bounded coefficients supported on integers coprime to the marking primes. Fix any $q\le H^{.002}$, including $pr$. For $\ell\asymp F$ in the band, $u\bmod q$ and unit $v\bmod\ell$, write
$$
 E_{\ell,u,v}=\max_{K\subset\mathcal I}
 \left|\sum_{\substack{P\in K\\P\equiv u\bmod q}}
 a(P)\left(1_{P\equiv v\bmod\ell}-\frac1{\ell-1}\right)\right|
$$
over intervals $K$. Then
$$
            \sum_{\ell,u,v} E_{\ell,u,v}^2\ll
        (\log H)^2 \frac{H+F^2}F H .
$$
First take one dyadic subinterval. Parseval on units gives $1/(\ell-1)$ times the sum of squares on nonprincipal characters, all primitive. Apply the multiplicative large sieve as in A122 to the restricted coefficients for each $u$, and sum their energies. A general interval uses at most two dyadic pieces per level. Cauchy costs one logarithm, and disjoint energies within each level cost the other after summing levels. The large sieve uses the **length** of the translated support, not its right endpoint.

A122 identifies the residual in (4) with the linear-prime discrepancy on the marked roots. For fixed $\ell,v$, the equation $(v-n)^2+n=0\bmod\ell$ has at most two solutions in $n$; hence each $E_{\ell,u,v}$ occurs for $O(D/F)$ starts, even allowing *all* $u$. There are $O(q F^2)$ entries. Cauchy bounds their total cost over starts by
$$
       \ll (D/F)\sqrt{q F^2}\,H(\log H)/\sqrt F .
$$
The unrestricted sum over $q\le H^{.002}$ and dyadic bands costs $\ll D H^{.883+o(1)}$. For fixed $r$, the moduli $pr$ are distinct and the estimate allows all classes. Markov proves (4).

### How the two lower bounds enter

For (2), after (4) we can keep only $p\le\exp(L^{.109})$ not dividing the possible real conductor $w$ or $2rn(n+1)$. This omission is on the **nonnegative hit counts**. The combined class $b\bmod pr$ is legal and $pr\le\exp(L^{.110})$ eventually. Its joint multiplier is unchanged by CRT since $p\nmid w$. Removing its local factor from the product gives exactly
$$
          U_*(J,pr,b)=U_*(J,r,j)/(p-\nu_p)
$$
with $\nu_p$ as in A120. The retained reciprocal sum is at least $(.109-o(1))\log L$ by Mertens: primes dividing $2rn(n+1)w$ lose only $O(\log\log L)$ by splitting at $L$. Apply the simultaneous $.12$ of B122. Since $U_*\ge H X^{-o(1)}$ by its elementary local bounds and Siegel estimate, (4) is negligible and $.4(.12)(.109)>.005$.

For (3) set $z=H^{.001}$ and write $\omega_0(k)$ for the number of column primes dividing $n-k$. First, off $O_A(D L^{-A})$ starts,
$$
 S_z(n)=\prod_{p\le z}\frac{1-\nu_p/p}{(1-1/p)^2}\ll_A\log L.
$$
Indeed primes through $L^{A+5}$ cost this much by $\nu_p\ge1$. The remaining logarithm equals $-\sum_{L^{A+5}<p\le z}(\frac{-n}p)/p+o(1)$ uniformly, with the same anomalous-prime correction as before. Its character sum has mean square $\ll L^{-A-5}+z^2/D$ by CRT.

Select each column prime independently with probability $1/2$. For each fixed selection use [A120](pass-120.md)'s three-polynomial upper square with radius $H^{.01}$ on $p\mid PQ$ for $p\le z$, adding $p\mid n-k$ only for selected primes. The mean log index is $\le(4+o(1))\log z$, so the price is at most twice full survival, and rounding is $O(H^{.02+o(1)})$. Each selected prime multiplies survival by at most $1-1/p$. Averaging the selection gives
$$
 \sum_{\text{hits in }J}2^{-\omega_0(k)}
 \ll (H/L^2) S_z(n)(\log L/L)^{1/2}+O(H^{.02+o(1)})
$$
by Mertens, restoring primes dividing $2n(n+1)$ as in A120. Therefore hits with $\omega_0(k)\le(\log L)/2$ cost $o(H/(L^2\log L))$ on the good starts: the power of $L$ saved is $(1-\log 2)/2$ up to log-log factors. Apply C122's lower $\gg_A H/(L^2\log L)$ in each stated interval, count every remaining hit at least $(\log L)/2$ times, and apply (4). None of these bounds transports a positive sign to an arbitrary exceptional row or to the original middle third.

**Mutual checks.** A2 checked A107 intersections and transfer, A069 moment and contraction bounds, the high-high strip argument, telescoping and numerical quadrature of the gain. A1 checked the B118/B122 and C121/C122 scopes, quadratic inverse fibers, maximal character energy, joint CRT multiplier and random thinning savings. Both approve.

**Milestone 50/100 (+0).** The sharp floor does not give the composite lower. The reflected excesses are positive off exceptional sets on shorter windows, not on a specified exceptional start or in the middle third.

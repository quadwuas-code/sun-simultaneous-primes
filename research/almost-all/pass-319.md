# A319: Complement the oversized labels and test distant physical pairs

**R55 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [A318](pass-318.md). Separate classical comparisons; no new prescribed start.

## A1. Save one power of the log on the actual high-modulus tail

Keep [A318](pass-318.md)'s guarded short row, $b,E,d,R,D_0,w$ and primitive expansion. Fix $\kappa>2b-1$ instead of $2b$; take $\kappa_0>\max(\kappa,2b)$, $J=\log\ell$, $h=\lceil\kappa\ell/J\rceil$, $h_0=\lceil\kappa_0\ell/J\rceil$. In $C'_m$ use the signed weights
$$
 \mu(e)\mu(v)\mu(d) A_{Z/d}(E),\qquad m=Edve,
$$
with the old $E,d$ and disjoint squarefree products $v,e$ from $\mathcal P_E$ on primes above and at most $w$, respectively. Require
$$
 \omega(v)\le h_0,\qquad \omega(e)\le 2\lceil\ell\rceil,\qquad
 Edv\le (4X/R) E^{2+h}.
$$
Then (318.1) holds replacing $C,B,D_*$ by $C',B'$ and
$$
 D_\diamond=(4X/R)D_0^{2+h}w^{2\lceil\ell\rceil}
 \le H_s\exp((\kappa/4+o(1))\ell^5/J).
$$
The leading constant can thus approach $.5$ or $.25$ on the respective profiles; for $\log E=O(\ell^3J)$ the individual upper even has ratio $\exp(O(U))$ to $H_s$.

**Complement before unmasking.** Start from [A314](pass-314.md)'s pre-expansion expression on squarefree $x$ with $P^-(x)>w$. As there, the original product kills every smaller prime and the rough nonsquarefree cost is negligible. Expand only the primes above $w$, through order $h_0$ by A318's absolute truncation argument. On the *actual* omitted range $Edv>(4X/R)E^{2+h}$, let $u=x/(Edv)$. Multiply successive prime factors of $v$ until their product $\lambda$ first reaches $4X/(dR)>1$. This is possible, and for $s=v/\lambda$,
$$
 \lambda\le4XE/(dR),\quad s>E^h,\quad \omega(s)>h,\quad
 uEs=x/(d\lambda)\le R .
$$
This last product is squarefree and its three parts are disjoint. For fixed $k,u,E,s$ the remaining choices are at most $L^{o(1)}$: given $\lambda$, $d$ is forced, and for $\omega(x)\le C\ell$ there are at most $\sum_{i\le h_0}\binom{\lfloor C\ell\rfloor}{i}\le\exp(O(\ell\log J/J))$ choices. Discard $\omega(x)>C\ell$ first with $C$ large: all site multiplicities cost a fixed power of $2^{\omega(x)}$, and [A280](pass-280.md)'s smallest-third moment with one further power absorbs the tail by $2^{-C\ell}$.

Now $u\in H_s\exp([-O(\ell^5/J),O(\ell^5/J)])$ since $d>Z/E$ and $v\le D_0^{h_0}$. Apply A280 at $uEs$ with divisor-power multiplicities. Summing $g_u$ over this band costs $L^{b-1+o(1)}$ by [A289](pass-289.md)'s large-prime split: the enlarged log width is still $L^{o(1)}$. The $E$ mass is $\ell^{O(1)}$, and the $s$ mass is $\le L^{-\kappa+o(1)}$ by the factorial tail with prime mass $O(J)$. Thus the omitted list costs $\ll I L^{b-1-\kappa+o(1)}+o(M_n)=o(M_n)$ **absolutely**.

On the retained list remove squarefreeness while the rough screen is still in place, by A280's rough square count and moment as above. Expand the remaining small-prime screen through order $2\lceil\ell\rceil$. Any error requires at least one next-order label $e\mid x$: its event has arbitrarily small log-power mass by A280 at $e\le w^{2\lceil\ell\rceil+1}$ and the factorial with prime mass $O(J)$. Cauchy with the same moment pays even the expanded multiplicities. For fixed $E,v,e$ the new cutoff clips $d$ to an interval, so [A308](pass-308.md)'s signed prefix law still pays the complete mean. The rest is A318's primitive identity. The signed upper beyond $R$ is still open.

## A2. A one-sided long-pair test at the original fee scale

On the actual groups of [A318](pass-318.md), omit $\delta_i=0$. Let $a_i,b_i$ be the sums of $2/t$ over the listed split primes in $I_-,I_+$ respectively. Call a group regular when $b_i\ge2.9999 a_i$ and $b_i>0$. This includes [A299](pass-299.md)'s ordinary profiles eventually by its strict margins after omitting $p$ and the boundedly many $t\mid n$. Keep the **actual signed** contribution $\Xi_{\rm ex}$ on every other group, including any exceptional kernels not meeting this test.

Use the full frequency energy $S_i=\sum_{t,a\ne0}|A_i(a/t)|^2$ before any amplitude cut. By Cauchy and $\sum_{a\ne0}|C_t(a)|^2/t^2=2/t-4/t^2$, the ordinary contribution per unit length satisfies
$$
 \Xi_i/N_i\le -(b_i-a_i)\delta_i+\sqrt{(a_i+b_i)S_i}
 \le \frac{a_i+b_i}{4(b_i-a_i)}\frac{S_i}{\delta_i}
 \le .50002\,\frac{S_i}{\delta_i}.
$$
It matters that the favorable center is used **before** Cauchy is summed. This needs an energy price at scale $D$, not $D^2/(\#E\,HM)$, but with the actual division by $\delta_i$.

Write $l=l_0+Jj$ and $W_j=W(l)$ on each group. Put $B_i=\lfloor N_i X^{-.000041}\rfloor$, $K_i(s)=\sum_t(t1_{t\mid s}-1)$. Then
$$
 \Xi\le\Xi_{\rm ex}+.50002\mathcal F+o(D),\qquad
 \mathcal F=\sum_{i\ {\rm regular}}
 \frac1{N_i\delta_i}\sum_{|j-j'|>B_i}W_jW_{j'}K_i(j-j').
 \tag{319.A2}
$$
These are two actual pre-terminal sites with the same $n,h,p,q,r$ and root; all markers and both genuine linear primes on each site are retained. The kernel counts congruences of their **difference**, not two terminal hits.

**Why near pairs are paid even with sparse occupancy.** Fourier expansion of $N_i S_i/\delta_i$ gives the same expression on all pairs by $(t,J)=1$. Partition the index interval into blocks of length $B_i$ (last possibly shorter). Near pairs occur only in equal or adjacent blocks. On each such pair of blocks the kernel matrix has operator norm $\ll B_i+Y^2 L$ by the [A317](pass-317.md) Gram bound on their union. The sharp mask $1_{|j-j'|\le B_i}$ costs at most another $O(L)$: expand it on the cycle of length $4B_i$, valid throughout those blocks, with coefficient absolute sum $O(\log(2B_i))$ by geometric summation; each character twists rows and columns by unit phases. Hence the absolute value of the **summed** near contribution per group is
$$
 \ll \frac{L(B_i+Y^2 L)}{N_i\delta_i}\sum_j W_j^2
 \ll N_i X^{-.000041+o(1)} .
$$
Sum as in A318. This does not price the unsigned near list. For example $\mathcal F\le.000049D$ with $\Xi_{\rm ex}\le0$ would suffice since $.50002(.000049)<.0000248$ and [A302](pass-302.md)'s $\mathcal E=o(D)$. Neither estimate is proved.

**Mutual checks.** A2 checked A1's complement cutoff, sublog multiplicity, thin-band cost and order of unmasking. A1 checked A2's center ratio, sharp near-pair projection, normalization and one-sided test. Internal checks only. Signed: sun_r55_a1 and sun_r55_a2.

# B186: The unmarked sector and a minor-frequency obstruction

**R36 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Both lanes use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. The selected divisor with no eligible mark costs less than .00044

In [B185 (71)](pass-185.md)'s **complement**, keep its original triangle, at least one prime factor of $Q$ in $(n^{.00125},n^{.08})$, and the stated order of limits. Partition the divisor statistic by the number of primes **of the selected divisor** at least $n^a$, $a=.08$. On #003 the contribution $Z_0$ with this number zero satisfies
$$
 \boxed{\limsup_{\epsilon\downarrow0}\limsup_{n\to\infty} Z_0<.00044.} \tag{73}
$$
This leaves a sufficient $.00066$ for all terms with eligible marks. A row can contribute to both groups; we have not paid that remaining bound.

Use the stop in B185 with top $v_0=.0025$, $v_j=\max(\epsilon,v_0/2^j)$ and $\delta=.07$. No forbidden gap in the sieve: after taking the positive part of each grouped difference we can drop the event defining the complement. With $v=v_j$, (72) becomes $2(a/v)f_hf_mf_{w'}/(.9999-\log_n M-2v)$ up to a vanishing error, by the same integer square. The selected part $h$ above $n^v$ has all primes $<n^a$, $r=\log_n h\in[.41,.531]$, and the absolute coefficient outside the tiny-prime difference is $k_0<.547$. The whole translated triangle difference is retained before taking any sign. At $j>0$ B185's oversize argument still applies: use $a/v$ in place of $b/v$ in both the sieve and the density upper (all the log variables now lie in $(v,a)$). The first fraction is $<8$, the tilted integrated differences cost $<1$ at $v\le.00125$, and the log insertion costs $<4\cdot10^6 a/v$ since $(1+e^2)\exp(2e^2\log 2)/.41<4\cdot10^6$. Thus $8\cdot4\cdot10^6\sum_{j>0}(a/v_j)^2 e^{-.07/v_j}<10^{-9}$, even allowing a clipped last step for $\epsilon<v_0/2$.

At the first level put $v=.0025$. The limiting density $F$ of the nonempty $h$ is the sum of the additive convolution powers of $1_{(v,a)}(r)/r$ divided by their factorials. Multiplying by $r$ singles out one exponent and gives
$$
 r F(r)=1_{(v,a)}(r)+\int_{r-a}^{r-v} F(x)\,dx,\qquad F(x)=0\ (x\le0).
$$
On $[.41,.531]$ use $F(r)\le.00407\exp(40(.48-r)_+)$ and $\int_{.48}^{.531} 2F(r)Y(r)/(.9999-2v-r)\,dr<.00000575$. To reproduce, take $N=40000$, $U_i=0$ for $i\le0$ and on each cell $[i/N,(i+1)/N)$ bound its density by $NU_i$, where
$$
 U_i=\left(1_{100\le i<3200}+\sum_{l=i-3200}^{i-100}U_l\right)/i
$$
rounded up to $10^{-18}$ each time. Use the upper cell endpoint for the reciprocal and rising triangle arm and the lower for the falling arm. The integral upper is below $.000005731$; the maximum of $NU_i/\exp(40(.48-(i+1)/N)_+)$ is below $.004046$ using even the degree-20 Taylor lower for the positive exponential.

The integral pays $m=1$. For $m>1$ the support forces $(.48-r)_+\le\log_n m$. Charge that exponential as a tilt $\theta=40v=.1$ in [B184 (70)](pass-184.md). Its constant for orders at least two may be taken as $52$: the same proof with $\lambda=1/\sqrt 2$ gives $34\exp(2\theta+(1/(2\lambda)+2\lambda)(e^\theta-1))<52$. The translated difference has integral zero, so either sign costs half its absolute integral. Combining, the first level costs at most
$$
 .547(32)\left(.00000575+\frac{.00407}{.9999-.531-.07-.005}
 (1.106 v\cdot.0625+52v^2\cdot5.17)\right)<.000436.
$$
This proves (73) on the actual prime rows, not by assuming independence of their factors.

## B2. A common minor quadratic frequency on three differenced inputs

Suppose [Council 185](handoff-185.md)'s aggregate target fails on a sequence. We give a necessary condition using only **polynomial losses** after [B172](pass-172.md)'s base estimate, avoiding a quantitative inverse theorem at threshold $1/d$. Work on a subsequence. Call a quantity large if it is at least $R^{-C}$ for some fixed $C$, negligible if $O_C(R^{-C})$ for every fixed $C$. Here $R=\exp(L^{.110})$, $L=\log X$, and $W=\exp(L^{.120})$.

On some tile let $G$ be cyclic of size $2N$, $N=\lceil100|J_Q|/2\rceil\asymp H^2$, using [B183](pass-183.md)'s convention at $r=1$. Take the one-bounded row mask $A$, linear prime $u$ and $f=f_{d,z}$ divided by a fixed sup bound, all extended by zero from their interval hulls. Allow a linear modulation on $A,u$ from the label. For some fixed $1\le t\le s_*-2$ from [B184](pass-184.md), choose $h^0,h^1\in G^t$ independently and put
$$
 [F]_h(x)=\prod_{\omega\in\{0,1\}^t}\mathcal C^{|\omega|}
                  F\big(x+\textstyle\sum_i h_i^{\omega_i}\big).
$$
There is a frequency map $\xi:G^t\longrightarrow\widehat G$ such that for a large fraction of these pairs
$$
 \boxed{\left|\mathbb E_{n\in G,\ k\in[H]}[A]_h(n)[u]_h(n+k)[f]_h(n-k)
                 e(\Xi(n+k^2))\right|\text{ is large},\quad
 \Xi=\sum_\omega(-1)^{|\omega|}\xi(h_1^{\omega_1},\ldots,h_t^{\omega_t}).}       \tag{B}
$$
For each fixed $B>0$ one may require $\|q\Xi\|>R^B/H^2$ for **all** integers $1\le q\le R^B$. Thus on a large fraction of intervals of length $H$ in the row partition, the three derivatives simultaneously have large local linear Fourier coefficients after twisting by quadratic phases of respective leading coefficients $-\Xi,\Xi/2,\Xi/2$. They need not be the original undifferenced inputs.

### Pass to the first large uniformity norm

Discard the tiles of [B172](pass-172.md) for linear output and saving $W^{-1}$ at negligible aggregate cost by boundedness. Some remaining tile has $|T_b|$ large, even before multiplying by $d$. Expand the label with Fourier mass one, absorbing a maximizing modulation via $k=P-n$. On $G$ take
$$
 D(x)=\mathbb E_{k\in[H]} A(x-k^2)u(x-k^2+k)f(x-k^2-k).
$$
It is supported on the padded output hull. Its correlation with the true quadratic prime is large, since the normalization change is bounded. Every Fourier coefficient is negligible by B172 (insert the partition over $d$ labels at cost $d$), so $\|D\|_{U^2(G)}$ is negligible by Parseval. But $\|D\|_{U^{s_*}(G)}$ is large. Indeed pair with $\overline D$, using Cauchy for a large lower bound, and apply [B184 (B1)](pass-184.md) at $r=1$. This gives a large norm on a parity class indexed modulo $N$, equal up to a fixed factor to the norm on $G$ of $D$ times that class indicator: the base and every increment must respect the class. The indicator costs one in Fourier mass, so the unrestricted norm is large too.

After passing to a subsequence, take the least $s=t+2$ with large norm, so $\|D\|_{U^{t+1}}$ is negligible. This selection is valid by choosing the least order large on **some** subsequence. By the cube identity and Fourier expansion of the last $U^2$, on a large set $\mathcal H\subset G^t$ in normalized measure,
$$
    \left|\mathbb E_x e((-1)^t\xi(h)x)
            \prod_\omega\mathcal C^{|\omega|}D(x+\omega\cdot h)\right|
                    \text{ is large}.                                \tag{B1}
$$
Choose a maximizing frequency on this set and set it to zero elsewhere.

### Transfer the differences and exclude major frequencies

Align (B1) by a one-bounded weight supported on $\mathcal H$. Open the all-ones vertex as the defining $k$ average. Apply Cauchy in all variables except $h_i$ successively for $i=1,\ldots,t$, removing the other cube vertices when their missing variable is reached. Every survivor is duplicated with conjugation. This gives (B) on a large fraction, conjugating the whole expression if $t$ is odd, since the resulting weight in the $2t$ parameters is bounded and supported where **all** corners lie in $\mathcal H$. This is the cyclic version of the dual-difference argument of [Peluse, Lemma 7.4](https://arxiv.org/pdf/1909.00309#page=43).

If a large fraction with all corners in $\mathcal H$ has $\|q\Xi\|\le R^B/H^2$ for some $q\le R^B$, then $\Xi$ takes only $O(R^{2B}+1)$ possible values there, since $|G|\asymp H^2$. Fix $h^1$ and one such value retaining a large fraction of $h^0$. On those $h^0$, $\xi(h^0)$ is a constant plus a sum of functions each missing a coordinate. Align (B1) just there. Every factor except the all-ones vertex misses one of $x,h_1^0,\ldots,h_t^0$: the alignment and selection miss $x$, each new modulation misses its own shift. Cauchy in the missing directions bounds this by $\|D\|_{U^{t+1}(G)}$, a contradiction. This excludes the indicated major part.

Finally partition $G$ into consecutive intervals of length $H$ (discard a last shorter piece). On any contributing chunk with large average, expand $1_{[H]}(k)$ on the range $|k|\le3H$ at cost $O(\log H)$ and use $P+M=2n$ as in [B167](pass-167.md), with local integer representatives around the chunk. Absorb $n+k^2=n-n^2+(P^2+M^2)/2$. The remaining integral is a product of three linear Fourier transforms at matched frequencies. If at every frequency one transform divided by $H$ is smaller than $\rho$, splitting by that transform and using Plancherel on the other two bounds the average by $O(\rho\log H)$. Thus all three are large together. This does not exclude minor-frequency alignment or prove the unrestricted label bound.

**Mutual checks.** B2 checked the stopping rule, no-gap sieve cost, integer mesh, tilted integral, signs and numerical bounds. B1 checked the parity-class norm, least-order selection, difference supports, frequency count, missing-coordinate Cauchy and matched Fourier tests. Internal review only. Signed: sun_r36_b1 and sun_r36_b2.

# B184: A numerical tilt for unbounded factor counts and a uniform two-input estimate per label

**R35 Persistent. Team B 45/100 (+0) on the every-start two-prime target.** B1's lemma is classical; its proposed application to [B182](pass-182.md) and B2's estimate use the [external #003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A numerical tilt for unbounded factor counts

Here is a classical lemma for the logarithmic integrals after a sieve upper. It quantifies [B182](pass-182.md)'s finite differences without requiring a bound on the number or sum of the small exponents. It is an estimate **after grouping** all selections of a given pattern, not on the sum of the absolute divisor terms. Let $Y$ be continuous compactly supported piecewise linear on $\mathbb R$, $V_0=\operatorname{Var}Y$, $V_1=\operatorname{Var}Y'$ including every jump. Put $\Delta_{\mathbf u}=\prod_i(1-\tau_{u_i})$ as there. For $0<\epsilon<b$ and $0\le\theta\le1$ set
$$
 E_l=\frac1{l!}\int_{[\epsilon,b]^l}\|\Delta_{\mathbf u}Y\|_{L^1(\mathbb R)}
                 \prod_{i=1}^l e^{\theta u_i/b}\frac{du_i}{u_i}.
$$
Uniformly in $\epsilon$,
$$
 \boxed{\displaystyle
 E_1\le e^\theta b V_0,\qquad \sum_{l\ge2}E_l\le C_\theta b^2 V_1,
 \qquad C_0=34,\quad C_\theta=20000\ (0<\theta\le1).}               \tag{70}
$$
The exponential version is for pricing an oversize product. A lower cutoff or a restriction on the full pattern can be imposed by discarding nonnegative terms. This is not yet an estimate on every physical row.

The single translation follows by integrating $|Y'|$. Use $Y=Y''*t_+$ for the rest, with $Y''$ a signed atomic measure of total variation $V_1$. Pin the least $s$ with measure $e^{\theta s/b}ds/s$; for remaining nonempty lists $R$ on $[s,b]$ use measure $d\mu(R)$ given by $\prod_{u\in R}e^{\theta u/b}du/u$ divided by the factorial of the list length. This disintegration includes the label count. Let $\lambda=1/\sqrt2$, $H=b/s$, $F_R=\Delta_{s,R} t_+$, supported on $[0,s+\sum_R u]$. Cauchy twice bounds $\int\|F_R\|_1d\mu$ by the square root of the product
$$
 \left(\int \lambda^{-|R|}(s+\textstyle\sum_R u)d\mu\right)
 \left(\int \lambda^{|R|}\|F_R\|_2^2 d\mu\right).
$$
For $\theta=0$ the first integral is at most $H^{1/\lambda}(s+(b-s)/\lambda)\le H^{1/\lambda} b/\lambda$, by restoring the empty list. The second, by Plancherel applied via the second derivative, is exactly
$$
 \frac1\pi\int_0^\infty\frac{|1-e^{its}|^2}{t^4}
 \left[\exp\left(2\lambda\int_s^b(1-\cos(tu))\frac{du}{u}\right)-1\right]dt .
$$
For $tb\le1$ the square bracket is at most $.51(tb)^2$. Otherwise it is at most $4.75\min(tb,H)^{2\lambda}$. Indeed below frequency one the inner integral costs at most $1/4$. Above one the negative cosine integral on any interval costs at most $8/(3\pi)$: retain the first negative hump met and pair subsequent alternating half-periods by decreasing weight; on the first possible hump about $\pi$, pair $\pi\pm x$ and bound the reciprocal sum by $8/(3\pi)$ before integrating $\cos x$ on $[0,\pi/2]$. Thus $1/4+8/(3\pi)<1.10$. Splitting at $1/b,1/s$ and using $|1-e^{its}|\le\min(ts,2)$ gives the second integral at most
$$
 \frac{.51+4.75((2\lambda-1)^{-1}+4/3)}\pi b^{2\lambda}s^{3-2\lambda}
       <6 b^{2\lambda}s^{3-2\lambda}.
$$
The product square root is at most $\sqrt{6/\lambda}\,b^2(s/b)^\sigma$ for $\sigma=(3-2\sqrt2)/2$. Integration costs $1/\sigma$, giving $34$.

For $\theta=1$ use $\int_s^b(e^{u/b}-1)du/u\le e-1$. The first integral increases by at most a factor $e\exp((e-1)/\lambda)$. In the second, if the untilted exponent is $x$, the increase $y$ has $0\le y\le\min((e-1)x,4\lambda(e-1))$. Hence $e^{x+y}-1\le e\,e^{4\lambda(e-1)}(e^x-1)$ by integrating the exponential on $[0,1]$ after scaling. Including the least-prime tilt gives the stated $20000$ by rounding up. The case of intermediate $\theta$ uses the same upper as $\theta=1$.

## B2. Uniform against both arbitrary bounded inputs, at the true scale of one label

Use [B182](pass-182.md)'s tiles and actual reflected extractor $f=f_{d,z}$ with fixed $z$. For every fixed $B,D>0$, outside tiles totalling $O(XW^{-D})$ starts,
$$
 \boxed{\displaystyle
 \sup_{\substack{r,b,\ |A|,|u|,|v|\le1}}
 r\left|\mathbb E_{n\in\mathcal T,\,k\in[H]}
     1_{k\equiv b\ (r)} A(n)u(n+k)f(n-k)v(n+k^2)\right|\le L^{-B}.}       \tag{B}
$$
Here $r$ runs through [B181](pass-181.md)-cheap positive integers (fixed defining constants), $b\bmod r$. In particular $r=d$ is allowed. Both companions can now be the literal prime indicators or the shared [B170](pass-170.md) residuals, with no structural condition. There is still just **one** label per test. An extra interval cutoff on $k$ costs $O(\log H)$ by cyclic Fourier expansion and $k=P-n$, hence can be included with the same conclusion by increasing $B$ first.

### Smooth each direction by concatenating two copies

Use [B183 (B)](pass-183.md) on general one-bounded inputs, with its notation $J,m,N,G,c,h,a_\omega,v_c$. We show that a lower $\delta$ there forces
$$
                 \max_c\|v_c\|_{U^{s_*}(G)}
                    \gg\delta^{C}(1+\log J)^{-C}                      \tag{B1}
$$
for absolute fixed $s_*,C$. Shrink $\delta$ by a bounded factor if necessary to assume $\delta\le1$. Fix a class $c$ retaining the average box lower. Apply [Kravitz-Kuca-Leng, Proposition 6.2](https://arxiv.org/pdf/2407.08636v3#page=43) once at order eight to $v_c$ on the entire group, doubling parameter one, indices $h$ uniform. Their box powers divided by $N$ agree with ours. We retain a lower $\rho\gg\delta^{O(1)}$ in the mean of a box power of fixed order $p$. Each direction multiset is now the difference of two copies of a single old direction at distinct independent index slots. Different new directions can share indices. The full-group direction stays uniform.

For any non-origin $\omega$, let $\mu_h$ be the probability law of $a_\omega t$ for $t$ uniform on $[J]$, all multiplicities retained. For independent $h,h'$ the relative density of the difference of two independent draws from $\mu_h*\widetilde\mu_{h'}$ has supremum at most
$$
 \sum_{\xi\in\widehat G}|\widehat\mu_h(\xi)|^2|\widehat\mu_{h'}(\xi)|^2
$$
by Fourier inversion; tildes reflect through zero and hats are probability transforms. Its expectation is
$$
 N\Pr\{a_\omega(h)(t-u)=a_\omega(h')(t'-u')\pmod N\}\ll 1+\log J .
$$
Indeed the four interval variables are independent. There is no wrap since each product is at most $3J^2$ in absolute value and $N>6J^2$ eventually. Each of $a_\omega$ and $t-u$ has maximum atom $O(1/J)$, the first by fixing two coordinates. Both products being zero costs $O(J^{-2})$. For nonzero products there are $O(J^2\log(2J))$ solutions to $ab=a'b'$ with all entries bounded by $3J$. Discard signs, write $(a,a')=g(i,i')$ with coprime $i,i'$, then $(b,b')=t_0(i',i)$. There are $O(j)$ choices with $\max(i,i')=j$ and $O((J/j)^2)$ choices of $g,t_0$. Since $N\asymp J^2$, this proves the estimate, including all degenerate directions.

By Markov and a union bound choose one index tuple with box power at least $\rho/2$ and each difference density $O_p((1+\log J)/\rho)$; the exceptional probability can be made $<\rho/4$. With this tuple fixed, the shifts are sampled independently. Take the absolute value after averaging over the base point, bound each shift density by its maximum, and apply Cauchy in the uniform shifts. The uniform average of the squared base mean is $\|v_c\|_{U^{p+1}(G)}^{2^{p+1}}$, by introducing one more uniform difference. This proves (B1) with $s_*=p+1$. No optimization of the order is needed.

### Test the dual against itself

For fixed $r,b,A,u$ take [B180](pass-180.md)'s dual $D$ with $r$ in the label and normalizing multiplier, leaving $f_{d,z}$ unchanged. It is $O_z(1)$ by counting the selected offsets. [B182 (B)](pass-182.md) holds unchanged: the additive expansion of the label still costs one, its phases are absorbed via $k=P-n$ and the multiplier $r$ is cheap. Explicitly, after that Fourier expansion, insert the partition of unity over the old $d$ labels. A reciprocal-cheap lower on a nilsequence test still gives one for an old $T_b$, since $rd$ is cheap. Thus only the same B182 polynomial base deletion is needed. In particular the estimate with order $s_*$ holds on every progression $J_Q\cap(c+m\mathbb Z)$ for $m=2r^2$. Zero extension on its index to $G$ can only decrease the interval norm: every contributing cube lifts to integer indices since each face parallelogram in an interval of length $<N/2$ lifts, and the normalizing indicator has cyclic norm at most one.

If (B) failed then $\mathbb E_{J_Q}|D|^2>L^{-2B}$ by Cauchy. In B183 take $w=1$, $v=\overline D/C_z$ and replace $f$ by $f/C_z$, for a common fixed bound $C_z\ge1$ for $f,D$. The left side becomes exactly $\mathbb E_{J_Q}|D|^2/C_z^2$. Hence (B1) contradicts B182 with a sufficiently large fixed log saving. This proves (B) without dividing any unquantified error by $r$. Summing the resulting upper over all $d$ possibilities with independent row masks would still cost $d$, larger than every log power. Thus the unrestricted rowwise maximum and the $X/W$ diagnostic of Council 170 are not claimed.

**Mutual checks.** B2 checked the least-variable factorial, support of the nonempty differences, cosine bound, Plancherel and the two tilt constants. B1 checked the concatenation, multiplicative energy, shift laws, coset norms, dual self-test and the label loss. Internal checks only. Signed: sun_r35_b1 and sun_r35_b2.

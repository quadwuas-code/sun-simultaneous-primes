# A176: Broad harmonic slots and a differenced lcm average

## A1. Broad harmonic slots recover the lost logarithm

Put $L=\log Y$. For all nonprincipal primitive $\chi$ of conductor $c\le Y^u$, $0<u\le1/3$ fixed, and $|t|\le Y^{.0124}$, let
$$
 D(\chi,t)=\sum_p b(\log_Y(p^r))\chi(p)^r p^{-r+irt},\qquad H=2u+.0125.
$$
Here $1\le r\le24$ is integral and the smooth weight $b$ is supported in $[a,1.1]$ with $.04\le a\le1.05$, bounded size and variation, and $j$th derivative $\ll_j L^{103j}$. For fixed $m\ge1$ with $ma>2.5H$, classically
$$
 \boxed{\displaystyle\sum_\chi\int_{|t|\le Y^{.0124}} |D(\chi,t)|^m\,dt\ll_m L^{-1}(\log L)^m.} \tag{1}
$$
Constants can depend on the strict margin and weight bounds. For $r\ge2$ the integer tail gives $D\ll Y^{-a/2}$, sufficient. For a singleton use [A159 (1b)](pass-159.md)'s Mellin shift with $b(\log_Y x)x^{-1+it}/\log x$ and $\Lambda$, at prime power cost $O(Y^{-a/2}L^2)$. The trivial zero costs $O(Y^{-a})$ and the line at $-1/2$ costs $O(Y^{-3a/2}L^C)$: in the log variable the shifted transform has this power times polynomial logarithms and inverse square decay in $1+|\Im s+t|$, by two integrations by parts. The same argument to high order kills zeros above $Y^{.0125}$ to any power.

A nontrivial zero $\beta+i\gamma$ contributes up to sign
$$
 \int b(x)x^{-1}e^{-(1-\beta)Lx}e^{iL(\gamma+t)x}\,dx
 \ll e^{-a(1-\beta)L} k(L(\gamma+t)),\quad
 k(v)=\min\{(1+|v|)^{-1}, L^{210}(1+|v|)^{-2}\}.
$$
Indeed the exponential amplitude is monotone, so the first integration needs only variation, and the second uses the derivative bounds. In particular $\|k\|_1\ll\log L$.

### Count clusters before taking the moment

In the bin $j\le L(1-\beta)<j+1$, each interval of ordinates of length $1/L$ centered at $v$ contains $O(j+1)$ zeros of a fixed character, with multiplicities. In fact take $\sigma=1+(j+1)/L$. Real parts in the completed logarithmic derivative give
$$
 \sum_\rho \frac{\sigma-\beta}{(\sigma-\beta)^2+(v-\gamma)^2}
 \ll \log(2c(2+|v|))+(\sigma-1)^{-1}\ll L
$$
for $|v|\le 2Y^{.0125}$ by the gamma factor and absolute Euler series bounded by $-\zeta'/\zeta(\sigma)$. Each indicated zero contributes $\gg L/(j+1)$. Thus the sum of the $k$ kernels of this bin for any $\chi,t$ is $\ll(j+1)\log L$, by grouping in these short intervals. Its integral summed over characters is $\ll N_j(\log L)/L$, with $N_j$ the total bin population below the height cutoff.

Interpolate these two bounds and sum over bins by Minkowski. After extracting $(\log L)L^{-1/m}$ it suffices that
$$
  \sum_j e^{-aj}(j+1)^{1-1/m} N_j^{1/m}\ll 1.
$$
Split bins at $\beta=.8,.5$. For $\beta>.8$, [Jutila (1.6) as in A174](https://arxiv.org/pdf/1906.07717#page=2) gives $N_j\ll\exp(2.1H(j+2))$ using cutoff $\max(.8,1-(j+2)/L)$. For $.5<\beta\le.8$, Montgomery (1.5) there gives $\ll L^{13}\exp(2.5H(j+2))$ with analogous cutoff, and for $\beta\le.5$ use $O(LY^H)$ by total count. These last two ranges have $j\ge.2L-1$, so the strict margin gives the claim. This proves (1), including $m=1$. The broad logarithmic support, rather than one fixed-ratio dyad at a time, is what gives the $1/L$ integration gain. The sharp inverse projection still needs assembly.

## A2. Difference the dual variable before averaging the physical lcm

Use the full [A174](pass-174.md) packet, $0<\epsilon<.01$, and [A172](pass-172.md)'s double-divisor test with $P=N_1N_2$. **Classically** for $X^{.462}\le P\le X^{.481+1.5\epsilon}$, the normalized price is
$$
 \boxed{\displaystyle \ll X^{o(1)}(KM)^{1/4}(P/B)^{3/4}.}              \tag{2}
$$
Even an absolute value per modulus pair, shift and detector frequency is allowed, taken **after** summing the dual frequencies. This saves at least $X^{.0005+o(1)}$ against $\delta$. The proof works also for $0<h\le D X^{.00001}$ at that extra factor.

Fix $h$, $g=(d,d')\mid h$, detector frequency $j\ne0$ and a carrier sign. Set
$$
 F=K|j|,\quad R'=P/g,\quad \ell=[d,d']\asymp R',\quad N=FR'/B.
$$
Here $R'\ge X^{.40698}$, $F\le X^{.375-\epsilon}$, $N\ge X^{.046}$ and $F/N^2\ge X^{.023-2\epsilon}$. Poisson on $n$ in the one compatible class modulo $\ell$, with $u=n/B$, gives the prefactor $B/\ell$ and a linear phase in the dual integer. As in [A172](pass-172.md) retain only the sign opposite $j$ and absolute dual integers $k\asymp N$. In turns the integral phase, up to an overall sign, is
$$
 F\left(\frac{x/X}{u}+tu+E_h(u)\right),\qquad
 t=\frac{k/N}{\ell/R'},\qquad E_h(u)=\pm\frac{\xi}{2\pi F}\log(1+h/(Bu)).
$$
On fixed compact positive ranges all derivatives of $E_h$ are $o(1)$ since $\xi h/B\ll X^{.031}$. The amplitude and its derivatives cost $X^{o(1)}$ by Schwartz decay, including the allowed log factors.

Write $\Phi(v,s)$ for the stationary value inside parentheses at $t=v/s$. The critical point is a smooth perturbation of $\sqrt{(x/X)/t}$ on the retained compact ranges (enlarge the $u$ range by fixed constants). Thus $\Phi$ differs from $2\sqrt{(x/X)v/s}$ by $o(1)$ in every fixed smooth norm. In particular $\partial_s\partial_v^2\Phi$ has constant sign and magnitude $\asymp1$. Uniform stationary phase gives the dual sum, before the prefactor, as
$$
 F^{-1/2}\sum_k A(k/N,s)e(\pm F\Phi(k/N,s)+\alpha k)
       +O(X^{o(1)}N F^{-3/2}),\qquad s=\ell/R',
$$
where $\alpha$ can depend arbitrarily on the pair. Here $A$ is smooth on fixed compact support with derivatives $X^{o(1)}$. Indeed use the signed square root of twice the difference from the critical value as coordinate, then the Fresnel calculation of [A167](pass-167.md); the positive second derivative is uniformly separated from zero. Smooth cutoffs in the retained ratios can be inserted since outside them integration by parts saves any power.

### A uniform linear twist at each lcm

Put $a_k(s)=A(k/N,s)e(\pm F\Phi(k/N,s))$. For $1\le l\ll N$,
$$
 \sum_{\ell\asymp R'}\left|\sum_k a_{k+l}(\ell/R')\overline{a_k(\ell/R')}\right|^2
 \ll X^{o(1)} R'N.
$$
Majorize the $\ell$ range smoothly and expand. For $k\ne k'$ the $s$ derivative of the differenced phase has size $\asymp F l|k-k'|/N^2$ by integrating the mixed derivative on a rectangle; every higher derivative is bounded by this scale up to constants. Poisson in $\ell$ therefore costs
$$
 \ll X^{o(1)}R'\big((1+F l|k-k'|/N^2)^{-2}+(R')^{-2}\big)
$$
per pair by two integrations by parts, since $F=o(R')$ for the nonzero modes. Sum this and the trivial diagonal using $F/N^2\gg1$.

Expand the square of the twisted sum in differences $l$ and take absolute values **after** summing in $k$, removing $\alpha$. The diagonal costs $X^{o(1)}R'N$ and by Cauchy each nonzero difference costs $X^{o(1)}R'\sqrt N$. Hence the sum over $\ell$ of the supremum in $\alpha$ of the absolute twisted sum costs $\ll X^{o(1)}R'N^{3/4}$ by Cauchy again. The multiplicity of any lcm is $X^{o(1)}$ by the divisor bound. Restoring the prefactor, dividing by $B$ and absorbing the stationary error gives $X^{o(1)}F^{-1/2}N^{3/4}$. Sum over $g\mid h$, average the shifts and use the detector's absolute coefficient sum at most one. This proves (2).

Consequently A174's $Q_G(C_T)$ estimate still holds at $T=X^{.2405+.75\epsilon}$: below $P=X^{.462}$ use A172 as in A174, and the constant square still has $B/T^2\gg X^{.18}$. So in [A175](pass-175.md)'s exact signed rough convolution we may raise $T_1$ to $T_2=X^{.240+.75\epsilon}$ without changing the assigned square by more than $o(\delta e^{-9\lambda})$. Indeed $\rho_r(C_{T_2}-C_{T_1})$ fits this $T$; the difference from the true $\rho$ costs less than $\delta e^{-C\lambda}$ in $Q_G$ for every fixed $C$ by A175's moment argument (use $G$ in place of $|A_M|$ and Cauchy with the absolute packet kernel). Apply Cauchy to the two squares, using the same moments for a log-power upper times $1/M$. This is a deletion inside the original signed sum, not a bound for arbitrary four-factor replacements.

**Mutual checks.** A2 checked the high Mellin tail, ordinary cluster count, kernel integral and density margins. A1 checked the lcm multiplicity, stationary derivatives, off-diagonal spacing and rough replacement. Signed: sun_r34_a1 and sun_r34_a2.

**Milestone 50/100 (+0).** A1 has a classical building block, not yet the projected trace. A2 pays a larger family of short complements but not the packet square. Neither proves an every-start pair.

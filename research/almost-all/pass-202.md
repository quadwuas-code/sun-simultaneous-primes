# A202: Close central deficits and localization at small rational points

## A1. Two close central deficits are necessary

Keep [A201](pass-201.md)'s setup, including one allowed competitive outer zero. We get the same classical conditional trace lower without (1) there if the central companion satisfies
$$
                         |d_c-\Delta|\ge6.                              \tag{1}
$$
Also an outer zero with $d_o\le d_0-6$ suffices regardless of the central separation, $d_0=\min(d_c,\Delta)$. We use neither #003 nor #384.

### Stronger separated-pair estimate

In A201's two-wave argument for $144<T\le252$ take bad-angle radii $.69$ short and $.99$ long. At most one short bad interval and two long ones can meet the range, as before. With at most one long interval the excluded length is at most $(1.38/.330+1.98/.668)/T<.05$. With two, the intervening gap alone has length at least $(2\pi-1.98)/(.670 T)>1.38/(.330T)$ so cannot be covered. Thus $\max|C|\ge\sin(.69)\sin(.99)-10^{-6}(252^2+6)>.468$.

For $T\ge252$ use A201's same good cosine and write the real integrand as $1+aa'+(a+a')\cos(Tx)$. Replacing $a,a'$ by midpoint values in the last term costs at most $.0017(1/.32+1/.65)/e<.003$ by differentiation; $aa'$ is constant. For $0\le u,v\le1$, $1+uv-.52(u+v)\ge.48$ by checking corners. Hence $\max|C|>.468$ in this range too.

### Keep the best central zero

As in A201 it suffices to handle the one outer competitor through a sufficiently large fixed $R_0$; otherwise apply A200. Use A200's mass bound for all other retained waves except the two central and one outer, with $B_1<.00318$. A zero at least six deeper than the best retained deficit costs at most $e^{-1.92},e^{-3.90}$ in the two normalized slots. Thus if only one leading zero is kept and both others are this deep, the total slot errors are below $.34,.044$ including A200's $p_*,q_*$. The product then differs from one by less than $.41$ after removing the best wave. This handles the asserted strong outer case, and also (1) with $d_o\ge d_0+6$.

In the remaining case of (1), retain the best central and outer zeros. Their frequency difference exceeds $144$: this is immediate if the best central is the match. Otherwise $d_c\le42$ and $d_o\le48$. A difference at most $144$ would violate [A199 (1a)](pass-199.md) at $a=130,b=\tau_c$, since the match is also within $144$ and
$$
  1/172+2\min_{u=130,178}u/(u^2+144^2)>.01199.
$$
The estimate is uniform for $|b|\le144$ by its proof, or by approximating $b$ on a sufficiently fine fixed mesh with the displayed strict slack. Normalize by the better retained deficit. The omitted central wave plus $p_*,q_*$ cost less than $.193,.024$ respectively. Thus the product error is below $2(.193+.024)+.193\cdot.024<.439$, leaving a margin above $.029$ by the strengthened two-wave bound. A201's rotation and distant-tail argument finishes unchanged. No existence of a matching zero is asserted.

## A2. Reduce the dense signed sum to short neighborhoods of small rational points

Use the external #384 premise, no LPZ or local replay, and the full [A201](pass-201.md) setup. Put $A=U/C$, $R=N/C$, $\theta=Vr\bmod1$,
$$
 F(r,\alpha)=\sum_p f_p(r)e(\alpha p),\qquad
 D_j(z)=j^{-1}\sum_{i=1}^j e(iz).
$$
Write $\mathcal E$ for the $1/C$ sum of the full normalized squares $\int|\phi\sum_p f_pP_p|^2$ on $C<q\le2C$, before any exclusions. Then
$$
 \boxed{\begin{aligned}
 |\sqrt{\mathcal E}-\sqrt{\mathcal L}|&\ll X^{o(1)}\sqrt{I_0/R},\\
 \mathcal L&=\frac1C\sum_q\sum_{\substack{b\mid q\\b<A}}
 \sum_{a\bmod b}^{*}\int_{\|\theta-a/b\|\le 1/(3A^2)}
         |\phi(r)D_{N_q}(\theta-a/b)F(r,a/b)|^2\,dr .
 \end{aligned}}                                                       \tag{2}
$$
The star includes $0/1$. Since $I_0/R\asymp X^{-.00044}/(\sigma M^2)$, the exact signed [Council 200](handoff-200.md) target is **equivalent** to $\mathcal L=o(X^{-.00032}/(\sigma M^2))$. Indeed [A200](pass-200.md)'s averaged equal-residue deletion still holds for $N_q=mq$, and [A199](pass-199.md)'s close pairs cost $\ll X^{.00004+o(1)} I_0/R$ by the same proof. This is a localization, not an estimate on the small denominators.

### A local mean with the product phase kept inside

Uniformly for $1/N\le Z\le1/2$ we have
$$
 \int_{-Z}^Z\int |\phi(r) F(r,Vr+z)|^2\,dr\,dz
               \ll X^{o(1)} Z I_0 .                                   \tag{2a}
$$
As in [A201](pass-201.md) use the common $H$ containing $e(Bu)$, and Mellin Plancherel. For $|s|\asymp B$, put $c_p=(p/U)^{is}$ on the marked primes. With $h=1/(4Z)$, ordinary Plancherel on the real line gives
$$
 \int_{-Z}^Z\left|\sum_p c_p e(zp)\right|^2 dz
 \ll h^{-2}\int_{\mathbb R}\left|\sum_{u<p\le u+h} c_p\right|^2du
 \ll X^{o(1)} U/h.
$$
In fact the indicator of $(0,h]$ has transform of magnitude $\gg h$ there. Write $u=u_0+jh$, $0\le u_0<h$, and apply A201's disjoint-interval bound for each $u_0$, allowing intervals of length less than one by the trivial singleton estimate. The squared Mellin integral of $H$ is $\ll X^{o(1)}/M$, and the normalization contributes $U^{-2}$. This proves (2a). In particular inserting $W(z)=(1+N\|z\|)^{-1}$ and integrating over the whole circle costs $\ll X^{o(1)} I_0/N$ by dyadic summation.

### Sample distinct fractions before summing their multiplicities

The identity permutation and complete alias blocks give exactly
$$
        \sum_p f_p(r)P_p(r)
          =\sum_{h\bmod q} D_{N_q}(\theta-h/q)F(r,h/q).
$$
Here $|D_{N_q}|\ll W$ and $\sum_{h\bmod q} W(\theta-h/q)\ll\log X$ since $N\ge q$. By weighted Cauchy and summing repeated fractions, the squared norm in $\mathcal E$ of the portion with reduced denominator $b\asymp L$, $A\le b\le2C$, is
$$
 \ll\frac{X^{o(1)}}L
       \int|\phi|^2\sum_{a/b} W(\theta-a/b)|F(r,a/b)|^2dr .
$$
The fractions are distinct, separated by $\gg L^{-2}$. For fixed $r$ the polynomial $P(z)=F(r,\theta+z)$ has frequencies at most $2U$. Convolve with a smooth Fourier cutoff equal to one on those frequencies and supported in $[-4U,4U]$. Its kernel has size $\ll U(1+U\|z\|)^{-4}$ by differencing, so Cauchy gives
$$
 W(z_0)|P(z_0)|^2\ll
 \int_{\mathbb T} U(1+U\|z-z_0\|)^{-3} W(z)|P(z)|^2dz ,
$$
using $N\le U$. Sum this at $z_0=a/b-\theta$; the kernel sum is $\ll U+L^2$ by spacing. Thus (2a) gives a bound $\ll X^{o(1)}(U/L+L) I_0/N\ll X^{o(1)}I_0/R$. Sum dyads by the norm triangle inequality.

For $b<A$ discard $\|\theta-a/b\|>1/(3A^2)$ by the same weighted Cauchy, now using $W\ll A^2/N$. For each $b$, [A199](pass-199.md)'s character estimate and additive orthogonality give $\sum_{a\bmod b}\int|\phi F(r,a/b)|^2dr\ll X^{o(1)}bI_0$. Average multiplicity is $O(1/b)$, so the discarded squared norm is $\ll X^{o(1)} A^3 I_0/N\ll I_0/R$ since $A\le X^{.05544}$ and $C\ge X^{.1712}$. The remaining neighborhoods are pairwise disjoint at each $q$. Their squared norm is precisely $\mathcal L$, proving (2).

**Mutual checks.** A2 checked the angular gap, bilinear corner bound, logarithmic derivative at the companion and perturbation margins. A1 checked the product phase, prime-interval square, denominator multiplicities, local sampling and tail exponents. Internal checks only. Signed: sun_r39_a1 and sun_r39_a2.

**Milestone 50/100 (+0).** A1 narrows the remaining conditional test to nearby central deficits. A2 pays large reduced denominators, not the remaining small rational neighborhoods. Neither establishes prime pairs for every start.

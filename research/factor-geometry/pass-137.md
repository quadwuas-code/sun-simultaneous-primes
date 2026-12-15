# C137: All linear twists and an exponential sign cost on genuine data

**55/100 (+0).** Near squares a modified prime residual meets every linear-twist requirement of the separated moment argument. Its higher correlations remain open. On the long window a positive fraction of actual starts forces exponential absolute cost inside the signed polar test. This is a cancellation barrier, not a bound on the unresolved starts.

## C1. Pay every linear twist in the separated test without assuming a zero-free strip

The linear obstruction in [C136 (135)](pass-136.md) can be removed **uniformly in the interval and frequency**, while keeping [C135 (133)](pass-135.md)'s actual separated shifts and price. This does not pay the products of shifts. The model uses the prime input; it is not a new divisor model or a claim about the old Ramanujan residual.

Use $B_i=v(i/X)\Theta(i)$, $M=X^{.70}$, $Q=X^\sigma$ and $\sigma=.015$ or $.080$. For a fixed real even smooth $\psi$ between zero and one, equal to one on $[-1,1]$ and supported in $[-2,2]$, use the periodized multiplier
$$
      \Psi(\xi)=\sum_{q\le Q}\sum_{a\bmod q}^{*}\psi(M(\xi-a/q)).
$$
Let $\Psi_0$ be its Fourier truncation through $\lfloor X^{.71}\rfloor$. Define the physical residual $f$ by $\widehat f=(1-\Psi_0)\widehat B$, using the negative sign in the Fourier transform. We have
$$
 \boxed{\displaystyle
 \|Rf-RB\|\ll_A X^{-A},\qquad
 \sup_{|I|\ll X,\ \alpha\in\mathbb R}\left|\sum_{i\in I}f_i e(\alpha i)\right|
                 \ll X^{1-\sigma/2+o(1)}.}                             \tag{137}
$$
Here $I$ ranges over intervals and $R$ is exactly [C120](pass-120.md)'s operator. Thus the full $\mathcal T_m(f)$ prices in C135 remain sufficient, with $.080$ beating C136's linear-power requirement even at $m=2$. At $.015$ we also prove
$$
    \mathcal T_{92}(f;\mathcal A_*)\ll X^{1.001}
            \ \Longrightarrow\ \text{the unchanged C130 (123) median},
$$
using [C130](pass-130.md)'s exact draw, with exponent $.9925$ in (137), better than C136's required $1-.7395/184$. This implication is still **conditional on the moment**.

### All interval twists

The centers are $Q^{-2}$-separated, so the bumps are disjoint. On their support [C120](pass-120.md)'s $\phi$ vanishes since $2H Q/M=o(1)$. Repeated integration by parts gives $\|\Psi-\Psi_0\|_\infty\ll_A X^{-A}$ for each fixed $A$, proving the first claim by the same estimate for $\phi-\phi_0$ and [C110 (83c)](pass-110.md).

It suffices to bound $\|\widehat f\|_\infty$ for the second claim since the Fourier transform of an interval of length $O(X)$ has $L^1$ norm $O(\log X)$ by the geometric sum. Off the plateaus of $\Psi$, Dirichlet approximation at length $\lfloor X^{.72}\rfloor$ gives a reduced $a/q$ with $Q<q\le X^{.72}$ and $|\xi-a/q|\le1/q^2$. We give the details for the prime sum there.

Use the two-fold identity and smooth dyadic partition of [C112](pass-112.md), **without** any pairwise gcd deletion. Prime powers cost $O(X^{1/2}\log^2 X)$ in absolute sum. Where the largest scale $Y>20X^{1-\sigma}$, it is a free smooth variable with complementary modulus $d\le Q$ and $\|d\xi\|\ge1/M$, so C112's repeated differences save arbitrary powers since $Y/M\gg X^{.22}$. Group the remaining variables as there into two products of scales $U,V$ satisfying $UV\asymp X$, $X^\sigma\ll U,V\ll X^{1-\sigma}$, with divisor-bounded coefficients. The cutoff $v(uw/X)$ has uniformly bounded variation in each variable.

For one such box apply Cauchy in the $w$-index, expand in $u,u'$ and use partial summation in the inner geometric sums. Its square is at most
$$
 X^{1+o(1)}\left(V+\sum_{1\le d\ll U}\min(V,\|d\xi\|^{-1})\right)
      \ll X^{1+o(1)}(V+U+UV/q+q).
$$
Indeed in each block of $\lfloor q/2\rfloor$ integers the frequencies $d\xi$ are $1/(2q)$-separated by the rational approximation, so the block costs $O(V+q\log q)$. This proves (137), after summing the logarithmically many boxes and restoring the negligible truncation. The residual is real and supported on an interval of length $O(X)$. C135's interpolation for the **full** moment needs only that support, not a pointwise subpower bound.

### Why separated shifts still work

For $\sigma=.015$ we prove the local bound
$$
              \sum_{i\in J}|f_i|^2\ll |J| X^{o(1)}
              \qquad(X^{.03}\le |J|\le 2h) .                          \tag{137a}
$$
For a fixed $i_0\in J$ the removed part on $J$ differs by $o(1)$ uniformly from
$$
      \sum_{\gamma} c_\gamma e(\gamma i),\qquad
 c_\gamma=\sum_b M^{-1}\widehat\psi((b-i_0)/M)B_b e(-\gamma b),
$$
where $\gamma$ runs through the reduced centers. This follows by Fourier inversion, replacing $i$ in the smooth envelope by $i_0$ at total error $O(Q^2 h\log X/M)$ using the rapidly decreasing derivative, plus an arbitrarily small Fourier tail.

For separated centers the squared norm of the exponential matrix on any interval of length $T$ is $\ll T+Q^2\log X$: expand the squared norm, apply the geometric sum off diagonal, and sum the resulting harmonic row bound; the transpose has the same norm. Apply the transpose on successive blocks of length $\lceil M\rceil$ to the coefficients of $B_b$ in $c_\gamma$. Their squared norm on the block at distance $\asymp j M$ is $\ll M^{-1}(\log X)^2(1+j)^{-6}$, including $j=0$ for the nearest blocks. Thus $\sum_\gamma |c_\gamma|^2\ll (\log X)^2$ by the triangle inequality. Apply the forward bound on $J$, noting $Q^2=X^{.03}$, to prove (137a).

Now in C135's forbidden-tuple calculation, fix $i,j$ and weight each designated shift $t$ by $|f_{i+t}f_{j+t}|$. Its sum over **any** interval of length $T\le h$ is $\ll (T+X^{.03}) X^{o(1)}$ by Cauchy and extension of short intervals in (137a). For spacing, fix the first shift and sum the second on length $O(X^{.2238})$, then sum the first on the full range. For a nonzero coefficient list in the mixed test, fix all but one participating coordinate. Its failed inequality is a union of at most two intervals each of length $O(1+X^{.03})$ by the linear or quadratic argument in C135. Apply the local bound to it and sum the other designated coordinates freely. Including the coefficient choices gives exactly the same density costs $X^{-.0162+o(1)}$ and $X^{-.17+o(1)}$ after normalization. The other $92-d$ slots are averaged with signs as in C135. Thus the half-loss bound and (133) apply without any assumption of uniform pointwise boundedness of the empirical projection. No higher-order prime cancellation or hit at a square follows from (137).

## C2. An exponential absolute obstruction on actual prime data

We retain [C135 (134)](pass-135.md)'s **signed, unconditioned** expectation with the same $D=5d$ independent draws and compatibility event. The [C120](pass-120.md) bill, projection and prices stay fixed. Choose a certified family with candidate and hit counts balanced too, as in [C116](pass-116.md) and the concentration step of [C117](pass-117.md). This choice needs no prime asymptotic. For $\gg X$ actual starts, on **each** such fourth role after C135's auxiliary deletions,
$$
 \boxed{\displaystyle
  |\mathbb E\,1_{\mathcal G}P^\#|\ll r^2d^{-4}+d^{-8},
  \qquad
  \mathbb E\,1_{\mathcal G}|P^\#|\ \ge\ \exp(c X^{.250045}) .}             \tag{138}
$$
Here $c>0$ is fixed. In contrast to [C136](pass-136.md)'s universal positive obstruction this concerns the **real prime flags**. It shows why even excellent upper estimates for individual contributions in absolute value cannot suffice. These starts already have many pairs; no unresolved starts may be deleted from the target.

### An arithmetic range for the fraction of hits

Let $h$ denote the fraction with $Q_i$ prime among the $q$ sites. We first get $c_0/L^2\le h\le .01$ on the indicated starts, with $c_0>0$ fixed. By C120 (104) at modulus one there are $\gg X$ starts with $\gg M/L^2$ hits: an outlier conductor cannot divide 24 eventually. For the upper take $z=X^{1/2200000}$ and $Y_0=X^{.008}$. On the full window [C085](pass-085.md) gives at least $.059(M/10)G_z(n)/L$ candidates. The zero-marker upper of [C083](pass-083.md), before division by its old candidate lower, gives at most
$$
 \frac{1.01^2}{.13}\frac{M}{10L}G_{Y_0}(n)(1+o(1))+O(X^{.508+o(1)})
$$
hits. Indeed it uses the two dyadic upper sieves throughout $Y_0$ and the Selberg square beyond, independently of the smaller $z$.

On all but $o(X)$ starts, $G_{Y_0}/G_z=(1+o(1))/(2200000\cdot .008)$. In fact the log ratio is
$$
 -\sum_{z<\ell\le Y_0}\frac{1+(\frac{-n}\ell)}{\ell}+o(1)
$$
over primes by the two-root count (primes dividing $2n(n+1)$ cost $O(L/z)$). The character sum has mean square $O(1/z+Y_0^2/X)$ by complete periods on distinct primes. Apply Mertens to the rest. Hence the full hit fraction is at most $1.01^2/(.13\cdot .059\cdot17600)+o(1)<.008$. Balancing both counts to $O(L^2\sqrt N)$ after division by $\kappa$, and deleting at most $X^{.24995+o(1)}$ sites, proves the claimed interval simultaneously. In particular $h/2\le p\le .6h$, $p\gg r$, and C135's signed comparison gives the first part of (138).

### Tilt the compatible tuple by a bounded sign

For $t\in\{1,1/4\}$ put $a_i=-t$ on hits and $1$ otherwise. Write
$$
 m=1-(1+t)h,\qquad u=tp/m,\qquad y=2\operatorname{arsinh}\sqrt u,
 \qquad A(y)=e^{5dy}r^2d^{-14}u^{-5}.
$$
Thus $m\ge.98$, $h/8\le u\le .62h$. Under the signed product measure with single-site masses $a_i/(mq)$ the mean of $s_i$ is $-u$. Write $\mathbb E_*$ for this linear functional. We will prove
$$
 \mathbb E_* 1_{\mathcal G}P^\#=P(-u)+O(\omega A(y)),\qquad
 \max_{t\in\{1,1/4\}}\frac{|P(-u)|}{A(y)}\gg\sqrt{r/h},
 \quad \omega=D^2\Delta/q\le X^{-.00004+o(1)}.                          \tag{138a}
$$
These imply (138): $\omega=o(\sqrt{r/h})$ and
$$
 \mathbb E\,1_{\mathcal G}|P^\#|\ge
 \left|\mathbb E\,1_{\mathcal G}P^\#\prod_{\ell=1}^D a_{i_\ell}\right|
   =m^D|\mathbb E_*1_{\mathcal G}P^\#|.
$$
Indeed $y+\log m\ge .4\sqrt h$ by $y\ge1.9\sqrt{h/8}$ and $\log m\ge-2.1h$. The remaining power factors cannot absorb this growth.

### Endpoint calculation for the actual smoothing kernel

Put $\tau=2\arcsin\sqrt r$ and $f(v)=(r-\sin^2(v/2))^4$ on $[-\tau,\tau]$. At $\theta=iy$, $P(\sin^2(\theta/2))=P(-u)$ is the convolution with
$$
 c_d\,\frac{\sin^{10}(d(\theta-v)/2)}{\sin^{10}((\theta-v)/2)},\qquad
 c_d\asymp d^{-9}.
$$
Expand the numerator into the eleven harmonics with frequencies $jd$, $-5\le j\le5$. The $j=-5$ term has a fixed nonzero coefficient times $e^{5dy}$. All others together contribute $O(d^{-9}e^{4dy}r^{9/2}u^{-5})$, negligible relative to $A(y)$ to every fixed power since $dy\gg X^{.250045}$.

In the leading integral set $b(v)=f(v)\sin^{-10}((iy-v)/2)$. Six integrations by parts give
$$
 \int_{-\tau}^{\tau}b(v)e^{5idv}\,dv
  =\frac{e^{5id\tau}b^{(4)}(\tau)-e^{-5id\tau}b^{(4)}(-\tau)}{(5id)^5}
       +O(d^{-6}r^{3/2}u^{-5}).
$$
Indeed $f$ vanishes to order four at both ends, its derivatives of orders $k\le6$ are $O(r^{4-k/2})$ by scaling $v$ by $\sqrt r$, and the reciprocal sine factor has derivatives $O_k(u^{-5-k/2})$. These bounds control both fifth endpoint terms and the integrated sixth derivative since $u\gg r$.

The fourth derivatives at the endpoints are $24(r(1-r))^2$ times the reciprocal sine factors there. At $+\tau$ the sine equals $-\sqrt{r(1+u)}+i\sqrt{u(1-r)}$ and at $-\tau$ it is the negative conjugate. Thus, up to a fixed nonzero factor, the main absolute size divided by $A(y)$ is
$$
 (1-r)^2 (u/(u+r))^5\,|\sin(5d\tau-10\gamma)|,\qquad
 \gamma=\arctan\sqrt{\frac{r(1+u)}{u(1-r)}}.
$$
The two choices of $t$ give $u$ in a ratio at least four, so the two $\gamma$ differ by $\asymp\sqrt{r/h}=o(1)$. At least one displayed sine is $\gg\sqrt{r/h}$ by the sine difference identity. The relative error $O(1/(d\sqrt r))$ is smaller. This proves the second part of (138a).

### The graph error survives the sign tilt

First, for $1\le j\le D$ we have
$$
 \frac{|P^{(j)}(-u)|}{j!}\le
       \left(\frac{C d}{j\sqrt h}\right)^j A(y).
$$
Use the disk $|z+u|\le c_1 j\sqrt h/d$ for small fixed $c_1$. Choose $\sqrt z$ with nonnegative imaginary part; division by $|\sqrt z+i\sqrt u|\ge\sqrt u$ gives $|\theta_z-iy|\ll c_1 j/d$ for $\theta_z=2\arcsin\sqrt z$ (all roots have modulus below $.5$). For $j\le d\sqrt h$ the imaginary part stays $\gg\sqrt h$. Repeat the numerator expansion with $\theta_z$. The same endpoint derivative estimates and five integrations by parts bound each nonzero harmonic by $O(e^{O(j)} A(y))$ including normalization. The zero harmonic costs $O(d^{-9}r^{9/2}u^{-5})$. For $j>d\sqrt h$ use the geometric-sum bound $O(d e^{5d|\Im\theta_z|})$ for the kernel including removable singularities. All extra polynomial losses are absorbed in $e^{O(j)}$. Cauchy's estimate on the disk gives the claim.

Finally put $Z(z)=\mathbb E_*1_{\mathcal G}\prod_{\ell=1}^D(1+z(s_{i_\ell}+u))$. The centered graph proof of C135 (134a) gives $Z(z)=1+O_K(\omega)$ on $|z|\le K/\sqrt h$ for each fixed $K$. Indeed each singleton still contributes exactly one; the total variation per nontrivial vertex is at most $1/.98$, individual absolute masses are $\le 2/q$, and the absolute first moment of $s_i+u$ is $O(h)$. The tree bound for a component of size $b\ge2$ therefore has the same form with an extra $C^b$ and $h$ replacing $p$; the geometric ratio $D(\Delta/q)(1+K/\sqrt h)=o(1)$ still holds. The exact polar expansion about $-u$ now gives the first part of (138a) by Cauchy on that circle and $\binom Dj\ge(D/j)^j$, choosing $K$ large. In particular no absolute bound for a discarded fraction of the signed tuples was used.

**Mutual checks.** C2 checked the prime decomposition, rational spacing, empirical projection, local synthesis bound and weighted exclusions. C1 checked the sieve constants, actual hit balance, two sign tilts, endpoint expansion, derivative disks and signed compatibility estimate. These are internal checks.

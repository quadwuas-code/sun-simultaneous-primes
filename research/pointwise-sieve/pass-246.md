# B246: Additive graph cuts and simultaneous short partner progressions

**R48 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B245 handoff](handoff-245.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. An additive graph cut inside the centered product test

In the classical [Council 245](handoff-245.md) test use [B237](pass-237.md)'s $F_2$, [B240](pass-240.md)'s large conductor-defect deletion and one admissible common ratio cut as there. Let $H_z$ be the histogram of $z=ta-ub\bmod d$ with the actual high-height pair weights of $F_1$. Write $\mathscr L$ for its **physical** unit-character projection $q_\chi<Q$, acting on functions of $x$ and extended by zero. For $s\mid v<Q$, $v\mid d$, $c=d/s$, put
$$
 T_z(y)=\sqrt c\,\widehat{\mathscr L A_z}(sy),\qquad
 A_z(x)=1_{(x,d)=1}e_d(z\overline{rx}),\qquad
 P_s(y)=c^{-1}\left|\sum_z H_z T_z(y)\right|^2
$$
on units modulo $c$, with [B241](pass-241.md)'s normalized negative transform. Thus $P_s$ uses the original inverse inputs. Let $\Pi_{sv}$ project onto surviving ratios of exact defect $v$ lifted with principal $s$ component, in the convention testing against $\rho(-y)$ as in [B243](pass-243.md). For each block and $s,v$ take any graph $\mathcal E$ of pairs $(z,w)$ with row and column degrees $\le k_1,k_2$ and set $P^E_{sv}=c^{-1}\sum_{\mathcal E}H_z\overline{H_w}T_z\overline{T_w}$. Then
$$
 \boxed{\displaystyle k_1 k_2^2\le Y^2 X^{-.0814}R^{16}s/v
 \quad\Longrightarrow\quad
 \sum_{r,d,s,v}(c/Y)^{1/2}
 \|\Pi_{sv}(P^E_{sv}*P^E_{sv})\|_2^{1/2}
 \ll\mathcal W X^{-.00009}.}                                      \tag{136}
$$
Use unnormalized multiplicative convolution and counting norm. This allows equal degrees $\lfloor X^{.19578}R^{16/3}\rfloor$ for $s=v$, including at prime $d$. Unlike [B236](pass-236.md) this cut is **after** the common ratio masks. It is not an absolute edge bound. Indeed, for $D^E(\rho)=(c/\varphi(c))\sum_y^*P^E_{sv}(y)\rho(-y)$ restricted to these ratios,
$$
 \|D^E\|_4=(c/\varphi(c))\varphi(c)^{1/4}
                \|\Pi_{sv}(P^E_{sv}*P^E_{sv})\|_2^{1/2}
$$
by orthogonality. Thus apply the triangle **in the fourth norm**: it suffices to test $P_s-P^E_{sv}$ in (136) with target $\mathcal W X^{-.00001}$. This handles mixed terms without dropping the principal subtraction. The dense estimate for (J) remains open.

### Two Gauss sums before the graph estimate

With uniform unit average $\mathbb E_y$ modulo $c$, we have
$$
 |T_z(y)|\ll X^{o(1)},\qquad
 \left|\mathbb E_y T_z(y)\overline{T_w(y)}\rho(-y)\right|
                   \ll X^{o(1)}(v/d)^{1/2}.
$$
Indeed $\mathscr L$ is a linear combination of averages over unit dilations of total absolute coefficient $\le\tau(d)^2$, by imposing exact $q_\chi$ via inclusion-exclusion as in B240. These just rescale $z,w$ by units. Before averaging, primes dividing $s$ contribute normalized Ramanujan sums of modulus at most one. At $p\mid c$ the local transform after unit rescaling is
$K(y,z)=p^{-1/2}\sum_{x\ne0}e_p(z/x-yx)$,
bounded by two by the [Weil bound (5.1)](https://arxiv.org/pdf/1609.06740#page=14) or direct summation at zero $z$. When $p\mid d/v$ the local character $\lambda$ is nonprincipal. Its local twisted average is, up to a unit phase,
$$
 \frac{\tau_p(\lambda)^2}{p(p-1)}
      \sum_{t\ne0}\bar\lambda((1-t)(z-w/t)).
$$
Indeed set $x'=tx$ in the conjugate column and sum first over $-y$, then over $1/x$. If $z=w=0$ it vanishes. Otherwise for character order $j>1$ replace the argument by $(1-t)(zt-w)t^{j-1}$. There are at most three distinct roots; the multiplicity at zero is $j-1$ if $w\ne0$, and at one is one if $w=0$. The [multiplicative Weil bound, Theorem 3.7](https://people.cs.uchicago.edu/~laci/papers/span1.pdf#page=14) gives $O(\sqrt p)$ for the sum. Multiplication proves the bounds, including $z=w$.

Finally $\mathbb E_y|\sum h_zT_z(y)|^2\le(c/\varphi(c))\|h\|_2^2$ by additive Parseval, contraction of $\mathscr L$, and inversion on units. Therefore
$$
 \|D^E\|_\infty\ll X^{o(1)}\sqrt{k_1k_2v/d}\,\|H\|_2^2,
 \qquad \|D^E\|_2\ll X^{o(1)}\sqrt{k_2}\,\|H\|_2^2.
$$
The first uses Cauchy on edges. For the second use multiplicative Parseval even on all ratios, triangle over $z$, the uniform column bound and contraction, then Cauchy on $\sum_z |H_z|(\sum_{w:(z,w)\in\mathcal E}|H_w|^2)^{1/2}$. Interpolation and (136)'s degrees give $c^{1/4}\|D^E\|_4/\sqrt Y\ll X^{-.02035+o(1)}R^4\|H\|_2^2$. By the absolute counting proof of [B224 (114)](pass-224.md), $\sum_{r,d}\|H\|_2^2\ll(T/D) S_*^2(D+S_*^2)X^{o(1)}$ in B235 notation, even on those high pairs. Since $S_*^2\ll X^{.7054}$, this proves (136).

## B2. Partner primes in every short legal progression at a retained hit

Use #003 and [B242](pass-242.md) with $\lfloor X^{.202}\rfloor\le H\le X^{.49}$, $D=\lfloor X^\xi/3\rfloor$, $0<\xi<10^{-13}$ as there. Put
$$
 \rho=\xi/50,\quad N=4n+1,\quad Q=n+k^2,\quad \Delta=4Q+1,\quad
 U_d=Q-(k+d)(k+d-1),\qquad
 \mathcal S(Q)=\prod_p(1-\chi_\Delta(p)/(p-1)).
$$
Outside $O(X^{1-\epsilon})$ starts $X<n\le2X$, simultaneously for all such $H$, take all but $O(HX^{-\epsilon})$ of the genuine Sun hits $k\in[H]$ for some fixed $\epsilon>0$. For each retained hit, **simultaneously** for integer intervals $J\subseteq[-D,D]$, $|J|\ge DX^{-\rho}$, and $a\bmod m$, $1\le m\le X^\rho$, $(U_a,m)=1$, the number of retained partners with $0\ne d\in J$, $d\equiv a\bmod m$, is
$$
 \boxed{\displaystyle
 \frac{|J|\mathcal S(Q)}{m\log n}
 \prod_{p\mid m}\left(1-\frac{1+\chi_\Delta(p)}p\right)^{-1}
       + O(DX^{-3\rho}).}                                                    \tag{B}
$$
Here $|J|$ counts integers. Illegal classes contribute zero. The error is smaller than the main term even on the shortest allowed tests by B242's lower bound. Each partner has offset $s=k+d$, start $Q-s^2$ and primes $U_d,Q$. The class and interval may depend on the actual hit, not an arbitrary subset of shifts.

### Simultaneous residual control

Keep $R=\lfloor X^{10^{-10}}\rfloor$, but take $Z=\lfloor D^{9/10}\rfloor$. For any **fixed** test $(J,m,a)$ without a legality requirement on the row, sum over its nonzero shifts with the additional star $(1-2d,N)=1$. Omitted shifts cannot give primes by [B240](pass-240.md). Over all $(n,k)$ in the dyad times $[H]$ the average square of
$$
             D^{-1}\sum_d^* (\Lambda-C_Z)(U_d)
$$
is $\ll X^{-22.5\rho+o(1)}$. Indeed the fixed-output argument in B242 for $\Lambda-C_R$ is per pair of different shifts, costing $\ll X^{-.00001+o(1)}D+O(DH/X)$ after normalization per pair, including the bad anchors; the diagonal costs $X^{o(1)}/D$ in total. The [B241](pass-241.md) bound for $C_R-C_Z$ uses absolute completed means per distinct pair and gives $X^{o(1)}(D^{-1}+Z^{-1/2}+R^4/H)$. Both arguments allow opposite signs together (or split at zero), and use the original $D$ in the denominator.

Take the B218 doubling list of $H$, and a grid of endpoints at spacing $\lfloor DX^{-4\rho}\rfloor$ including the ends. There are $O(X^{10\rho})$ grid tests per length, including the sum over all classes. Markov at $X^{-3\rho}$ leaves a fraction $\ll X^{-6.5\rho+o(1)}$ of bad incidences. Markov on rows at $HX^{-2\rho}$ and a union over the list suffice. All shorter prefixes up to a factor two inherit the bound on bad incidences; endpoints move at subpower cost per shift by the divisor bounds for $C_Z$. Delete starts meeting proper powers as in B241. Thus one may count primes using the starred $C_Z$ sums divided by $\log n$, to the error in (B), since $\log U_d=\log n+O(X^{-.49})$.

### Periods and the forced primes

For each squarefree $q\le Z$ expand the Ramanujan term as
$$
       \varphi(q)^{-1}\sum_{r\mid q}\mu(r)r\,1_{r\mid U_d}.
$$
At most $2^{\omega(r)}$ classes modulo $r$ occur. Adjoining $d\equiv a\bmod m$ and $l\mid1-2d$ for each Möbius divisor $l\mid N$ keeps at most this many classes modulo $[r,m,l]$. Thus replacement by the periodic mean costs only $O(ZX^{o(1)})$ in the raw sums, since $\sum_{r\mid q} r/\varphi(q)\le X^{o(1)}$. Omitting zero costs at most $X^{o(1)}$ as well.

For a legal class, at $p\mid m$ the star is automatic even when $p\mid N$, since $4U_d=N+4(1-2d)k-(1-2d)^2$. The periodic sum is therefore $|J|/m$ times
$$
 \prod_{p\mid N,\ p\nmid m}(1-1/p)
 \sum_{\substack{q\le Z\\q\ \mathrm{squarefree}}}\prod_{p\mid q}h_p,\qquad
 h_p=\begin{cases}
  1/(p-1)&p\mid m,\\
  1/(p-1)-p\chi_\Delta(p)/(p-1)^2&p\mid N,\ p\nmid m,\\
  -\chi_\Delta(p)/(p-1)&p\nmid Nm.
 \end{cases}
$$
These are B242's conditional means away from $m$, including the parity convention $\chi_\Delta(2)=-1$. At $p\mid m$ the value of $U_d$ is a unit throughout. Split off primes of $Nm$ as in B242: the sum over their squarefree products $l$ of $l^{.08}\prod_{p\mid l}|h_p|$ is $X^{o(1)}$. The [B205](pass-205.md) reciprocal argument with those primes deleted therefore gives completion error $\ll X^{o(1)}Z^{-.08}=X^{-3.6\rho+o(1)}$. Each forced factor outside $m$ absorbs its star density as in B242; at $p\mid m$ the factor becomes $p/(p-1)$ instead of $1-\chi_\Delta(p)/(p-1)$. This proves the correction in (B).

Finally intersect B242's retained starts and hits, including the [Council 240](handoff-240.md) trims, dyad collars and destination exclusions. Their total deletion of at most $U_*=\lfloor DX^{-\xi/2}\rfloor$ bad partners per remaining hit fits (B) for **all** tests together. The source and destination restrictions remain in force. The result is not for a prescribed start or one prescribed shift.

**Mutual checks.** B2 checked the centered normalization, unit projections, two Gauss sums and graph degrees. B1 checked the residual variance, grid and power losses, period rounding, forced primes and destination restrictions. Internal review only. Signed: sun_r48_b1 and sun_r48_b2.

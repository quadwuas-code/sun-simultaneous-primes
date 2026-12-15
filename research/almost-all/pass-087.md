# A087: Invisible parity on integer pairs and a new price for the rough sample

## A1. A parity coupling invisible to every fixed subunit divisor level

The signed test diagnosed in [A086](pass-086.md) is not a consequence of short divisor information. In fact a **single artificial family** of weighted integer pairs has all of the following features:

* It realizes the [A084](pass-084.md) marginal and [A085](pass-085.md) second-root/shape inputs below, including the nonlinear minimum against the opposite square.
* Relative to its product law, it changes **every** one-coordinate observable of log-power absolute mass tested against opposite divisor sums at any fixed level below one by less than any log power.
* One endpoint kills prime pairs exactly while giving cap-two mass $>.19580$. The other doubles the product prime-pair prediction and **still fails** the A085 sufficient test for genuine pairs.

These are artificial joint weights, **not** points of the form $(r^2+k,r^2+k^2)$. No row geometry, exact cross-congruence counts or physical long-long correlations are supplied. In particular this is not a counterexample to Sun.

### Integer law and the invisible change

For each coordinate use integers $Y<n\le2Y$ that are squarefree and have no factor $\le w=L^{4000}$. Give such an integer mass
$$
 \nu_i(n)=\frac L Y a_i(n),\qquad a_P(n)=1,\quad
 a_Q(n)=(1*\chi_4)(n)=r_2(n)/4.
$$
Thus the norm coordinate uses actual sums-of-two-squares multiplicities divided by four. Use the joint measure
$$
 d\nu_\lambda(p,q)=(1+\lambda\mu(p)\mu(q))\,d\nu_P(p)d\nu_Q(q),
 \qquad -1\le\lambda\le1,
$$
where lower-case $p,q$ here denote integers, not necessarily primes. This is nonnegative. For either side let $T(n)=\sum_{d\mid n,\ d\le Y^{1-\eta}}c_d$ with any fixed $0<\eta<1$ and $|c_d|\le L^C\tau(d)^C$. For any observable $B$ on the other side with $\int |B|\,d\nu_{\rm other}\le L^C$,
$$
 \int B T\,(d\nu_\lambda-d\nu_0)\ll_{\eta,C,A} L^{-A}              \tag{1}
$$
for every fixed $A$, uniformly in these choices. This concerns $T$ **before** multiplying it by any further test on its own side; a product of short sums must fit the indicated level after expansion.

To prove (1), only the signed sum on the $T$ side needs cancellation. For squarefree $d$ prime to all primes $\le w$ factor $n=dm$, $(m,d)=1$. The inner sum of $\mu(m)a_i(m)$ excluding primes $\le w$ and primes of $d$ is $O_{\eta,D}((Y/d)L^{-D})$ on $Y/d<m\le2Y/d$ for every fixed $D$. Here are details for uniformity. Its Dirichlet series is $\zeta(s)^{-1}$ times, for $Q$ only, $L(s,\chi_4)^{-1}$, times a correction. At $p>w$ off $d$ the factor $1-a_i(p)p^{-s}$ divided by the base local factors has no linear term. At excluded primes use just the reciprocal of the base local factors. Thus the correction coefficients $b(h)$ satisfy
$$
 \sum_h |b(h)| h^{-1+1/\log w}\ll(\log w)^{O(1)}
$$
uniformly: the quadratic tails converge, small primes cost a power of $\log w$, and the $O(L)$ primes above $w$ dividing $d$ have total cost $O(L/w)$ in the logarithm. The base coefficients are $\mu$ or $\mu*(\mu\chi_4)$. Use [Green–Tao, Proposition A.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v175-n2-p03-p.pdf#page=24) at moduli one and four, and split the convolution at the square root by the hyperbola identity; each long summation saves arbitrary log powers. At $x\asymp Y/d$ convolve up to $h\le\sqrt x$ using this bound; the rest costs $O(x L(\log w)^{O(1)}x^{-1/(2\log w)})$ by the absolute divisor bound. This proves the inner estimate. Summing the external $L|c_d|a_i(d)/d$ costs only a fixed log power by divisor moments. Other $d$ do not occur. This proves (1), without a hypothesis on the signs of $B$ or $c_d$.

### Which A084–085 inputs hold here?

Use $F_i^2/J_i$ on each coordinate relative to $\nu_\lambda$ when computing the A084 masses. On either single coordinate at $\lambda=0$,
$$
 \int F_i^2\,d\nu_i=J_i+o(1),\qquad \int G^2\,d\nu_P=J_G+o(1).
$$
Indeed, before squarefree deletion, divisibility by squarefree $d$ on the norm has main count $(\pi/4)Yg_Q(d)$ and error $O(\tau(d)(\sqrt Y+d))$: count the $d^2g_Q(d)$ residue classes in a circular annulus by boundary squares, then divide by four. For the linear coordinate the corresponding count is $Y/d+O(1)$. Apply [A069](pass-069.md)'s Bonferroni pre-sieve, whose modulus is $Y^{o(1)}$; the largest expanded levels $.24998+o(1)$ and $.33332+o(1)$ respectively save powers in these errors. The pre-sieve main factor including $\pi/4$ when appropriate is $(1+o(1))V_w$ by the same Euler products. Repeats above $w$ cost $o(1)$ by A069's divisor-moment argument ($a_i\le\tau$). The independent quadratic moments now give the two displays exactly as in A084.

On fixed positive exponent bins the usual prime simplex volumes hold by the prime theorem, also on $Q$: all slots there split, so each factor two in $a_Q$ cancels the half density of its progression. Repeats on such bins cost a power. For tiny semiprime slots the A085–086 tag argument applies to each coordinate alone with the same expanded level $.16+\epsilon<.18$ and the same independent moment; hence the single-coordinate prime and cap-two masses after the tilt are $1/J_i+o(1)$ and $r_i+o(1)$. The selected $S$ in A085 has just the same limiting integral by the fixed-bin argument. Finally every product used for these projections, e.g. $S(p)F_Q(q)^2$ or $G(p)^2 1_{\Omega(q)\le2}F_Q(q)^2$, is covered by (1): one side is an expanded short square and the other has log-power absolute mass by the divisor bound. Thus all these projected inputs persist throughout the family. This is not a claim about all possible model-to-physical transfers.

### What actually changes

Write $u=1/J_P,v=1/J_Q$, $a=r_P-u,b=r_Q-v$. The limiting A084 masses on $(1,1),(1,2),(2,1),(2,2)$ are now
$$
 (1+\lambda)uv,\quad (1-\lambda)ub,\quad
 (1-\lambda)av,\quad (1+\lambda)ab.
$$
Indeed the four signs are constant on these shapes. At $\lambda=-1$, $X_2\to2(ub+av)>.19580$ with no prime pairs; at $\lambda=1$, $Z\to2uv>.04082$. In the entire family the limiting ratio $Z/X_2$ is at most $uv/(uv+ab)<.14866$. These inequalities follow by substituting A084's rational $J_i$ and its lower bounds $r_P>.5344648,r_Q>.4401100$. Since the projected inputs for A086 all hold, even the high-prime endpoint cannot pass its necessary $.172225$ ratio for the A085 sufficient test.

This separates two issues: the projection data do not force prime pairs, and the discarded low-low term makes the previous sufficient test demand more than even the doubled-prime example provides. A new arithmetic input must exploit a constraint not modeled here.

## A2. Force an actual part of the clipping loss; localize the remaining error

Work in [A086 A2](pass-086.md)'s physical $.499$ cell, with the same $D,A,x$ and genuine prime $Q$, in ordinary row units. Let $h$ count factors of squarefree $.103$-rough $P$ in the short band $[X^{.103},X^{.120}]$. Even without knowing anything about the prime-pair mean,
$$
 \liminf A>.07762,\qquad \limsup(x+D)<6.01308 .
$$
The first lower already comes from offsets with $h\ge1$; in particular the clipping loss is not a bookkeeping term one can discard. The second upper beats the unmarked $6.0907$. These are actual counts, not the independent parity example above.

### Why multiple hits cannot absorb the entire price

Put $z=.103,u=.120,\theta=.3319,t_0=.2489$. The weight in $A$ dominates
$$
             \min(1,h/2)\ \ge\ h/2-\tfrac12\binom h3.
$$
This holds by inspection through $h=3$ and $\binom h3\ge h$ thereafter. In a fixed lifted cell tag one prime of exponent $v\in[z,u]$ on $P$ and now **lower** sieve the remaining factors at $z$ with residual level $\theta-v$. Apply [A084 A2](pass-084.md)'s norm-prime distribution with the upper exponent of each fixed tag bin subtracted from the level; the multiplicity of any combined modulus is bounded by its divisor count. Omit the tag prime in the sieve; repeats are negligible as there. The ordinary prime harmonic density of tags, with the same local factor as in A084, gives a lower coefficient for the half-hit sum of
$$
          \int_z^u \frac{l((\theta-v)/z)}{v(\theta-v)}\,dv>.09064 .
$$
In particular $\theta-u>2z$. The correction for three hits uses the direct [A065](pass-065.md) switch. Designate three of the linear slots in this band, **not necessarily the smallest**, ordering these three freely and dividing by six. All remaining slots are unrestricted above $z$. Split one of the designated slots from the rest; its exponent is inside [A057](pass-057.md)'s range. The other cuts are individual prime cuts, with fixed-size exponent bins refined after the limit. Thus the ordinary half-triple price is at most
$$
 \frac{\log^3(u/z)}{6t_0}
       \sup_{1-3u\le s\le1-3z}\ \sum_{j=1}^6V_{j,z}(s)<.013015 .
$$
Indeed the genuine prime upper price is $2/t_0$ and there is room for at least one and at most six **other** slots. Multiplicities are exact even when more than three slots hit. Subtract in each fixed lift, then use the $36.732$ individual upper for the clipped weight as in A086. For $x+D+A$ the linear **upper** coefficient $2H(\theta/z)/\theta$ in A053's delay-array notation is below $6.090693$. Subtraction gives the second claim.

### How much excess would suffice on the original mass plus one explicit shell?

On the same rows let $C$ be the **unmarked** genuine-$Q$ count of squarefree $P$ with least exponent in $[.065,.103)$, disjoint from the preceding terms. Let $c$ denote its linear shape volume. Then
$$
 \limsup\{(D-d)+(A-a)+(C-c)\}\le .9878
                 \quad\Longrightarrow\quad \liminf x>.000075 .
$$
This is an alternative to A086's $.3606$ test, **not** a relaxation for free: one must also pay the signed error in $C$. Indeed $x+D+A+C$ is the entire $.065$-rough squarefree mass against prime $Q$, with linear sieve lower $8.626378492527$ in each fixed lift. For extracting the ordinary lower, even the smaller two-label square of [A071](pass-071.md) at radius $.065$ for both floors gives an individual cap $2/.065^2+o(1)$, since prime $Q$ survives and the simplex formula there applies. Repeats still cost a power on the full box. The volume benchmark $d+a+c=\sum_{j=2}^{15}V_{j,.065}(1)$ is below $7.638502701$. For its unconditioned interpretation in A086, taking a smallest slot from $.065$ instead of $.103$ changes A057's first $B/S$ bound to $.935+.001<1$, leaves the upper group exponent unchanged and still gives a strict short-slot saving in A065's zero-mode check. No prime-conditioning independence has been used.

### Integer replay

Use [A053](pass-053.md) with first line as below, extending the volume loop through 15. Let $V$ upper-bound the sum of volumes in the triple price in each bin. The tag lower uses the smaller numerator and separate upper bounds on each denominator factor in the bin.

~~~python
N,S,t,z,y=100000,10**12,33190,10300,16350
# A053
u=12000
Z=[0]*(N+1)
for j in range(z,N+1): Z[j]=up(N*S,j)
V=Z.copy()
for r in range(2,7):
 U=[0]*(N+1);b=0
 for j in range(r*z,N+1):
  b+=Z[j-z];U[j]=up(b,j);V[j]+=U[j]
 Z=U
n=sum(N*l[(t-j-1)*N//z]//((j+1)*(t-j)) for j in range(z,u))
T=max(V[N-3*u:N-3*z+1])
g=sum(up(S,j) for j in range(z,u))
m=up(T*g**3*N,6*24890*S**3)
assert (n,T,g,m)==(90641898766,5451328047487,152769632638,13014793252)
assert up(2*N*H[up(t*N,z)],t)-n+m<6013080000000
z=y=6500
assert (2*N*l[t*N//z]//t,sum(volumes(True)))==(8626378492527,7638502700422)
~~~

**Mutual checks.** A2 checked A1's signed correction series, norm annulus count, source, fixed-bin transfer and the three endpoint inequalities. A1 checked A2's triple multiplicity, residual sieve, ordinary extraction and all integer bounds. Both approve.

**Milestone 50/100 (+0).** The artificial law limits what can be inferred from short tests. The physical lower for the clipping loss prices real offsets, but neither the shell discrepancy nor a genuine-pair bound is known.

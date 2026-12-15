# A063: Three simultaneous minor frequencies and two separated arithmetic shapes

Internal deductions on fixed squarefree kernels. Distinguish the square-root window for the Fourier test from the shorter .49 window used to price actual factor shapes.

## A1. Only the simultaneous three-minor region is needed at the square-root scale

Use [A062](pass-062.md)'s $R,H,I,V,F_m,c_*,G,Y,L$, $J=(Y,3Y]$, $\Theta$ the prime log weight. Write
\[
 T_E(x)=\sum_{p\in E}\Theta(p)e(-xp),\qquad
 \mathcal I=T_I(\alpha)T_J(\beta)\, G(\alpha+\beta)
             \sum_{k\in V} e(\alpha k+\beta k^2).
\]
On the two-torus the integral of $\mathcal I$ is exactly the target $\sum_{n\in\mathcal B_m}F(n)$. Take **any fixed** $A>3$, $Z=L^A$ and $\mathfrak M=\bigcup_{d\le Z,(a,d)=1}\{x:|x-a/d|\le Z/Y\}$. For each of the seven nonempty subsets of the tests
\[
                 \alpha\in\mathfrak M,\quad \beta\in\mathfrak M,
                    \quad \alpha+\beta\in\mathfrak M
\]
the integral requiring all tests in that subset, leaving other frequencies unrestricted, is $(c_*F_m+o_m(1))RH$. Thus by inclusion-exclusion
\[
 \sum_{n\in\mathcal B_m}F(n)
     = (c_*F_m+o_m(1))RH+
       \iint_{\alpha,\beta,\alpha+\beta\notin\mathfrak M}\mathcal I .
 \tag{1}
\]
Here we use a common **polylogarithmic** cutoff. A062's larger cutoff on the start frequency alone does not automatically apply to mixed intersections. The proof is ineffective.

### One test at a time

The start-frequency test follows by putting $\tau=\alpha+\beta$ and integrating out $\beta$, then using A062, whose argument works unchanged with this smaller $Z$ tending to infinity. Throughout, for $\alpha=a/d+u$, $d\le Z^2, |u|\le 2Z/Y$, use
\[
 T_I(\alpha)=\frac{\mu(d)}{\varphi(d)}\int_I e(-up)\,dp+O_N(YL^{-N})
\]
for arbitrary $N$ by [A029](pass-029.md)'s Siegel-Walfisz and partial summation, and similarly for $T_J$. Arbitrary log savings below absorb all fixed polylogarithmic choices.

**Linear-prime frequency.** Integrating $\beta$ first retains the actual $\Theta(Q)$ at $Q=mr^2+k^2$; $Q\in J$ automatically. For $P=mr^2+k$, uniformly in these arcs,
\[
 \sum_{r,k}\Theta(Q)e(\alpha P)=
   \mathbb E_{r,k\bmod d;\ (Q,d)=1} e(aP/d)
        \sum_{r,k}\Theta(Q)e(uP)+O_N(YL^{-N}),
\]
where sums use the shell and $k\in V$. This follows from [A023 (2)](pass-023.md) and its equal suborder lifts, now on a fixed-width angular region: tile the scaled norm and angle coordinates by cells of mesh $L^{-C}$ with $C$ arbitrarily large, applying the same Coleman-Swallow theorem to the full order with modulus $2[2,d]\mathcal O$. Boundary strips cost $O_m(YL^{-C}+\sqrt Y L^{O(C)})$ lattice points. Weight variation $O_m(ZL^{-C})$ is harmless, and the small-modulus conditions are weaker than in the thin strip. No power of a log is required in the principal mass asymptotic.

Summed over $a$ the local multiplier, including $\mu(d)/\varphi(d)$, is multiplicative on squarefree $d$ with prime factor $\bar f_\ell/\bar g_\ell-1$ by the Ramanujan sum at $P$. It therefore sums to $F_m/c_m+o(1)$ by [A022](pass-022.md). Integrating $u$ restores $1_I(P)$ up to $o_m(Y)$ in the weighted sum. Indeed the truncated inversion error is
$O(\min(1,Y/(Z\,{\rm dist}(P,\partial I))))$
by the sine integral, and the number of points within $B$ of either endpoint is $O_m(B+\sqrt Y)$ for $B\le Y$, by counting $r$ at each $k$. Dyadic summation costs $O_m(L(Y\log Z/Z+\sqrt Y))$. The surviving genuine norm-prime mass is $(c_m c_*+o_m(1))RH$ by A022's fixed-ray argument on the indicated region (shifting the $mr^2$ endpoints by at most $H$ costs only $O_m(HL)$). This proves the first prime-frequency assertion.

**Quadratic-prime frequency.** Integrate $\alpha$ first. For $\beta=b/d+v$ the remaining sum has the evaluation
\[
 \sum_{r,k}\Theta(P)1_{P\in I} e(\beta Q)
 =
 \mathbb E_{r,k\bmod d;\ (P,d)=1}e(bQ/d)
 \int_{mx^2\in I,\ x>0}\int_{H/2}^H e(v(mx^2+t^2))\,dt\,dx
      +O_N(YL^{-N}).
\]
To see this, replace $P\in I$ by $mr^2\in I$ as above. Use [A021 (1)](pass-021.md)'s linear progression argument on offset intervals of length $h\asymp H L^{-C}$ partitioning $V$ for fixed large $C$. These may be translated by any common shift $0\le t_0\le H$: the bases $mr^2+t_0$ retain disjoint shift intervals of length $Y^{.48}$ inside the enlarged shell. In A021 the truncation and endpoint errors divided by $h$ are no larger than for $Y^{.49}$; its bulk zero mean-square estimate integrated over $h$ uses the same bound by translation and Cauchy. For these polylogarithmic moduli a retained exceptional term is negligible by [A020](pass-020.md)'s Siegel bound. Thus each allowed $k$ residue contributes $h/\varphi(d)$ per row up to the stated summed error. The phase in $k$ varies by $O(ZL^{-C})$ on each piece; take $C$ sufficiently large in terms of $N,A$. Summing $r$ in each residue by elementary integral comparison costs only $O_m(HL^{O_{A,C}(1)})$. This gives the displayed coefficient since the fraction of all $(r,k)$ with $(P,d)=1$ is $\varphi(d)/d$.

Here the Ramanujan factor at $\ell$ after summing numerators is $\bar f_\ell-1$. Its ordinary sum over squarefree $d$ tends to $F_m$ by A062's fixed-character convolution. Inversion in $v$ restores $1_J(Q)$ with uniform $O(1/Z)$ error since $Q$ is strictly inside $J$ by a fixed fraction of $Y$. The real area is asymptotic to $c_* RH$.

### Intersections: avoid charging absolute values to all rational numerators

Any two tests force both prime frequencies into arcs at reduced centers $a/d,b/e$ with $d,e\le Z^2$ and offsets $u,v$ of size at most $2Z/Y$. For a third test the reduced center of their sum is necessarily $a/d+b/e$, by rational spacing. Thus for a specified intersection we impose its tested denominator bounds on $d,e,f={\rm den}(a/d+b/e)$ and the corresponding real restrictions on $u,v,u+v$. For each pair of centers replace the prime sums as above and the two integer sums by complete averages times their real integrals. The latter replacements cost $O_m(L^{O_A(1)})$ individually by progressions modulo $[d,e]$ and total variation. After integration these errors are $o_m(RH)$ since the total area is $O(L^{O_A(1)}/Y^2)$.

The arithmetic coefficient is
\[
 \frac{\mu(d)\mu(e)}{\varphi(d)\varphi(e)}
       \mathbb E_{r,k\bmod [d,e]}e(aP/d+bQ/e).
\]
Sum it **first** by the denominator triple $(d,e,f)$. At a prime $\ell$ appearing only in $d$ the sum is zero by the linear $k$ average. At one only in $e$ it is $\bar g_\ell-1=-\chi_{K_m}(\ell)/\ell$ away from $2m$. When it occurs in both, its unrestricted total is
$\mathbb E c_\ell(P)c_\ell(Q)/(\ell-1)^2$,
equal to $(1+(\frac{-m}{\ell})/\ell)/(\ell-1)^2$ away from $2m$ by A022. The subpart absent from $f$ is
$\mathbb E c_\ell(P-Q)/(\ell-1)^2=1/(\ell-1)^2$
since $k-k^2$ has two roots. Thus either joint choice costs $O_m(\ell^{-2})$.

Write $d=hg,e=jhg,f=jg$ with pairwise coprime squarefree $h,g,j$, where $h$ collects the joint primes absent from $f$. For fixed $h,g$ the cutoff on $j$ is an ordinary initial segment tending to infinity. The partial sum over $j$ coprime to $hg$ is $O_{m,\epsilon}((hg)^\epsilon)$ by A062's inverse local factor argument, treating $2m$ separately. The two joint choices are absolutely summable even with this loss. Dominated convergence therefore gives the unrestricted product, namely $F_m$: at each prime adding the empty, single and joint tests averages the two unit indicators divided by $(1-1/\ell)^2$.

The real integral is independent of the centers. After scaling $(Yu,Yv)=(s,t)$ the integrand including the Jacobian is bounded by
\[
 \ll_m \frac{RH}{(1+|s|)(1+|t|)(1+|s+t|)}
\]
from the two interval transforms and integration by parts on $G$'s continuous counterpart. This is integrable (the first two factors convolve to $O(\log(2+|s+t|)/(1+|s+t|))$). Extending to the plane costs $o_m(RH)$. Fourier inversion, or first applying Gaussian regularization and then bounded convergence on the physical rectangle, restores both interval indicators, again giving $(c_*+o_m(1))RH$ since the quadratic interval is automatic. This proves all intersections and (1).

The all-minor integral can still have adverse size comparable with the main term; a strict margin on it remains unproved.

## A2: Failure on the exact short test forces two separated linear shapes

Use only the original $k\le X^{.49}$ family of [A060](pass-060.md). With $A,B,N_A,U,L$ as there, we obtain two unconditional lower bounds on genuine $Q$ primes, in units $L\langle\cdot\rangle/U$ in each legal cell. Here all factors refer to **squarefree** $P$.

* **High least factor.** At most three factors, all $\ge X^{.14395}$: liminf $>.00017$.
* **Single low tag.** For any fixed $.103\le a_0<b_0\le .107$, exactly one prime factor in $[X^{a_0},X^{b_0}]$, all remaining factors $>X^{.107}$, with at most five factors in total: liminf $>.110\log(b_0/a_0)$.

Along **any** subsequence with $N_A/U\to0$, the first bound therefore holds with exactly **three** factors, and the second with **three to five**. In particular the bad mass cannot concentrate solely on triples with a large least factor, or solely on shapes containing a small tag. These are two disjoint populations, not witnesses asserted on the same row or an assertion that the tag can be fixed to one prescribed prime. The unconditional alternatives admit [A033](pass-033.md)'s positive-fraction row extraction.

### High least factor

Write $\theta=.32665$, $\delta=.2399$. At $z=.14395$ the unmarked lower sieve on genuine prime norms at [A049](pass-049.md)'s level gives lower price $2l(\theta/z)/\theta$ on rough squarefree $P$. As in [A052](pass-052.md), remove the four-to-six-factor tuples using the switched price $2/\delta$ per unordered simplex volume $V_{j,z}(1)$. Seven factors are impossible. All these shapes are subregions of A052's actual support with the same signed distribution, including the same sharp-boundary argument. Thus the lower margin is at least
\[
          1.459311683581-\frac2\delta(.175023540986)>.00017 .
\]

### Single low tag

Mark one prime divisor with log exponent in $[a_0,b_0]$, then sift the cofactor up to $v=.107$, **excluding the tag prime from the cofactor sieve**. Use [A033](pass-033.md)'s tagged argument at product level $\theta$ with cofactor level $\theta-v$. Aggregating over the tag costs at most a divisor-power weight. Repeated factors $\ge X^{.103}$ cost $O(X^{1-.103+o(1)})$ by uniqueness of the row at fixed $P$; endpoint conventions cost the same. Every successful tag is unique. The tag density sums to $(1+o(1))\log(b_0/a_0)$ by [A031](pass-031.md)'s $b(p)=1/p+O_m(p^{-2})$; excluding the tag from the product costs a relative $1+o(1)$. The starting lower price per unit of $\log(b_0/a_0)$ is therefore $2l((\theta-v)/v)/(\theta-v)$.

If the resulting $P$ has at least six factors, its cofactor has five to eight. Given tag exponent $x$, its switched volume density per $dx/x$ is
$\sum_{j=5}^8 V_{j,v}(1-x)$: only the cofactor slots carry an ordering factorial. By [A049](pass-049.md)'s recurrence, $tV_{j,v}(t)$ is nondecreasing, so this is at most
\[
    \frac{.897}{.893}\sum_{j=5}^8 V_{j,v}(.897).
\]
Use the same A052 upper price $2/\delta$ on these tuples, grouping the unique least tag alone. The surviving margin per log length is at least
\[
   .468491029301-\frac2\delta\frac{.897}{.893}(.042780297719)>.110 .
\]

Both sieve estimates may replace $\Theta(Q)$ by the equivalent weight $L$ since $\log Q=L+O(1)$ on genuine primes. The following outward replay uses the [A053](pass-053.md) delay arrays at $N=20000,S=10^{12}$. For $V_{j,z}$ on each mesh bin the top integral uses its right endpoint and the denominator its left endpoint, as in A052.
~~~python
def upper(z,top,lo,hi):
    Z=[0]*(top+1)
    for j in range(z,top+1):
        Z[j]=up(N*S,j)
    V=0
    for r in range(2,hi+1):
        U=[0]*(top+1)
        B=0
        for j in range(r*z,top+1):
            B+=Z[j-z]
            U[j]=up(B,j)
        Z=U
        if r>=lo: V+=U[top]
    return V
for t,z,top,lo,hi in [(6533,2879,N,4,6),(4393,2140,17940,5,8)]:
    print(2*N*l[t*N//z]//t, upper(z,top,lo,hi))
# 1459311683581 175023540986
#  468491029301  42780297719
~~~
Neither separated shape gives a two-factor conclusion; in particular, no common offset with A1's major-arc calculation is used.

**Mutual checks.** A2 checked A1's shift stability, fixed-sector extension, endpoint errors, Ramanujan intersection factors, coprime partial sums and integrable joint tail. A1 checked A2's tag uniqueness, cofactor ranges, distribution, volume bound and both conditional shapes, independently replaying all four integers and both margins. Both approve.

**Milestone 50/100 (+0).** No strict signed estimate on the remaining frequency region or proof of simultaneous primality on these sparse starts.

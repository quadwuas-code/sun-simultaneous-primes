# C152: Local twists on the actual vector and a nine-factor partner under Dirichlet GRH

**55/100 (+0).** Under a stronger external hypothesis the original signed vector passes the cell tests without any subtraction. In the separate short offset window every sufficiently large start has many linear primes with a squarefree partner of at most nine prime factors. Neither the packet bound nor the all-start two-prime price follows.

## C1. With the stronger external input, the actual vector stops before its first subtraction

**Separate external premise.** We use primitive Dirichlet GRH, including modulus one. [OpenAI family 384](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/384.md) is stronger than C150's family 003. We inspected the [comparator mapping](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/ComparatorChallenges/ExtendedRiemannHypothesis.json) and the [solution declaration](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L214), not just the challenge statement. [Andrew Sutherland's MIT verification report](https://math.mit.edu/~drew/erh/index.html) records a build, standard axioms and both kernel replays at release 0a7d702ba75d. The cited solution file has the same blob f6bed7af5853dd363e17084382ad94a6ee6f7b09 there and at our pin, not a comparison of all imports. We did not rebuild it. The following deductions are **conditional on that external GRH input**, not part of the formalization.

On **every** disjoint $W$-block, with [C144](pass-144.md)'s whole signed $Y$ and [handoff 150](handoff-150.md)'s $U$-cells, for all common $\alpha,t$ in [C149](pass-149.md) we obtain
$$
 \boxed{\displaystyle
 \sum_C \frac1U \sup_{I\subset C}
 \left|\sum_{m\in I}Y_m m^{it}e(\alpha m)\right|^2
                  \ll W X^{-.085+o(1)} .}                              \tag{167}
$$
Thus under either atom rule the largest possible first correlation is $\ll W X^{-.0425+o(1)}$ by Cauchy. Since $d_\tau+.0003\le.0387$, the legal descent is empty on every block. With this input the proposed sufficient test is exactly the raw $\mathcal E_K(Y)$ estimate: not just a bound after choosing a favorable subtraction. The estimate is still open.

### A short-interval additive displacement at square-root Mellin cost

Let $U\le V\le X$, $I\subset(X,5X)$ of length at most $V$, and choose
$$
 \alpha=a/q+\lambda,\quad (a,q)=1,\qquad
 q\le V/\sqrt X,\qquad |\lambda|\ll\sqrt X/(qV)
$$
by Dirichlet approximation. Take one such choice for all cells when $V=U$. Write $D=X^{.4566}$ and $G_0(m)=\sum_{d\mid m,\,d\le D}\mu(d)$. For $F=\Lambda,G_0$ we have
$$
 \sum_{m\in I}F(m)m^{it}e(\alpha m)
  = c_F(a,q)\int_I x^{it}e(\lambda x)\,dx
       +O\big(X^{1/4+o(1)}\sqrt V\big),\qquad |c_F(a,q)|\le X^{o(1)} .   \tag{167a}
$$
This also holds throughout $|t|\le X^2$. The main term must not be dropped on a single cell.

Here are details of the Dirichlet bounds. Euler factors omitted from an imprimitive character do not vanish at positive real part. For fixed $0<\epsilon<.1$ and $\sigma\ge1/2+\epsilon$, write
$$
 F_\chi(s)=L(s,\chi)\left(\frac{s-1}{s+1}\right)^{1_{\chi\ {\rm principal}}}.
$$
GRH gives an analytic logarithm. Uniformly for polynomial modulus and height, $F_\chi^{\pm1}$ and $F_\chi'/F_\chi$ cost $X^{o(1)}$. Indeed the branch at $2+i\Im s$ from the Euler product and the displayed correction is bounded on the concentric disk of radius $1/2$. On radius $3/2-\epsilon/4$ its real part is $O_\epsilon(\log X)$ by the character partial sums with the pole canceled as in [C150](pass-150.md). The Taylor estimate from [C147](pass-147.md) bounds the logarithm itself by $O_\epsilon(\log X)$ on radius $3/2-\epsilon/2$. Three circles for the logarithm gives $O_\epsilon((\log X)^{1-c_\epsilon})$ on radius $3/2-3\epsilon/4$, with $c_\epsilon>0$. Cauchy's estimate and absolute convergence farther right suffice.

Consequently for $R\le X$, uniformly also in the sharp cutoff,
$$
                 \sum_{r\le R}\mu(r)\chi(r)r^{-s}\ll_\epsilon X^{o(1)}.
$$
For $R\ge1$ smooth the cutoff at the half-integer above $\lfloor R\rfloor$ over width $1/4$ and insert a smooth lower cutoff between $1/4$ and $3/4$. Mellin-invert against $1/L(s+w,\chi)$ and shift from $\Re w=2$ to zero; the pole of a principal $L$ gives a zero, not a residue. On that line the transform is $O(\log X)$ through height one and $O(1/|\Im w|)$ beyond by variation in log coordinates. Higher derivatives there have $L^1$ norms $\ll_j X^{j+1}$, making heights above $X^{10}$ negligible by repeated integration. The preceding logarithm argument with $X$ enlarged to include the height gives the required polynomial growth on the tails.

For $\Lambda$ expand the rational phase on units in characters with coefficient absolute sum $\le\sqrt q$ and use $-L'/L$ as in C150. Nonunit prime powers cost $X^{o(1)}$. For $G_0$ split $(m,q)=g$ and expand on units of $q/g$ at $m/g$ with cost $\le\sqrt{q/g}$. For each resulting character $\chi$ the exact Dirichlet series is
$$
 \sum_{g\mid m}\frac{G_0(m)\chi(m/g)}{m^s}
  =g^{-s} L(s,\chi)
      \sum_{h_0\mid g}\mu(h_0)
         \sum_{\substack{r\le D/h_0\\(r,g)=1}}\mu(r)\chi(r)r^{-s}.
$$
The left sum is over positive multiples of $g$, and the character enforces the remaining coprimality. Indeed set $h_0=(d,g)$; for squarefree $d=h_0r$ we need $(r,g)=1$, and $[d,g]=gr$. The extra coprimality simply induces a character to modulus $q$. Thus both expanded series cost $\sqrt q X^{o(1)}$ on $\sigma=1/2+\epsilon$. Their residues at one are $\mu(q)/\varphi(q)$ for $\Lambda$ and $\sum_{q\mid d,\,d\le D}\mu(d)/d$ for $G_0$: use the principal character in the first, the period mean of each rationally twisted multiple indicator in the second.

In [C150 (163a)](pass-150.md)'s Mellin shift for $1_I(x)e(\lambda x)$ use the **short support** after smoothing over unit endpoints. In $y=\log(x/X)$ the support has length $O(V/X)$. If $x_0\in I$, restrict first to Mellin frequencies $|u+2\pi\lambda x_0|\ll X/V+|\lambda| V$ with a sufficiently large constant. Parseval and Cauchy bound the transform's integral there by $O(\sqrt{1+|\lambda|V^2/X})$. Outside, one integration by parts costs $O(1/|u+2\pi\lambda x_0|)$ by monotonicity and bounded variation. Polynomial-height tails are negligible as above. Hence the error on shifting the series twisted by $m^{it}$ is
$$
 X^{1/2+\epsilon+o(1)}\sqrt{q(1+|\lambda|V^2/X)}
                  \ll X^{1/4+\epsilon+o(1)}\sqrt V .
$$
The residue gives the integral. Taking arbitrarily small fixed $\epsilon$ proves (167a).

### Charge the stationary contribution only once

Return to $Y=B-G-E$ of C144. Partial summation inserts $v(m/X)$ or $v(m/X)\log m$ in (167a) at subpower cost, with the corresponding weight in each main integral. Higher prime powers cost $X^{1/2+o(1)}$ even on the full shell. The C144 remainder on each cell costs $\ll (U/X^{.0868}+\sqrt X)X^{o(1)}$. At $V=U$ all errors are therefore $\ll X^{.5425+o(1)}$ per cell, giving $\ll W X^{-.085+o(1)}$ after squaring and summing as in (167).

For the integral the derivative in cycles is $\lambda+t/(2\pi x)$ with derivative of magnitude $\asymp\kappa=|t|/X^2$. At the cell nearest a crossing of zero and its neighbors, the supremum of the integral is $\ll X^{o(1)}/\sqrt\kappa$ by splitting at derivative size $\sqrt\kappa$ and integrating by parts. Include the closest endpoint if there is no crossing. At $j\ge1$ cells farther it is $\ll X^{o(1)}/(jU\kappa)$ by the first derivative. Thus the integral part of (167) is
$$
 \ll X^{o(1)}\left((U\kappa)^{-1}+(U^3\kappa^2)^{-1}\right)
      \ll X^{.5422+o(1)}
$$
since $U^2\kappa\gg X^{.0428}$. This uses the common frequencies and the same rational approximation for every interval. It proves (167).

At $V=W$ the displacement has $|\lambda|X\ll X^{.7595}\ll |t|$, so the integral is $O(X^{1+o(1)}/|t|)$. The net bound for $Y$ on each interval of length $W$ is $W X^{-.0868+o(1)}$, now limited by $E$. In particular even $X^{.063}$ waves with unit squared coefficient sum cost $\ll W X^{-.0553+o(1)}$ there by triangle. Summing blocks excludes [C151](pass-151.md)'s $X^{1-.0315-o(1)}$ coherent correlation for the **actual** $Y$. This is not an estimate on an arbitrary superposition of all modes in a packet or a result at square centers.

## C2. An all-start nine-factor bound under the stronger external hypothesis

**Separate assumption.** Take primitive Dirichlet GRH as stated at the [#384 solution](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L215) ([scope](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/384.md)). We checked the statement, not a local Lean replay. We give a **conditional** deduction separate from [C151](pass-151.md)'s weaker-input cap of 25. Imprimitive local factors have no zeros to the right of the critical line. Hence [C150 (163a)](pass-150.md)'s argument applies with $1/2$ replacing $7/8$ and disk radius $3/2-\delta/2$. In particular we have C150's uniform prime bands and, for $P=n+k$ on the C151 window, the estimate in every unit class mod $d\le X$
$$
 \sum_{2M<k\le2.1M,\ P\equiv b\bmod d}\Theta(P)
         = \frac{M/10}{\varphi(d)}+O(X^{1/2+o(1)}).
$$
Use character orthogonality; all higher prime powers together cost $X^{1/2+o(1)}$.

Write $\mathcal C_a$ for [C151](pass-151.md)'s sample with threshold $X^a$ in place of $Z_*$, and $U_a=(M/10)G_{X^a}(n)/L$. Put $a=.0075$. Then on **every sufficiently large start**
$$
 \boxed{\quad|\mathcal C_a|>.796\,U_a,\qquad
       \#\{k\in\mathcal C_a:\Omega(Q)\le9\}>.040\,U_a .\quad}            \tag{168}
$$
This is the actual short window $M=\lceil X^{.52501}\rceil$, not Team B's high half. All its genuine prime pairs survive. Also $U_a/U_*\sim1/7350$, so this gives fewer offsets than (166) in exchange for the much lower cap.

### Lower the cutoff price by charging the first failed prime

Begin with $a_0=.0025$. For every squarefree marked product $d\le X^{.025}$ the normalized prime sum with $d\mid Q$ has main density $f(d)$, since all $P$ are units there. More explicitly the main sum is $(M/10)f(d)$, with error $X^{1/2+o(1)}$ by the root count. This gives total error $X^{.525+o(1)}$ with any divisor-bounded weights, affordable with room. Use [C100 (64)](pass-100.md)'s lower at $c=1,T=328$: $.0025(9.7975)<.025$, the relative gap is below $.0003$, and **no** signed prime minorant is needed. By [C081](pass-081.md)'s square and collision discard, dividing out the log-prime weight gives $|\mathcal C_{a_0}|>.9996\,U_{a_0}$ eventually.

For a first failure $p$ with $u=\log_X p\in(a_0,a]$ mark $p\mid Q$, forbid all smaller prime divisors of $Q$ and sieve the actual linear primes by a **single quadratic** Selberg square of radius $X^D$, $D=(.025-u)/2$. The support fits since $pX^{2D}=X^{.025}$. All lcm and mark multiplicities are divisor bounded. Its main term before removing log weights is at most
$$
 (M/10) f_p G_{p^-}\ /\ \Pr(S_u\le D),
 \qquad S_u=\sum_{\ell<p}B_\ell\log_X\ell,
$$
where $G_{p^-}=\prod_{\ell<p}(1-f_\ell)$ and the independent $B_\ell$ have means $f_\ell$. Indeed the Selberg denominator is the sum through the radius of squarefree products of $f_\ell/(1-f_\ell)$, or the displayed probability divided by $G_{p^-}$. This is just a complete-mean calculation as in [C087](pass-087.md). The prime progression errors are summed once over the combined products; the mark is the largest prime.

Here $D/u\ge7/6$. For $s=\min(2.7,D/u)$,
$$
 \Pr(S_u\le D)\ \ge\ e^{-\gamma_{\rm E}}(2s-1-s\log s)+o(1).
$$
To verify this, replace the Bernoulli means by $1/\ell$ in the **limiting distribution** of $S_u/u$, as in C087: on each fixed positive exponent range apply C150's bands to the log Laplace transform, and the discarded near-zero interval of relative size $\epsilon$ contributes $O(\epsilon)+o(1)$ by its first moment. The limiting law is continuous: the transform is that of a sum of independent Poisson points with intensity $dx/x$ on $(0,1]$ (first truncate near zero); the part above $\epsilon$ has only an atom of mass $\epsilon$ at zero, since conditional on at least one point it has a density. This argument also gives uniformity for $u,s$ by compactness. For means $1/\ell$ count through $p^s$ by the harmonic sum of $\mu^2(d)/\varphi(d)$. To remove terms with a prime $\ell\ge p$ subtract at most
$$
 \sum_{p\le\ell\le p^s}\frac{\log(p^s/\ell)+O(1)}{\ell-1}
      =(\log p)(s\log s-s+1+o(1)).
$$
The full sum is $s\log p+O(1)$; multiply by Mertens' product. Overcounting the removed terms is harmless.

Thus in units $U_{a_0}$ the first-failure price is at most
$$
 \int_{a_0}^{a}\frac{a_0\,du}{u^2}
       \frac{1.782}{2s-1-s\log s}+o(1)<.734,
 \qquad s=\min(2.7,(.025/u-1)/2).
$$
Here $G_{p^-}/G_{X^{a_0}}\sim a_0/u$. The reciprocal bound increases with $u$ since $s\le2.7<e$. The certificate uses its right endpoints and integrates the $a_0/u^2$ factor exactly. Since $U_{a_0}/U_a\to3$, this proves the first assertion.

### Reprice three-factor marks on the same rough sites

Use [C099](pass-099.md)'s tangent on **all integer offsets** with $r=10$, $j=3$, $v=2101/2000$, $s=930/2000$, $t=1019/2000$. The joint square now forbids the quadratic roots through $X^a$. For marked $d$ of exponent $x<s$ the radius exponent $D=(.525-x)/2$ gives $D-\mathbb E S_a=D-a+o(1)>(t-x)/2$ eventually. Thus the same quotient bound works, with rounding $X^{.525+o(1)}$. Use bins of width $1/2000$ starting at index 15 for the prime factors, taking lower endpoints in the decreasing quotient. The directed upper is $<.756 U_a$ for the rejected orders $\ge10$. Subtracting proves (168).

~~~python
from fractions import Fraction as F
tax=0
for i in range(50,150):
    s=min(F(27,10),(F(500,i+1)-1)/2)
    y=(s-1)/(s+1)
    loghi=2*(sum(y**(2*j+1)/(2*j+1) for j in range(5))+y**11/11/(1-y*y))
    tax+=F(50,i*(i+1))*F(1782,1000)/(2*s-1-s*loghi)
assert tax<F(734,1000)
def up(a,b): return (a+b-1)//b
H=10**20
def loghi(i):
    a=2*i+1
    return up(2*H*((105*a**4+35*a*a+21)*(a*a-1)+15),105*a**5*(a*a-1))
B=[0]*15+[loghi(i) for i in range(15,930)]
f=[H]+[0]*929
for _ in range(3):
    f=[up(sum(f[i-j]*B[j] for j in range(i+1)),H) for i in range(930)]
C=sum(up(f[i]*(930-i),1019-i) for i in range(930))
lhs=40000*C
rhs=H*10*9*8*(9300-3*2101)
assert lhs*1000<756*rhs
~~~

The original price is not conditioned on this new roughness. No change is made to the $z=X^{1/2200000}$ candidates, the [C148](pass-148.md) separated squares and medium-prime bit in the two lines of [C139](pass-139.md), or the full matched debit. In particular the nine-factor lower cannot be substituted for prime hits in the pilot or the signed center.

**Mutual checks.** C2 checked the comparator, independent verification report and both solution blobs, reciprocal bounds, gcd expansion, short Mellin shift and stationary-cell exponents. C1 checked the support, first-failure marking, probability lower, joint tangent and sample distinction, reproducing the directed prices below .733488 and .755772. These are internal deductions using an external input. Signed: sun_r29_c1 and sun_r29_c2.

# C151: A packet obstruction after descent and a 25-factor partner

**55/100 (+0).** Many weak waves on real semiprime sites can pass every tested scalar bound and defeat even enlarged trimming. Their weights are artificial, not a counterexample for the target vector. In the separate long window C150's external input now gives more than the requested number of actual rows with at most 25 factors on every sufficiently large start. Neither prime-pair obligation is closed.

## C1. A rank-one input can pass every cell test and still fail the packet test

Take [C146](pass-146.md)'s disjoint prime intervals about $1.65\sqrt X$ and $2.1\sqrt X$, each of a sufficiently small fixed relative length. Write $a,b$ for their primes, so all products are distinct, inside $[3.2X,3.8X]$, and the [C144](pass-144.md) coefficient there is $-\log(ab)$. There are real $|A(a)|,|B(b)|\le1$ for which $D_{ab}=-A(a)B(b)\log(ab)$, zero elsewhere, satisfies
$$
 \boxed{\begin{aligned}
 \sup_{|I|\le U,\ \alpha\in\mathbb R,\ |t|\le X^{1.18}}
   \left|\sum_{m\in I}D_m m^{it}e(\alpha m)\right|
       &\le U X^{-.063+o(1)},\\
 \mathcal E_{22K}(D)&\ge X^{1.6145-o(1)} .
 \end{aligned}}                                                        \tag{165}
$$
Here $I$ is any integer interval and all scales, masks, packets and fine bands are unchanged. Summing the first bound over $U$-cells gives $X^{.937+o(1)}$ globally, better than the scalar exponent in [C150 (163)](pass-150.md). Even on a single $W$-block **no first subtraction is legal**, under either [C149 (161)](pass-149.md)'s bounded rule or [the square budget](handoff-150.md). Indeed the sum of the absolute cell amplitudes is $O(W/U)$ by Cauchy, and $d_\tau+.0003\le.0387$. Thus (165) persists after every allowed descent, even with the larger trim.

This is **not** the actual signed input $Y$. It rules out proving the target from general bilinear separation on that support plus these scalar and stopping bounds. Unlike a single multiplicative phase, the obstruction uses many individually weak waves in the same packet.

### Choose frequencies so every tested matrix has small squared mass

Use $L=\log X$, $P=\lfloor X^{.063}\rfloor$ and independent uniform real $t_i$ on $[X^{1.018},X^{1.018}+X^{.75}]$, $1\le i\le P$. For $v(m)=1_I(m)m^{it}e(\alpha m)$ as in (165), form the $P$ by $P$ matrix
$$
 C_{ij}=\frac1U\sum_{a,b}v(ab)\log(ab)
                      \cos(t_i\log a)\cos(t_j\log b).
$$
With probability $1-o(1)$ we have $\sum_{i,j}|C_{ij}|^2\le X^{o(1)}$ simultaneously on a grid of spacing at most $X^{-4}$ in $\alpha\bmod1,t$ and all such $I$ (at most $X^{12}$ tests). Here are the details of the uniformity.

* For $i\ne j$ condition on either frequency. In the other, say $t_j$, each exponential sum has distinct frequencies $\log b$ up to a common sign, with spacing $\gg X^{-1/2}$ and coefficient sizes $O(L X^{-1/2})$ since each $b$ allows $O(1+U/\sqrt X)$ choices of $a$. Hence the conditional second moment is $\le X^{-.5+o(1)}$.
* For $i=j$ each of the four sums has frequencies of one type $\pm\log(ab)$ or $\pm\log(a/b)$. They are distinct within that type, with spacing $\gg X^{-1}$ by integrality and the disjoint prime ranges. The coefficients have size $O(L/U)$ and there are $O(U)$ terms. Thus the second moment is $\le X^{-.335+o(1)}$.

Indeed for frequencies of spacing $\Delta$ the mean square over a length $T=X^{.75}$ is at most $O(1+L/(T\Delta))$ times the squared coefficient sum: expand, use $2|cd|\le |c|^2+|d|^2$ and sum by distance.

Call entries of size $>X^{-.07}$ large. A fixed diagonal entry is large with probability $\le X^{-.195+o(1)}$, independently across the diagonal. A fixed undirected edge $\{i,j\}$ has either orientation large with conditional probability $\le X^{-.36+o(1)}$ given either endpoint. A forest of $r$ such edges therefore costs $\le X^{-.36r+o(1)}$ for fixed $r$, integrating out one leaf at a time. For $r=140$ the chance of $r$ large diagonal entries or such a forest, even after union over the grid, is
$$
 \ll X^{12+o(1)}\big(P^r X^{-.195r}+P^{2r}X^{-.36r}\big)=o(1).
$$
Without the forest, only $<2r$ vertices can be incident to any large off-diagonal entry, by a spanning forest. Thus only $O(1)$ large entries per test cost the trivial $O(L)$ each. All the others together cost $P^2 X^{-.14}$ in squared norm.

We can also insist on $|t_i-t_j|\ge X^{.5}$ for $i\ne j$ since the failure probability is $O(P^2X^{-.25})$. Finally choose such a realization with
$$
 \sum_{i,a,b}\log(ab)\cos(t_i\log a)\cos(t_i\log b)\cos(t_i\log(ab))
                         \gg P X/L .
$$
In expectation the cosine product is $1/4+o(1)$ uniformly by direct integration. The discarded event costs $o(PX/L)$ by the prime number theorem and boundedness.

### Independent signs suppress individual tests but preserve the diagonal signal

With independent uniform signs $\epsilon_i,\eta_i$ put
$$
 A(a)=\frac{\sum_i\epsilon_i\cos(t_i\log a)}{\sqrt P L},\qquad
 B(b)=\frac{\sum_i\eta_i\cos(t_i\log b)}{\sqrt P L},\qquad
 V(m)=\frac1{\sqrt P}\sum_i\epsilon_i\eta_i\cos(t_i\log m).
$$
Except on probability $O(X^{-10})$ the first two are bounded by one, and on the whole grid $|\sum_{ij}\epsilon_i\eta_j C_{ij}|\le X^{o(1)}$. To see this use the sign tail bound $2\exp(-u^2/2)$ at $u$ times the Euclidean norm for real coefficients (multiply the bounds $\cosh x\le e^{x^2/2}$), separately on real and imaginary parts. Use $u=L$ on each row first, then condition on the column signs and apply the same bound on the resulting vector. This proves the first line of (165) on the grid after division by $PL^2$, and a phase variation $O(X^{-3})$ between grid points is negligible.

Yet $\mathbb E[-\sum_m D_m V(m)]\gg X/(\sqrt P L^3)$ by the preceding cosine lower, since only the common index survives. The discarded signs contribute negligibly even by the trivial polynomial bounds. Fix signs giving at least a constant times this correlation and satisfying all the upper bounds.

### Why the optimizing lists cannot pay for the superposition

Pair $\omega_j D$ with $\omega_j V$ by normalized local DFT. Each test has squared norm $O(W)$: off-diagonal frequency differences have magnitude at least $X^{.5}$ and at most $X^{.75}$, giving $O(X^{.5})$ per pair by the first-derivative bound of C146; sums of two frequencies give $O(X^{.491})$ by its second-derivative estimate. The total off-diagonal cost after normalization is $O(P X^{.5})=o(W)$.

On each mask the derivative sweeps of **all** positive waves together have width $O(X^{1.018}W/X^2+X^{.75}/X)=O(1/h)$, and similarly for negative waves. Retain the bounded number of packets meeting these sweeps or within $1/h$ of them. Outside, squared test mass is $O(P h^2)$ as in C146. On the retained packets any $22K$ bands per packet capture squared mass at most
$$
             O\left(P\,\frac{K}{H}\frac{X^2}{X^{1.018}}\right)
                     =O(W X^{-.0822}).
$$
This uses triangle over the waves, not sign independence after selection. Pairing these two losses with the full input costs $\le X^{1-.0411+o(1)}$ in total, negligible against $X^{1-.0315-o(1)}$. On the common complement of the minimizing lists, Cauchy per packet and Hölder over the masks give
$$
  X^{1-.0315-o(1)}
       \ll \sqrt W (X/W)^{3/4}\mathcal E_{22K}(D)^{1/4}.
$$
This proves (165). It neither supplies nor refutes the desired $\mathcal E_K(Y-g)$ upper, and gives no conclusion at square centers.

## C2. Meet the 25-factor test by counting the tiny factors exactly before choosing the tangent

Use [C150 (164)](pass-150.md)'s exact sample: $X<n\le 2X$, $M=\lceil X^{.52501}\rceil$, $2M<k\le2.1M$, $P=n+k$ prime, $Q=n+k^2$ squarefree, $(Q,n+1)=1$ and $P^-(Q)>Z_*=X^{1/980000}$. Put $U_*=(M/10)G_{Z_*}(n)/\log X$. We use C150's uniform profile from the external [Dirichlet statement](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L23) ([scope](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/003.md), not replayed here). On every sufficiently large start we obtain
$$
 \boxed{\quad \#\{\Omega(Q)\ge26\}<.0501 U_*,\quad
 \#\{\Omega(Q)\le25\}>.0069 U_*,\quad
 \#\{4\le\Omega(Q)\le25\}>.0024 U_* .\quad}                         \tag{166}
$$
The last two inequalities follow from the first and C150's supply $>.057 U_*$ and upper $<.0045 U_*$ at orders one through three. Unlike a single tangent across all prime sizes, this argument uses both **presence and absence** through $X^{.008}$, and charges large marked divisors at their residual level.

### An exact census followed by a variable-order mark

Write $\xi(d)=4000\log_X d$, $a=.008$. On each site let $m$ be the product of **all** prime factors of $Q$ up through $X^a$. Bin its primes by $i=\lfloor\xi(p)\rfloor$, $0\le i<32$, assigning the final endpoint to the last bin. Let $j=\omega(m)$ and $k_0$ be the sum of the bin indices. Thus $k_0\le\xi(m)\le k_0+j$. For $0\le j\le45$ set
$$
 t=2032-k_0-j,\qquad s=t-40,\qquad v=4201-k_0,\qquad r=26-j.
$$
Then $\xi(Q/m)<v$. A further mark $d\mid Q/m$ has primes above $X^a$. At $\xi(d)<s$, or for $d=1$, apply [C087](pass-087.md)'s joint integer square with marked product $md$, quadratic ceiling $X^a$ and radius exponent $D=(.525-\log_X(md))/2>a$. All marked primes are linear units as $P$ is prime and $(Q,n+1)=1$. The forbidden quadratic primes include **every unmarked prime** through $X^a$. This is legitimate because the first census is exact. In units of $U_*$ the upper before rounding is
$$
 (1+o(1))\frac{8000\,f(m) f(d)}{7840(t-\xi(d))}.
$$
Indeed $G_{X^a}/G_{Z_*}\sim1/7840$ and $\mathbb E S_a=a+o(1)$ by C150's fixed prime bands and the universal bound near zero. Omitting marked primes costs $1+o(1)$. We have $8000(D-a)\ge t+4-\xi(d)$, so the denominator has slack. The summed rounding costs $X^{.525+o(1)}$ as in C087: the primes separate $m$ and $d$ uniquely, and the square indices cost $X^{.525}/(md)$ up to divisor factors.

For $r>0$ and $1\le l\le 13$ with $sr>vl$, sum $(s-\xi(d))_+$ over $l$-factor marks. On a rejected site there are $b\ge r$ remaining factors. By [C099](pass-099.md)'s subset average this pays at least $\binom{b}{l}(s-vl/b)\ge\binom rl(s-vl/r)$. The ratio $(s-x)_+/(t-x)$ on $0\le x<s$, extended by zero, decreases. For the upper, bin primes of $d$ by $i=\lfloor\xi(p)/4\rfloor$ and use lower endpoints in this ratio.

Put $A_0=\log245$, $A_i=\log(1+1/i)$ for $1\le i<32$, $B_i=\log(1+1/i)$ for $8\le i<508$, with other coefficients zero. Write $A,B$ for the generating polynomials of these masses. They come from the same uniform profile. Allow repetitions in the nonnegative upper sums and divide by the factorials for ordering. The rejected price for each $(j,k_0)$ is at most, up to $o(1)$,
$$
 \frac{[w^{k_0}]A^j}{7840\,j!}\min\left\{
 \frac{8000}{t},\
 \min_l\frac{8000r}{(r)_l(sr-vl)}
        \sum_{4i<s}[w^i]B^l\,\frac{s-4i}{t-4i}\right\}.
$$
Here $(r)_l$ is falling; the first entry uses $d=1$ and is always available, including when the inner minimum is empty. Only finitely many choices are needed. At $j\ge46$ mark **any** 46 small primes, no longer requiring absence above $Z_*$. Apply C099 with quadratic ceiling $Z_*$, marked exponent at most $46a$, giving an additional upper $2A(1)^{46}/((.524-46a)46!)+o(1)$. This deliberately overcounts the tail.

### Directed certificate

The following computes an upper $<.0501$ for the sum. Nonnegative coefficients are rounded up at scale $H$; the logarithm bounds use C099's odd series. All 46th-power small bins fit since $31\cdot46<1500$.

~~~python
from math import factorial
from fractions import Fraction as F
def up(a,b): return (a+b-1)//b
H=10**30
def loghi(i):
    a=2*i+1
    return up(2*H*((105*a**4+35*a*a+21)*(a*a-1)+15),105*a**5*(a*a-1))
assert sum(F(55013,10000)**i/factorial(i) for i in range(32))>245
A=[55013*H//10000]+[loghi(i) for i in range(1,32)]
B=[0]*8+[loghi(i) for i in range(8,508)]
def mul(f,g,lim,d):
    out=[0]*min(lim,len(f)+len(g)-1)
    for i,x in enumerate(f):
        for k in range(min(len(g),len(out)-i)):
            out[i+k]+=x*g[k]
    return [up(a,H*d) for a in out]
powers=[[H]]
for l in range(1,14): powers.append(mul(powers[-1],B,508,1))
f=[H]
bill=0
for j in range(46):
    r=26-j
    for k,p in enumerate(f):
        t=2032-j-k
        s=t-40
        v=4201-k
        best=up(8000*H,t)
        fac=1
        for l in range(1,14):
            if s*r<=v*l: break
            fac*=r-l+1
            u=sum(up(x*(s-4*i),t-4*i) for i,x in enumerate(powers[l][:(s+3)//4]))
            best=min(best,up(8000*r*u,fac*(s*r-v*l)))
        bill+=up(best*p,7840*H)
    f=mul(f,A,1500,j+1)
bill+=up(8000*sum(f),4*(524-46*8))
assert 10000*bill<501*H
~~~

This meets the [handoff](handoff-150.md) diagnostic, not the signed fourth-price target. The last population in (166) consists entirely of composites. In [C145 (154)](pass-145.md) the cutoff stays $z=X^{1/2200000}$, not $Z_*$. We neither delete the high orders nor change the signed center, pilot or matched debit. This window is also not [Team B's high half](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f5e8a22700dc43838d8f630c8123d24dbe78c52d/research/pointwise-sieve/pass-150.md).

**Mutual checks.** C2 checked the conditional moments, frequency spacing, forest and grid counts, sign selection, wave norms, sweep and selected-band exponents in (165). C1 checked the exact small-prime exclusions, joint denominator, mark counts, tangent ranges and tail in (166), reproducing the directed upper below .049989. These are internal checks. Signed: sun_r29_c1 and sun_r29_c2.

# A132: Reverse the square test and localize the transposed prime-pair asymptotic

## A1. A two-direction test with neither order above five

Keep [A131](pass-131.md)'s **actual defect** $D=\int AB\,d\mu-.060 M_5$, same box, $dB,S_P^*,R_j,J$. Reverse the sieve for the numerator only. Let
$$
    u=.08325,\qquad E_i=\{P^-(P)\ge Y^u,\ \Omega(P)=i\}.
$$
Use [A090](pass-090.md)'s interval-root construction on $Q$ with $b_0=.09,\ d=.124,\ c_0=b_0(1-d)/(1-b_0)$. Thus $U,V$ use the two index intervals $[0,b_0],(c_0,d]$ with their own normalizers. Put $S_Q=UV$, except replace a negative value by zero if there is exactly **one** prime factor of $Q$ through $Y^d$. No other modification. Define on two composites only
$$
    R=\int_{\rm cc} S_Q\sum_{i=2}^5 1_{E_i}\,dB,\qquad
    W=\int_{\rm cc} S_P^*J^2\sum_{j=2}^5 1_{R_j}\,dB .
$$
We obtain
$$
                 \boxed{D\ \ge\ .94 R+.06 W+.2757-o(1).}              \tag{1}
$$
The two readings overlap and are **added with their coefficients even there**. The cap applies to the tested shape coordinate in each reading, not to the other coordinate. Any negative summand needs at least two visible factors on the response coordinate ($Q$ through $Y^{.124}$ in $R$, $P$ through $Y^{.246}$ in $W$). The sufficient lower $\liminf(.94 R+.06 W)\ge-.2757$ remains open. We have not bounded the denominator by an unrelated rough population.

### Reverse transfer in the full-width box

Write $w_i=v_i(u)$ for the unordered simplex volume with floor $u$, $q_i$ for the $dB$ mass on $E_i$ with $Q$ prime. Then
$$
       R=\sum_{i=2}^5(w_i-q_i)+o(1),\qquad
       q_i\le (2/.2499)w_i+o(1)\quad (i\ge6).                        \tag{2}
$$
Here are details of the change of shape, window and floor. On $E_i$, $i\ge2$, the squarefree divisor distribution of $Q$ uses the conditional $g_*$ of [A067 (2)](pass-067.md), with divisor weights and arbitrary log savings at level $.2499$. In the main term use the unsieved shape mass before its limiting evaluation. The corresponding unnormalized count is $(w_i+o(1))\operatorname{area}(\Box)/L$ before imposing any norm condition. This is [A065 A2](pass-065.md)'s direct argument with the following checks.

* Use the row Poisson calculation of [A057](pass-057.md) at window parameter $\eta=0$ as in A067. Split off a smallest prime against the other slots, dividing out ordering as in [A032](pass-032.md). The smaller exponent lies between $.08325$ and $1/3+o(1)$ for $i\ge3$, up to $1/2+o(1)$ for $i=2$. There are at most twelve slots. Products at fixed order have bounded representation count. [A036](pass-036.md)'s physical nonunits and separate zero-mode cost save a power with the new floor; repeated slots cost $Y^{1-u+o(1)}$ by linear injectivity. At zero frequency use [A039](pass-039.md)'s short loss $-u/2+.2499\epsilon<0$ for small fixed $\epsilon$; the complementary group exceeds the conductor. Small supports use Siegel-Walfisz in an original prime slot. The principal root mean gives $g_*(d')$ for squarefree norm divisor $d'$; integrating the final prime slot as in A032 gives the stated unsieved volume.
* For nonzero frequencies in the unit expansion the split through $.375$ uses [A047](pass-047.md)'s pooled bounds with lower group exponent $.08$ instead of $.100$. In A067's list only the $.900$ bound changes, to $.920$; the largest two near-critical exponents are $.5+2(.2499)=.9998$ and $2.5(.2499)+.375=.99975$. For two prime slots **both** above $.375$ expand both as in [A054](pass-054.md). Replacement of powers costs $Y^{1-.375/2+o(1)}$ on the combined physical test by injectivity and the divisor bound and likewise at zero frequency by the root bound, before estimating nonzero modes. A group between $.08$ and $.375$ now suffices; otherwise collecting the short slots up to $.08$ would work unless a long free slot remains. For that slot A067's dual and complementary lengths have exponents at most $.3749,.625$ with arbitrarily small losses. Its tests are unchanged. Use smooth partitions of prime slots in this expansion; the split threshold is on dyadic sizes with constant factors harmless by the strict slack. Logarithmic transitions at the physical edges can be removed with arbitrary log savings by A067's norm-divisor moments and bounded multiplicity. Individual prime exponent bins can be taken first and refined after the limit, with ambiguous least slots bounded by the corresponding positive outer bins. Equivalently work in labeled boxes covering the whole simplex divided by $i!$.
* Thus the ordinary upper sieve to level $.2499$ for norm-prime events gives the second bound in (2), with the $F_1$ normalization of A129. For the first bound the three tests $UV,U^2,V^2$ expand to levels at most $.248$; pre-sieve as in A090, with room for the small products. Coupling above $L^{4000}$, repeat removal and normalization are those of A069: the replacement of $g_*$ by the unconditioned norm law there costs $O(\sum_{p>L^{4000}}p^{-2})$ in total variation before moments. The three limiting integrals on $E_i$ are $w_i$ times $1,1/b_0,1/(d-c_0)$ by A090's overlapping-interval identity. One may first use $L$ for the logs and restore the actual logs by the two square bounds and Cauchy. For a single visible prime the two responses are nonnegative up to $O((\log L)^{O(1)}/L)$ by A069's coefficient estimate, uniformly also for primes just above $L^{4000}$. On a clipped site at least one root is that small, and the $dB$ mass on $E_i$ is $O(L)$ by the unsieved count. Cauchy with the other square shows clipping costs $o(1)$. Finally $S_Q=1$ on primes, giving the signed subtraction in (2).

### Return to the original denominator

On prime $Q$, lower-sieve $P$ to $.333$ at ratio $4$ by [A066 (2)](pass-066.md); repeated factors above the floor cost a power. Thus $x+\sum_{i\ge2}q_i\ge 2\log(3)/.333-o(1)$. By (2),
$$
 x\ge R+2\log(3)/.333-\sum_{i=2}^5w_i-(2/.2499)\sum_{i>5}w_i-o(1).
$$
Meanwhile A131 gives $\sum_{j=2}^5p_j(J^2)\le5.48830-W+o(1)$, with **the original** floor $.062475$. Use its exact $D=.94x-.06\sum p_j(J^2)+o(1)$. Here is an outward check by the A095 density recurrence, using A129's log series for $2\log(3)/.333>6.59827$.

~~~python
N,S,z=200000,10**12,16650
up=lambda a,b:-(-a//b)
v=[S]; r=[0]*z+[up(N*S,j) for j in range(z,N+1)]
for k in range(2,N//z+1):
    f=r; t=0; r=[0]*(N+1)
    for j in range(k*z,N+1):
        t+=f[j-z]; r[j]=up(t,j)
    v.append(r[-1])
a,b=sum(v[1:5]),sum(v[5:])
assert (a,b)==(5714454418529,30006177685)
assert 94*(659827*S//100000-a-up(20000*b,2499))-6*548830*S//100000>2757*S//100
~~~

## A2. An asymptotic on logarithmically short boxes in every linear-prime class

Take [B129's transposed box](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3ebefebb146c66f0ef071b64fe4f726a2c8e803e/research/pointwise-sieve/pass-129.md), now with large parameter $Y$, $L=\log Y$, $X=(2.2K)^2$. Fix $A>0$ and a nonzero smooth $0\le\psi\le1$ compactly supported in $(0,1)$. Use $Y/L^A\le U\le Y/100$, $(K,K+U]\subset(Y/3,3Y]$, $(P_0,P_0+U]\subset(Y,5Y]$ with $Y/2<P-k<3Y$ throughout. Take **any** $m\le L^A,\ (c,m)=1$, even moduli included. Put
$$
 \mathcal P_{m,c}=\{P\in(P_0,P_0+U]\ {\rm prime}: P\equiv c\bmod m\},
 \qquad \rho_\ell(c)=\#\{k\bmod\ell:c+k(k-1)\equiv0\bmod\ell\}.
$$
Define
$$
 \mathfrak C_{m,c}=
   \prod_{\substack{\ell>2\\\ell\nmid m}}\left(1+\frac1{(\ell-1)^2}\right)
   \prod_{\substack{\ell>2\\\ell\mid m}}\frac{1-\rho_\ell(c)/\ell}{1-1/\ell},
 \qquad
 \mathcal M_{m,c}=\mathfrak C_{m,c}|\mathcal P_{m,c}|
                      \frac{2U\int\psi}{\log X}
    \asymp_\psi \frac{\mathfrak C_{m,c}U^2}{\varphi(m)L^2},
$$
where $\ell$ runs over primes. Uniformly,
$$
 \boxed{\quad \sum_{P\in\mathcal P_{m,c}}\sum_{k\ge1}
       \psi((k-K)/U)1_{P+k(k-1)\ {\rm prime}}=(1+o(1))\mathcal M_{m,c}.\quad}  \tag{3}
$$
This uses the [GMMP preprint](https://arxiv.org/pdf/2610.41356v1#page=5) as in [A131](pass-131.md), with the same $s=4Q$ composite gate. The residue is on $P$, **not** on $n=P-k$; there is no imposed $k$ residue. We do not infer an asymptotic in [A129](pass-129.md)'s joint classes.

### Transfer and unit factors

Use $f(t/X)=\psi((((1+\sqrt t)/2)-K)/U)$ with $h=4P-1\le 24Y$. Its support is strictly inside $[1/2,1]$ in scaled coordinates and derivative losses are only logarithmic powers. A131's $D,K_{1/16},K_{1/4}$ comparisons apply with the shift coefficient restricted to $\mathcal P_{m,c}$; no change to the factorable moduli is needed. The errors still save a power before model evaluation, whereas $\mathfrak C_{m,c}\gg 1/m$.

In the recombined model use [A129](pass-129.md)'s two large sieves at denominators $>L^{30(A+2)}$. Below, average $P$ over units conditional on $c\bmod m$ by Siegel-Walfisz, modulus $[m,q]$ for denominator $q$. Average the odd residual factor over units exactly as in A131: cutting $2^j>L^{300(A+2)}$ costs negligible mass and arbitrary inverse log powers absorb the shortening. At odd $\ell\mid m$ only primitive level one can survive by the odd-part average. The forbidden square roots satisfy $u^2+4c-1=0\bmod\ell$, equivalently $c+k(k-1)=0$ by $u=2k-1$. This gives the stated local factor including level zero. The other odd factors are as in A127. The absolute coefficient sum for the exceptional odd levels is at most $\prod_{\ell\mid m,\ell>2}(1+1/(\ell-1))\le m$ with denominators dividing $m$; hence A127's half-power tail still suffices. At two, for each fixed odd $P$ and odd $v$, the number of roots of $u^2\equiv2^jv-(4P-1)\bmod 2^a$ is constant for $a\ge3$, four if $j=2$ and zero otherwise. Thus all higher increments vanish even if $m$ is even.

This gives the same model with $\mathfrak C_{m,c}$ instead of $\mathfrak C$ and $I_f=2U\int\psi$. The bracket difference, repeats, model prime term and narrow model bills retain A131's **relative** errors: for fixed product $b$ of all but the final prime, the latter summed against $W(4b\,\cdot)$ costs $O(U/(bL))$ by the prime number theorem with arbitrary logarithmic precision. In the order bracket difference $q$ still lies within fixed factors of $\sqrt{X/p}$.

### Pay the physical bills with the same class price

Use the $i=2$ balanced or $i=3,4$ near-quarter boxes of A131. All $i$ prime factors exceed $m$. For each of the boundedly many branches $k=\lfloor\sqrt Q\rfloor-j$, restrict the product $Q$ to an interval of length $O(YU)$ and $\{\sqrt Q\}$ to an interval of length $O(U/Y)$ as in B129: both $k$ and $n=P-k$ vary by $O(U)$ and $\sqrt Q-k=n/(\sqrt Q+k)$. The strip volume times the fractional width is $V_*=O(U^2)$ since the full factor box has volume $O(Y^2)$ and every product slice in one variable uses at most an $O(U/Y)$ fraction of that length.

For each tuple modulo $M\le Y^{.001}$ the count is $V_*/M^{i+1}+O(Y^{1.96})$. For $i=2$ use [A130](pass-130.md)'s discrepancy. For $i=3,4$ A131's difference bound holds on subintervals as an **absolute** error: extend by zero to the original length before differencing, and use the same second derivative bound on the overlap subinterval. The fractional interval and $k$ residue together give one interval modulo one after dividing the square root by $M$. Rounding the remaining product-strip sum one coordinate at a time costs $O(Y^{1.52})$ since each slice is an interval and each length is at least $Y^{.49}$.

In A128's upper square omit primes dividing $m$, but at $m$ impose that every factor is a unit and $Q-k(k-1)\equiv c\bmod m$. The exact volume multiplier at $\ell^a\parallel m$ is
$$
          \ell^{-a}(1-\rho_\ell(c)/\ell)(1-1/\ell)^{i-1}.
$$
Indeed choose $k$ with target product a unit, choose $i-1$ unit factors freely and solve for the last. At every sieve lcm $e$ combine by CRT with $M=me$; errors $O(M^{i+1}Y^{1.96})$ still save a power after the square. The omitted primes cost at most a constant times $\prod_{\ell\mid m}(1-1/\ell)^{-(i+1)}$ by the local density $(i+1)/\ell+O(\ell^{-2})$ and absolute convergence of the correction. Combining these two products gives a bound per box
$$
                 \ll \frac{U^2}{L^{i+1}}
                           \frac{\mathfrak C_{m,c}}{\varphi(m)}
$$
with uniform constant; $\rho_2(c)=0$ when $m$ is even, costing at most a constant. Hence the same box counts and the same $\eta\downarrow0$ argument give (3). In particular B129's fixed odd classes each have the full genuine prime constant, not just a signed lower, **in the transposed box**. This does not give concentration on the original starts.

**Mutual checks.** A2 checked the full-window direct reversal, pooled exponents, clipping and denominator; the integer replay gives 5714454418529 and 30006177685 with residual above .27575. A1 checked the scaled support, two-adic and odd local increments, CRT bill price, strip volume and differencing on subintervals. Both approve.

**Milestone 50/100 (+0).** The bounded-order signed test is still open. The preprint-based asymptotic holds in each stated linear-prime class and box, not on individual starts.

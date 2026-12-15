# B102: Constrain the mixed-loss rows and use a joint moment for shorter blocks

**45/100 (+0).** B1 shows that a positive high-half loss requires a prime share below 4.12% of the rough candidates in every mod-8 cell, except for boundedly many squarefree kernels per shell. B2 gets relative pair counts for almost every start in each translated block of length $X^{.734}$. Neither counts away a last bad input. Both results are internal deductions.

## B1. A simultaneous prime-share ceiling on the actual mixed-loss rows

Keep [B101 (A)](pass-101.md) and set $s_c=M_c/P$. For sufficiently small fixed projection powers, on every sufficiently large $X<n\le2X$ **outside $O(1)$ squarefree kernels per shell**, $D_n>0$ forces the following on **each** of the four odd $p\bmod 8$ classes in the high half:
$$
 \frac{\#\{k:p,m\ {\rm prime}\}}
      {\#\{k:p\ {\rm prime},\ P^-(m)>X^{.0464}\}}
   < \begin{cases}
        .0400 & s_c\le1.01,\\
        .0412 & \text{always}.
     \end{cases}                                                       \tag{A}
$$
Here $p=n+k$, $m=n+k^2$ and $n/2<k<n$. In particular the first line applies without an active wave. This is a restriction on the **same inputs** as the mixed test, not a count of them. A high-half share at least the relevant threshold even in one class makes the mixed summand vanish, irrespective of the short window. The exceptional kernels still require the original test; they are not a bounded number of inputs.

### Force a positive nuisance mass away from order three

Let $a=.0464$, $L=\log X$ and let $R_{j,c}$ denote the portion of B101's $R_c$ at $\Omega(m)=j$. We obtain
$$
                     \sum_{j\ge4} R_{j,c}>.0706\,L V_D .              \tag{1}
$$
Work along [B080 (A)](pass-080.md)'s ordinary sequences. In units of $10^{-4}$ partition the exponents $(464,1300]$ into intervals of length 4. Choose three distinct increasing cells of upper endpoints $a_1,a_2,a_3$ in these units, and mark one prime divisor in each. Require that there be **no other prime divisor below the largest mark**. This counts a row at most once, using its first three distinct factors; repeats need not be removed. The three primes alone cannot produce $m\asymp X^2$, as their product is $\le X^{.39}$. The remaining lower uses the marks only in the cases
$$
 j=\min\left(399,\left\lfloor100\frac{4990-a_1-a_2-a_3}{2a_3}\right\rfloor\right)\ge108 .
$$
Write $w$ for the **actual** exponent of the third mark and $d$ for the product of marks. The remaining level exponent $b=.499-\log_X d$ satisfies $b/(2w)\ge j/100$ and $b\ge\max(.499-3w,2.16w)>.208$. We use the level with the three marks fixed.

Start with the [B025](pass-025.md) unmarked lower at $X^{.009}$ under these marks: the additional exponent $.009(21.25)<.192$ fits, the block loss is $\le.000019$ in relative limsup, and the marks contribute precisely $f_d$. Subtract the least **other** prime of exponent $v\in(.009,w)$ by the [B019](pass-019.md) upper at radius exponent $(b-v)/2$, omitting the marks from its sifting primes. Omitting at most three such primes changes the model products and probability estimates by $1+o(1)$ or $o(1)$ respectively. Both uses are for genuine prime $p$ in the fixed dyadic class: all odd test moduli including $d$ are $\le X^{.499}$, and after grouping, choices of the three marks, least other prime, square indices or block weights are divisor-bounded. The [B095](pass-095.md) weighted BV argument thus gives summable errors, not an asymptotic for each individual triple.

For this last upper the normalizer probability has B019's lower at
$$
 x=(b-v)/(2v)\ge jt/100-.5,\qquad t=w/v .
$$
Indeed [B080](pass-080.md)'s log-product comparison under the ordinary law gives the same limits, uniformly on compact bands by squeezing; contributions from exponents below $\delta$ in its Laplace transform are $O(\delta)$ by B001. Write $e_i$ for an upper on the excess $1/F(i/100)-1$ with $F$ B019's probability lower, extending the last value at $i=350$ by monotonicity of the probability. Subtract the unit part first by the exact survival telescope, leaving the product at $X^w$ up to $1+o(1)$. In units of this product the initial error costs at most $15(.000019)$ since $w/.009<15$. The excess integral has measure $dt$, as the survival ratio is $t+o(1)$ and the prime density is $|dt|/t$. Charge each full mesh step through $x=3.5$ length $1/j$, then allow another 14 for the last excess. Hence a lower factor is
$$
 C_j=\left(1-.000285-j^{-1}\sum_{i=j-50}^{349}e_i-14e_{350}\right)_+ .
$$
Use zero coefficients when the bracket is nonpositive. All limit replacements here concern fixed cells with boundary-null tests, or uniform step bounds; over the distinct marks their weight is bounded.

The three cell masses are at least $4/a_i$ each in the limit; the survival product relative to $V_D$ has liminf at least $464/a_3$ by B080, since B025's cutoff exponent tends to $1.3/28>.0464$. Thus the total in units of the pre-sieve prime count in this class times $V_D$ has liminf $>.0353$. Restoring the $\log p\log m$ weights and exterior normalization gives (1), since that prime count is $\sim(n/2)/(4L)$. By the same finite-test argument as B080, the strict conclusion (1) holds apart from $O(1)$ kernels, and eventually on each fixed kernel.

### Integer replay

The values of $e_i$ and lower $C_j$ are scaled by $S$. The log series uses the geometric bound on the positive tail as in B019.

    from fractions import Fraction as F
    from itertools import combinations
    S=10**9
    def log(x,y,up=False):
        t=F(x-y,x+y); z=2*sum(t**j/j for j in range(1,49,2))
        return z+(2*t**49/(49*(1-t*t)) if up else 0)
    def floorF(i):
        h=F(i,100)
        if i>=100: h=2*h-1-h*log(i,100,True)
        if i>=200: h+=2*((F(i,100)+2)*log(i,200)-2*(F(i,100)-2))
        if i>=300: h-=F(i-300,100)**4/144
        return int(h*F(56145,100000)*S)
    e=[None]*50+[int((S*S+floorF(i)-1)//floorF(i)-S) for i in range(50,351)]
    cost=[0]*400
    def ceilDiv(a,b):return (a+b-1)//b
    for j in range(108,400):
        cost[j]=max(0,S-285000-ceilDiv(sum(e[j-50:350]),j)-14*e[350])
    m=4
    up=range(464+m,1301,m)
    w={u:m*S//u for u in up}
    ans=0
    for a,b,c in combinations(up,3):
        j=min(399,(4990-a-b-c)*100//(2*c))
        ans+=w[a]*w[b]*w[c]*cost[j]*464//c
    assert ans*10000>353*S**4
    print(ans)

The last integer is $35312948381033431278723414440440685$.

### Charge the true prime mass only once

In [B096 (1)](pass-096.md), $D_n>0$ requires the raw loss in every class. Since $a_1=.9984$, $a_3=-.0416$, $a_2=0$ and $a_j\ge-.001664$ for $j\ge4$ (here $a_j$ denotes the phase coefficient, not the mesh), this gives
$$
 1.04 R_{1,c}<.0416 R_c+
          \big(.00253s_c-.039936(.0706)\big)L V_D .
$$
In particular the prime terms are excluded from the triple charge. We have $s_c\le2.01$ by [B090](pass-090.md)'s legal average: the quadratic real factor is $\le2$, the nonnegative linear factor has mean $1+o(1)$ by B095's balance, and the remaining normalized errors can be arbitrarily small. Without the active wave $s_c\le1.01$ by the same argument. Inserting $1.994<R_c/(L V_D)<2.012$ gives the strict bounds (A) with slack even after replacing the weighted shares by counts, since $\log p\log m\sim2L^2$ uniformly. This prices part of the actual composite loss; it does not prove the prime share reaches either ceiling.

## B2. Balance two moments jointly: every translated block of $X^{.734}$ starts

The full [B101](pass-101.md) relative genuine-pair count persists at
$$
 Y=\lfloor X^{.734}\rfloor,\qquad K=\sqrt Y,\qquad
 V=X^t,\quad t=.266,\qquad T=X^g,\quad g=.6331 .
$$
This includes the $O(Y\exp(-cL^{.304}))$ exceptional budget in **each** such block and [B100 (B)](pass-100.md)'s entire simultaneous family at this new $K$. The gain is a two-variable mean value: two labels of lengths individually ill-matched to the height and gap can nevertheless match their **product**. It is still possible that a specific start is exceptional.

### One product constraint and one short shift

For a shared polynomial label as in B101 at $R=X^u$, put $A=R^j,\ B=R^k$ where $j\ge k\ge1$ are fixed and $B\ge V$. Let $P,Q$ be two of the resulting fixed polynomials of lengths $\asymp A,\asymp B$ with coefficients of modulus at most one. Then
$$
 \int_{|s|\le2T}\int_{|h|\le2V}|P(s)Q(s+h)|^2\,dh\,ds
           \ll X^{o(1)}\big(TVAB+(AB)^2\big).                         \tag{C}
$$
Majorize each interval by a nonnegative scaled squared sinc, bounded below there by choosing a sufficiently small fixed frequency factor. Its transform has compact support at reciprocal scale. After expansion the integral is at most $O(TV)$ times the number of
$$
 m,m'\asymp A,\quad n,n'\asymp B,\qquad
 |n-n'|\ll B/V,\qquad |mn-m'n'|\ll AB/T .
$$
For fixed $n,n'$ let $d=(n,n')$. The difference is a multiple of $d$, with $O(1+AB/(Td))$ choices. Each leaves $O(1+Ad/B)\ll Ad/B$ solutions by a single progression. The sum of $d$ over even all $n,n'\asymp B$ is $O(B^2\log B)$ by divisor expansion. The number of short pairs is $O(B^2/V)$ since $B\ge V$. This proves (C).

Select a maximal one-spaced subset **inside each initial label**, at cost $O(L^2)$ in pair multiplicity and enlarging the gap by two. The B101 reduction to fixed polynomials may be done independently at the two ordinates, paying only logarithmic factors for the choices. The discrete sampled sum is bounded by (C) at log-power cost: apply [B098 (D)](pass-098.md)'s unit-neighborhood argument to each polynomial separately, integrating on disjoint intervals of radius $1/3$ around each selected point. Derivatives cost $O(L)$ on coefficients. The resulting rectangles in the two ordinates are disjoint and lie in the domain of (C) after the unit-Jacobian change to $s,h$. Dividing by $(AB)^{2-2a-o(1)}$ gives the following exponent for the label's ordered close pairs:
$$
       2a(j+k)u+\big(t+g-(j+k)u\big)_++o(1).                          \tag{D}
$$
We count **pairs**, not just large values at one of the times. The use of $A\ge B\ge V$ in the lattice count is essential to this proof.

### Prices on the polynomial labels

Use B101's same $M,Z$, $a_0\le a\le.45$. The following costs omit $o(1)$ and are divided by $a$.

* For $.1665\le u\le.1998$ and $a\ge.2$ use (D) with $(j,k)=(3,2)$. The price is at most $\max(10u,5(t+g)-15u)\le1.998$. For $a\le.2$ use the separate B101 [Guth-Maynard Theorem 1.1](https://arxiv.org/pdf/2405.20552v2#page=1) counts with $x=u,3u$ at respective heights $t,g$. At either height $s$, $5s/8\le x\le s$, so the cost is bounded by $\max(2x,5s-4x)$ by comparing at $.2$. The sum is below $1.84$, by convexity and the two endpoints.
* For $.225\le u\le.2499$ use (D) with $(j,k)=(2,2)$: $4u\ge.9>t+g$ and $8u\le1.9992$.
* For $.2499\le u\le.254$ and $a\le.2$ use the same pair of Guth-Maynard bounds as in the first bullet but at $x=u,2u$; their sum is below $1.67$. For $.2499\le u\le.254$ and $a\ge.2$ use the local mean value at $x=u$ and the global mean value at $x=2u$ if $a\ge.3$, global Guth-Maynard at $2u$ otherwise. The costs sum respectively to at most
$$
 6u+(t+g-3u)/a,\qquad 10u+(t+g-4.2u)/a .
$$
In the latter bound $.2\le a\le.3$ and $5g/8<2u<5g/6$; the second new term dominates the first and the diagonal at these lengths. Both bounds are largest at $.3$ and then at $u=.2499$, giving $1.9974$.

Below $.04$ use the B101 ceiling rule, costing $20(t+g)/9<1.999$. On all other ranges use B101's envelope $E$ and the following exact continuation of its certificate, with endpoints in units of $10^{-5}$. These are interval bounds, not sampling.

    def check(p,local,total):
        assert len(p)==len(local)+1==len(total)+1
        def price(s,j,l,h):
            return max(E(F(s,10000),F(j*v,10**5)) for v in (l,h))
        for l,h,i,j in zip(p,p[1:],local,total):
            assert price(2660,i,l,h)+price(6331,j,l,h)<=F(1998,1000)
    check([4000,4995,5961,7399,8793,9990,11481,14084,15124,16550,16650],
          [6,5,4,3,3,2,2,2,2,2],[14,11,9,8,7,6,5,4,4,4])
    check([19980,22500],[1],[3])
    check([25400,28250,30317,33000],[1,1,1],[2,2,2])

### Integral label: a separate global count for larger distances

[B100 (E)](pass-100.md) applies since $g<3t$. Thus the integral label's local exponent is $.66a-.05768$, from $-.33+.001+1.02t$. For $a\le.25$ the [Thorner-Zaman (2.1)](https://arxiv.org/pdf/2108.10878#page=4) global price gives total cost divided by $a$ at most $.66-.05768/.25+2.41g<1.956$.

For $a\ge.25$ use a global Ingham-type exponent $3ga/(1+a)+o(1)$ for one character. Here is a derivation to check the subpower conductors. Apply B098 (C) afresh on the whole height with $M_1=\lceil T\rceil$, $Z_1=T^{3/(2+2a)}$. Polynomial pieces now have length between $T$ and $Z_1L^2$ so B098 (D) costs $\ll Z_1^{2a}L^C$. On the line
$$
 \int_{-2T}^{2T}|L(1/2+is,\psi)|^4 ds\ll T X^{o(1)}
$$
for the inducing primitive character. Indeed [B099](pass-099.md)'s direct and dual expansion at scale $\sqrt T$ can be cut at $\sqrt T X^\epsilon$ for any fixed $\epsilon>0$, moving the tail contour to $b>10/\epsilon$ since the conductor is subpower. Apply Holder with its Gaussian kernel, then the ordinary mean square to the square of each resulting polynomial. Length is at most $T X^{2\epsilon}$, squared norm $\ll L^{O(1)}$ by $\tau^2\le\tau_4$ and harmonic summation; the $|s|\le L^2$ range is harmless as in B099. This proves the bound on letting $\epsilon$ be arbitrarily small.

For $H$ one-spaced integral tests sum the tests first. The summed exponential weight has mass $O(H)$ and bounded supremum; the detector polynomial has integrated square $\ll T L^C$. Holder with powers $4,2,4$ now gives
$$
 H\ll Z_1^{-1/2+a}(T X^{o(1)})^{1/4}(T L^C)^{1/2}H^{1/4}.
$$
Hence $H\ll T Z_1^{(-2+4a)/3}X^{o(1)}=X^{3ga/(1+a)+o(1)}$ as claimed. This counts all zeros, so also the original integral label. The combined price $.66-.05768/a+3g/(1+a)$ decreases on $[.25,.45]$ and is below $1.949$ there.

Thus B101 (B) at the new heights holds with $1.9995a$ in place of $1.995a$. Take fixed distance mesh at most $.0001a_0$. For the near-one band B100's original local argument and B099's Jutila estimate cost $2.5t+2.1g=1.99451<2$; above $.45$ the trivial $g+t=.8991<.9$ suffices. Endpoint cost $X^{.3669}L^2$ saves a power against $K$. On quadratic major arcs take height $X^{.27}$, with $2.41(.27)<1$, $.73<.734$. The B101 transfer follows unchanged. Neither Chen-Gupta-Li nor existence of a real outlier is assumed.

**Mutual checks.** R19 B2 reproduced B1's mark certificate and checked disjointness, level, probability cost, finite-test transfer and both share ceilings. R19 B1 checked B2's Fourier support, product lattice count, spaced rectangles, fourth-moment reduction and endpoint margins and reran the joint B101–102 certificate. Signed: sun_r19_b1 and sun_r19_b2.

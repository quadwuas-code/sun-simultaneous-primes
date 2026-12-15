# B109: Fix the other prime and recover triple-prime terms

**45/100 (+0).** B1 counts genuine pairs on slices after fixing the second prime, simultaneously in the slice center outside the stated exceptions. B2 transfers explicit three-prime corrections in fixed progressions, with a certified bound on the omitted area. The progression lower bound still needs its final debit calculation. No pointwise conclusion.

## B1. Reverse the incidence: fix the second prime, uniformly in the phase

[B108](pass-108.md) fixed the linear prime. We now fix the **quadratic** prime $m$ in the same longer short window. Take $M=\lceil X^{.52501}\rceil$, $L=\log X$, $2M<k\le2.1M$, $\alpha$ as in [B107](pass-107.md), $0<\gamma<1/7$, $\Delta=X^{-\gamma}$. Use the [105 handoff](handoff-105.md)'s bump of integral $b_0$, periodized at $\alpha n-\beta$ with width $\Delta$, denoted by $w_\beta(n)$. For any fixed $A>0$, outside $O_A(M^2L^{-A})$ primes $4M^2<m\le4.41M^2$, **simultaneously for every $\beta$**,
$$
 \boxed{\displaystyle
 \sum_{k:\ X<m-k^2\le2X}w_\beta(m-k^2)\,1_{m-k(k-1)\ {\rm prime}}
   =(1+O(1/L))\, b_0\Delta\frac{X}{2\sqrt m\,L}\,
       2\!\!\prod_{3\le\ell\le L^{B_A}}
          \left(1-\frac{(\frac{1+4m}{\ell})}{\ell-1}\right).}           \tag{A}
$$
Here $B_A$ is sufficiently large and the product is over primes. The plus in $1+4m$ differs from B108's minus. These are genuine prime pairs at one offset on **each** resulting start. This gives many such starts per good second prime in every indicated slice, not a witness at the slice center. The exceptions and the possible absence of **any** quadratic prime on a prescribed start are not settled.

### A maximal estimate with the other coefficient allowed to vary

Write $d_k=k(k-1)$, $J=\lfloor X^j\rfloor$ with $\gamma<j<1/7$. For any $|a|\le1$ supported on $(X,2X]$,
$$
 \sum_m\sum_{1\le l\le J}
    \left|\sum_k e(l\alpha(m-k^2))a(m-d_k)\right|
       \ll XM X^{-\delta}                                             \tag{1}
$$
for some $\delta>0$. The sum is over integers $m$ in the full output support. Use B107's integral with a **common** $P(\theta)=\sum_p a(p)e(\theta p)$, and a different $B_l(\xi)$ with $\|B_l\|_2\ll M$ for each twist, formed by aligning the inner absolute values. Because $m-k^2=p-k$, the samples are again $P(l\alpha+\xi)$ with the same kernel $K_{l\alpha}(\xi)$. Completion costs $O(XM L J\sqrt{M/X})$.

Keep B107's dyadic notation $q\asymp Q$, $T\asymp U$, $\max(qT,M\|ql\alpha\|)\asymp R$, so $QU\ll R\ll M$. The nearest-mode bound is $O(M/\sqrt R)$. For $JR/M\ge X^{-\epsilon}$ use full Parseval as in B108, incurring squared cost relative to $(XM)^2$ of $O(X^\epsilon J^3M/X)$, power small for sufficiently small $\epsilon>0$. Otherwise the number $J_*$ of twists present is
$$
       J_*\ll \min(J,X^{o(1)}QJR/M),
$$
counting the products $ql$ by spacing from one another and zero as in B105. By Cauchy and the ordinary separated-fraction large sieve separately per twist the squared relative cost is
$$
       \ll J^2(1/Q+Q/X).                                              \tag{2}
$$
Indeed the integrated square of $P$ per twist is $\ll(U/M^2)(X+Q^2)X$. This suffices for $Q>X^{.4}$.

For $Q\le X^{.4}$, any interval of length $1/X$ on the circle contains at most
$$
    X^{o(1)}(1+Q^2\sqrt{J/X})                                         \tag{3}
$$
of the shifted samples $a'/q+l\alpha$ with $a'/q$ reduced. A given $l$ occurs at most once by rational spacing. Also a given $q$ occurs at most once: two distinct twists would force $\|q(l-l')\alpha\|\le q/X$, impossible since $Q^2J=o(X)$. Each distinct pair in the interval gives
$$
  1\le t=qq'|l-l'|\ll Q^2J,\qquad \|t\alpha\|\ll Q^2/X .
$$
There are $\ll Q^4J/X$ such integers by Diophantine spacing including zero. The multiplicity is divisor bounded since both denominators determine their entries in this interval. Counting pairs gives (3).

At each common arc shift split the samples into $O(1)$ times (3) sets separated by $1/X$ (color the graph joining distances below $1/X$, of degree bounded by twice (3)). The joint integrated square of $P$ is now $\ll X^{o(1)}(U/M^2)X^2(1+Q^2\sqrt{J/X})$. Cauchy against all $J_*$ quadratic transforms bounds the squared relative cost by
$$
 X^{o(1)}(J_*/Q)(1+Q^2\sqrt{J/X})
 \ll X^{o(1)}(X^{-\epsilon}+J^{3/2}Q/\sqrt X).
$$
Take the better of this and (2): the term $J^2Q/X$ is power small and the geometric mean of $J^2/Q$ and $J^{3/2}Q/\sqrt X$ is $(J^7/X)^{1/4}$. This proves (1) after summing groups. As in B108, Fourier truncation and Markov allow all phases at once, replacing the weight by $b_0\Delta$ with error $\ll\Delta(X/M)L^{-10}$ outside $O_A(M^2 L^{-A})$ outputs. The original shell restriction on $m-k^2$ instead of $p=m-d_k$ changes only $O(1)$ offsets per output since consecutive squares are at least $4M$ apart. This is negligible even after multiplying the target error by the width.

### Evaluate the unrotated degree

Take $a=1_{\rm prime}$ on $(X,2X]$. Test the output discrepancy against arbitrary coefficients of modulus at most one on the output range, with transform $B$ of norm $\ll M$. Keep arcs
$$
   \xi=a'/q+\theta,\qquad q\le R_0=L^{B_A},\qquad
   |\theta|\le R_0^4/M^2 .
$$
Off these arcs use [C094 (52a)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-094.md)'s untwisted completion and large sieve with $H=X$ and $\|B\|_2\ll M$. The total relative error is $\ll L^3(R_0^{-1/2}+\sqrt{M/X})$. On the arcs use Siegel-Walfisz as in C094, **now only on $P$**, giving
$$
 P(a'/q+\theta)=\frac{\mu(q)}{\varphi(q)}
          \int_X^{2X}e(\theta u)\frac{du}{\log u}+O_C(XL^{-C})
$$
for any fixed $C$, since $X|\theta|\le1$ eventually. Replace the kernel there by $G(a',q)\int_{2M}^{2.1M}e(\theta t(t-1))dt$ as in C094 with the additional sum-to-integral error $O(1+R_0^4)$. The arc errors cost $O(XM L^{-B_A})$ taking $C$ large, by total measure $O(R_0^6/M^2)$, $|B|\ll M^2$ and the power savings in completion.

Extend the two continuous transforms to integration over all real $\theta$. For $R_0^4/M^2<|\theta|\le1$ use the linear bound $O(X)$, quadratic bound $O(1/(M|\theta|))$ by integration by parts, and Cauchy with $\|B\|_2\ll M$. This costs $O(XM/R_0^2)$ before the rational coefficients; for $|\theta|>1$ use also linear decay $O(1/|\theta|)$ and periodicity of $B$ for cost $O(1)$. The sum of absolute rational coefficients is $\ll\sqrt{R_0}$ by $|G|\le\sqrt{2/q}$. Inversion thus gives for each $m$, in summed absolute error $O(XM L^3 R_0^{-1/2})$,
$$
  \left(\sum_{q\le R_0}\frac{\mu(q)}{\varphi(q)}
              \frac1q\sum_{u\bmod q}c_q(u(u-1)-m)\right)
  \int_{2M}^{2.1M}\frac{1_{X<m-t(t-1)\le2X}}{\log(m-t(t-1))}\,dt ,
$$
where the integrand is zero outside its indicated domain. On odd $m$ the truncated series converts to (A)'s product by C094's identical CRT mean-square proof with $1+4m$ instead of $1-4p$; the squared error sums to $\ll M^2 R_0^{-1+o(1)}$ by the same Rankin tail and orthogonality over the odd integers. Away from $O(X)$ outputs at the two endpoints, the integral equals $(1+O(L^{-1}))X/(2\sqrt m\,L)$ by changing variable to $t(t-1)$; the excluded endpoints fit the exception budget. Take $B_A>4A+100$ and apply Markov and the product lower $\gg_A1/\log L$ for odd inputs. This proves (A), not control on a selected diagonal of this incidence array.

## B2. Recover triple-prime terms by mixed powers, with an integer omission certificate

Use [B108 (B)](pass-108.md)'s two widths, weight, progression and cutoffs $z=X^{.14}, R=\sqrt{3X}$. There is an explicit fixed collection of **good** cells such that (B) there holds also for the sum of the following nonnegative terms:
$$
 m=p_1p_2p_3,\quad
 a/G\le\log_X p_1<(a+1)/G,\quad b/G\le\log_X p_2<(b+1)/G,
 \qquad \text{weight } 1+\mathbf1_{p_3\le R},                          \tag{B}
$$
where $G=1000$, $140\le a\le b$, $a+2b\le G$. Good cells require $a<b$ and $a+2b+3<G$, so on $X<m\le3X$ the three primes automatically increase strictly. In particular there is **no multiplicity factor** and (B) restores exactly the excess subtraction on those three-prime products. We give both the analytic test and the exact cost of skipping the other cells.

### Necessary inequalities for an unpaid product

Split the three prime intervals dyadically (and at $R$), keeping just boxes whose products can meet $(X,3X]$. The third prime can initially be anywhere in $[z,3X]$. As in B108 the low-frequency difference can be paid trivially with $C$ sufficiently large. Write $\theta=.9301$, $h=1-\theta$, $d=1-\theta/2$. On $L^B\le |t|\le X^\theta$, each individual prime polynomial $U_i=\sum \chi(p)p^{-1-it}$ on its box is $O(L^{-B/2})$ by B107 and B108, also for the principal character. Here $B$ is taken sufficiently large after the desired fixed log saving $E$.

Suppose along a sequence of such boxes and $X\to\infty$ that the integral of $|U_1U_2U_3|^2$ over these heights is at least $L^{-E}$. Bin the three magnitudes dyadically down to $X^{-2}$ (smaller contributions are negligible). In one bin with $|U_i|\asymp X^{-u_i}$ there is a one-separated set of at least $X^{2s}L^{-E-5}$ times, $s=\sum u_i$, by maximal packing. Pass to a subsequence on which the $u_i$ and the three prime-length exponents $x_i$ converge; we now write the same letters for their limits. Then $\sum x_i=1$ and
$$
 (x_1,x_2,x_3)\in
 [a,a+1]/G\times[b,b+1]/G\times[c,G-a-b]/G,\qquad c=\max(b,G-a-b-2).
$$
Any fixed monomial in the three polynomials with length exponent $y$ and magnitude exponent $v$ gives by the ordinary separated mean value
$$
 2s\le 2v+(\theta-y)_+ .
$$
Indeed its coefficients after restoring the length are divisor-bounded. Apply this to $U_i^j$ for $1\le j\le7$, to the full product omitting $i$, and to that omission times $U_j$ for $j\ne i$. This gives
$$
 u_i\ge\max_{1\le j\le7}\frac{2s-(\theta-jx_i)_+}{2j},\qquad
 u_i\le(x_i-h)/2,\qquad
 u_i-u_j\le(x_i-x_j-h)_+/2 .                                         \tag{4}
$$
The last inequalities use **mixed** powers and are important when two prime scales are close.

For the product omitting $i$, put $v=s-u_i$, $y=1-x_i$. The Gram estimate of [B107 (2)](pass-107.md) gives cardinality at most log powers times
$X^{2v}+X^{\theta-2y+6v}$, with the actual exponents before taking limits. The first term is negligible because its ratio to $X^{2s}$ includes the square of $U_i$; choose $B$ large in terms of $E$. Consequently
$$
 u_i\le(2s+x_i-d)/3 .
$$
Summing this and the upper bounds in (4) gives $d-1/3\le s\le(1-3h)/2$. In particular $u_i\ge s/7>.028$ by (4). Now [Guth-Maynard, Theorem 1.1](https://arxiv.org/pdf/2405.20552v2#page=1) applied to the same two factors bounds the cardinality by
$$
 X^{o(1)}\big(X^{2v}+X^{4v-.4y}+X^{\theta+4v-1.6y}\big).
$$
Normalize coefficients on a bounded number of dyadic pieces by their length and a divisor bound, using that some piece has a fixed fraction of the magnitude and splitting positive and negative times. The first term now saves a **power**, so the $o(1)$ loss is harmless. Thus
$$
 u_i\le\frac{s-\min(.2(1-x_i),.8(1-x_i)-\theta/2)}2 .                 \tag{5}
$$
If these inequalities are impossible, the supposed sequence cannot exist. This gives arbitrary log savings for the high part, choosing $B$ sufficiently large, then $C$ sufficiently large for the low part. The dyadic box count costs only log powers. Mellin inversion, Plancherel and the passage to integer starts in B107-108 prove the comparison for the good cells defined below. This reasoning does not assume that different prime factors are probabilistically independent in the short interval.

### Integer test and omitted area

The code below defines the bad cells; every other cell is good. It starts with $s\in[.2,.4]$, in units of $1/D$. On each subinterval $[s,t]$ use the lower ends for lower bounds and the upper ends for upper bounds in (4), (5) and the Gram bound, rounding **outward**. Two rounds propagate the difference bounds $u_i\le u_j+\mathrm{edge}_{ij}$. Only contradictory ranges are discarded. An unresolved leaf always counts as possible. Hence every good cell has the impossibility just proved.

For ordered exponents $x\le y\le v=1-x-y$, $x\ge.14$, the omitted integral satisfies
$$
   \int_{\rm bad} (1+\mathbf1_{v\le1/2})\,\frac{dx\,dy}{xyv}
       < .309 .                                                       \tag{6}
$$
Indeed cell area is at most $G^{-2}$, and the three denominators are bounded below by $a/G,b/G,c/G$. The integer cost in units $1/Q$ is rounded up per cell. Running this Python 3 certificate gives **6231** bad cells and **308555897689** units. Turning (6) into the long-window debit and paying products of four or more primes remain separate steps.

```python
D,G,Q=10**6,1000,10**12
T,h,d=930100,69900,534950
def ceildiv(a,b): return -((-a)//b)
def possible(s,t):
    L=[max((2*s-max(0,T-r*x))//(2*r) for r in range(1,8)) for x in lo]
    U=[min(ceildiv(y-h,2),ceildiv(2*t+y-d,3),
           ceildiv(t-min((D-y)//5,4*(D-y)//5-T//2),2)) for y in hi]
    for _ in range(2):
        for i in range(3):
            for j in range(3):
                L[i]=max(L[i],L[j]-edge[j][i])
                U[i]=min(U[i],U[j]+edge[i][j])
            if L[i]>U[i]: return False
    if sum(L)>t or sum(U)<s: return False
    if t-s<=500: return True
    mid=(s+t)//2
    return possible(s,mid) or possible(mid,t)
bad=cost=0
for a in range(140,G//3+1):
    for b in range(a,(G-a)//2+1):
        c=max(b,G-a-b-2)
        lo=[x*1000 for x in (a,b,c)]
        hi=[x*1000 for x in (a+1,b+1,G-a-b)]
        edge=[[max(0,ceildiv(y-x-h,2)) for x in lo] for y in hi]
        if a==b or a+2*b+3>=G or possible(200000,400000):
            bad+=1
            cost+=ceildiv(Q*G*(1+int(2*c<=G)),a*b*c)
print(bad,cost)
assert cost<309000000000
```

**Mutual checks.** B2 checked B1's sample multiplicity and spacing, combined exponent, major-arc extension, endpoint cost and sign of the discriminant. B1 checked B2's mean-value and Gram exponents, Guth-Maynard terms, zero-free log saving before passage to limits, outward propagation and the omitted area, independently reproducing 6,231 omitted cells and 308,555,897,689 units. Joint signoff: sun_r20_b1, sun_r20_b2.

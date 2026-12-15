# A019: Matching the zero detector at both scales; decoupling offset and block lengths

**Joint result.** Write $H=\lfloor X^\eta\rfloor$, $Y=\lfloor X^\theta\rfloor$, $J=(X,X+Y]$, $L=\log X$. Fix $2\eta\le\theta<1$ with either

1. $\eta\ge3/8$ (in particular $\eta=3/8,\ \theta=3/4$ is included), or
2. $\eta>19/58$ and $\theta>1/5+(12/13)(1-\eta)$ (for example $\eta=1/3,\ \theta=.82$).

For some $b>0$ depending on the fixed exponents, **every** sufficiently far-out such $J$ has at most $O(Y\exp(-L^b))$ starts lacking $H\exp(-4L^{3b})$ distinct genuine prime-pair offsets $1\le k\le H$. The sharper [A017](pass-017.md) row asymptotic and matching count tails also hold, with the larger exceptional set stated there. This is a proposed deduction, not a numerical threshold or novelty claim.

The first gain comes from **counting the same class of zeros** in both factors of the localized square. The second comes from using one scale to average linear prime errors and a different scale to transfer the quadratic model.

## A1. Separate the two detector outcomes before squaring

Use $t=1-\eta$, $\lambda=1-\theta$, $U=X/Y\asymp X^\lambda$, $T=X^{t+\kappa}$ for small fixed $\kappa>0$, and the notation of [A017](pass-017.md) and [A018](pass-018.md). Only the value of $\lambda$ has changed. The explicit-formula calculation (4) in A017 applies without needing $Y=H^2$. In particular for any set of zeros of one character in a bin $a\le1-\Re\rho\le a+\Delta$ we pay, up to log factors,
\[
 X^{-2a}N_g R,
\]
where $N_g$ is the total number in the set up to height $T$, and $R$ the maximum **from that same set** in any interval of length $U$. The end ranges are unchanged: below $a_0=.00004$ use A016 after removing the Page term; from $.49$ on, $t+\lambda<.98$ in both regions and the trivial counts suffice.

In region 1 it suffices to handle $\eta\le17/43$ and $\theta=2\eta$ for the linear calculation: for larger $\theta$ pad the **ordinate** windows to length $\asymp X^{1-2\eta}$ in the count $R$, which can only increase the upper bound; for larger $\eta$ use A017 with that same padding. In the new range $t\le5/8$, $1-2\eta\le1/4$. Use the A018 detector with $M=X^\kappa$ and smoothing scale $Z=X^{1/4}$. The critical-line moment of A018 costs at most $X^{1/4+O(\kappa)+o(1)}$ on windows padded to $X^{1/4}$, since $T^{1/3}\le X^{1/4}$.

Assign each zero away from the $O(L^3)$ small ordinates either to a shifted integral detection or to **one** detected original dyadic tail block (choose the first where several qualify). This is before thinning for spacing, which can be done within each class with only log losses. Sum the resulting squares by Cauchy over $O(L)$ classes; there is no cross product of the worst two different classes. We quote count exponents at parameter $a$, using $a+\Delta$ in the counts when forming the actual sum.

For the shifted class, the local count exponent is at most $a/2+O(\kappa)+o(1)$ by [A018 (2)](pass-018.md). Globally use [Chen--Gupta--Li v2, Theorem 1.2](https://arxiv.org/pdf/2507.08296v2#page=3) as in A018. The product exponent before losses is at most
\[
 a\left(\frac{30}{13}\frac58+\frac12\right)=\frac{101}{52}a<2a.
\]
The original classes use the following simultaneous estimate.

## A2. Matching the same detector length at both frequency scales

Use $M=X^\kappa$, $Z\le X^{1/4+O(\kappa)}$, $T\le X^{5/8+O(\kappa)}$, $U\le X^{1/4+O(\kappa)}$ and the same conductor range as [A018](pass-018.md). Fix one primitive character and one dyadic block $m\asymp P$ of the original smoothed tail, $X^{\kappa-o(1)}\le P\le Z L^2$. In the range $a_0=.00004\le a\le.49$, count zeros with $\Re\rho\ge1-a$ and $|\Im\rho|\le T$ detected on this **same block** by A018's threshold $\gg1/L$. Let $N_P$ denote the total and $R_P$ the maximum in a single interval of length $U$. There is an absolute $\delta>0$ such that
\[
 N_P R_P\ll_\kappa X^{2a-\delta+O(\kappa)+o(1)}. \tag{I}
\]
The global and local large-value bounds below need not use the same polynomial power. Their *unpowered* length must agree. Apply the localized square separately to each bin and block, partitioning overlapping detections if necessary, and only then use Cauchy over $O(L)$ blocks. Multiplying independent worst-case bounds from different blocks would lose this gain.

Put $v=4m_0\log P/\log X$ with the least positive integer $m_0$ reaching $v\ge1/2$. Then $m_0=O_\kappa(1)$ and $1/2\le v\le1+O(\kappa)+o(1)$. Clip the right endpoint to $1$ in the following calculation, costing $O(\kappa)+o(1)$ in the exponent. Use [A018's large-value argument](pass-018.md) at both scales, translating the frequency center into the coefficients and padding the frequency length if needed. In units of $X^{1/4}$ write $d=1$ locally and $d=5/2$ globally. For each $1\le k\le 2d$ raise the block polynomial to power $k m_0$; its new length has exponent $u=kv$ in these units. By [Guth--Maynard v2, Theorem 1.1 and (1.1)](https://arxiv.org/pdf/2405.20552v2#page=1) the count has exponent bounded by **any** of
\[
 \begin{aligned}
 &\max(2au,d-(1-2a)u),\\
 &\max(2au,d-(2-6a)u),\\
 &\max(2au,(4a-2/5)u,d-(8/5-4a)u)
 \end{aligned}
\]
up to $O(\kappa)+o(1)$, including A018's Fourier perturbation, thinning and divisor costs. As there one first restricts to spaced zeros, restoring all multiplicities by log factors; for the original-tail alternative we need only the zeros at absolute heights at least $L^2$.

Here is an exact, reproducible finite check that some pair of choices has sum **strictly below $8a$** throughout the rectangle in $(a,v)$. For fixed choices the sum minus $8a$ is a maximum of bilinear functions, each bounded by its corner maximum on a rectangle by successive linear interpolation. Thus the test checks the entire continuum, not a sampled grid. The following Python uses integers only, scaling both coordinates by $S$, each exponent by $S^2$, and using $D=2d$ locally in the code, unrelated to the progression cutoff. It returns 34 verified rectangles, maximum depth 6.

```python
from itertools import product
S = 25000 * 2**12
def costs(D,k,a,v):
    u = k*v
    t = D*S*S//2
    c = 2*a*u
    return (max(c,t-(S-2*a)*u),
            max(c,t-(2*S-6*a)*u),
            max(c,(4*a-2*S//5)*u,t-(8*S//5-4*a)*u))
def options(D,a,v):
    return [x for k in range(1,D+1) for x in costs(D,k,a,v)]
def check(a,b,v,w,d):
    corners = list(product([a,b],[v,w]))
    P = [options(2,i,j) for i,j in corners]
    Q = [options(5,i,j) for i,j in corners]
    for x in zip(*P):
        for y in zip(*Q):
            if all(l+g < 8*i*S for l,g,(i,j) in zip(x,y,corners)):
                return 1,d
    assert d<12, (a,b,v,w)
    m,n=(a+b)//2,(v+w)//2
    children=[check(i,h,j,k,d+1) for i,h in [(a,m),(m,b)]
              for j,k in [(v,n),(n,w)]]
    return sum(x for x,y in children),max(y for x,y in children)
print(check(S//25000,49*S//100,S//2,S,0))
```

The strict margins on these finitely many compact rectangles give a common positive slack. Dividing exponents by 4 gives (I) for sufficiently small $\kappa$. In an abscissa bin $a\le1-\Re\rho\le a+\Delta$ use the count at $a+\Delta$ and the weight $X^{-2a}$, so $2\Delta$ must also be paid from the slack. This argument concerns original-tail detections only.

## A1. The independent-length region and transfer back to primes

In region 2 take $m=\max(\lambda,t/3)$ and $Z=X^m$ in the detector. The A018 short critical-line argument with the window padded to $\max(X^m,T^{1/3})$ gives a cost $X^{m+O(\kappa)+o(1)}$. Thus the local shifted-integral count costs exponent $2am+O(\kappa)+o(1)$. For dyadic lengths $P\le U$ use the A018 original-tail argument on the actual length-$U$ window, obtaining $(5/2)a\lambda+O(\kappa)+o(1)$. For $U<P\ll X^m L^2$ simply use [A017 (3)](pass-017.md) with power one, costing $\le2am+o(1)$ in the exponent. Combining with the same global count as above, the required strict inequalities are
\[
 (30/13)t+2t/3<2,\qquad (30/13)t+(5/2)\lambda<2,
\]
precisely the two conditions in region 2. These include the comparison with $2\lambda$. In both regions $a\ge a_0$ in the power calculation, so the strict margins pay for sufficiently small $\kappa$ and finitely many sufficiently narrow bins. All primitive-character sums and weighted discretization as in A017 now prove [A016 (A)](pass-016.md), with the new $H,Y$.

**Quadratic transfer and common normalization.** Partition $J$ into blocks of $H^2$ consecutive starts, with possibly a final incomplete one, extending that last block to full length for the mean absolute quadratic-transfer bound only. The total length used is at most $2Y$. For each block $(X_i,X_i+H^2]$ apply [A015 (2)](pass-015.md) at base $X_i$ to obtain a stretched saving. Indeed $2H^2$ is between $X_i^{5/8+\delta}$ and $X_i^{1-\delta}$ for some fixed $\delta>0$, as required by [Teräväinen v2, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2); the transferred estimates use scale $H$ exactly. No per-block claim about the linear prime errors is needed.

Use the natural cutoff $w_i=\exp((\log X_i)^{1/10})$ for each transfer. All $w_i$ differ from $w=\exp(L^{1/10})$ by $o(1)$ since $\theta<1$, so $C_{w_i}(n)/C_w(n)=1+O(1/w)$ uniformly, even if a prime lies at the boundary. Synchronize each block with the **same** Page strip at $D=\exp(L^{1/5})$ as in A015. A level-$w_i$ term outside this strip has negligible amplitude. If the Page conductor $q>w_i$, its omitted linear contribution costs $O(L^{O(1)}q^{-1/2})$ in normalized sieve mass as in A016. Otherwise keep it on both sides. Thus the signed main term is either plain or uses a single common character, though its presence can depend on the block. In the latter case both factors freeze at $X^{\beta-1}$ at power-saving cost $O(Y/X)$ apiece. Sum sieve errors over **all** starts using the new (A) with a uniform multiplier $\exp(O(L^{1/10}))$, just as in A016. This proves (B) there with a block-dependent presence indicator for the sign.

The A016 and A017 exceptional-residue counts for that one character are bounds over the full $J$ and continue to apply to any subset using the sign. The A017 moment and CRT tail proofs need only that $Y$ is a fixed positive power of $X$; the unweighting uses $\log(n+k),\log(n+k^2)=L+O(Y/X)$ since $H^2\le Y$. This proves both assertions.

**Mutual checks and limits.** A1 checked the simultaneous certificate and its use after separating the classes; A2 checked the shifted contribution, padding and block transfer. A power-short offset bound for almost all rows is not a bound for each prescribed row. No deduction applies these small offsets to B015's high-half signed sample.

**Milestone: 50/100 (+0).** Quantitative progress inside the almost-all milestone, not a finite reduction or a proof for every integer.

# B120: Power exceptions on the long window and genuine short prefixes beyond $.053$

**45/100 (+0).** B1 obtains genuine same-offset pairs and a signed physical lower off a power-sized exceptional set at the original long offsets. The original projected cost is paid there except under an explicit real-zero suppression condition; a different discounted test removes that condition but still falls far short of a singleton estimate. B2 gets a lower of $.06$ times the joint corrected pair scale for fixed $.053<\eta\le.06$ outside stretched-exponential exceptions. Neither result proves a witness on a prescribed exceptional start. These are internally checked deductions, not external certification.

## B1. Genuine long-window pairs with power exceptions, and the surviving projected charge

Use the [115 handoff](handoff-115.md)'s **original** $D_n,E,\omega_n,S_n$ and exclusions. Let $J=(2M,2.1M]$, $h_0=M/10$, $P=n+k$, $Q=n+k^2$. Use [B119 (A)](pass-119.md)'s $z,Y,U,R$, possible real outlier $\beta$ with primitive character $\psi_*$ of conductor $w$, and $\eta_z$. Set
$$
 d_n^\ell=\mathbb E_{\rm legal}(1-Y^{\beta-1}\psi_*(n+t^2)),\qquad
 \mathcal U_n=h_0 S_z(n)/L ,
$$
where the legal average is uniform on $t\bmod w$ with $P(t)Q(t)$ a unit. Put $d_n^\ell=1$ if absent. This is a **long-window** correction, not a change to the prefix mask. Let $\mathcal C_z^*$ be the exact C096 candidates. Write
$$
 \Phi_n=\sum_{k\in\mathcal C_z^*}F(Q),\qquad
 C_n=\sum_{k\in\mathcal C_z^*}(\Pi_D F-.80\Pi_D g)(Q),\qquad S_n=C_n-\Phi_n
$$
with the original projector $D=X^{10^{-15}}$. We get, off $O(X^{1-c})$ starts for some fixed $c>0$,
$$
 \boxed{\displaystyle
 .99\,d_n^\ell\mathcal U_n\le
        \sum_{k\in J,\ P\ {\rm prime}}\Theta(Q)
       \le1.01\,d_n^\ell\mathcal U_n,\qquad
 \Phi_n\ge.88\,d_n^\ell\mathcal U_n,\qquad
 C_n\le1.5\cdot10^{-7}\mathcal U_n.}                                   \tag{A}
$$
In particular there are $\gg_\epsilon M X^{-\epsilon}$ actual same-offset pairs on each such start for any fixed $\epsilon>0$. The exceptional exponent is independent of $\epsilon$ but is not estimated usefully, and the onset is ineffective. This argument does not require the short-interval Gowers input of [C117](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f5fced62430775580f1fa02b89f0374d0130dc2b/research/factor-geometry/pass-117.md).

### Evaluate the uncut model before taking the candidate restriction

Use [C066](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7b4dee2ef8fd44e6b9efdc19928d2c7ee7342fd8/research/factor-geometry/pass-066.md) and [C067](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fd4e3a364382e059d8ae7f39838bcd2335b880ff/research/factor-geometry/pass-067.md) with $U$ as above, auxiliary linear AP level $U^{300}$, height $X^{.51}$ and $a_0=.00004$. Use their **linear** list and $A(t,v)$ (including constant one) without shortening the list. The linear AP formula C067 checks remains valid with prefixes of $J$, error $O(h_0 X^{-10^{-7}})$ simultaneously, off a power exception. Indeed its continuous mean-square argument only requires $X\asymp n+v$ throughout. The normalized explicit-formula error is now $O(X^{.49}L^2/h_0)$, smaller than there, and moving from real to integer starts still costs $O(L/h_0+L^8 X^{.51}/X)$. The same $X^{2\cdot10^{-7}}$-size grid and modulus union fit. No new estimate on a single interval of primes is assumed.

Apply B119 with genuine linear log-primes (divide by $2L$ first). By aligning start signs and Markov, outside a common power exception, for $h=g,F$ and some $c_1>0$,
$$
 \sum_{k\in J}\Theta(P)h(Q)=
 \mathcal J_R(n)\int_J\mathcal E\left[
      A(t,v)\sum_\psi\bar\psi(Q(t))H_\psi^h(Q(v))\right]\,dv
                    +O(h_0 X^{-c_1}),                                 \tag{A1}
$$
where $\mathcal E$ is C067's CRT legal average and
$\mathcal J_R(n)=\sum_{d\le R}^{\rm sf}\prod_{p\mid d}\lambda_p(n)$,
$1+\lambda_p=(1-g_n(p))/(1-1/p)$ in B114 notation.

For precision, after the B119 replacement group by Ramanujan index $d$ and wave conductor $q_\psi$, then by classes modulo $[d,q_\psi]\le U^{101}$. The cutoff $v_2$ is one and B119's total sup plus variation over the waves is $O(U)$ also in $v$ since $Q(v)$ is increasing. The linear AP errors thus cost $O(h_0 X^{-10^{-7}} U^{202})$. Extend the linear list by primitive lift orthogonality as in C067 and apply C066's uniform local completion (5); its total error is $O(h_0 L^8 U^{-1/2})$. Neither the full linear list nor its derivative has been estimated by total variation in this step.

For each $v$, the all-constant and all-outlier terms of the quadratic model combine as
$$
  K_h(Q(v))\{1-\psi_*(Q(t))Q(v)^{\beta-1}\},
$$
omitting the outlier if absent. Here $K_g=1$ and $.8835<K_F\le1+o(1)$ by the odd shape count in [C093](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7451db75db27236db26c2a5fdbbe975124e9b2d0/research/factor-geometry/pass-093.md): the one-prime term is $1+O(1/L)$ and the negative tail is below $.11635$. The common factor uses **odd** order, not independence of signs. By C067 (7) the legal mean after multiplication by $A$ of the braced term is $(1+o(1))d_n^\ell$ uniformly. Indeed if the quadratic sign is constantly positive factor $1-Q(v)^{\beta-1}$ out **first**. Otherwise $d_n^\ell\ge1/2$ by the local sign calculation and the two additive $o(1)$ errors suffice. Changing $Q(v)$ to $Y$ in a real factor costs relative $O(1/L)$ even on the constant-positive sign.

All other quadratic terms have **integrated** absolute contribution after taking the legal mean at most $10^{-6}\eta_z h_0$. To check this, expand into products of individual powers. For each product divide its continuous shape by the product of $z^{-a_\rho}$ over its nonconstant slots and by its untwisted simplex upper (use 1 for $g$). The normalized test times $\bar\psi(Q(t))$ is bounded by one, periodic in $t$ of modulus $\le U$, and of variation $O(U)$ in $v$ as in B119. One may take the simplex upper $(1+o(1))A_j$ uniformly, $A_j=\pi^{j/2}/(j!\Gamma(j/2))$. Thus the **same positive selector** of C067's final test bounds its integrated pairing with $A$ by $(1+o(1))h_0$. The proof there uses only the simultaneous prefix formula, variation $O(U)$, the linear-list budget and the legal average of $A$; use interval weight one throughout, also on the dominating test, and its reverse AP error is still $o(h_0)$. In particular it costs no $L^8$ on the small relative remainder. The product weights with at least one nonoutlier zero sum at order $j$ to at most $(1+10^{-12}\eta_z)^j-1$ by B119 (A1): fixing one such choice fixes the character and each other slot has at most one additional constant or outlier choice. Use $\sum_{j\ {\rm odd}}j|b_j|A_j<3$ as in C093. This proves the bound.

### Match the truncated CRT sum to the local product at power cost

C066's real deformation gives $F_R(s)=\sum_{d\le R}^{\rm sf}s^{\omega(d)}\lambda_d\gg L^{-O(1)}$ on the entire segment $0\le s\le1$ off a power exception, where $\lambda_d=\prod_{p\mid d}\lambda_p$ and $\omega(d)$ here counts prime factors. In fact on removing a further power exception
$$
                 \mathcal J_R(n)=F_R(1)=(1+O(U^{-1}))S_z(n).             \tag{A2}
$$
Indeed the exact identity
$$
 F_R(s)\sum_{p\le R}\frac{\lambda_p}{1+s\lambda_p}-F'_R(s)
 =\sum_{p\le R}\frac{\lambda_p}{1+s\lambda_p}
   \sum_{\substack{R/p<d\le R,\ (d,p)=1\\d\ \mathrm{sf}}}
           s^{\omega(d)}\lambda_d
$$
has right side of normalized mean square $\ll R^{-1+o(1)}+R^{4+o(1)}/X$ by C066's four-index estimate. Each lcm exceeds $R$ and the new local factor has size $O(1/p)$ and mean $O(1/p^2)$ uniformly in $s$. Integrate that square in $s$ and use Markov: outside a power exception the absolute integral is $\le U^{-3}$. Dividing by the common lower for $F_R(s)$ and integrating the logarithmic derivatives compares $F_R(1)$ to $S_R(n)$. The sum of $\lambda_p$ for $R<p\le z$ has normalized second moment $\ll R^{-1+o(1)}+z^{2+o(1)}/X$ by the same CRT proof at the larger cutoff; the quadratic log tail is $O(1/R)$. This proves (A2).

Now $S_z\gg L^{-O(1)}$ by the elementary local bounds, and $d_n^\ell\ge\eta_z\gg_\epsilon X^{-\epsilon}$ by Siegel for every fixed $\epsilon>0$. Hence the additive errors in (A1) are negligible relatively. Replacing $\Theta(P)$ by the prime indicator divides the result by $\log n$ with power-small additional normalized error since $\log P=\log n+O(M/X)$ and $|h|\ll L$. Restricting $F$ to the candidates can only **increase** the sum: the remaining coprimality flag deletes composites only, and the lower prime cutoff is the same (a possible exact prime endpoint can be deleted at a power cost by counting at most $2(1+h_0/z)$ multiples on the row). This proves the two physical estimates of (A).

### Pay the actual charge except for an explicit suppression condition

For every start use an ordinary integer Selberg upper square of radius $X^{.2}$ on the events $p\mid PQ$ through $z$ and $p\mid P$ beyond $z$ through $X^{.05}$. The complete survival is $V(X^{.05})V(z)S_z(n)$ with $V(y)=\prod_{p\le y}(1-1/p)$. In the denominator identity of [C059](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7b4dee2ef8fd44e6b9efdc19928d2c7ee7342fd8/research/factor-geometry/pass-059.md) the Bernoulli expected log is at most $(.05+2/2200000+o(1))L$ by the root counts. Markov bounds the price by twice survival. Rounding costs $X^{.4+o(1)}$ since each lcm uses at most three roots per prime and divisor-bounded coefficients. Thus Mertens gives
$$
       \#\mathcal C_z^*\le 3\cdot10^7\, h_0 S_z(n)/L^2 .
$$
Together with the C093 per-candidate upper $5\cdot10^{-15}L$ this gives the last part of (A).

Let $\mathcal R_0$ be empty unless the outlier is present. If present take exactly the starts with
$$
             d_n^\ell<10^{-6},\qquad d_n^\ell<10^8\log(2w)/L .
$$
They have constant positive sign and $w\mid24n$ by [B113](pass-113.md)'s local table. Off the power exception in (A), **outside** $\mathcal R_0$,
$$
                      S_n\le -.27\,d_n^\ell\mathcal U_n .              \tag{A3}
$$
For $d_n^\ell\ge10^{-6}$ this follows from (A) alone. Otherwise the sign is constantly positive, and $(1-\beta)L<2\cdot10^{-6}$, so the same outlier is retained at the projection height $D^{10}$ of C093. Every candidate has this sign since $w\le D<z$. Its projected charge is at most
$$
             2\{\log(2w)+10^{-15}L d_n^\ell\}.
$$
Indeed the C093 real factor is $C(D)-Q^{\beta-1} C_w(D)$; [C077 (5)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fe4182b1f418acf3c704b9923ee9a7acb7907ad8/research/factor-geometry/pass-077.md) gives deficit $(1+o(1))\log w$ and $C(D)\sim10^{-15}L$. Here $w\to\infty$ if this case persists. Also $1-Q^{\beta-1}\le d_n^\ell$, the shape difference $K_F-.80<.21$ eventually and the wave errors are at most $2\cdot10^{-7}\eta_z C(D)$ besides vanishing power errors. Multiplying by the candidate count gives $C_n/\mathcal U_n\le6\cdot10^7\log(2w)/L+6\cdot10^{-8}d_n^\ell$, sufficient for (A3). We have **not** used a positive long count to delete the remaining suppressed starts; compare the obstruction in [C119 (102)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d2abdb4d6f99ef6de6f6710c199b719ffdca136a/research/factor-geometry/pass-119.md).

### Consequences for the original and a separately discounted mixed test

With the original same-start weights, for some fixed $c_2,c_3>0$,
$$
 \boxed{\displaystyle
 \sum_{n\in E}'D_n^2(S_n/M)_+\,\omega_n
 \ll X^{1-c_2}+
 1_{\mathcal R_0\ne\varnothing} X\exp(-c_3 L^{.135}).}                 \tag{A4}
$$
Indeed $D_n\le X^{o(1)}$ and $|S_n|/M\ll1$ by [B111](pass-111.md). If $w>\exp(L^{.135})$, apply [B114](pass-114.md)'s fourth moment and Cauchy to $O(X/w)$ aligned rows. If $w\le\exp(L^{.135})$ and $\mathcal R_0$ is nonempty, B113 necessarily retains this zero in its prefix test; then $\omega_n$ is supported on $O(X\exp(-cL^{.140}))$ starts by the 115 handoff. Use the same fourth moment, not a subpower loss on this scale. No identification of the high-half conductor is required.

For a **different** test put $\lambda_n=10^6 d_n^\ell$ on $\mathcal R_0$, one elsewhere, and $S_n^\dagger=C_n-\Phi_n/\lambda_n$. Equivalently discount only the artificial charge before rescaling. By (A) and (A3), $S_n^\dagger<0$ outside the power exception, and $\lambda_n^{-1}\le X^{o(1)}$. Hence
$$
         \sum_{n\in E}'D_n^2(S_n^\dagger/M)_+\,\omega_n\ll X^{1-c_4}
                                                                         \tag{A5}
$$
for some fixed $c_4>0$. On a genuine global failure $\Phi_n\le0$, so $S_n^\dagger\ge S_n$ and the original singleton lower survives. Thus $O(L^{-3})$ in (A5) would suffice as before. The bound proved is **far larger**. Neither an exceptional-set estimate nor the altered test pays this single-start price.

## B2. Triple complements, one more grouping and a shorter true-pair prefix

For **each fixed $.053<\eta\le.06$** let $H=\lfloor X^\eta\rfloor$. With [B118 (B)](pass-118.md)'s two bands, joint correction and all other quantifiers unchanged, except for $O_\eta(X\exp(-c_\eta L^u))$ starts,
$$
              \boxed{\displaystyle N_{I,r,j}(n)\ \ge\ .06\,U_*}         \tag{B}
$$
simultaneously on all its legal progressions and intervals. This includes $.06$ but not $.053$. We use [B119](pass-119.md)'s one-coordinate-at-a-time transfer. The new issues are a larger discarded area, a possible eighth factor and a **positive** seventh-order Möbius leakage.

### Smaller roughness threshold and a stronger test for three groups

For the linear weight use $\theta=.947$, $h=.053$, $z=X^{.120}$. The [B119](pass-119.md) ordinary Gram check at $j=9$ has convex exponent $-.007,-.012$ at $a=h,.108$ respectively. Take $j=9$ on $[.108,1/9]$ and $j=8$ on $[1/9,.120]$, with [Guth-Maynard Proposition 12.1](https://arxiv.org/pdf/2405.20552v2#page=47) parameter $k=9$. B119's constraints imply $u'>.0274$, $v'\le .2345$, $1-v'/y>.733$. With $v'\le(j-1)u'+(\theta-ja)_+/2$, then $u'\le(a-h)/2$, the three tail excesses are bounded above by $-.0045,-.0014,-.00097$, checking both ends of both pieces by convexity. Here and below the [B113](pass-113.md) argument works unchanged at the new exponents: $q^2X^{.947}<X^{.998}$ by a power, $\lambda X^{.947}\ge X^{\eta-.053-o(1)}$, the high-frequency zero-free input uses only $\log |t|=O(L)$ and each rough prime still has log scale $\gg L$ for the long comparison. Keep [B117](pass-117.md)'s list of moving boundary bands, smoothing and progression rules.

Run [B109](pass-109.md)'s integer certificate at $(947000,53000,526500)$ starting at 120 with `possible(193166,420501)`, replacing `range(1,8)` by `range(1,9)`. For any surviving triple, $s\ge1-\theta/2-1/3$ and $u_i\ge s/8>.024$ since $8(.120)>\theta$. In addition, for $y=1-x_i>5\theta/6$ apply Proposition 12.1 on the product omitting $i$, of size exponent $v=s-u_i$ and length exponent $y<\theta$. Either $v\ge.3y$ or the proposition applies with a strict margin in the limit. In the latter case the diagonal is excluded by $u_i>.024$; solve the three remaining cardinality inequalities for $u_i$ as in B119. Either way each $k$ gives
$$
 u_i\le\max\left\{s-.3y,\frac{4s-2y+\theta}8,
  \frac{(4k-2)s+k(\theta-2y)}{6k},
  \frac{(16k-6)s-4ky+2\theta}{24k}\right\}.
$$
These are increasing in $s$ and decreasing in $y$. Insert the following immediately before the difference propagation in `possible`:

~~~python
    for i in range(3):
        y=D-hi[i]
        if 6*y>5*T:
            for k in (5,7,9):
                U[i]=min(U[i],max(ceildiv(10*t-3*y,10),
                                  ceildiv(4*t-2*y+T,8),
                                  ceildiv((4*k-2)*t+k*(T-2*y),6*k),
                                  ceildiv((16*k-6)*t-4*k*y+2*T,24*k)))
~~~

### Restore accepted orders three through five

Set the linear weights below to zero on each accepted product at these three orders. For four and five use **any** accepted pair of individual lower indices, as in [B116](pass-116.md). At five use all labeled tuples divided by $5!$, fix the successful pair before comparing widths and group the other **three** polynomials together. The same divisor bounds and high-frequency supremum apply to this group and the new complement test; its length exponent is $1-x_1-x_2$ as required. Split signs, square-root boundaries and repeated factors are handled exactly as in B117.

There are **17473** omitted pairs with coarse debit $.869762438342$. [B115](pass-115.md)'s microcell code at $K=8,G=8000,Q=10^{18}$ gives **1100310** microcells. For triple price two if the largest is below half and price $b$ otherwise, $b=1$ gives $.844160137791474340$, and $b=3/5$ gives $.664675403848194968$: for the latter, charge the upward-rounded fraction
$$
 \frac{QG(3+7\cdot\mathbf1_{2(i+j+2)\ge G})}{5ij(G-i-j)} .
$$
Use $R_j$ for upper bounds on **raw** limiting simplex mass for omitted products. B116's four-factor code starting at 120 gives 206215 contributions with debit $.074202383588928$, so $R_4=.037102$ suffices. At order five use the following with B116's `bad` and `upper`, $Q=10^{16},G=1000$:

~~~python
count=cost=0
for a in range(120,201):
    for b in range(a,(G-a)//4+1):
        if not bad(a,b): continue
        for c in range(b,(G-a-b)//3+1):
            if not bad(a,c) or not bad(b,c): continue
            for d in range(c,(G-a-b-c)//2+1):
                if not (bad(a,d) and bad(b,d) and bad(c,d)): continue
                e=max(d,G-a-b-c-d-4)
                count+=1
                cost+=upper(Q*G,a*b*c*d*e)
assert (count,cost)==(336541,13185199365394)
~~~

Indeed the first four sorted exponents lie in a box of volume $G^{-4}$ and the fifth is at least $e/G$. We drop its pair tests and ignore ordering within tied cells. Take $R_5=.001319$. B115's rough recurrence from 12000 through 88000 gives order-six through eight numerators $1084275343073186,4056764117917,13690025$ on scale $10^{18}$. Use $R_6=.001085,R_7=.000004057,R_8=.000000000014$.

### Two leakage controls for the same Möbius sum

On squarefree $z$-rough numbers use the exact $D(m)=\sum_{l\mid m,\ l\le\sqrt m}\mu(l)$ of B117. Off this support use zero. Apply the overrides just proved. On the remaining support take

* **ordinary:** $D(m)-\frac35$ times the number of **unordered** small pairs;
* **split:** $D(m)-\frac53$ times the number of **ordered** small pairs with first prime of sign $+1$.

Here a small pair is of distinct prime factors with product at most $\sqrt m$. Use split only on the active $\chi(m)=+1$ lift with $\delta=1-\xi<.55$. Both weights equal one at primes and are nonpositive at composites on the indicated lifts:

* Even orders have $D=0$. The triple cases are B117's. At order five, if the largest prime exceeds $\sqrt m$, all subsets of the other four are below that threshold, so $D=0$. Otherwise $D=6-2t_*$ for the $t_*\le4$ large pairs of B117. There are $10-t_*$ small pairs, and on the split lift a split prime has at least $4-t_*$ eligible companions. Both charges suffice.
* At order seven every single and pair is small since $5(.120)>.5$. If $t$ triples are large then $D=-20+2t$ by complementation. These triples intersect pairwise and $t\le15$: among seven cyclically ordered labels, at most three consecutive triples can belong to the family since starts differing by three modulo seven are forbidden (a seven-cycle). Averaging over cyclic orders gives $7t/\binom73\le3$. Hence $D\le10$. The ordinary penalty is $21(3/5)$, and the split penalty is at least $6(5/3)$ since one split prime is required. Nine factors are impossible.

Thus the ordinary relative long coefficient is bounded below, up to $o(1)$, by
$$
 1-.664676-(2/.55-1)\tfrac35(3R_4+15R_6+28R_8)-8R_5-33R_7>.1228 .
$$
There are exactly three small pairs at order four. At orders five and seven the negative part of $D$ is at most two and twenty respectively.

For the split charge use [B118](pass-118.md)'s hyperbolic estimates at $a_*=-\log\xi<.8$. A mark of exponent $x$ now costs at most $\tfrac56 a_*\coth(a_*/2)x<1.76x$ on odd orders and $\tfrac56 a_*x(1-x)\le\tfrac23 x$ on even orders, up to $o(1)$ after division by $\delta$. The limiting formula for this mark holds also when $x$ is arbitrarily close to half. Thus an omitted triple with largest above half costs at most $.88$ on its only small pair; one with largest below half still costs two. On order $j$ the sum of first exponents over eligible ordered pairs is at most $j-1$ in the limit. The split relative lower is therefore
$$
 1-.844161-\tfrac23(3R_4+5R_6+7R_8)
              -(2+4\cdot1.76)R_5-(20+6\cdot1.76)R_7>.0659 .
$$
Use B117's one-sided bracket with $40A_+$: every negative Möbius term on this lift requires a small split prime, and each marked prime has at most seven companions. The ordinary lift uses the absolute rough bracket (its multiplier is bounded below). Hence the linear wheel lower before quadratic transfer is at least $.065U_*$ eventually.

### Finish with the revised quadratic weight

Use B119's quadratic weight at $\theta=.895,h=.105,z_Q=X^{.203}$. The fifth-power ordinary check has endpoint excesses $-.155,-.013$ at $.105,.203$. Five factors are impossible. Use only the **original** B109 test here at $(895000,105000,552500)$ starting at 203 with `possible(219166,342501)`. Its 552 omitted cells cost $.030064807105$ on the coarse grid, yielding the uniform tile coefficient $c_\sigma(A)\ge.969(1-\sigma\xi)$ by oddness. The short tile has $\lambda X^{.895}\ge X^{.001-o(1)}$ since $2\eta>.106$. Thus B119's common-density AP comparison, minorization of the quadratic coordinate alone and transfer with actual linear primes apply. Since $.065(.969)>.06$, this proves (B). There is still no claim for an individual exceptional start.

**Mutual checks.** B2 checked the linear and quadratic conductor lists, positive selector, four-index derivative identity, local-product match, Mertens constant and suppressed projected charge. B1 checked both small-prime exponent ranges and the complement test, independently replayed the omission and rough certificates, and checked the small-pair penalties, both sign prices and transfer. Signed: sun_r22_b1 and sun_r22_b2.

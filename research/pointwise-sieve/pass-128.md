# B128: A progression half-price result and short rational energy bounds

**45/100 (+0).** On a positive fraction of each power-progression class the original long-window test clears half its empirical price, with one possible suppression exception. The short-window calculation now represents the actual second gate on the needed frequencies, with separate energy bounds. It does not yet give a reflected limit or resolve any fixed start.

## B1. Clear the actual half-price test on a positive fraction in power progressions, with one exception

Fix [B125](pass-125.md)'s empirical rule as in [B126](pass-126.md). For **every** progression $a\bmod r$ with $r\le X^{2\cdot10^{-15}}/24$, a positive fraction of its starts in $X<n\le2X$ have
$$
                         \boxed{Z_n>1/2} .                              \tag{A}
$$
There is **one possible exception to this statement**, defined below. On it we still get $Z_n\gg\delta$ on a positive fraction. All fractions here have a common strictly positive lower bound, not necessarily practical. Thus the original [B125 (A3)](pass-125.md) summand vanishes on the rows in (A), without changing its prefix or high-half conditions. This does not estimate the remaining sum.

Use the primitive zero list of [B127](pass-127.md) now at $R=X^{3\cdot10^{-13}}$, height $T=R^{12}$, conductors $\le R^{1.01}$. If present write $\chi,\beta,w$ for its outlier with $1-\beta<1/(50\log T)$, $\delta=1-X^{\beta-1}$, $\xi=(M^2)^{\beta-1}$; otherwise $\delta=1,\xi=0$. The exception requires **all** of:

* an outlier with $w\mid24r$ and $w>X^\tau$ for **B125's own** cutoff $\tau$;
* at $m=[r,w]$, on **every** lift $a'\bmod m$ of $a$ and every legal offset $b\bmod m$, $\chi(a'+b^2)=1$.

A second conclusion, with no exceptional classes in the right side, is
$$
 \boxed{\quad \inf_{\chi,\beta}(1-\beta)\log q>0
 \quad\Longleftrightarrow\quad
 \exists c>0:\ \#\{X<n\le2X:n\equiv a\bmod r,\ Z_n\ge c\}\ge cX/r
       \ \text{for all large }X,\ r,a\ \text{as above}.\quad}          \tag{A1}
$$
The infimum is B126's. The right side uses **some** $c$, not necessarily $1/2$. Neither side of (A1) is proved.

### A parity difference that matters even at a fixed threshold

Use [B127](pass-127.md)'s $A(n),B(n),E_0,O_0,K_0$. Write
$$
             d=\frac{O_0-E_0}{E_0+O_0},\qquad 0<d<.05 .
$$
Indeed, with $u=2200000(1.05002)=2310044$, multiplying each order-$j$ simplex by $\sum u_i=1$ gives [B089](pass-089.md)'s $H_j(u)$, the integral of $\prod_{i<j}dt_i/t_i$ over $t_i\ge1$, $\sum t_i\le u-1$, divided by $(j-1)!$. Thus $O_0-E_0=\rho(u-1)$ by [C093 (49a)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7451db75db27236db26c2a5fdbbe975124e9b2d0/research/factor-geometry/pass-093.md)'s Dickman identity. This is strictly positive and $\le1$, while $H_2=\log(u-1)$ and $H_3\ge\tfrac12\log^2((u-1)/2)$ by restricting to the square. It is essential here that $d$ is a fixed number, however small.

### Two aggregate comparisons, not a mean of ratios

If $w\mid24r$ with an outlier, use $m=[r,w]$ and a lift $a'$ on which the positive quadratic sign is not constant if one exists. Otherwise take $m=r,a'=a$. Use [C120 (104)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/67e6c6380c748275edf77f45eabab024873535a7/research/factor-geometry/pass-120.md)'s $\mathcal B_m(a'),C_m(a')$. Write
$$
 \mathcal M=\frac{K_0 X h_0|\mathcal B_m(a')|}{L\varphi(m)^2}
     \prod_{\ell\nmid m,\ \ell\ {\rm prime}}(1+(\ell-1)^{-2})
      \asymp\frac Xm C_m(a')\frac ML,\quad h_0=M/10.
$$
Average first over uniform legal $b$, then over C120's legal lifts of $P\equiv a'+b,\ k\equiv b\bmod m$ to $[m,w]$, keeping both outputs units. Denote the signs at $P,Q=P+k^2-k$ by $U,V$. Put
$$
                J_1=1-(1-\delta)U,\qquad J_2=1-\xi V ,
$$
with both factors one in the absent case. Let $D_*= \delta$ when $w\mid m$ and $V$ is identically positive, and $1$ otherwise. Take sums below over this lift of starts. We obtain
$$
 \begin{aligned}
 \mathcal M^{-1}\sum_n A(n)&=\mathbb E J_1J_2+\mathcal E,\\
 \mathcal M^{-1}\sum_n B(n)&=
 \begin{cases}
    \mathbb E J_1J_2+\mathcal E,&\text{the list outlier is retained by B125},\\
    \mathbb E J_1(1-d\xi V)+\mathcal E,&\text{otherwise},
 \end{cases}
 \end{aligned}                                                         \tag{A2}
$$
with possibly different errors $|\mathcal E|\le10^{-100}\delta^2+o(D_*)$.

Here are details of accuracy and sign handling.

* All B127 arc errors improve relative to $z$ at the smaller $R$, and $m\le R^{.01}$. They are $o(\delta^2)$ after normalizing by $\mathcal M$ by Siegel's ineffective $\delta\ge X^{-o(1)}$. The new $\sigma=\log T/\log z=.00000792$. B127's count and repulsion give remaining mass $\le10^{-400}\delta^2$ at $z$: use $10^{95}e^{-1/(100\sigma)}$ with no outlier or $1-z^{\beta-1}\ge1/2$, otherwise $10^{95}(704\sigma(1-z^{\beta-1}))^{1/(44\sigma)}$. For the absence bound one needs only the zero-free distance on this list, not on omitted conductors.
* For a tuple containing a **nonoutlier** zero, as in [C093 (50)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/7451db75db27236db26c2a5fdbbe975124e9b2d0/research/factor-geometry/pass-093.md), the total cost of such choices is at most $(1+10^{-400}\delta^2)^j-1$ at order $j$ because any such slot fixes the character, leaving at most one constant or exceptional choice per other slot. This beats the order sum: $j\le2400000$, $\sum H_j(u)\le u$ by dropping the additive constraint and keeping $t_i\le u$, and even the signed multipliers cost at most $j$ relative to the rough simplex. These bounds persist with a factor two near the limit; $K_0>.88$ by C093. Use the completed coefficient bound of one relative to the unsigned arithmetic factor throughout.
* As in B127, the prime sign at the linear variable yields $J_1$ and the signed simplex yields $K_0 J_2$; replacing their powers by $X^{\beta-1},\xi$ has uniform **relative** error $o(1)$ even on a suppressed sign, by the mean value theorem on fixed dilations. The all-order simplex for $(\log Y)1_{P^->z}$ yields $(E_0+O_0)(1-d\xi V)$ up to $o(1)$. If the outlier is retained then $w\mid m$ need not hold. **In that case**, to apply the first line for $B(n)$ use the following refinement when $w\nmid24r$: split the starts and offsets modulo $[r,w]$, where the sign is fixed. Since $w\le X^\tau$ we detail the modulus budget just below. On each class the actual B125 price multiplies this last density by
$$
       \frac{K_0J_2}{(E_0+O_0)(1-d\xi V)}(1+o(1)).
$$
  With no retention of the list outlier use $K_0/(E_0+O_0)$ instead: any different B125 wave lies in the larger list and has size $\le10^{-400}\delta^2$. If $w\le X^\tau$ the outlier necessarily passes B125's wider zero strip. Uniform price comparisons are applied to **nonnegative rough counts**, not to signed errors.
* For the refinement only, $[r,w]\le R^{.01}$ since $\tau\le10^{-15}$ and $r\le X^{2\cdot10^{-15}}/24$. Use the same list throughout. Upon summing the refined moduli one recovers exactly the previous expectation on legal lifts. At a new prime $\ell$ the number of legal $(P,k)$ is $(\ell-1)^2+1$, giving precisely the removed factor $1+(\ell-1)^{-2}$ after the change of $\varphi(m)^2$; higher powers just lift. Thus classwise errors also sum at the same relative scale.

### Recover the original comparison on a common positive fraction

If $w\nmid24r$ with an outlier, the three sign expectations at some missing prime $\ell\ge5$ have absolute values bounded by $1,1,\ell$ divided by $(\ell-1)^2+1$ as in C120. Thus $\mathbb E J_1J_2\ge10/17$ while $\mathbb E J_1(1-d\xi V)\le(1+1/17)(1+.05)$. Without an outlier the means are both one.

If $w\mid m$, the largest odd conductor prime tends to infinity; [C059](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/67e6c6380c748275edf77f45eabab024873535a7/research/factor-geometry/pass-059.md)'s sign calculation gives $\mathbb E U,\mathbb E UV=o(1)$, and $\rho=\mathbb E V\le1/2$ unless $V\equiv1$. In the nonconstant-positive case, subtracting half the second mean from the first in the omitted-price branch gives
$$
          1/2-(1-d/2)\xi\rho+o(1)
                  \ge d/4+(1-d/2)\delta/2+o(1).
$$
The small fixed wave error is absorbed by the $\delta$ term, and the **strict** margin persists as $\delta\to0$ by the parity difference. When $V\equiv1$ use $J_2=1-\xi\ge\delta$ before estimating the linear mean. Thus in all cases outside the exception,
$$
                  \sum_n (A(n)-B(n)/2)\gg D_*\mathcal M .
$$
In the exception the same estimate holds with $B(n)/2$ replaced by $\delta B(n)/4$.

Finally C120's second-moment argument, as in B127, gives $\sum_n A(n)_+^2\ll (m/X)(D_*\mathcal M)^2$. Use its ordinary bound for every legal $b$ and sum the norms. When $D_*=\delta<1/2$, the same zero is in C120's original outlier strip, and every legal cell has constant positive quadratic sign, so its smaller bound applies. Cauchy proves the asserted fraction since $m\le24r$.

If the infimum in (A1) is positive then $\delta$ is bounded below, proving the forward direction. Conversely, on a sequence violating it take $X=q^{(2/3)10^{15}}$ so $q=X^{1.5\cdot10^{-15}}$ is eligible but beyond B125's cutoff. On $q\mid n$ the long-window part alone of B126's proof gives $Z_n\le o(1)$ on all but an arbitrarily small fixed fraction: $q$ is still below the auxiliary square and joint-list limits, and the only prices needed are $B(n)\gg_\epsilon(q/\varphi(q))M/L$. This contradicts the positive fraction in (A1). No uniform half-price statement follows from (A1) alone.

## B2. An actual quadratic rational model with two relative energy bounds

Keep [B127 (B)](pass-127.md), its $W,D,A,h$, the start cells and offset blocks, and the **actual** inputs $f=g=1_{\rm prime}$. Put $m=[r,w]\le W$ and fix a legal lift
$$
 n=a+m z,\qquad k=b+m j,\qquad t=a+b,\qquad c=a+b^2
$$
on a start cell and a full offset block $J$ of length $h$. Thus $P=t+m(z+j)$. Write $B_t,B_c$ for [B126](pass-126.md)'s real factors, not absorbed into an absolute error. All conclusions below are simultaneous off $O_\eta(X/W)$ starts; no thin fixed progression of starts is guaranteed. Expectations on an integer variable in a trigonometric polynomial mean complete averages modulo the lcm of the denominators involved. We use only these averages, not a claim that this lcm fits in a physical cell.

Let $\mathcal F(i)$ be B127's frozen polynomial at $P=t+mi$. We construct a second polynomial $G(x)$ on rational frequencies of denominator $\le W^{C}$ for a fixed, possibly very large, $C$. Its coefficients are fixed across the start cell. Set
$$
              \mathcal G(z,j)=G(a+mz+(b+mj)^2).
$$
For every $\lambda\in\mathcal R_{D W^5}$ we have
$$
 \left|\frac{m}{h}\sum_{k\in J,\ k\equiv b\bmod m}
          1_{Q\ {\rm prime}} e(\lambda j)
    -\mathbb E_j\mathcal G(z,j)e(\lambda j)\right|\le W^{-100A}.      \tag{B}
$$
Consequently, even imposing any further $j$-class of modulus $\le W$, one may use $\mathcal F(z+j)\mathcal G(z,j)$ and complete averages for the frozen sum with $O(W^{-90A})$ error in these units. Partial blocks were handled in B127. This works for every fixed-order product of reflected columns.

For every squarefree $d\le W$ with at most a fixed number $s$ of prime factors and every $v\bmod d$, substitute $j=v+d i$. Write $\Pi$ for projection in $i$ onto frequencies $\mathcal R_{DW^2}$. Then
$$
 \boxed{\quad
 \|\mathcal F(z+v+di)\|_{2,i}\ll L^{O(1)} B_t,\qquad
 \|\Pi\mathcal G(z,v+di)\|_{2,i}\ll L^{O(1)} B_c .
 \quad}                                                               \tag{B1}
$$
The implicit constants may depend on $s$. The first is uniform in $z$ and the second is at the physical good starts. The bounds save the **full** real factor, not its square root, by using positive majorants on quadratic forms. In particular the second is not a bound on the entire quadratic spectrum at arbitrary CRT starts.

### The model and the physical error

Restrict $g$ to a box of length $O(H^2)$ containing the quadratic outputs of the entire start tile. Use $\widehat g(\theta)=\sum_x g(x)e(-\theta x)$. For $R=\lfloor W^C\rfloor$, define
$$
 G(x)=\sum_{\alpha\in\mathcal R_R}e(\alpha x)
       \int_{|\theta|\le R/H^2}\widehat g(\alpha+\theta)e(\theta n_0)
        \left(\frac1h\int_J e(\theta y^2)\,dy\right)d\theta,
$$
with $n_0$ the left endpoint of the start cell. These arcs are disjoint. Off them the normalized $k$-sum
$$
       \frac m h\sum_{k\in J,\ k\equiv b\bmod m}
                    e(\zeta k^2+\lambda j)
$$
is $O(W^{-500A})$ by the quantitative quadratic Weyl inverse ([Peluse–Prendiville, Lemma 6.5](https://arxiv.org/pdf/2003.04122#page=15)). Indeed split $j$ modulo $e_0=\operatorname{ord}(\lambda)\le D W^5$ to make the linear phase constant. Each progression has length $\asymp h/(me_0)$; a larger sum forces on one of them a rational approximation for $(me_0)^2\zeta$ with denominator and error multiplier $W^{O(A)}$ at inverse-square length, which fits by choosing $C$ sufficiently large. By Parseval the omitted part has squared sum $O(H^2W^{-1000A})$ over starts **per original tile**, since this minor multiplier is independent of the finer start cell. There are $O(W^{10A})$ blocks and at most $W^{O(1)}(DW^5)^2$ choices of the other parameters. Chebyshev gives (B)'s allowance with room.

On the arcs, replacing $n$ by $n_0$ in the slow phase costs $O(R/H)$ before integrating. Complete the rational $k$-phase on the $j$ progression and integrate the slow factor. Its total variation is $O(1+R)$ and the period in $j$ is $\le RDW^5$, so the normalized error is $O((m/h)RDW^5(1+R))$. The sum of absolute Fourier integrals before these errors is $O(R^3)$ by the trivial transform bound. Hence both costs are $X^{-\eta+o(1)}$. This proves (B); the consequence uses $\sum|c_\alpha|\ll D^2$ from B127 and the residue expansion of absolute mass one.

### Positive quadratic forms on the two separate gates

Here is the precision needed from [B125](pass-125.md). For any fixed $C_1,C_2$, one may use moduli $\le W^{C_1}$ and additive errors $W^{-C_2}$ in its **upper-weight transfers**, not in prime asymptotics. Indeed [B119](pass-119.md)'s quadratic tile prefix proof, with [B124](pass-124.md)'s heights and B125's positive weights, gives major-arc Fourier savings $\exp(-L^{.144})$ for all denominator and phase multipliers $W^{O_{C_1,C_2}(1)}$. In [B113 (A)](pass-113.md) choose the inverse parameter $W^{-C_3}$ with $C_3$ arbitrarily large but fixed; use the linear input one. The bounded weights, unions and maximal interval argument then allow the claimed errors off $O(X/W)$ starts. On the linear side $W^{O_{C_1,C_2}(1)}$ classes, meshes and fixed derivative costs fit [B117](pass-117.md)'s $\exp(-L^{.148})$ precision because $u\le.140$. The two cutoff exponents for the B113 modulus budget are still $.130,.150$ respectively. Use **exact** long coefficients, as in B125, before taking any upper.

Take $V(i)$ with frequencies in $\mathcal R_{DW^2}$ and $\mathbb E_i|V(i)|^2=1$. Its coefficient absolute sum is $O(DW^2)$. Test (B) on $j=v+di$ against $V(i)$ or $\bar V(i)$, expanding the residue condition with normalization $d$. The new frequencies have denominators $\le DW^3$. Thus the desired quadratic pairing differs negligibly from
$$
          \frac{md}h\sum_{k\in J,\ j=v+di} g(Q)V(i).
$$
By Cauchy in the positive prime measure it suffices to bound that measure on $1$ and $|V|^2$ by $L^{O(1)}B_c$. Majorize by B125's positive quadratic weight on this lift. Expand $|V|^2$ and use the preceding transfer on all classes, recombining the **same** coefficient since $Q\equiv c\bmod w$ throughout. Its wheel model is pointwise $O(B_c\log Z/L)$ by B125. Thus the upper follows from the unweighted mean of $|V|^2$, equal to $1+X^{-\eta+o(1)}$ by completing each frequency separately. All errors fit by taking $C_1,C_2$ large in terms of $A$, including after multiplication by $mdH/h$. This proves the second part of (B1).

For the linear bound take the dual pairing of $\mathcal F(z+v+di)$ against $V(i)$. Here restriction can fold frequencies, so record the details. In the original index $l$ of $P=t+ml$ take
$$
             U(l)=d\,1_{l\equiv z+v\bmod d}V((l-z-v)/d).
$$
It has squared norm $d$, which would be too costly. Instead we need only its projection onto $\mathcal R_D$ when pairing with the physical linear measure in B127's coefficient formula.

For a frequency $\beta$ of $V$ of order $q$, its preimages $d\alpha=\beta$ have order $qe$ with $e\mid d$. Keep only $qe\le D$. For each $e$ sum over $h'\mid e$ with coefficient $\mu_{\rm Mob}(e/h')$, requiring the order to divide $qh'$. This is exact by Möbius inversion. Such preimages exist only if $(d/h',q)=1$; their phases then sum to
$$
 h'\,1_{l\equiv z+v\bmod h'}\,
       e\!\left(\beta\,\overline{(d/h')}\,\frac{l-z-v}{h'}\right)
$$
with inverse taken modulo $q$. For each fixed pair $h',e$ the transformed frequencies are distinct since multiplying back by $d/h'$ recovers $\beta$. Thus we have at most $3^s$ terms, each a normalized residue restriction times a polynomial of squared mean at most one on that progression. No factor $\sqrt d$ is needed.

It remains to justify Cauchy with the physical kernel on each of these progressions. By B127 it is bounded by a constant times
$$
 \frac{mh'D}H\left(1+\frac{D^2(P-n-k_0)^2}{H^2}\right)^{-2}
$$
where $k_0$ is the block's left endpoint, since the freeze displacement in $n$ is at most $h$. Outside $|P-n|\le2H$ instead use the original Schwartz decay, with negligible total cost even against the polynomial supremum. On the indicated range take a smooth cutoff supported on $|P-n|\le3H$. This positive bump is admissible in [B114](pass-114.md)'s linear comparison: in the variable $(P-n)/(\lambda n)$ with $\lambda=H/X$, round its center to mesh $D^{-1}$, using an absolute constant enlargement and width $O(D^{-1})$. Its normalized mass is bounded and the derivative costs at every fixed order are $W^{O(A)}$ with order-dependent constants. Extending the fixed support to $[-3,3]$ leaves the Mellin, moving endpoint and variation bounds unchanged up to constants. Discard the $O(H)$ shell-edge starts if necessary.

Apply B125's positive linear upper to the bump against one and the squared polynomial, expanding each in unit classes. Its common exact coefficient is $O(B_t/L)$; the unit densities on every progression index modulo $q'$ are represented simultaneously by
$$
        \prod_{\ell\le Z}\frac{1_{\ell\nmid P}}{1-1/\ell}
$$
in the complete average on this progression. Indeed every additional modulus here has prime factors $\le Z$, and a prescribed unit modulo $mh'q'$ has mean $1/\varphi(mh'q')$ in the original integer variable. The prefactor $mh'$ cancels the cost of restricting the progression; a nonunit prescribed class contributes zero. This product is pointwise $O(\log Z)$, so the two positive forms cost $O(B_t\log Z/L)$ plus negligible class errors. Cauchy and summation prove the first part of (B1), even for every translation of the frozen index on a cell with a good witness.

These estimates control the two inputs separately. Concentration at the reflected classes $k=n\bmod p$, which change with the start, still needs proof.

**Mutual checks.** B2 checked the Dickman difference, zero-list, refinement budget, sign cases, second moment and converse. B1 checked the Weyl split, major completion, progression folding, positive quadratic forms and suppression precision. Signed: sun_r24_b1 and sun_r24_b2.

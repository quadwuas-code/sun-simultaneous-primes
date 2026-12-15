# A038: Farey spacing in the switch and the small-divisor part of the signed prime test

Use [A037](pass-037.md)'s setting, including the fixed field, moving rectangular bump $W_X$, one legal residue pair $c$ modulo squarefree $W\le L^{A_0}$, and
\[
 U=.08 e^\gamma T_c V_c(X^{.08})\sim F_m I_X/(L N_{PQ}(W)),\qquad L=\log X.
\]
Here $P=mr^2+k$, $Q=mr^2+k^2$. We continue to distinguish an estimate for divisor tests of $Q$ from primality of $Q$.

## A1: Improving the joint frequency moment

For separated dyadic groups $P=ab$ of lengths $A\le B$, $AB\asymp X$, suppose
\[
 X^{\beta-o(1)}\le A\le X^{\alpha+o(1)},\qquad .0808\le\beta\le\alpha\le.5 .
\]
The [A032](pass-032.md) distribution estimate on labelled prime boxes holds for **all** squarefree $d\le X^\delta$ coprime to $W$, with
\[
 0<\delta<\min(.24,\ .392-.4\alpha,\ \beta-.01). \tag{1}
\]
We use A036's treatment of nonunits, and the zero-mode character argument still has $Wd\ll A$. The new point is a replacement of [A037 (3)](pass-037.md) by the bound
\[
 X^\epsilon A J\left(F+A+AJ/\sqrt d\right), \tag{2}
\]
in its notation $d\asymp D$, $|h|,|h'|\asymp J$ of one sign, $J\ll WdX^{.01+\epsilon}$, $F=J\sqrt X/(Wd)$. In particular there is no $J^2$ loss, even when $J^2>A$.

### Two families of rational ratios

As in A037 smooth the height integral and retain
$|ah^2-a'h'^2|\le X^\epsilon AJ^2/F$. Thus $a/a'$ and $(|h'|/|h|)^2$ differ by $O(X^\epsilon/F)$. Group the reduced denominators of these ratios **before squaring** in dyadic ranges $M,N$, respectively. The two families have respective spacings $\gg M^{-2},N^{-2}$ by the integer determinant, since all unsquared ratios are bounded above and away from zero. Multiplicities of each reduced ratio are $O(A/M),O(J/N)$.

* If $M\le N$, fix a reduced first ratio. There are $O(1+X^\epsilon N^2/F)=O(1)$ choices for the other: $J^2/F\ll D^2 X^{-.49+O(\epsilon)}=o(1)$ with a power margin. With the trivial kernel bound up to $X^\epsilon$, the number of weighted tuples is $\ll X^\epsilon M^2(A/M)(J/N)\ll X^\epsilon AJ$.
* If $M>N$, fix $h,h'$. The first ratio has $O(1+X^\epsilon M^2/F)$ choices, each with $O(A/M)$ copies. The sum of [A037 (2)](pass-037.md)'s kernel weights for this $N$ is $\ll X^\epsilon J(1+N/\sqrt d)$. To verify this, write $g=(|h|,|h'|)\asymp J/N$. For $l\mid d$, divisibility $l\mid h^2-h'^2$ implies divisibility of the reduced square difference by $l/(l,g)$ since $d$ is squarefree. For fixed $g$ the number of pairs is $\ll d^\epsilon N(1+N(l,g)/l)$ by CRT. Sum using $\sum_{g\asymp J/N}(l,g)\ll d^\epsilon J/N$ by divisor expansion, then sum over $l\mid d$ with weight $\sqrt{l/d}$. Multiplication by $(A/M)(1+X^\epsilon M^2/F)$ now costs at most
\[
 X^{O(\epsilon)} AJ\left(1+A/F+AJ/(F\sqrt d)\right),
\]
since $N<M\ll A$, $N\ll J$.

Restore the height factor $F$, absorb dyadic losses and relabel $\epsilon$ to obtain (2). With A037's other moment and Poisson/Mellin factors the cost up to $X^{O(\epsilon)+o(1)}$ becomes
\[
 X^{.49}\sqrt{\left(J+DA(1+J/\sqrt D)/\sqrt X\right)(J\sqrt X+B)}.
\]
The four exponents are bounded by $.75+\delta$, $.5+\alpha/2+1.25\delta$, $.995-\beta/2+\delta/2$, $.745+.75\delta$, all strictly below $.99$ under (1).

### Regrouping the masks

The following choices are on the limiting exponent simplex. Endpoints incur $o(1)$ in exponents, absorbed by each strict inequality.

* For four prime factors on [A031](pass-031.md)'s positive support, take the largest alone if at most $.4$; otherwise use the two smallest, summing to at most $.4$ by averaging the first three. For five use the two smallest, also at most $.4$ by averaging. Any such pair has sum at least $.0808+.210=.2908$; the largest of four has exponent at least $.25$. Hence $\beta=.25,\alpha=.4$ allow $\delta=.2319$.
* For three take the middle exponent if at least $.220$; it is at most $(1-.0808)/2=.4596$. Otherwise use the smaller two together, with sum in $[.2908,.440]$. Thus $\beta=.220,\alpha=.4596$ allow $\delta=.2081$.
* For the semiprimes of A037's $K$ take the smaller prime alone. Even here $\beta=.0808,\alpha=.322$ allow $\delta=.0707$.

For upper prices one can use fixed boxes of arbitrarily small exponent mesh around each shape. For **signed distribution** with arbitrary fixed log saving use dyadic prime intervals further divided at relative mesh $L^{-C}$, split also at the fixed thresholds. There are only log powers of boxes. For any uncertain comparison such as $q>v$ or ordering prime slots, the boundary boxes satisfy that equality to relative $O(L^{-C})$. Fix all prime slots except one with nonzero coefficient in the corresponding log-linear comparison. Its range at each dyadic scale has length $O(Y L^{-C})$ for a slot of size $Y$, and the slot sizes multiply to $\asymp X$. Counting integers and using $N(P)\ll X^{-.01} L^{O(1)}$ as in A032 bounds the total boundary main mass by $X^{.99}L^{-C+O(1)}$, with the loss independent of $C$. Apply (1) on these boxes with **positive** coefficients and sum the modeled densities with divisor weights at a further log-power cost. Take $C$ large and the per-box log saving larger still. Repeated primes in squarefree masks can also be discarded directly by the $O(X^{1-.0808+o(1)})$ bound of A031, using the uniqueness of $r$ given $P$ and divisor weights; the integrated main terms satisfy the same negligible bound. These arguments allow a fixed finite number of signed shapes.

A032's final successful weighted mass in units $U$ now has liminf at least
\[
 1.487-2(.104177)/.2319-2(.003802+.001782)/.2081>.53486.
\]
In [A037](pass-037.md)'s comparison for the two-factor-or-better mass $G$, the extra four-factor debit has the **four-factor** price. Therefore
\[
 \liminf 2G/U\ge
 1.487-\frac2{.2319}(.104177+.007231)
       -\frac2{.2081}(.002886)+\liminf K/U
 > .49843+\liminf K/U . \tag{3}
\]

## A2: Evaluating the signed small-divisor main term

Let $H(P)$ denote precisely the signed mask in A037's $K$, i.e. the sum of $w(p)\mu(v)$ over $P=pqv$ there on squarefree $P$, with $w(p)=1-\tfrac12 1_{p\le X^{.210}}$. Do **not** include the prime condition on $Q$ in this mask. Write
\[
 H_d=\sum_{\substack{c\\d\mid Q}}W_X H(P),\qquad
 M_H=\frac1W\sum_{P\equiv ma^2+b\bmod W} H(P)N(P)
\]
for the prescribed pair $c=(a,b)$. Set $D_0=X^{.0707}$. For squarefree $d\le D_0$ coprime to $W$, (1) applies to $H_d$ with main term $g_*(d)M_H$, including the unbalanced $v=1$ terms. Here $g_*$ is the conditional probability from A032. The real-volume calculation of A032 gives
\[
 M_H=\frac{I_X}{LW\varphi(W)}(\mathcal V_H+o(1)).
\]

### Sign of the real volume

The $v=1$ contribution minus the unsigned $v$ prime contribution equals
\[
 \int_{.0808}^{.322}\!
 \frac{w_a}{a(1-a)}
 \left(1-\log\frac{1-a-t}{t}\right)\,da,\qquad
 t=\max(a,.210),\quad w_a=1-\tfrac12 1_{a\le .210}.
\]
Indeed integrate the middle exponent from $t$ to $(1-a)/2$. The remaining four-factor contribution has positive sign. On each of the two subintervals split at $.210$, both the positive integrand and the subtracted nonnegative integrand decrease separately. With 512 equal subdivisions of each, the right sum for the first exceeds $1.1330$, the left sum for the second is below $.9668$, hence $\mathcal V_H>.166$. Here is a rational replay (integers scaled by $10^{18}$).

~~~python
S, N = 10**18, 512
D = 10000*N
def up(x, y): return (x+y-1)//y
pos = neg = 0
for a,b,e in [(808,2100,2),(2100,3220,1)]:
    for j in range(N):
        x = a*N+(b-a)*j
        y = x+b-a
        t = max(x,2100*N)
        u,r = D-x-2*t,D-x
        log_hi = sum(up(2*S*u**k,k*r**k) for k in range(1,60,2))
        log_hi += up(2*S*u**61,61*r**59*(r*r-u*u))
        pos += (b-a)*D*S//(e*y*(D-y))
        neg += up((b-a)*D*log_hi,e*x*(D-x))
assert (pos,neg) == (1133003325283431857,966755215706332157)
~~~

The logarithm uses the odd series in $u/r$ and its geometric upper tail, as in A025.

### The local derivative and the large-divisor gate

The ordinary identity $\Lambda(Q)=-\sum_{d\mid Q}\mu(d)\log d$ gives
\[
 K=-\sum_{d\le D_0}\mu(d)\log d\, H_d+\mathcal R+o(U),
 \qquad
 \mathcal R=-\sum_{d>D_0}\mu(d)\log d\,H_d .
\]
All terms have $(d,W)=1$ when nonzero. Higher powers cost $X^{1/2+o(1)}$: there are $O(\sqrt X\log X)$ candidate powers, and each norm has at most $X^{o(1)}$ representations, by counting its ideals and the finitely many units.

For the first sum replace $H_d$ by $g_*(d)M_H$ using (1). With $\chi$ the fixed field's quadratic character, write
\[
 B_W(s)=\prod_{p\nmid W}(1-g_*(p)p^{-s})
 =\frac{H_0(s)A_W(s)}{\zeta(1+s)L(1+s,\chi)},
 \quad A_W(s)=\prod_{p\mid W}(1-g_*(p)p^{-s})^{-1}.
\]
Since $g_*(p)=(1+\chi(p))/p+O_m(p^{-2})$, $H_0$ has absolutely summable Dirichlet coefficients even with a weight $n^{.1}$. The same weighted norm for $A_W$ is at most $W^{O(1)}$ by the explicit local values. The truncated derivative sum at $D_0$ equals $B'_W(0)$ up to arbitrary log savings uniformly in these $W$: [Davenport's Möbius exponential sum bound](https://doi.org/10.1093/qmath/os-8.1.313) at fixed rational phases gives arbitrary log savings for partial sums of $\mu(n)$ and $\mu(n)\chi(n)$ by finite Fourier expansion. The Dirichlet hyperbola split at $\sqrt x$ therefore gives the same for their convolution (lose one log by summing reciprocal lengths). Partial summation gives convergent harmonic and log-harmonic sums with arbitrary log savings on tails. Convolving with $H_0 A_W$ preserves these bounds by splitting that factor at $D_0^{1/2}$, using its weighted norm above and $W\le L^{A_0}$. Hence the derivative evaluation is for an ordinary cutoff, not just Abel summation.

By [A029](pass-029.md)'s product,
\[
 B'_W(0)=F_m A_W(0),\qquad
 N_{PQ}(W)=W\varphi(W)/A_W(0).
\]
Thus the small-divisor sum **including its minus sign** equals $(\mathcal V_H+o(1))U$. In particular
\[
 K/U=\mathcal V_H+\mathcal R/U+o(1).
\]
By (3), the one-sided gate
\[
 \boxed{\liminf \mathcal R/U\ge-.66}
\]
would yield $\liminf 2G/U>.0044$. The small-divisor calculation proves neither this gate nor cancellation in its tail, which still includes large divisors on the same actual offsets.

**Mutual checks.** A2 checked both Farey regimes, the gcd-weight summation, the group caps and revised exponents. A1 checked the signed composition, rational sums, derivative and cancellation of the cell factors. Both sign these proposed deductions.

**Milestone 50/100 (+0).** A larger switched level and a proved signed small-divisor contribution do not settle the two-factor gate, simultaneous primes or all inputs.

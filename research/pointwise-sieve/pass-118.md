# B118: Detect long-window correlations and bracket all short legal classes

**45/100 (+0).** B1 forces spectral concentration from a large correlation even against an arbitrary start mask at the longer offsets. The needed arithmetic upper is not proved. B2 obtains a two-sided bracket for genuine short-window counts on every legal class, with the actual joint real factor. Even this leaves a sparse set of exceptions. These are internally checked deductions.

## B1. A power-level inverse theorem at the actual longer offsets

Use [B116](pass-116.md)'s $M,J,G$ and [B117](pass-117.md)'s convention **large** ($\ge X^{-o(1)}$ along a sequence). Write
$$
 \mathcal T(f,g,b)=\frac1{XM}\sum_{X<n\le2X,\ k\in J} f(n)g(n+k)b(n+k^2),
 \qquad \|b\|_*=\sup_{|f|,|g|\le1}|\mathcal T(f,g,b)|.
$$
Take $f$ zero off the shell. This supremum includes the same-start mask of B116, and $g$ can be **the genuine linear primes**, with neither input fixed in advance. For any fixed $0<\epsilon<.01$ put
$$
 \mathfrak M_\epsilon=\bigcup_{1\le q\le X^\epsilon,\ (a,q)=1}
       \{\alpha\in\mathbb T:\ \|\alpha-a/q\|\le X^{-.64986+\epsilon}\}.
$$
We prove: if $b$ is one-bounded on $[1,5M^2]$ and $\|b\|_*$ is large, then for the unnormalized Fourier sum
$$
           \boxed{\displaystyle
           \int_{\mathfrak M_\epsilon}|\widehat b|^2
                      \ge M^2 X^{-o(1)}.}                            \tag{A}
$$
In fact one may replace $b$ **in the Fourier integral only** by any finitely supported $r$ with $\|r\|_2\le M X^{o(1)}$ and $\|b-r\|_*\ll X^{-c}$ for some fixed $c>0$. Thus a power saving on these arcs implies one in $\|b\|_*$, with some possibly much smaller exponent. Norms $\|\cdot\|_2$ on integers use counting measure. Zero extensions are understood. We need no short-interval prime-uniformity input for this transfer. It is not yet an arithmetic estimate of the major arcs.

### Lower a mixed local-global box one step at a time

For correlating $f,g$ let $F(p)=\mathbb E_{k\in J} F_k(p)$, $F_k(p)=f(p-k)b(p+k^2-k)$, the linear dual of B117. For $s\ge1$ set
$$
 B_s(d,Q)=\mathbb E_{j,j'\in[Q]}\|\Delta_{d(j-j')}F\|_{U^s(G)}^{2^s},
 \qquad B_0(d,Q)=\mathbb E_{p\in G}|\mathbb E_{j\in[Q]}F(p+dj)|^2.
$$
By B117 (A1), $B_3(1,M)$ is large. We lower $s$ by one at each arrow in
$$
             .52501\ \longrightarrow\ .47499\ \longrightarrow\
                        .42497\ \longrightarrow\ .32493 ,
$$
where the displayed exponent $\gamma$ means $Q=X^{\gamma+o(1)}$ and each positive step $d=X^{o(1)}$ may change. This adapts the differencing and low-rank arguments of [Peluse-Prendiville, Lemmas 6.3-6.4](https://arxiv.org/pdf/1903.02592#page=24); retaining varying envelopes prevents a power loss in the number of frequencies.

Suppose $B_s(d,Q)$ is large. Put $t=s-1$, $v\in G^t$, $H_v=\Delta_{v_1}\cdots\Delta_{v_t} F$. Then
$$
 B_s=\mathbb E_{v,j,j'}\left|\mathbb E_p H_v(p)\overline{H_v(p+d(j-j'))}\right|^2
 =\mathbb E_v\sum_{\xi,\zeta\in\widehat G}
  |\widehat H_v(\xi)|^2|\widehat H_v(\zeta)|^2
  |\mathbb E_j e(dj(\xi-\zeta))|^2 ,
$$
with **normalized** Fourier coefficients on $G$. Since the sum of squares is at most one for each $v$, on a large proportion of $v$ some center $-\phi(v)$ gives a large weighted sum in $\xi$. Consequently
$$
              \mathbb E_p H_v(p) A_v(p)e(\phi(v)p)
                  \ \ge X^{-o(1)}                                    \tag{A1}
$$
there, with $A_v$ one-bounded and changing by $\le2/Q$ under $p\mapsto p+d$. Indeed use the conjugate of the average of $H_v(x)e(\phi(v)x)$ at $x=p+d(j-j')$ for $A_v$; set $A_v=0$ elsewhere in $v$.

Expand **only** the terminal vertex $F(p+v_1+\cdots+v_t)$ in (A1) as the average of $F_k$ (with its requisite conjugation), then average in $v$. Apply Cauchy once per coordinate $i$, averaging the square over **all other variables**, including $p,k$ and previously doubled coordinates. Drop any remaining factors independent of $v_i$ other than the envelope and phase by boundedness. This doubles $v_i$ with opposite conjugations. Every nonterminal vertex omits at least one coordinate so disappears. The result is a large average with the $2^t$ terminal copies all sharing $k$. Thus for a large fraction of $v^0,v^1\in G^t$ all corners $v^\omega=(v_i^{\omega_i})_i$ are good, and after a translation of $p$ by $\sum_i v_i^0$ and possibly conjugation,
$$
 \left|\mathbb E_{p,k} \Delta_{v^1-v^0} F_k(p)\,
                    A^*(p)e(\pm\Phi p)\right|\ \ge X^{-o(1)},\qquad
       \Phi=\sum_{\omega\in\{0,1\}^t}(-1)^{|\omega|}\phi(v^\omega).
$$
Here a vector subscript denotes all its differences; $A^*$ is a product of translated, possibly conjugated envelopes times a constant phase, still one-bounded with $d$-step variation $O(1/Q)$. For $t=0$ this is simply (A1) expanded.

The product of shifted $F_k$ is again $f'(p-k)b'(p+k^2-k)$ with one-bounded factors. Indeed on the support of the base vertex every other contributing $p+h$ must also be in $[1,3X]$ modulo $|G|$. Choose the centered integer lift of **each corner shift** $h$; it gives the required translate without wrap, or else both versions vanish. Group the integer translates of $f$ together and likewise for $b$. The base factor still confines $p-k$ to the shell and $p+k^2-k$ to the quadratic range. Thus [B117 (A3)](pass-117.md) applies, giving
$$
                 \|l\Phi\|\le X^{-\gamma'+o(1)}
$$
with $l=X^{o(1)}$ a positive integer and $\gamma'$ the next displayed exponent. The subpower bounds may be taken uniform on the selected tuples, by taking the worst tuple at each $X$ in the sequence argument.

Fix $l,v^1$ by pigeonholing, leaving a large proportion of $v=v^0$. On it $\phi(v)=\Phi+\sum_i\psi_i(v_{\widehat i})$ since every other corner omits some $v_i$. In (A1) absorb $e(\Phi p)$ into $A_v$, restricting to these $v$; its variation at step $d'=dl$ is now at most $X^{-\gamma'+o(1)}$, because $\Phi$ is itself a character frequency. Apply the same $t$ Cauchy steps **without** opening $F$. Each phase $e(\psi_i p)$ disappears when its missing variable is doubled. The resulting large average has the form
$$
       \left|\mathbb E_{v,w,p}\Delta_{w-v}F(p)\,A^{**}_{v,w}(p)\right|
                     \ge X^{-o(1)}
$$
with the same new step-variation bound (zero envelopes included). Average the integrand over translations $p\mapsto p+d'j$ with $j\in[Q']$, $Q'=X^{\gamma'+o(1)}$ chosen small enough to freeze the envelope at total cost less than half the lower bound. Cauchy now gives a large
$$
 \mathbb E_{v,w,p}\left|\mathbb E_{j\in[Q']}
                \Delta_{w-v}F(p+d'j)\right|^2=B_{s-1}(d',Q')
$$
since $w-v$ is uniform. This proves the three steps.

### Sum the local frequency tests without losing the ratio of the ranges

From $B_0$ the one-bounded $A(p)=\mathbb E_{j,j'}\overline{F(p+d(j-j'))}$ has $d$-step variation $\le2/Q$, $Q=X^{.32493+o(1)}$, and $\mathcal T(f,A,b)$ is large. **Now**, and only now, replace $b$ by $r$ using the operator error. Freeze $A$ on each residue modulo $d$ in each offset block of comparable length $V=QX^{-o(1)}$, chosen sufficiently short as in B117. This remains valid since each output $m$ has $O(X/M)$ representations and thus $\mathcal T(1,1,|r|)\ll\|r\|_2/M\le X^{o(1)}$.

Decompose $r=r_{\rm maj}+r_{\rm min}$ by Fourier projection to $\mathfrak M_\epsilon$ and its complement. The frozen major contribution is $\ll\|r_{\rm maj}\|_2/M$ by the same multiplicity estimate. For the minor contribution expand the residue condition as in B117. On block $i$ starting at $k_i$, multiply $r_{\rm min}(m)$ by a fixed smooth cutoff $W_i(m)=W((m-k_i^2)/X)$, supported in $[-4,4]$ in the rescaled variable, identically one on $[0,3]$. This leaves the sum unchanged since $MV=o(X)$. On $\mathfrak M_{\epsilon/2}$ the Fourier sum of $W_i r_{\rm min}$ is $O_N(X^{-N})$ for any $N$: convolve with $\widehat W_i(\alpha)\ll_j X(1+X\|\alpha\|)^{-j}$ by repeated summation by parts, using separation at least $\frac12 X^{-.64986+\epsilon}$ from the minor support. Off these thinner arcs the block quadratic kernel with **any** linear twist is $\ll V X^{-c_\epsilon}$ by B117's Weyl argument (a large kernel would force denominator $X^{o(1)}$ and distance $X^{o(1)}/V^2$). This Weyl subargument uses only that $V$ grows as a fixed positive power; it does not require the lower cutoff on $q_0$ used in B117 (A3).

Parseval as in B117 now costs at most
$$
 X^{o(1)}\sqrt X\, V X^{-c_\epsilon}
  \sum_i\|W_i r_{\rm min}\|_2
 \ll X^{o(1)}\sqrt X\, V X^{-c_\epsilon}
       (M/V)^{1/2}(X/(MV))^{1/2}\|r\|_2
 \ll XM X^{-c_\epsilon+o(1)}
$$
before normalization, besides negligible tails. Indeed the windows have overlap $O(X/(MV))$ and character expansion costs at most $d$. Thus the frozen major part must be large, proving (A). The scale here is $XM$, **not** $M^3$. Applying this to a signed arithmetic output still requires actual control of its major part or a replacement with such control.

## B2. Two-sided bounds even when both prime coordinates are suppressed

Keep **all** the notation and quantifiers of [B117 (B)](pass-117.md), including each fixed $1/15<\eta\le .07$, the two bands, simultaneous legal classes and intervals, and its exceptional-set scale. Write
$$
   U_*=(d-\xi e)\frac{|I|r}{\varphi(r)^2L^2}S_{X^{.49}}^{(r)}(n).
$$
We get
$$
            \boxed{\displaystyle \tfrac23 U_*\le N_{I,r,j}(n)\le\tfrac94 U_* .}       \tag{B}
$$
In particular both sides scale with the **joint** real factor even if it equals $(1-\xi)^2$. This is a bracket, not an asymptotic or a pointwise guarantee.

### A longer small-prime range from a shorter power

Raise the rough cutoff to $z=X^\alpha$, $\alpha=.159$. On $.143\le a\le .159$ in [B116](pass-116.md)'s unpaid-bin argument take the **sixth** prime power. Write $y=1-a$, $u',v'$ as there. B116's ordinary and Gram tests now imply
$$
 u'\le (a-h)/2,\qquad v'\le 5u'+(\theta-6a)_+/2,\qquad
 4v'\ge 2y-\theta+2u'.
$$
Hence $u'>.033$, $v'\le .230834$, $1-v'/y>.725$. Indeed substitute the first inequality into the second and use convexity in $a$ for the upper; for the lower, $18u'\ge 2y-\theta-2(\theta-6a)_+$. Use [Guth–Maynard, Proposition 12.1](https://arxiv.org/pdf/2405.20552v2#page=47) with integer parameter **six**; $5\theta/6<y<\theta$. Beyond the diagonal the exponents after subtracting $2(u'+v')$ are
$$
 \theta/2-y+2v'-2u',\quad
 \tfrac67(\theta-2y+6v')-2(u'+v'),\quad
 \frac{24(-y+6v')+2\theta}{27}-2(u'+v').
$$
Substitute the second upper, then the first, then $\theta=14/15$ for this bounding calculation only. By convexity check the two endpoints, giving maxima $-.005$, $<-.00857$, $<-.00130$. This contradiction extends the rule. All previous smaller lengths remain covered; the analytic height is still strictly below $X^{14/15}$.

Rerun B116's modified [B109](pass-109.md) triple test starting at 159. There are **5896** omitted pairs and coarse debit $.299086112321$. [B115](pass-115.md)'s finer pricing with $K=8,G=8000,Q=10^{18}$ on those pairs gives 362674 microcells and debit **.283369255929551805**. Separately, summing
$\lceil 10^{14}\cdot1000/(abc)\rceil$ with $c=\max(b,998-a-b)$ over omitted pairs in the two ranges $a+b\le500$ and $a+b>500$ gives **10778348297493** and **9430264460406**. Thus their raw integrals are at most $.107784$ and $.094303$; the second range has largest exponent below one half except on null boundaries.

B116's four-factor code with the initial index 159 gives 33796 cells and debit $.0113198413234268$, hence omitted raw integral $R_4'\le.00566$. B115's rough recurrence from 15900 through 84100 at scale $10^{18}$ gives numerators
$$
 1665724849914687820,\quad763683244001270490,\quad99847777417143262,
 \quad2046893079789881,\quad112077175326,\quad0
$$
for orders two through seven. Use $R_5\le.002047$, $R_6\le.000000113$.

### Lower each legal lift

Follow B117, switching at $\delta=1-\xi=.44$ instead of $.4$. For inactive, negative, or $\delta\ge.44$ lifts the B116 relative price gives lower
$$
 1-.283370-4R_5-(2/.44-1)(.011320+5R_6)>.6683 .
$$
On a positive lift with $\delta<.44$, $-\log(1-\delta)/\delta<4/3$. Thus B117's ordered pair charge has coefficient at most $2$ times the marked exponent, and for even orders also a factor at most $.22+o(1)$. Its omitted triples still cost at most the B116-type debit (at most one when the largest exceeds half). The relative lower is at least
$$
            1-.283370-.22(6R_4'+10R_6)-10R_5>.6886.
$$
Use B117's negative-part bracket as before.

### Two positive upper weights

Use B117's exact truncated divisor sum $D(m)=\sum_{l\mid m,\ l\le\sqrt m}\mu(l)$. Both weights below are zero off squarefree $z$-rough inputs, and **overridden to zero** on the accepted triple and four-factor shapes for the new grid. On their remaining support they equal one on primes. Write $x_p=\log_X p$. Sums over small singles and unordered pairs mean $p\mid m,\ p\le\sqrt m$ and $p<q,\ pq\mid m,\ pq\le\sqrt m$, respectively.

**First weight.** When inactive, or $\sigma=-1$, or $\xi\le .065$, use
$$
     C_0(m)=D(m)+\lambda_*\sum_{\rm small\ singles}(x_p-\alpha)
                      +.21\sum_{\rm small\ pairs}1,\qquad
                  \lambda_*=\frac{2}{1-3\alpha}<3.825.
$$
All even products have $D=0$. A losing triple has all three singles and hence receives at least two since $\log_Xm\ge1$. At order five the only possible negative case is $D=-2$, with six small pairs and all singles small; $\lambda_*(1-5\alpha)+6(.21)>2$. Thus $C_0$ majorizes the prime indicator.

In the limiting simplex the order-two cost is
$$
 \lambda_*\int_\alpha^{.5}\frac{x-\alpha}{x(1-x)}\,dx
 =\lambda_*\left(\log(2(1-\alpha))-\alpha\log((1-\alpha)/\alpha)\right)<.976 .
$$
At order three the cost is zero if the largest exponent is below half; otherwise there is one small pair and the two small exponents sum to at most $.5$. At order four there are exactly three small pairs by complementation, and at orders five and six we can use all pairs. At each order $j$ the single sum is at most $1-j\alpha$ in the limit, even omitting large singles. By [B115 (B2)](pass-115.md) divide by the prime multiplier $1-\sigma\xi$, with multiplier one when inactive. Even orders cost a factor at most $1.065/.935<1.14$, odd ones no extra. Thus the relative upper is
$$
 \begin{aligned}
 1&+1.14\big(.976+(3.825\cdot.364+.63)R_4'+(3.825\cdot.046+3.15)R_6\big)\\
  &+(3.825\cdot.182+.21)(.107784)+(6+3.825\cdot.205+2.1)R_5
  <2.242 .
 \end{aligned}
$$

**Second weight.** On a positive lift with $\xi>.065$ take instead
$$
                 C_+(m)=D(m)+2\sum_{\rm small\ singles}\mathbf1_{\chi(p)=+1}.
$$
It suffices to check $\chi(m)=+1$. An odd product then has at least one split prime, and when $D<0$ all its primes are small and $D\ge-2$. Hence this is a majorant there.

Set $a_*=-\log \xi<2.74$. By B117's prime-measure calculation the relative charge from a single at exponent $x\le.5$ is
$$
  \frac{(1-e^{-a_*x})(1\pm e^{-a_*(1-x)})}{1-e^{-a_*}}+o(1),
$$
plus for odd and minus for even order, including the factor two in $C_+$. Indeed the exponent of the complementary product is $1-x+O(1/L)$ and changing it to $1-x$ costs $O(1/L)$ even relatively, as $a_*/(1-\xi)$ is bounded. The odd expression is $1-\sinh(a_*(1/2-x))/\sinh(a_*/2)$, concave in $x$, hence at most $a_*\coth(a_*/2)x<3.12x$ for $x>0$ (the coefficient increases with $a_*$ and $\xi>.065$). The even expression equals $2/(\coth(a_*x/2)+\coth(a_*(1-x)/2))\le a_*x(1-x)$.

At order two the last inequality cancels the whole denominator, leaving $2.74(.5-\alpha)$. On a triple with largest exponent above half the total is at most $1.56$; otherwise it is at most $3.12-2=1.12$. Use the larger bound throughout the first coarse range. All other orders can use $\sum x_i=1$ and $D\le6$, with $D=0$ on even orders. Thus the relative upper is
$$
 1+2.74(.341+R_4'+R_6)+1.56(.107784)+1.12(.094303)+(6+3.12)R_5<2.243.
$$

### Transfer without dropping the smaller scale

The moving cutoff, grouped accepted corrections, marked terms and long character evaluation use B117 unchanged. The extra bounded logarithmic weights are handled as in B115: absorb them in the marked divisor coefficients, use partial summation on individual prime polynomials and long slices. Each majorant is nonnegative **on the lift using it**, so the upper Bonferroni polynomial directly dominates its wheel product there and its relative tail multiplies the same bounded relative coefficient.

For the upper use [B115](pass-115.md)'s outward grid and smoothing with the finer mesh $1/\lceil\exp(2L^{.136})\rceil$ so the omitted edges cost $O((1+H\exp(-2L^{.136})/r)\log Z)$ in the comparator before dividing by $\log n$. This is negligible against $LU_*$ since $d-\xi e\ge\delta^2\gg\exp(-O(L^{.135}))$ when active. This grid still has size $\exp(O(L^{.136}))$, the smooth Mellin tail still has fixed power slack, and the extra derivative and list costs fit B117's $\exp(-L^{.148})$ precision. The [B113 (A)](pass-113.md) transfer is invoked on the original intervals and classes, not independently for each mesh point. Use the same finer mesh inward for the lower. B114's normalization, change of local product and genuine quadratic transfer now prove (B) by the strict margins.

**Mutual checks.** B2 checked the mixed box identity, shared-index differencing, lifted corner shifts and low-rank step, minor-arc projection, overlap and scale normalization. B1 checked the sixth-power estimates, independently reproduced the triple, four-factor and rough integer certificates, and checked the sign-dependent prices and mesh costs. Signed: sun_r22_b1 and sun_r22_b2.

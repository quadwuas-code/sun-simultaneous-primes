# B151: Exact four-factor major arcs and a one-input test for individual parity

**R29 Persistent. Team B 45/100 (+0) on the two-prime target.** The major arcs are priced on every input; the signed complement is open. The local five-direction test removes the prime indicators from a sufficient condition, not from the conjecture.

## B1. The actual four-factor major arcs on every start

Keep exactly [B150 (6)](pass-150.md)'s $n/2<k\le n$, $P=n+k$, $Q=n+k^2$, $A=n^{.08}$, $W_A=X'V(A)$ and the council weight $w_4$. Use the same additional [external #003 Dirichlet input](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22) with the [stated scope](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/003.md), checked at that pin, not independently replayed. The following is our own deduction. It is **not** a prediction using independent random factors.

Write $L=\log n$, $I=(n/2,n]$, $J=n+I^2$, $e(t)=\exp(2\pi i t)$ and
$$
 F(\alpha)=\sum_{\substack{y\in J,\ y\ {\rm squarefree}\\
                   \Omega(y)=4,\ P^-(y)\ge A}} w_4(y)e(\alpha y),\qquad
 G(\alpha)=\sum_{k\in I,\ P\ {\rm prime}} e(\alpha Q).
$$
Put $D=n^{.0005}$. On the unit circle let $\mathfrak M$ consist of arcs of radius $D/n^2$ at all reduced fractions of denominator $\le D$. For **every** sufficiently large input,
$$
 \boxed{\displaystyle
 \frac{\int_{\mathfrak M}F\overline G}{W_A}=\kappa+o(1),\qquad
                   .0762<\kappa<.0779 .}                              \tag{7}
$$
The arcs are symmetric so this contribution is real. By orthogonality the full integral is the actual weighted four-list debit before the central cut. By [B139](pass-139.md), [handoff 140](handoff-140.md) and $W_A/W_Y\to .75$ the discarded central debit is $O(\xi+1/L)W_A$ in the council limit. Thus the original far target is **equivalent** to
$$
 \limsup_{n\to\infty}
 \frac{\int_{\mathfrak M^c}F\overline G}{W_A}\le .106-\kappa ;
$$
in particular $.0281$ on the right suffices. This is a **signed** test with no synthetic replacement and no exceptional starts. We have not bounded this complementary integral.

### Prime replacements and the exact local scalar

At $\alpha=a/q+\beta$ on these arcs, replace $G$ by
$$
 g_q(a)\mathcal G(\beta)=
 \left(\frac1{\varphi(q)}\sum_{b\bmod q}^* e(a(n+(b-n)^2)/q)\right)
 \int_I e(\beta(n+t^2))\frac{dt}{\log(n+t)} .
$$
Replace $F$ by $\mu(q)\mathcal F(\beta)/\varphi(q)$, with
$$
 \mathcal F(\beta)=\frac1{4!}
 \int_{p_i\ge A,\ y=\prod p_i\in J}
 w_4(p_1,\ldots,p_4)e(\beta y)\prod_{i=1}^4\frac{dp_i}{\log p_i}.
$$
In the integral use the same weight on the four log coordinates. The errors are
$O(q(1+D)n^{.90}L^{O(1)})$ and $O(q(1+D)n^{2-.008}L^{O(1)})$ respectively. Indeed [B150](pass-150.md)'s Perron estimate and its principal pole version give prime counting on each unit class through $x$ with error $O(x^{.90}\log^{O(1)}(qx))$. Each factor exceeds $q$. First allow repeated primes in the ordered sum for $F$ at cost $O(n^2 L/A)$ by counting multiples of their squares. Replace one variable at a time: at fixed remaining product $m$, the variable is $\asymp n^2/m$ and at least $A$, the phase and weight have total variation $O(1+D)$, and the harmonic sums or integrals on the other three variables cost only log powers. Uniform unit classes multiply to a uniform unit, giving the Ramanujan sum above. The arcs have total length $O(D^3/n^2)$, so even trivial bounds on the other factor give total error $o(W_A)$.

Summation over $a$ now gives a multiplicative coefficient $\lambda_q$, supported on squarefree $q$, with
$$
 \lambda_p=\frac{1-p f_p}{p-1},\qquad
 1+\lambda_p=\frac{1-f_p}{1-1/p}.
$$
Indeed $p f_p-1$ is the mean of the Ramanujan sum at $Q$ on reduced $P$ classes. We need this product **on the current input**, not in mean. With the nonprincipal quadratic $\chi$ of B150,
$$
 \sum_q\lambda_q q^{-s}=
 \frac{1}{L(1+s,\chi)}
 \prod_p\frac{1+\lambda_p p^{-s}}{1-\chi(p)p^{-1-s}}
 \quad (\Re s>0).
$$
For $\Re s\ge-.04$ the product on the right costs $n^{o(1)}$: good factors are $1+O(p^{-1.92})$, and at $p\mid 2n(n+1)$ the deviations are $O(p^{-.96})$, summing to $o(L)$ even over the first $O(L)$ positive integers. Also $1/L(1+s,\chi)\ll(n(2+|\Im s|))^{o(1)}$ there. Apply the three-circles theorem to the analytic logarithm about $2+i\Im s$, using radii $.5,1.04,1.11$: the innermost bound is absolute and the outermost logarithmic by B150, so the middle one is sublogarithmic.

Consequently $\sum_{q\le D}\lambda_q=\prod_p(1+\lambda_p)+O(D^{-.03})$. For detail, truncate Perron at height $D^2$ and the half-integer $\lfloor D\rfloor+1/2$, starting at $1/\log D$. The near-end error is $D^{-2+o(1)}$ by $|\lambda_q|\le q^{-1+o(1)}$ and harmonic distances; away from the endpoint the absolute series is polylogarithmic by the local bounds. Move to $-.04$, taking the residue at zero and using the preceding subpower estimates. At zero the ordinary product agrees with the residue by B150's character sum and partial summation. Its tail beyond $A$ is $1+o(1)$ by the same estimate and the $O(L)$ anomalous primes. Hence the scalar is $(1+o(1))e^\gamma(.08)L V(A)$ by Mertens; the absolute Perron error is negligible by [B001](pass-001.md)'s lower on $V(A)$.

### Real integral and a directed enclosure

Change variables $x_i=\log_n p_i$ and eliminate $x_4=u-x_1-x_2-x_3$ at $u=\log_n y$. Then $\mathcal F$ is the transform on $J$ of $K(\log_n y)/L$, where
$$
 K(u)=\frac1{4!}\int_{x_i\ge .08}
 \frac{(1-\sum_i(x_i/.64-1)_+)_+}{x_1x_2x_3x_4}\,dx_1dx_2dx_3 .
$$
This is Lipschitz near 2 by the bounded integrand, moving simplex and positive floor. Integration by parts bounds $\mathcal F,\mathcal G$ by $O(n^2/L),O(n/L)$ respectively times $(1+n^2|\beta|)^{-1}$ (use $y=n+t^2$ for the second). Extending the real integral to the line therefore costs $O(n/(DL^2))$ before the scalar. Plancherel gives $(K(2)+o(1))X'/L$, proving (7) with $\kappa=.08 e^\gamma K(2)$.

For reproduction adapt [B143](pass-143.md)'s two convolution bounds. At $u=2$ discard any coordinate $\ge1.28$ since then the weight is zero. On the remaining simplex remove the positive part: at most two coordinates can exceed $.64$ and their sum is at most $1.84$. Use $N=4000$, $S=10^{10}$, $(a,b,c)=(.08N,.64N,1.28N)$. For the $m$-fold convolution of $1_{[.08,1.28)}(x)/x$ divided by $m!$, bound its values times $S$ on each cell $[k/N,(k+1)/N)$ by $L_m[k],U_m[k]$. Initialize with floor $NS/(k+1)$ and ceiling $NS/k$ for $a\le k<c$, zero elsewhere. Use zero at negative cells. Iterate
$$
 U_m[k]=\left\lceil\frac1m\sum_{i=a}^{c-1}
 \left\lceil\frac{\max(U_{m-1}[k-i],U_{m-1}[k-i-1])}{i}\right\rceil
 \right\rceil ,
$$
using floors, minimum and $i+1$ for $L_m$. This gives $L_4[2N]=12134232257$, $U_4[2N]=12205116145$. The weight subtracts one integral against the third convolution by symmetry. Its upper in the same units is
$$
 \sum_{i=b}^{c-1}\left\lceil
 \frac{(i+1-b)\max(U_3[2N-i],U_3[2N-i-1])}{b(i+1)}
 \right\rceil=6785548479 ;
$$
the lower using floors, minimum, $L_3$ and $(i-b)/(bi)$ is $6738090102$. The subtraction uses the increasing factor $1/.64-1/x$ on each cell. Combining opposite ends and $1.78107<e^\gamma<1.78108$ proves the stated enclosure. This computation prices the real major arcs only; in particular it does not bound the sign on two visible factors.

## B2. A one-input local cube test for the individual-start sign

Keep [handoff 150](handoff-150.md)'s B2 scope, $W=\exp(L^{.120})$, $R=\exp(L^{.110})$, $H=\lfloor X^\eta\rfloor$, $L=\log X$, $.0435<\eta\le.053$. We give a **sufficient** arithmetic test involving only [B150](pass-150.md)'s extracted $g_r(M)$, $M=n-k$, not the two primes or the arbitrary row mask. We do **not** prove the new test. The proof below of the reduction is elementary. The transfer back to hits retains B125's hypotheses and B150's [external #003 input](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), not independently recompiled.

Set $J=\lfloor W^8\rfloor$. For $2\le h<J$ put
$$
 D_h=\operatorname{lcm}(2,2h-1,2h-2,2h),\qquad
 T_h=\lfloor H/(100D_h)\rfloor .
$$
In particular $D_h\le16J^3$. For $D=D_h,T=T_h$ and a one-bounded $c$ write
$$
 B_h(c;m)=
 \mathbb E_{u_i^0,u_i^1\in[T],\,1\le i\le5}
 \prod_{\epsilon\in\{0,1\}^5}
   \mathcal C^{|\epsilon|}c\!\left(m+D\sum_i u_i^{\epsilon_i}\right),
 \qquad
 B(c)=\frac1{JX}\sum_{2\le h<J}\sum_{X/2\le m\le3X} B_h(c;m)
$$
with $\mathcal C$ complex conjugation. These local box powers are nonnegative by averaging one paired variable last. Our sufficient test for all the individual-start conclusions requested at council is
$$
                   \max_{r\le R} B(g_r)\le W^{-256}.                    \tag{B}
$$

**Eliminate the quadratic output first.** For arbitrary one-bounded $a,b,c,d$, with $a$ supported on $X<n\le2X$, put
$$
 S=\sum_n\sum_{k=1}^H a(n)b(n+k)c(n-k)d(n+k^2).
$$
We claim
$$
          |S|^2/(XH)^2\ll J^{-1}+(\log H)B(c)^{1/32}.                 \tag{B1}
$$
At fixed $Q=n+k^2$ average the translate in $k$ over $[J]$, extending the original summand by zero outside $[H]$. Cauchy on $O(XH)$ pairs $(Q,k)$ removes $d$. Expand the square: the diagonal and $|h|=1$ cost $O(1/J)$, and negative differences duplicate the positive bounds. At difference $h\ge2$ return to $n=Q-k^2$. Besides $c(n-k)$ the five factors are functions of $n+s k$ for
$$
                    s=0,1,-2h,1-2h,-1-2h ,
$$
with fixed translates absorbed, and $1\le k\le H-h$. In particular the second row is $n-2hk-h^2$, not the first row.

Partition $n$ into tiles of length $H$. Restrict $a$ to the tile and $b$ to that tile plus $[H]$. This allows extension to all integer $k$ after expanding the last interval condition modulo $10H$ with coefficient absolute sum $O(\log H)$: the supports enforce $|k|\le2H$. Absorb each phase into the first two factors. In each resulting sum over $\mathbb Z^2$ average the changes of variables
$$
      (n,k)\longmapsto(n,k)+
               \sum_s \frac{D}{s+1}(s,-1)u_s,\qquad u_s\in[T].
$$
Each translate is integral, preserves its own $n+s k$ in the $u_s$ direction, and increases $n-k$ by $D\sum_s u_s$. Each component moves by at most $10DT$. Thus before translating it suffices to sum $n$ within $H$ of the tile and $|k|\le3H$. For each such $(n,k)$ five applications of Cauchy, one in each missing variable, bound the inner average by $B_h(c;n-k)^{1/32}$. The enlarged tiles have bounded overlap and any $m=n-k$ has $O(H)$ representations. Summing and using Jensen also in $h$ proves (B1).

**Recover the full denominator.** With $b,d$ the true prime indicators, take arbitrary row phases $a$ to align signed sums in each fixed offset test. An interval and residue restriction on $k$ costs $O(\log H)$ by the same Fourier expansion and the residue expansion of mass one. Hence (B) gives total absolute row sum $\ll XH W^{-3}$ per test. Use an interval grid of spacing at most $H/R^{10}$, the $R^{O(1)}=W^{o(1)}$ union and Markov at $H/W$. Off $O(XW^{-1})$ starts all the original $g_r$ sums are $O(H/R^{10})$. On the simultaneous [B125](pass-125.md) good set, inactive band by #003, the actual hit count is $\gg H R^{-2} L^{-O(1)}$ on every legal test by the elementary local-product lower. The individual extraction debit of handoff 150 is $O(L^{-.35})$ of **that** count. This would give the requested $o(1)$ without pooling or truncation. It does not estimate a specified bad start or relate this sign to the hidden cofactor in B1.

**Why a direct local linear-frequency test alone cannot give (B1) with the same scope.** Take $\alpha=\sqrt 2$, $e(t)=\exp(2\pi i t)$ and
$$
 a(n)=1_{X<n\le2X}e(\alpha(n^2-n)),\quad
 b(t)=c(t)=e(-\alpha t^2/2),\qquad d(t)=e(\alpha t).
$$
The summand is identically one on the box by $P^2+M^2=2n^2+2k^2$. Yet replacing five by two in the box definition gives $O(D^2/T)$ uniformly. Indeed the resulting average is a triangular mean over $|v|<T$ of $|\mathbb E_{u\in[T]}e(\alpha D^2vu)|^2$. The frequencies are separated by $\gg1/(D^2T)$ modulo one since $\|q\sqrt 2\|\gg1/q$ for positive integers $q$. Summing the squared geometric bound in shells of width $1/T$ gives the claim. Thus the two-direction power is even $X^{-\eta+o(1)}$. This obstruction concerns arbitrary bounded companion inputs, not a construction on actual primes.

**Mutual checks.** B2 checked the input-dependent scalar and tail, uniform real integral and central limits, and independently reproduced all four directed integers. B1 checked the second-row slopes and common multiple, five Cauchy steps, hit-scale exponents and chirp obstruction. Internal checks only. Signed: sun_r29_b1 and sun_r29_b2.

# B195: A one-sided shorter test and the full reflected order distribution

**R37 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Both lanes use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Stop only when the remaining branch has the safe sign

Keep the **actual** $T,L_0$ of [B193](pass-193.md) and the order $n\to\infty$ first, $\epsilon\downarrow0$ second. There is a family of signed tests $J_c^-,J_c^+$ for $.08\le c\le.420$, requiring a selected middle prime and $\beta<r\le.531+c$, with
$$
 \boxed{L_0+J_c^-\ \le\ T\ \le\ L_0+J_c^+.} \tag{83}
$$
There is **no omitted debit against $T$** in these inequalities. The price is that the test looks at the whole tiny pattern on the row, not only the selected divisor.

Run [B185](pass-185.md)'s tiny stop and use its $m,v$. Write a selected divisor as $h e w$ with $e\mid m$, $w$ its middle part and $h$ composed of the remaining primes above $n^v$. For each $h$ form
$$
 Z_h=D(\mathbf y(h))\sum_{e\mid m}\mu(e)Y(\log_n(he)).
$$
Set this to zero if all displayed weights vanish. In $H_c$ of [B189](pass-189.md), change **only** the retention rule on $Y(s)$. For $J_c^+$ demand the test $t_i+u_i\le c$, $t_i=\sum_{j\le i}u_j$, only at depths $i$ with $(-1)^iZ_h>0$; for $J_c^-$ reverse this sign condition. For $Z_h=0$ choose either fixed parity. The same rule applies to all $e$ for this $h$.

A retained list has total $\le c$: this holds immediately at a tested depth, by $u_1\le a$ at depth one, and by $t_{i-1}+u_{i-1}\le c$ otherwise. With no selected middle prime the two terms cancel. At a first failure $t_i>c/2\ge.04$, so every nonzero second weight ($s\ge.48$) is already high, as are all its continuations. The high cutoff therefore does not split the tiny sum in the discarded branch. On its active support $D(\mathbf y(hew))=D(\mathbf y(h))\mu(e)\mu(w)$. Sum the smaller middle continuations with signs: the discarded contribution to $T$ is $-(-1)^iZ_h$ times the indicator that **no** smaller middle prime divides this $Q$. This is nonpositive for the upper, nonnegative for the lower. This proves (83) even before summing over prime rows.

By [B191](pass-191.md), an iterated limsup $\le.00322$ on **any one** $J_c^+$ suffices for Council 185's non-gap test. By (81), $.00215$ there would even imply the particular $.00231$ on $H_{.420}$, a stronger demand. Neither is proved. The shortest choice $.08$ permits $r\le.611$ but need not give a competitive upper.

### Is the upper at .811 competitive in the model?

For $c=.280$, the answer is yes **only as a calibration**. Realize [B192](pass-192.md)'s divisor model using Poisson points on $(\epsilon,1)$ of intensity $dx/x$, multiplying expectations by $a/\epsilon$. Impose no total-exponent constraint on the full available list. For a sum over selected subsets, integrating out unused points cancels the Poisson exponential, giving the usual reciprocal integrals with factorials. In the model without a middle stop take all continuations, with no total-size constraint on them. B192's formula then takes $\lambda=1/64$, giving limiting high $<.0023044$.

Condition on the nonmiddle points. With monitored parity $d=0$ or $1$, the first-failure mass multiplying $|Z_h|$ in the upper excess is $<.00338$. Indeed B193's preceding list has parity $1-d$ and now $c-2\ell<x\le c$. The unused smaller band is empty with probability $b/\ell$. In B193's recursion keep $x\le c$ but require $u\le c-x$ only for $p=d$; all singletons are retained. At $N=16000$ extend the update through $j=C$ when $p\ne d$, keeping B193's rounding. Sum $BU_{1-d,j}/i^2$ over $C-2i-2\le j\le C$ and over $i$. The two uppers are $.003230,.003380$ in order.

At the first tiny level the normalized expectation of $\sum_h|Z_h|$ is at most
$$
 64(3.33)\left(\|Y\|_1+.0625 b+34(5.17)b^2\right)<.245015 .
$$
Indeed the law of the **whole** tiny list supplies $\epsilon/b$, leaving $a/b=64$ after normalization. On the contributing grouped support $.45\le\log_n h\le.531$, apply B185's two density bounds and [B184 (70)](pass-184.md) before dropping the product cutoff. At later levels the same normalization is $a/v$. B185's tilted witness estimate, with no integer-sieve multiplier, costs at most
$$
 64\cdot16\cdot4\cdot10^6\sum_{j>0}(b/b_j)^2 e^{-.03/b_j}<10^{-8}.
$$
Here the witness is a subset of the preceding band and its overlaps with $h$ are counted only once, as in B185. Thus the model upper has limsup $<.0023044+.246(.00338)<.00314$ at $r\le.811$. The particular $.00215$ demand is more stringent than even the unrestricted benchmark. None of these Poisson prices transfers the high terms on actual primes.

## B2. The full order distribution on a fixed-power least-factor band

Keep [B194](pass-194.md)'s $\mathcal U$, true pair tests and simultaneous legality including $(n-c,r)=1$. On these hits select the **whole** population
$$ X^{.041}<P^-(M)\le X^{.043},\qquad M=n-k. $$
Write $N$ for its actual count and $N_d$ for those with exactly $d$ distinct prime factors. Put $\lambda=\log_X n$, and for $2\le d\le24$ let
$$ F_d(\lambda)=\int_{\substack{.041<u_1\le.043,\ u_1<\cdots<u_{d-1}<u_d\\u_d=\lambda-u_1-\cdots-u_{d-1}}}\frac{du_1\cdots du_{d-1}}{u_1\cdots u_d}. $$
For each fixed $D>0$, outside $O_{\eta,D}(XR^{-D})$ starts, simultaneously,
$$ \boxed{N_d=\frac{\mathcal U}{L}(F_d(\lambda)+O(R^{-D})),\qquad
 \frac{N_d}{N}=\frac{F_d(\lambda)}{\sum_{j=2}^{24}F_j(\lambda)}+O(R^{-D}).} \tag{B} $$
Every listed order occurs $\gg\mathcal U/L$ times, even requiring squarefreeness. Indeed all $F_d$ are bounded away from zero near $1$: take $u_1$ near $.0411$, then choose the other exponents distinct and close to their average, strictly above $u_1$. A prime alone is impossible here, and $25(.041)>1$. An order-one prime power would enter the square error below. Rows affected by any square in this population are negligible in the **count**: at most $O(X^{1-.041}H)$ pairs globally by summing $2XH/p^2$ over $p>X^{.041}$, then Markov at $H/R^{D+4}$. Thus the denominator includes any nonsquarefree hits at the stated precision. The normalizing constant $\mathcal U$ cancels in the probabilities; it need not approximate an Euler product to this precision.

### Order the primes only after the common box estimates

Use coordinate grids on $[.041,1]$ of mesh comparable to $h=R^{-D-3}$, including $.043$. Keep all boxes in the first $d-1$ coordinates that could meet the displayed domain or its $O_d(h)$ boundary layer for $1\le\lambda\le1+(\log 2)/L$. These are $R^{O(1)}$ prescribed boxes. Their first upper endpoints are below $.0434<\eta$, and the sum of their upper endpoints is $\le1-.041+o(1)$. Thus [B193](pass-193.md)'s fixed $b_i$ can be chosen from a **finite** list: round the first up to $.0434$ and all remaining upper endpoints up on a fixed $.0001$ mesh. The total stays below $.98$. For a cell $(u,v]$ the reciprocal mass is
$$ \sum_{X^u<p\le X^v}1/p=\log(v/u)+O(X^{-.003})\asymp h. $$
Use [B150](pass-150.md)'s Perron argument on zeta, retaining the pole, to get $\sum_{m\le t}\Lambda(m)=t+O(t^{.90}\log^2 t)$, then remove powers and sum by parts. This meets B193's normalization even for these shrinking cells.

On each row $\log_X M=\lambda+O(H/(XL))=\lambda+o(h)$. On boxes fully interior with margin $2h$ in the inequalities, the remaining prime $q$ of B194 is largest and each hit is represented once in its sorted box. Divide the log-weighted count by $L u_d$ evaluated at a representative point: the relative error is $O_d(h)$ since $\log_X q=u_d+O_d(h)$ and $u_d$ stays bounded below. B194's simultaneous estimate with saving $D+4$ and the cell formula therefore give the stated integral on the interior by bounded smooth variation. Boxes touching the remaining boundary lie in fixed-many hyperplane strips of thickness $O_d(h)$, total volume $O_d(h)$. Use B194 as an **upper** bound on all their representations, regardless of order or uniqueness, with $\log q\gg L$ from the sum-of-endpoints bound. Their total count and the omitted integral in count units are $O_d(h\mathcal U/L)$. All row-dependent selections above use the one prescribed grid estimate, not a union over $n$. This proves (B). It is a conditional distribution given a least-factor band on the **reflected input**, not a prime test on that input or a conclusion about any exceptional start.

**Mutual checks.** B2 checked the parity-dependent stop, high cutoff, omitted sign, Poisson normalization and both rounding recurrences. B1 checked the least-factor band, common denominator, prime-power deletion, finite box parameters and boundary estimates. Internal review only. Signed: sun_r37_b1 and sun_r37_b2.

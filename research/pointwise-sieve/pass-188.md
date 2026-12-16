# B188: A real lower-modulus credit and cheap first differences

**R36 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Both lanes use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A negative credit on the actual lower moduli

Use [B185](pass-185.md)'s triangle $Y$, $b=.00125,a=.08$, and [B180](pass-180.md)'s coefficients. For squarefree $d\mid Q$ let $d_0$ delete all primes in $(n^b,n^a)$; put $r=\log_n d$, $s=\log_n d_0$. Then the **whole** Council 185 non-gap statistic equals
$$
 \frac1{W_A}\sum_{k\in I,\ P\ {\rm prime},\ P^-(Q)>n^\epsilon}
 \sum_{d\mid Q}^{\rm squarefree} D(\mathbf y(d))[Y(r)-Y(s)].           \tag{75}
$$
Set a summand to zero before evaluating $D$ if both weights vanish. Otherwise the eligible total is at most $.531$, sufficient to define the same coefficient. Indeed in the second term sum over all selections of middle primes first. They enter only via the sign and their sum kills exactly the rows containing such a prime. This is a reorganization of the real sum; $d$ in (75) need not stop at $n^{.531}$.

Write $\beta=.5-\epsilon^{1/3}$ and take the lower part $r\le\beta$ of (75). On #003 we obtain
$$
 \boxed{\displaystyle\limsup_{\epsilon\downarrow0}\limsup_{n\to\infty}
          \mathrm{lower}<-.00122.}                                \tag{76}
$$
Thus an upper $.00232$ on the **remaining signed sum in (75)** suffices. This is an alternative to the B187 split, not additive credit on its terms.

### Compute the lower main term, including the boundary

Write $N$ as in [B182](pass-182.md), zero below $a$; let $\mathcal F=\delta_0+F(t)dt$ be the exponential for additive convolution of $1_{(b,a)}(t)dt/t$, as in B186 but with lower endpoint $b$. On $[.48,.50]$ let $V$ be the density of $(k_0\delta_0+N(t)dt)*\mathcal F$. The lower main term is
$$
  ae^\gamma\int_{.48}^{.50} Y(x)
       \left[N'(x)-V'(x)\rho((.50-x)/b)\right]dx .                 \tag{77}
$$
Here $\rho$ is [handoff 180](handoff-180.md)'s Dickman function.

Indeed apply B182's actual-prime Bonferroni argument to each sign through $n^\beta$. Its additional budget $O(\sqrt\epsilon)$ fits for small fixed $\epsilon$; the sum of harmonic absolute weights is $O(1/\epsilon)$ since the coefficient is bounded. Thus relative sieve errors of arbitrary powers of $\epsilon$ suffice after the outside factor $a/\epsilon$. The two continuous main terms integrate against the same signed measure on exponent lists as in handoff 180. In the first term this gives $(k_0\delta_0+N\,dt)*\nu_\epsilon$ on $r$. In the second term middle primes are absent from $d_0$, so its measure on $s$ is instead $(k_0\delta_0+N\,dt)*\mathcal F*\nu_\epsilon$, by canceling that band in the unmarked exponential. Summing the deleted middle primes up to $\beta-s$ gives exactly $\rho((\beta-s)/b)$ on the support, since $\beta-s<.08$. No mark can occur in those deleted primes.

For either density $J=N,V$ the convolution with $\nu_\epsilon$, divided by $\epsilon$, converges in $L^1([.48,.5])$ to $e^\gamma J'$. Indeed $\nu_\epsilon$ is the derivative of $\rho(t/\epsilon)$ supported on $t\ge0$. Locally move the derivative onto $J$ and use handoff 180's integrable approximate identity. The measures are locally of bounded variation away from the atom at zero (the exponential has locally finitely many convolutions), Lipschitz on a neighborhood of this interval by B186's recurrence and the kernel formulas; contributions from arguments a fixed distance below it vanish by factorial decay, including the atom by the differential equation. This justifies the moving sharp cut and (77).

### A lower bound for the subtracted derivative

For $.48\le x\le.5$ we have $N'(x)<5.8$, and, away from jumps,
$$
 N'(x-t)\ge 4.6-15t-40t^2-43\cdot1_{t\ge.30}\quad(t\ge0).
$$
For reproduction apply handoff 180's $K_1,K_2$ and derivative interval check on $1/4000$ cells in both variables. Below $.16$ omit the two-mark term and its derivative. For each cell $[z,z']\subset[.18,.5]$ compare the lower for $N'$ to the quadratic at $t=(.48-z')_+$. The least margin exceeds $.12$. The lower on $[.08,.18)$ exceeds $-39$; the upper on $[.48,.5]$ is below $5.2$. Use the same rational log enclosures and the increasing ratio $(s-.64)/(s-1.28)$ as the remaining total $s$ decreases in that handoff. The upward jump of $N$ at $.08$ can be discarded in a lower bound.

The probability measure $(b/a)\mathcal F$ has mean $a-b$ and second moment $(a-b)^2+(a^2-b^2)/2$ by differentiating its exponential transform. Also $F(t)\le \rho(t/a)/b$: up to $a$ use $tF(t)\le1+\int_b^t F$ for $t\ge b$, then use B186's recurrence and the Dickman integral identity successively on intervals of length $b$. Its normalized mass above $.30$ is therefore at most $\int_{3.75}^\infty\rho(u)du<.004$. To verify, start $R_i=1$ for $0\le i\le100$ and set $R_i=i^{-1}\sum_{j=i-100}^{i-1}R_j$ rounded up to $10^{-12}$ through $i=1200$. These upper-bound $\rho(i/100)$ by monotonicity. We get $R_{500}<.00038$ and $\sum_{i=375}^{1199}R_i/100+2R_{1200}<.004$, the tail by $\rho(u+1)\le\rho(u)/(u+1)$.

Now $k_0 F'(x)\ge-k_0(F(x-a)+F(x))/x>-1$ by the differentiated recurrence and $R_{500}$. Combining,
$$
 V'(x)\ge -1+64\left(4.6-15(.07875)-40((.07875)^2+.08^2/2)-43(.004)\right)>180.
$$
Finally $\int_{.48}^{.5}Y<.00032$, and for $0\le u\le1$ and $1\le u\le2$ the values $Y(.5-bu)$ exceed $.02965$ and $.02768$ respectively. Use $\rho=1$ and $\int_1^2\rho=2-2\log2>.61370$ on these two ranges. Thus (77) is at most
$$
 .08(1.78107)\left(5.8(.00032)-180b(.02965+.02768(.61370))\right)<-.00123 .
$$
This does not control the high moduli in (75).

## B2. A bounded output with cheap Fourier expansions of every first difference

A failure in [B187](pass-187.md)'s setting forces a one-bounded test $V:G\to\mathbb C$ for the **same** $D_*$ there, with
$$
 \boxed{\displaystyle
   |\mathbb E_y D_*(y)V(y)|\text{ large},\quad
   \|\widehat V\|_\infty\text{ negligible},\quad
   \sup_{\ell\in G}\sum_\xi|\widehat{\Delta_\ell V}(\xi)|
                       \le R^{O(1)} .}                                \tag{B}
$$
Here $\Delta_\ell V(y)=V(y+\ell)\overline{V(y)}$. In particular, (B) concerns **every** shift, not just almost every shift, and at polynomial cost in $R$. The test is constructed from the suspected failure. It need not be a prime indicator, and $D_*$ uses differenced inputs as in B187.

### Restrict the graph before building the test

By [Reiher and Schoen, Theorem 1.2](https://arxiv.org/pdf/2308.10245#page=2) at fixed $\varepsilon=1/3$ and B187's energy, shrink $S$ to a set still of large normalized size for which the restricted graph $\Gamma=\{(h,\alpha(h)):h\in S\}$ satisfies
$$
                          |\Gamma-\Gamma|\le R^{O(1)}|G|.
$$
Indeed the energy parameter $|\Gamma_{\rm old}|^3/E(\Gamma_{\rm old})$ is at most $R^{O(1)}$. Every individual correlation in B187 (B) remains large. Choose unit weights $w(h)$ aligning those correlations, zero elsewhere. Set
$$
 V(y)=\mathbb E_h w(h)B(y-h)e(\alpha(h)(y-h)),
$$
with $\alpha$ extended by zero off $S$. The first conclusion follows by substitution, and the second by
$$
               \widehat V(\xi)=\mathbb E_h w(h)e(-\xi h)
                                      \widehat B(\xi-\alpha(h)).
$$

### A uniform derivative estimate by two applications of Parseval

For a fixed $\ell$ expand the two shifts as $h+j,h$. Put
$$
 g_{j,\beta}(h)=w(h+j)\overline{w(h)}
  1_{\alpha(h+j)-\alpha(h)=\beta} e(\alpha(h+j)(\ell-j)).
$$
Substituting $x=y-h$ gives the exact identity
$$
      \widehat{\Delta_\ell V}(\xi)=
       \mathbb E_j\sum_\beta\widehat g_{j,\beta}(\xi)
                  \widehat{\Delta_{\ell-j} B}(\xi-\beta).
$$
Take absolute values and sum in $\xi$. Cauchy and Parseval for each pair $(j,\beta)$ give a cost at most $\|g_{j,\beta}\|_2$, since $\|\Delta_{\ell-j}B\|_2\le1$. For each $j$ the squared norms of the $g_{j,\beta}$ sum to at most one by disjointness, while the number of nonzero terms is bounded by the fiber size $N_j$ of $\Gamma-\Gamma$ over $j$. Thus
$$
       \|\widehat{\Delta_\ell V}\|_1
              \le\mathbb E_j\sqrt{N_j}
              \le (|\Gamma-\Gamma|/|G|)^{1/2}.
$$
No net of nilsequences or growing-rank inverse theorem enters this step. A single quadratic chirp can already have cheap first differences and small Fourier supremum; one must still exploit the precise quadratic output and the large pairing in (B).

**Mutual checks.** B2 checked the deletion sign, sharp lower cutoff, Dickman reduction, kernel derivative enclosures and credit. B1 checked the graph restriction, alignment, Fourier coefficients and both Parseval steps. Internal review only. Signed: sun_r36_b1 and sun_r36_b2.

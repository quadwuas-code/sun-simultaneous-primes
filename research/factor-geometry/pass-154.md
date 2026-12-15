# C154: A signed-support obstruction and wider rational regions at the exact fee

**55/100 (+0).** Square-root error estimates on linear probes can miss a large artificial packet obstruction even while preserving signs and support. Under the stronger external GRH premise we remove much wider rational neighborhoods in the separate long-window signed test. The remaining exterior is still unpaid.

## C1. Even square-root cancellation against all fixed linear probes misses a local obstruction

Write $S$ for [C151](pass-151.md)'s prime products and $L=\log X$. For any fixed $0\le\delta<.0384$ there exist **artificial**, sign- and support-preserving perturbations
$$
       D=Y+P,\qquad P_m=\tfrac12 X^{-\delta}1_S(m)Y_m V_m,
                  \qquad -1\le V_m\le1,
$$
with
$$
 \boxed{\begin{aligned}
 \sup_{I,\alpha,t,\chi}
       \left|\sum_{m\in I}P_m \chi(m)m^{it}e(\alpha m)\right|
        &\le X^{1/2-\delta+o(1)},\\
 \mathcal E_{22K}(D)&\ge X^{1.7405-4\delta-o(1)} .
 \end{aligned}}                                                        \tag{171}
$$
Here one may include every interval, every $\alpha$, and all characters and heights with moduli and $|t|$ at most $X^A$ for any fixed prescribed $A\ge2$. The construction also works separately replacing $Y$ by the genuine log-prime vector $B$ and $S$ by the primes in $[3.2X,3.8X]$, yielding positive perturbed weights there. The construction needs no GRH. It does **not** preserve the divisor formula or assert the rank-one factorization of C151.

With [C152](pass-152.md)'s external GRH premise, the first version **still stops immediately** under either cell rule, and obeys [C153](pass-153.md)'s rational-region estimate. Thus even keeping those two inputs, the linear error scale of GRH, the support and signs, and relative precision $O(X^{-.0383})$ at every site would not suffice in this enlarged class. The example is **not** a lower bound for the genuine vector or a disproof of the sought median.

### Randomize separately at two lengths, using the strict gap $Wh<X$

Take the disjoint $W$-blocks $B_0$ of [C149](pass-149.md). Use a smooth real function $w$ supported in $(-1,1)$ with $\sum_r w(x-r)^2=1$ over integers $r$ as in [C139](pass-139.md). On $B_0$ put
$$
 V_m=\tfrac12\cos(2\pi\theta_{B_0}m)
            \sum_r\varepsilon_{B_0,r}w(m/h-r)
$$
with independent uniform $\theta_{B_0}\bmod1$ and independent uniform signs, all mutually independent. Put $V=0$ outside the shell. At most two terms overlap, so $|V|\le1$ and $\mathbb EV_m^2=1/8$.

For any fixed array $|z_m|\le1$, conditional on the angles write $\sum_m z_m V_m$ as a sign sum. Its sum of squared coefficients on block $B_0$ is a random variable $T_{B_0}\ll Wh$ by Cauchy on supports of length $2h$. By cosine orthogonality $\mathbb ET_{B_0}\ll W$. Thus
$$
               \Pr\{\textstyle\sum_{B_0}T_{B_0}>C X\}
                       \le \exp(-c X/(Wh)).
$$
Indeed normalize each by a fixed upper $C_0Wh$ and use $e^u\le1+(e-1)u$ on $[0,1]$, then independence and exponential Markov with sufficiently large $C$. Since $Wh=X^{.9805+o(1)}$, the failure probability beats every fixed power. The sign tail argument of C151 now gives $|\sum z_m V_m|\ll L\sqrt X$ simultaneously for **any prescribed polynomial number** of such arrays, with probability tending to one. On intervals of length at most $U$, the squared coefficient sum is deterministically $O(Uh)$ by the same support argument. Thus the local upper is $O(L\sqrt{Uh})$ too.

Take arrays for the first line of (171), removing the factor $X^{-\delta}/2$ and dividing by $O(L)$ for the actual weight on $S$. A mesh of step at most $X^{-4}$ in $\alpha,t$ suffices by first differences, including all intervals and the polynomially many characters. This proves that line and its local version. Also test against $Y/\max(1,\|Y\|_\infty)$; thus $|\sum Y_mV_m|\le X^{1/2+o(1)}$. Since $Y$ has constant sign on $S$ and $\sum_S|Y_m|\gg X/L$ by the prime number theorem, we may simultaneously arrange
$$
                  |\textstyle\sum_m D_m V_m|\gg X^{1-\delta}/L .
$$
Indeed $\sum_S |Y_m|V_m^2$ has mean $\gg X/L$ and the discarded events cost negligibly. The additional high-probability test below can be imposed at the same time.

### A packet follows the random carrier, even after arbitrary band deletion

Each $\omega_j V$ meets only boundedly many $W$-blocks. Conditional on the angles, each normalized DFT coefficient is again a sign sum of squared coefficient total $O(h)$ by Cauchy on the short supports. Impose $O(L\sqrt h)$ on all coefficients by the sign tail and union bound.

For fixed $0<\epsilon<.01$ retain for this **dual test** only packets within $X^\epsilon/h$ of either signed carrier of any contributing block. This uses $O(X^\epsilon)$ packets per mask. Outside, squared DFT mass is $\ll h+O(X^{-10})$ per mask. Indeed the bounded number of short supports cut at block endpoints costs $O(h)$ by Parseval. On every full support, repeated finite differences of the smooth product with the mask give an unnormalized bound $O_N(h(1+h\|\beta\mp\theta_{B_0}\|)^{-N})$. Sum with sufficiently large fixed $N=N(\epsilon)$; no randomness is needed in this tail.

Inside the retained packets, any $22K$ bands per packet carry squared test mass at most
$$
                  O(X^\epsilon K(W/H)hL^2)
                             \ll W X^{-.1467+\epsilon+o(1)} .
$$
Pairing both losses with the full $D$ by Cauchy costs $o(X^{1-\delta}/L)$ over all masks, since $\|D\|_2^2\le X^{1+o(1)}$. Thus on the complement of the minimizing lists we have, by local Parseval, Cauchy and the fourth-power inequality,
$$
      X^{1-\delta}/L\ll
      \sqrt W\,\big((X/W)X^\epsilon\big)^{3/4}
                              \mathcal E_{22K}(D)^{1/4}.
$$
The realization chosen above works for each fixed $\epsilon$; letting the exponent loss be arbitrarily small gives (171).

### Check the previously paid region and the legal descent

The perturbation's local upper gives the left side of C152 (167) at most $W X^{-.345-2\delta+o(1)}$ for $P$ alone, since $h/U=X^{-.345+o(1)}$. At the external premise the same stopping rule thus applies to $D$ as to $Y$. For the rational-region claim, the first line of (171) gives $\|\widehat P\|_\infty\le X^{1/2-\delta+o(1)}$. Consequently [C153 (169a)](pass-153.md)'s bound holds for $P$ without any principal wave. Its mask and occupancy proof gives the same collision upper there without trimming $P$. Use the original reserved list on $Y$ and triangle. This checks the claims; the unresolved arithmetic must use more than robustness to these errors.

## C2. A much wider exterior at the exact price; a longer comparator with every start retained

Under [C152](pass-152.md)'s **external GRH premise** ([#384](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/384.md), not locally replayed), keep [C153 (170)](pass-153.md)'s notation but let $X^{.0249}\le R\le X^{.18}$ and use a different width on each denominator:
$$
 W_d=\min(X^{.5495}d^{-3},X^{.537}d^{-2}),\qquad
 \mathcal A_R(\xi)=\sum_{d\le R}\ \sum_{a\bmod d}^*
                   \psi\big(Y(\xi-a/d)/W_d\big).
$$
Periodize as there; $Y=M^2$. Denote the same $A_n,J_n$ at this choice by $A_{n,R},J_{n,R}$. We obtain
$$
 \boxed{\begin{gathered}
 \sum_n(Bq)^4\,\mathbb E H^\circ\ll X^{1.0001}N^2
 \quad\Longleftrightarrow\quad
 \sum_n\big((-J_{n,R}-A_{n,R})/\kappa\big)_+^4\ll X^{1.0001}N^2,\\
 \#\{n:A_{n,R}<cM/L^2\}\ll X^{1+o(1)}R/M
 \qquad\text{for some fixed }c>0.
 \end{gathered}}                                                     \tag{172}
$$
At $R=X^{.0249}$ the exception count is **zero** by C153, and $W_d\ge X^{.4748}$ instead of $X^{.14}$. At $R=X^{.18}$ the possible exceptions number at most $X^{.65499+o(1)}$. No such start is removed from the first line. This is not an upper for the remaining signed deficit.

### Pair two integrated estimates

The supports are disjoint since $W_d\gg X^{.0095}$ but $R^2\max W_d\ll X^{.897}=o(Y)$. For the error $F_{a,d}(\beta)$ after removing the principal continuous term in C153's Fourier approximation for $\widehat g(a/d+\beta)$, (169a) gives
$$
    \sum_{a\bmod d}^*\int_{|\beta|\le W_d/Y}|F_{a,d}(\beta)|^2\,d\beta
                    \ll X^{o(1)} d W_d.
$$
Use its proof at scale $Y$, not its quoted lower width: the Mellin tail there only needs $Y\Delta$ at least a fixed positive power, here $W_d\ge X^{.0095}$. On the other side put $G_n(\xi)=\sum_{k\in V,\ P\ {\rm prime}}e(\xi Q)$. We claim
$$
    \sum_{a\bmod d}^*\int_{|\beta|\le W_d/Y}|G_n(a/d+\beta)|^2\,d\beta
                    \ll X^{o(1)}(1+dW_d/M).
$$
Enlarge to all numerators. Orthogonality requires $k^2\equiv l^2\bmod d$. The diagonal costs $O(dW_d/M)$. At difference $j=k-l\ne0$ the kernel costs $O(1/(M|j|))$ by the original scale of $k,l$. The congruence $j(2l+j)=0\bmod d$ allows $O(M(2j,d)/d)$ integers $l$ since $d<M$. Sum $(2j,d)/|j|$ by divisors for the result. Compared with [B154 (13)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/345e778e6dfb93f57a5059338c81dcb45a2e3012/research/pointwise-sieve/pass-154.md)'s integrated kernel, here we use two square integrals and keep the actual row spacing.

By Cauchy the aggregate approximation error per start is at most
$$
 X^{o(1)}\sum_{d\le R}\big(\sqrt{dW_d}+dW_d/\sqrt M\big)
      \ll X^{.27475+o(1)}.
$$
Indeed use the first width for the first term and the second for the second term. The continuous inversion tails remain negligible at every denominator by smoothness. Dividing by $\kappa$ leaves $X^{.24990+o(1)}=o(\sqrt N)$. This argument improves the **paired** error, not the sitewise one. The rest of C153's two-sided price comparison is unchanged on one simultaneous [C115](pass-115.md) family. In particular we keep [C148](pass-148.md)'s separated squares and medium gate in both the positive pilot deficit and signed center at $\gamma=.125$, the absence weights, independent uniform slots and unconditioned compatibility; [C120](pass-120.md)'s original projection, candidates, training, prices and matched debit all stay fixed.

### Freeze a whole period of starts before taking the residue maximum

For $d\le X^{.18}$ and unit $b$ let $E_{d,b}(n)$ count $P$ prime in $n+V$ in class $b$ minus $\int_Vdu/\log(n+u)$ divided by $\varphi(d)$ (the division applies to the integral only). Then
$$
             \sum_{n}\sum_{b\bmod d}^{*}|E_{d,b}(n)|^2\ll X^{1+o(1)}M .
$$
Indeed for each character take the sequence of primes weighted by that character with a smooth cutoff equal to one on the enlarged shell and supported inside $[X/2,4X]$. For a principal character subtract the identically cut sequence $1/\log m$. The character step of (169a) at scale $X$ gives integrated squared transform $\ll X^{1+o(1)}\Delta$ for $1/M\le\Delta\le X^{-.2}$ around zero. The smooth weight $1/\log m$ in the log-prime estimate satisfies the same uniform derivative bounds in scaled coordinates; the smooth continuous main term equals the transform of its integer samples up to arbitrary power error here by Poisson summation. Multiply by the interval transform for $V$, bounded by $O(\min(M,\|\xi\|^{-1}))$, and sum dyadically by Parseval (beyond $X^{-.2}$ use global Parseval at cost $\ll X^{1.4+o(1)}$). The sampled main sum differs from the integral by $O(1)$. Orthogonality over $b$ takes an average over characters, proving the estimate.

For squarefree $d$ the weights
$$
            w(n,b)=\frac{\mu(d)c_d(n+(b-n)^2)}{\varphi(d)}
$$
have absolute row **and column** sums $\le4^{\omega(d)}$ over a full period of $n$ and unit classes $b$. Indeed at fixed $b$ the polynomial is also monic quadratic in $n$, so there are at most two roots in either direction at each prime. Split the starts into blocks of $d$, extending the last to a full block. In a block freeze the vector $E_{d,b}$ at a point of minimal squared norm. Each coordinate changes by $O(1)$ since shifting the two endpoints by at most $d$ changes a residue count by at most two and the integral by $O(d/L)$ before division. Cauchy with the absolute row and column bounds thus gives
$$
      \sum_n\left|\sum_b^* w(n,b)E_{d,b}(n)\right|^2
            \ll X^{1+o(1)}(1+M/d).
$$
The mean-square estimate allowed the enlarged interval. Triangle over $d$ costs $X^{1+o(1)}MR$ **after squaring**. C153's harmonic lower for $\sum_{d\le R}b_d$ holds throughout this range; $\lambda M=o(M/L^2)$ as before. Markov proves the second line of (172). This saving does not justify substituting the average comparator into the first line.

**Mutual checks.** C2 checked the two random scales, simultaneous sign tails, unperturbed test, coherent mass, clipped supports, trim loss and stability of both previous bounds. C1 checked the width and integrated errors, offset congruence, exact fourth charge, sampled principal term, period freeze, quadratic column bounds and exceptional exponent. Internal deductions only. Signed: sun_r29_c1 and sun_r29_c2.

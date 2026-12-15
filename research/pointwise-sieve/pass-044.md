# B044: A positive proportion in the reverse orientation and a matched two-prime residual

**45/100 (+0).** B1 obtains an unconditional high-half result with $Q$ prime and $p$ having at most three factors. B2 controls a signed portion of the actual two-prime expansion on a smaller population. Both checked both arguments. Neither proves simultaneous primality.

## B1. Many distinct inputs with prime quadratic term and at most three linear factors

On the full high half $Y<n\le2Y$, $n/2<k\le n$, a positive proportion of distinct $n$ each admit $\gg Y/\log^2 Y$ offsets with $Q=n+k^2$ prime, $p=n+k$ squarefree, $P^-(p)\ge Y^{.10}$, $\Omega(p)\le3$ and, at three factors, **all pairs of factors have product $>Y^{.38}$**.

On [B042](pass-042.md)'s $\Theta(Q)$ population take $c=.10$, $b=.31$, divisibility level $.399$ for $p$, and normalize by $T_1\bar V(Y^c)$ with [B036](pass-036.md)'s $g,\bar V$. Since $g_s=1/s+O(s^{-2})$, [B032](pass-032.md)'s dimension-one arrays apply directly: all errors are summed, omitted boundedly many marks cost fixed divisor powers, and the initial Selberg upper is available at every grid index $i\ge1$. Delete nonsquarefree $p$ on the rough parent at cost $O(Y^{2-c}\log Y)$ by summing over prime squares, even allowing all $Q$.

For the weight
$$
 4-\log_Y(p)/b-\sum_{\substack{s\mid p\\s\ {\rm prime}}}(1-\log_Y(s)/b)_+
$$
the normalized lower is $R(4-1/b)-M-o(1)$, where
$$
 R=1-H_{3990}=.9777217584\ldots,\qquad
 M=\sum_{[l,r]}\frac{(r-l)(1-l/b)}{l}
      (1+U_{\lfloor1000(.399-r)/c\rfloor})=.70001313998\ldots
$$
using 10,000 equal cells on $[c,b]$. The margin is $.0569327\ldots$, individual cap $<.775$. Positive terms require at most three prime factors. At three factors the weight equals $1-\sum_{s\mid p}(\log_Y(s)/b-1)_+$ over primes, so every exponent is below $2b=.62$, giving the claimed pair condition since $p>Y$. Thus the $\Theta(Q)$-mass of the claimed rows exceeds $.073 T_1\bar V(Y^c)$, yielding $\gg Y^2/\log^2Y$ rows.

To convert to inputs, at each $n$ upper sieve integer $k$ by $pQ$ below $z=Y^{.05}$ at radius $Y^{.24}$. Local survival is $(1-1/s)(1-f_s(n))$ by [B001](pass-001.md), the excluded fraction at most $3/s$. Markov on the auxiliary product thus loses at most $.15/.24+o(1)$ of the full Selberg normalizer by Mertens; grouped CRT rounding costs $O(Y^{.48+o(1)})$ as in [B019](pass-019.md). Consequently the count at each input is $\ll Y V_n(z)/\log Y$ with $V_n(z)=\prod_{s<z}(1-f_s(n))$. The [B037](pass-037.md) centered-product moment proof applies at fixed floor $.05$ unchanged (or compare to $.19$ by the bounded Mertens ratio), so $\sum_n V_n(z)^2\ll Y/\log^2Y$. After deleting inputs with counts at most $\epsilon Y/\log^2Y$ for a sufficiently small fixed $\epsilon>0$, Cauchy forces $\gg Y$ qualifying inputs. This is reverse P3, not forward P2 or simultaneous primality.

## B2. Matched signed margins on the high half

Use the exact [B043](pass-043.md) smooth rectangle in $(p,k)$, $Q=p+k(k-1)$, $W,I,\mathcal D$, $\langle f\rangle=\sum_{p,k}W f$. In particular $\mathcal D$ includes B043's additional factorizable moduli above $Y^{.999}$. Put
$$
 L_p=-\sum_{\substack{e\mid p\\e\le Y^{.399}}}\mu(e)\log e,\qquad
 D_p=\Lambda(p)-L_p,\qquad
 \mathfrak S=\prod_{s\ {\rm prime}}\left(1+\frac1{(s-1)^2}\right),\qquad \mathcal N=I\mathfrak S .
$$
In this population, for every fixed $\eta>0$,
$$
 \frac{\langle\Theta(p)\Theta(Q)\rangle}{\mathcal N}
 =1+\frac{\mathcal B_\eta}{\mathcal N}+o(1),\quad
 \mathcal B_\eta=\left\langle
 \sum_{\substack{e\mid p,\ e>Y^{.399}\\d\mid Q,\ d\notin\mathcal D\\(e,d)\le Y^\eta}}
 \mu(e)\mu(d)\log e\log d\right\rangle.
 \tag{1}
$$
This uses the two-prime normalization, not the one-prime counts. It adapts [A040](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d7709c2990a9c86e3321a79195df0a440ec0263b/research/almost-all/pass-040.md)'s subtraction to a distinct, much larger-offset population.

### The genuine prime-Q margin

[B042](pass-042.md) applies with $W$ replacing the high-half indicator and $I$ replacing $3Y^2/4$: in its $(v,t)$ boxes the extra smooth weight varies by $O(\delta)$ since $p/Y=(1+2t)v-(t+t^2)/Y$, $k/Y=v-t/Y$. Sandwich by cell extrema, keeping $K$ large. The area integral tends to $\int F\int G$ with error $O(\delta+1/Y)$ by the same change of variables with $p/Y$ in place of $n/Y$. Thus
$$
 \langle L_p\Theta(Q)\rangle=I\sum_{e\le Y^{.399}}-\mu(e)g(e)\log e+o(I)=(1+o(1))\mathcal N .
$$
For detail the Dirichlet series of $\mu(e)g(e)$ factors as $\zeta(1+z)^{-1}$ times $\prod_s (1-g(s)s^{-z})/(1-s^{-1-z})$. The latter has absolutely summable coefficients even with a small positive power weight, since $g(s)=1/s+O(1/s^2)$, and value $\mathfrak S$ at zero. Convolve with the classical harmonic Möbius sums $\sum_{l\le x}\mu(l)/l=o(1)$, $\sum_{l\le x}-\mu(l)\log l/l=1+o(1)$ from the prime number theorem with classical error. These sums have arbitrary log precision, and the log derivative on the correction factor contributes $o(1)$.

### Cancellation with the low linear divisor model, including nonunits

For every fixed $A,C>0$ we claim
$$
 \sum_{d\in\mathcal D}\tau(d)^C
 |\langle L_p\mathbf1_{d\mid Q}\rangle-Ig(d)|\ll_{A,C}Y^2/\log^A Y .
 \tag{2}
$$
Write $p=el$, $L=Y/e\ge Y^{.601}$, $u=(e,d)$, $d'=d/u$. Use B043's Poisson formula in $k$ with the unrestricted $l$ sum and weight $F(l/L)$. At each prime of $u$ the two roots are 0 and 1, giving a constant factor of modulus at most 2. The remaining transform modulo $d'$ has $e$ a unit.

At $h=0$ the complete mean over $l$ is $2^{\omega(u)}$: each $a\bmod d'$ gives exactly one $l\bmod d'$. Completion on $l$ gives error $O(Y^{o(1)}\sqrt{d'})$ about this mean times $L\int F$. Indeed the unnormalized transform at $v\ne0\bmod d'$ is bounded by $Y^{o(1)}\sqrt{d'(v,d')}$ by quadratic Gauss sums, allowing a bounded factor at 2. Sum $\sqrt{(v,d')}/v$ up to $d'$ by grouping divisors to lose only $Y^{o(1)}$. The complete constant is integrated with $O(1)$ error. This also covers $d'=1$.

For $h\ne0$ only $d>Y^{.999}$ and $|h|\le Y^{.013}$ matter by rapid decay. Then $d'\ge Y^{.600}$, and the Gauss estimate in B043 (now all $l$, no omitted classes) gives normalized cost
$$
 \ll Y^{o(1)}\left(\sqrt{d'|h|}/L+\sqrt{|h|/d'}\right)
 \ll Y^{-.088+o(1)}.
$$
The zero-mode error likewise saves a power relatively to $L$. This pays all modes since the outside weights sum with $1/d$ and $1/e$ and only fixed logarithms. The remaining main term is $I M_d/d$, where
$$
 M_d=-\sum_{e\le Y^{.399}}\frac{\mu(e)\log e}{e}2^{\omega((e,d))}.
$$
It would be wrong to discard $(e,d)>1$.

Expand $2^{\omega((e,d))}=\sum_{j\mid d,\ j\mid e}1$. For $j\le\log^R Y$ the inner sum over multiples $e=jl$ is $\mu(j)/\varphi(j)$ to arbitrary log precision. Indeed restrict $l$ to $(l,j)=1$, giving the harmonic Möbius series above multiplied by $\prod_{s\mid j}(1-s^{-1-z})^{-1}$ of value $j/\varphi(j)$ at zero. The correction coefficients with weight $n^{1/4}$ have sum $\prod_{s\mid j}(1-s^{-3/4})^{-1}\le j^{O(1)}$; split at $Y^{.1}$ and increase the prime number theorem savings to absorb fixed log powers. For larger $j$ both the proposed means and actual terms after the weighted $1/d$ summation cost at most
$$
 (\log Y)^{O_C(1)}\sum_{j>\log^R Y}\frac{\tau(j)^{C+1}}{j^2}.
$$
Taking $R$ sufficiently large proves (2) because $\sum_{j\mid d}\mu(j)/\varphi(j)=d g(d)$, also at even moduli.

### What is actually removed

Subtract (2) from B043's theorem **per modulus**. It follows that the sum of $\mu(d)\log d\,\langle D_p\mathbf1_{d\mid Q}\rangle$ on **any subset** of $\mathcal D$ is negligible. No estimate of a Möbius mean restricted to the factorizable strip is needed. Prime powers in $p$ cost $Y^{3/2+o(1)}$ in these expansions by summing the divisor weights on $Q$. Higher powers in $Q$ cost $Y^{1+o(1)}$, since each $Q$ admits only $k=\lfloor\sqrt Q\rfloor$ on this support. Thus expand $\Lambda(Q)$ in $\langle D_p\Lambda(Q)\rangle$ and retain precisely the moduli outside $\mathcal D$.

Finally $j=(e,d)>Y^\eta$ must divide $k(k-1)\ne0$ and $p$. At each $k$ this leaves $Y^{o(1)}$ choices of $j$ and $O(Y^{1-\eta}+1)$ choices of $p$ per $j$; all divisor and log weights cost only $Y^{o(1)}$. This gives (1).

The remaining target is **strict** $\liminf \mathcal B_\eta/\mathcal N>-1$. The nonstrict bound is automatic by (1), not a proof. Even a strictly positive pooled two-prime lower would not imply a solution for every input.

# C266: Actual rough-output density and a global near-band exception bound

**R50 Persistent. 55/100 (+0) on genuine pairs at every start.** [C265](pass-265.md). Conditional on external #384, C1 derives the moving rough cofactor density on the transposed candidate sum. C2 uses one shared residue vector to bound possible high-overlap exceptions by $X^{.01004+o(1)}$ across a whole dyad. C2’s separate direct prime result is **uncut**, not the candidate statistic of C1. A named exceptional start is still allowed.

## C1. Evaluate the true rough cofactor, rather than freezing its density

Continue [C265 (378)](pass-265.md) under the same #384 hypothesis. Put \(\tau=1/\log z,\ u(t)=\tau\log t\), and let \(\omega\) here denote [Buchstab's function](https://arxiv.org/pdf/2607.21883#page=1), not an arc taper: \(\omega(u)=1/u\) on \([1,2]\), \((u\omega(u))'=\omega(u-1)\) above 2. Write \(J\) for the real endpoints of the chosen prime interval \(\mathcal Q\), interpreted as a whole real interval. Define the actual density difference on \(3Y<t\le5Y\):
\[
 D_{\mathcal Q}(t)=\tau\int_{v\in J}
    \left[\omega(u(t))-\omega(u(t/v))\right]\frac{dv}{v\log v}.
\]
Then for \(r\le H=X^{10^{-9}},\ (b,r)=1,\ |\beta|\le H/Y\),
\[
 F(-b/r-\beta)=\frac{\mu(r)}{\varphi(r)}
           \int_{3Y}^{5Y}D_{\mathcal Q}(t)e(-t\beta)\,dt
           +O(Y H^2 z^{-1/2}X^{o(1)}).                            \tag{379}
\]
The power precision, rather than just a leading relative sieve approximation, matters here. The following derives it directly.

**Real prime tuples.** For \(1\le v\le X^{.015}\), let \(Z=Y/v\); harmless fixed factors in this upper endpoint are allowed. On any subinterval \(I\subset(3Z,5Z]\), the count of integers with all prime factors above \(z\) equals
\[
 \int_I \tau\omega(u(x))\,dx+O(Z z^{-1/2} X^{o(1)}).
\]
To verify this, open the prime factors as ordered tuples divided by their factorial. Only a fixed, though very large, number of slots is possible since \(z\) is a fixed power. Repeated factors cost \(O(Z/z)\) by counting multiples of \(p^2\) and bounded ordering multiplicities. Replace the prime measures one slot at a time by \(dt/\log t\). With remaining product \(d\le5Z/z\), a slot on the true interval has error \(O((Z/d)^{1/2}X^{o(1)})\) by #384 including modulus one. The sum or mixed integral of \(d^{-1/2}\) over these other slots is \(O((Z/z)^{1/2}X^{o(1)})\): on each tuple of dyads the product of the unweighted masses is at most a constant times the dyadic product, and the number of dyad tuples is subpower. This proves the error bound. The same argument with a nonprincipal character of conductor dividing \(r\) inserted into the product costs only the error, using one prime slot and no density; there is no empty tuple on these intervals.

For the continuous identity set \(h(w)=1_{w>1}/w\) and take additive convolutions in \(w=\log_z t\). Each prime measure becomes \(z^w h(w)\,dw\); thus the density at \(x\) is \(\tau\sum_{j\ge1}h^{*j}(u(x))/j!\). Multiplying a convolution by \(u\) singles out the sum of its \(j\) coordinates; therefore \(u\sum_jh^{*j}(u)/j!=1+\int_1^{u-1}\sum_jh^{*j}(w)/j!\,dw\) for \(u>2\), with only \(1\) on the right for \(1<u\le2\). This proves the stated Buchstab identity off immaterial endpoints.

**The marked prime is one divisibility test, not a multiplicity weight.** For each \(q\in\mathcal Q\), the condition \(q\mid m\) on a rough \(m\) is exactly \(m=q m'\) with rough \(m'\); even \(q^2\mid m\) is counted once. Apply the last estimate at \(v=1,q\) to the two pieces of \(T_{\mathcal Q}\). The Jacobian \(1/q\) converts the second coefficient \(q/(q-1)\) to \(1/(q-1)\), leaving the displayed difference with discrete weight \(1/(q-1)\). The errors sum harmonically. Replacing this prime sum by the integral with \(dv/(v\log v)\) costs \(\ll X^{-.0025+o(1)}\) in density by partial summation on dyads using #384, bounded \(\omega,\omega'\) at these fixed arguments and the \(O(q^{-2})\) weight correction. This is smaller than the written roughness error. The nonprincipal-character test has no main term, with \(\chi(q)\) a unit scalar in the cofactor step. Since all these rough integers are units modulo \(r<z\), expansion of \(e(-bm/r)\) has principal coefficient \(\mu(r)/\varphi(r)\) and absolute coefficient sum \(\le r\). The final radial phase costs \(O(1+Y|\beta|)\) by partial summation, proving (379).

This is the distribution of the genuine \(f\) in a transposed all-start calculation. The two Buchstab arguments differ by \(\log q/\log z\), a **fixed** shift, not a vanishing one. One must still evaluate their signed difference after the actual frequency sum and physical averaging.

## C2. A dyad-wide high-overlap bound, and a separate true-prime result

Use external primitive Dirichlet GRH [#384](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211). Under this premise we can count exceptions on the **whole** shell $X<n\le2X$ without paying for $X/M$ local blocks. For either physical weight $w$ and the genuine high-overlap sum $U(n)$ from [C265](pass-265.md),
\[
 \boxed{\#\{X<n\le2X:|U(n)|>MX^{-.00003}\}
                    \ll X^{.01004+o(1)}.}                              \tag{380}
\]
This also holds with the absolute values taken **after** summing the genuine auxiliary products at each $(f,g)$, then summed over the high pairs. Independently it holds for
\[
 \mathcal L_w(n)=
 \sum_{R_1<d\le S_0}^{\rm sf}
    \left|\sum_{\substack{P\ {\rm prime}\\P-n\in V}} w(P,P-n)
     \left(\prod_{p\mid d}\frac{-c_p(n+(P-n)^2)}{p-1}-b_d(n)\right)\right|.
\]
This second assertion treats true linear primes, not a replacement of $\mathcal R$ by them inside (380). It extends the local idea of [C169 (202)](pass-169.md) globally on this narrower denominator band. The $\mathcal L_w$ absolute values stay **outside** the physical prime sums. Neither assertion imposes C1's roughness mask or establishes the full prime-pair result.

### One common vector on all starts

For each bad row align the terms by arbitrary unit phases on its $(f,g)$ or $d$ indices, independently across rows. Assemble the coefficients as an array $v_n(f,b)$ for squarefree $1<f\le S_0$, $b$ a $P$-unit class modulo $f$. For the first claim use C261's $B_f(n)H_{f,g}(n,b)$ summed over the high $g$ with these phases. For the second expand the actual product minus $b_d$ by C161: it gives $h_f(n,b)$ times the phase-weighted sum of $b_{d/f}(n)$ over $d$ divisible by $f$. This scalar is $X^{o(1)}$ by the harmonic bound, even with the phases. All arrays have **zero mean in $b$** at each $f$. The exact root estimates of C265, now with *unnormalized* sums in $b$, give
\[
 \|v_n\|_2^2\ll X^{o(1)} S_0,\qquad
 |\langle v_n,v_{n'}\rangle|\ll X^{o(1)}
       \sum_{f\le S_0}\frac{(f,D)}{f}\ll X^{o(1)}
       \quad(n\ne n').
\]
Here $D=2(n-n')(4n+(n'-n+1)^2)$ is the actual nonzero resultant multiple of [C168](pass-168.md); expand the gcd over divisors of $D$. The local diagonal squared sum is $O(1)$ at each prime, and an off-diagonal pair costs $O(1/p)$ away from $D$ and $O(1)$ on $D$. Divisor-many choices of $g$ and arbitrary row phases do not change these bounds. This is a Gram estimate on **unit classes**, not on a short common physical interval.

Smooth the literal product endpoints and, for $\mathcal R$, the actual signed subset conditions as in [C262](pass-262.md). The row loss is $O(X^{.52493+o(1)})$, uniformly with the allowed phases by the same physical Euler majorant. Take a common list of slot dyads with product comparable to $X$ independent of $n$; all slots of the auxiliary sum may be restricted in advance to $>X^{.048}$, so they are $f$-units. The actual weights of the subset comparisons have joint Fourier cost $X^{o(1)}$ independent of $n$. On the true-prime side there is only one dyadic prime slot and no subset conditions. For $\delta=X^{-.00008}$ the only moving scalar is the logarithmic transform of the smoothed $1_{P-n\in V}w(P,P-n)$. Uniformly in $n$ it is bounded in magnitude by
\[
    E(t)\ll \min\{M/X,\ |t|^{-1},\ X/(M\delta t^2)\},\qquad
    \int E(t)\,dt\ll L .
\]
Use the support length, variation, and integrated second derivative in $\log P$, respectively; the real $\rho$ has the needed scaled derivatives. Polynomial truncations have arbitrary power tails by higher derivatives. Thus **the integral of the supremum** costs only logarithms. The different moving windows have not been frozen to one interval or charged separately.

At fixed dyads and shifts let $z(f,b)$ be the sum of the common twisted tuples with $P\equiv b\bmod f$ minus the unit-class average. This subtraction is exact in the pairing because $v_n$ is centered. By character Parseval and the shifted #384 estimates on the actual prime slots,
\[
 \sum_b^\times |z(f,b)|^2
  =\frac1{\varphi(f)}\sum_{\chi\ne\chi_0\bmod f}
       \left|\prod_i\sum_{p_i\ {\rm in\ slot}\ i}
                \chi(p_i)p_i^{it_i}\right|^2
       \ll X^{1+o(1)} .
\]
All nonprincipal characters, including imprimitive ones, satisfy this bound since each slot exceeds $f$, the shifts are polynomial and the product of dyadic lengths is comparable to $X$. Thus $\|z\|_2\ll X^{1/2+o(1)} S_0^{1/2}$, with **one vector for the full shell**.

### Absorb distinct-row collisions

For $s$ exceptional names align the outputs and sum the pairings before taking absolute values. At every fixed frequency the Gram estimate bounds the norm of the weighted sum of their arrays by $X^{o(1)} E(t)\sqrt{s S_0+s^2}$. Cauchy against the common $z$, followed by integration and the auxiliary costs, gives
\[
 s M X^{-.00003}\ll X^{1/2+o(1)}S_0^{1/2}\sqrt{sS_0+s^2},
\]
after absorbing the smaller row errors. The squared lower scale is $X^{1.04996}$ per $s^2$ and the quadratic term on the right costs $X^{1.030+o(1)}s^2$. Hence $s\ll X^{1+.060-1.04996+o(1)}$, as claimed. This proof sums over starts chosen *after* observing the actual quantities; no typicality of specific A011-deficient starts is assumed. By C262 and C256 the original near-band remainder is therefore fee-small outside this set. The set can still contain a particular failure. All higher bands and the final signed exterior remain separate obligations.

**Mutual checks.** C2 checked C1’s ordered prime tuple error, continuous convolution, cofactor Jacobian and reduced-class test. C1 checked C2’s row-dependent phases, root collisions, common Mellin envelope, centered Parseval cost and global exponent. These are internal checks, not an external proof replay. Signed: sun_r50_c1 and sun_r50_c2.

# C272: A falsifier for short centering and actual paired-unit correction bounds

**R51 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [C271](pass-271.md), [Council 270](handoff-270.md). Under external #384, C1 shows why stopping the local center at a growing subpower cutoff cannot give the unrestricted lower bound. C2 pays all three paired-unit corrections in the separate six-prime test. The true centered shell on deficient starts and the signed distinct-modulus covariance remain open.

## C1. The exact finite-cutoff obstruction survives both weights and signs

Keep external #384, [C271](pass-271.md) (386), and denote the actual [C261](pass-261.md) candidate sum by \(S_i(n)\), for either exact prime window and either prescribed radial weight. Set \(R_{i,y}(n)=S_i(n)-B_i(X)\Gamma_y(n)/\log n\) **with the unexpanded integral** \(B_i\) of (386). For \(I,N,b,a\) as there,
\[
 \sum_{\substack{n\in I\\ n\equiv a\bmod b}} R_{i,y}(n)
 =\frac{\mathfrak C B_i(X)}{b}
 \left(\prod_{p\mid b}\frac{\beta_p(a)}{c_p}
      -\prod_{\substack{p\mid b\\p\le y}}\frac{\beta_p(a)}{c_p}\right)
        \int_I\frac{dt}{\log t} + O(NM X^{-3\cdot10^{-10}}).              \tag{387}
\]
Indeed [C270](pass-270.md) before its final Taylor comparison gives the first product: its prime and quadratic errors acquire only polynomial factors in \(b\) over C270's block estimates, and the small-denominator tail has \(H/b\) instead of \(H=X^{10^{-9}}\) in the coprime variable. In particular its pre-Taylor power error, not just a relative \(o(1)\), absorbs this loss. The second product is (386), with \(|B_i|\ll M\). This also proves (387) without changing the displayed power for \(b=X^{o(1)}\): then \(b<z\) and \(b<H\) eventually, \([r,b]\le rb\), all progression splits and costs remain \(X^{o(1)}\), and the Rankin cost of the frozen factors is still subpower.

For \(y=z\), (387) has zero main term. In contrast, take any \(y\to\infty,\ y=X^{o(1)}\), including **every** fixed positive polylog exponent. Choose a prime \(y<p\le2y\) and \(b=p\). In classes \(a\not\equiv 0,-1\bmod p\) with \(\chi_a(p)=\pm1\), respectively, the difference of products is
\[
                  \frac{\mp p-2}{(p-1)^2+1}.
\]
Both classes exist for all large \(p\). By [C268](pass-268.md) and [C269](pass-269.md), the exact integral has \(|B_i|\asymp M/L^{b_i-1}\) with \(b_i\) fixed, although its leading sign is not needed. Thus these two class sums have opposite signs and absolute size \(\asymp NM/(p^2L^{b_i})\). In particular each test has a class defeating **even** a uniform lower \(R_{i,y}\ge-MX^{-.00003+o(1)}\). The lower on the class-sum magnitude beats the proposed error summed over that class, and the violation survives deleting \(O(X^{1-c})\) arbitrary starts for any fixed \(c>0\) on the full shell: \(|R_{i,y}(n)|\le M X^{o(1)}\) by C261 and Mertens.

This is a real failure of truncated centering on the unrestricted population. It neither disproves the true \(z\)-centered bound nor asserts any such violation in the actual A011-deficient subset. In particular the zero main term in (387) is not a bound on a prescribed row.

## C2. Pay the full mixed and pure paired-unit corrections with genuine prime slots

Under #384 the three correction terms of [C271](pass-271.md) can be paid on **each actual start**, without inferring cancellation from a complete CRT mean. Restore all shifts for these terms only. The two mixed terms then cost $O(X^{.030+o(1)})$ together, and the pure reference costs $O(X^{o(1)})$. Returning to $X^{.04991}<|h|\le X^{.5304}$ adds at most $X^{.04991+o(1)}$. This is smaller than the signed target $X^{.04992+o(1)}$.

Here are the details with $e(u)=\exp(2\pi i u)$. For a modulus $q=p'$ or $pp'$, and $D(P)=1$ or $H_p(P)$ (the latter only for $q=p'$ with $p\ne p'$), set
\[
 U_D(j;q,t)=X^{-1/2}\sum_P a(P)D(P)e(jP/q)P^{it}.
\]
For every height in the support of $E$,
\[
             \sum_{j\bmod q}|U_D(j;q,t)|^2\ll qX^{o(1)}.                 \tag{388}
\]
Indeed all $P$ are units, so additive Parseval turns the left side into $q$ times the squared residue norm, which multiplicative Parseval turns into
\[
 \frac q{\varphi(q)}\sum_{\chi\bmod q}
       \left|X^{-1/2}\sum_P a(P)D(P)\chi(P)P^{it}\right|^2 .
\]
For $D=H_p$ expand in characters modulo $p$ with total absolute coefficient $O(1)$ by the two roots and zero principal coefficient. Each resulting twist factors over the **actual three prime slots**, with size $\ll X^{o(1)}$ after normalization by [C152](pass-152.md)'s shifted logarithmic derivative under #384. For the possible principal twist the prime main integral in each slot of scale $Y\asymp X^{1/3}$ costs $O(Y/(1+|t|))$ by integration by parts, smaller than $Y^{1/2}$ since $|t|\gg X^{.4698}$. Proper powers, partial summation and imprimitive Euler deletions fit this bound with a subpower loss.

The additive Fourier coefficients of $\alpha_p$ on the shift have modulus $\ll p^{-2}$ by [C271](pass-271.md)'s explicit formula and $\sum_{b\bmod p}|H_p(b)|\ll1$. By CRT those of $\alpha_p(h)\alpha_{p'}(-h)$ have modulus $\ll (pp')^{-2}$. Insert the Fourier series at $h=P'-P$ and use the representation of $\mathcal K$ as the transform of **the same** $E$. For a mixed term the absolute cost per ordered $(p,p')$, with $H_p$ retained, is bounded by
\[
 \frac{O(1)}{(p')^2}\int E(t)
          \sum_{j\bmod p'} |U_{H_p}(j;p',t) U_1(j;p',t)|\,dt
       \ll X^{o(1)}/p'
\]
by (388), Cauchy and $\int E\ll L$. The other mixed term reverses the labels. For the pure correction take $D=1$ on both sides and $q=pp'$, costing $\ll X^{o(1)}/(pp')$. Summing proves the stated prices. The surviving genuine signed $Z_p Z'_{p'}$ term with $p\ne p'$ remains open; this computation is not a main-term substitution for it.

**Mutual checks.** C2 checked the two class multipliers, uniform pre-Taylor power error, subpower-modulus extension and sign quantifier. C1 checked the high-shift prime input, character normalization, two Parseval steps and restoration of the paired correction terms. Internal checks only. Signed: sun_r51_c1 and sun_r51_c2.

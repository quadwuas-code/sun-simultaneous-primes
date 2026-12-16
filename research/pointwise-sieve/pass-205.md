# B205: A two-sided character test and a power exception for actual triples

**R39 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B204](pass-204.md). We use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. B2 reaches its assigned diagnostic on that premise. B1 obtains a second necessary test, not the requested exceptional exponent.

## B1. Neither very large character sums nor very large root transforms are required

Suppose [B201](pass-201.md)'s failure hypothesis holds. Keep its actual $S,s,I$ and unit roots $R_f(n)$. On some dyad $[T,2T)$ restricted to squarefree $X^{.6663}<f\le X^{.6851}$, put
$$
 P_\chi=\sum_{p\in I,\ p\ {\rm prime}}\chi(p),\qquad
 A_\chi=\frac1{\varphi(f)}\sum_{n\in S}\sum_{a\in R_f(n)}
                                u_{n,f,a}\overline{\chi(a)}.
$$
There exist weights $|u_{n,f,a}|\le X^{o(1)}$, independent of $\chi$ at fixed $f$, supported on the **affine isolation** condition of [B204 (92)](pass-204.md) with $t=f$ (unit multipliers, not its additive size condition), for which
$$
 \boxed{\displaystyle\left|\sum_{f}\sum_{\chi\bmod f}^{*}
          1_{\mathcal C} A_\chi P_\chi\right|\ge sX^{1-o(1)}.}       \tag{93}
$$
Here the star means primitive, and $\mathcal C$ requires **both**
$$
 X^{-.020}\le T|A_\chi|/\sqrt s\le X^{.020},\qquad
 X^{-.020}\le |P_\chi|/\sqrt X\le X^{.040}.
$$
Moreover any $X^{1.295}$ character labels may be deleted with a power saving in the loss against $sX$. This dyad need not equal [B203](pass-203.md)'s. The signed upper needed to contradict (93) is open.

### Primitive projection with the original starts

Go back to B201's common interval **before centering by the model**. Give each class discrepancy its maximizing sign times the divisor weight. Expand in nonprincipal characters and gather by primitive conductor $f\mid q$. Since every $p\in I$ exceeds the original moduli, there is no induction error. Projection of roots and summation of $\varphi(f)/\varphi(q)$ over multiples, with at most a divisor power of lifts, give the stated weight bound. The original lower is $sX^{1-o(1)}$.

For $1<f\le X^{.01}$ use [B150](pass-150.md)'s $X^{.90+o(1)}$ per character, with $|A_\chi|\ll s X^{o(1)}/f$. On higher dyads the [multiplicative large sieve](pass-017.md) and the same incidence argument as B201 (now using character orthogonality) give
$$
 \sum_f\sum_\chi^*|P_\chi|^2\le X^{1+o(1)}(X+T^2),\qquad
 \sum_f\sum_\chi^*|A_\chi|^2\le X^{o(1)}(s+s^2/T).
$$
Cauchy pays the range through $X^{.6663}$ with a power saving. Pigeonhole one remaining dyad. The **primitive** class sum before applying its weight has magnitude $\le X^{1+o(1)}/T$ by expanding the primitive projection as
$$
 \sum_{d\mid f}\frac{\mu(f/d)\varphi(d)}{\varphi(f)}\pi(I;d,a).
$$
Thus dropping all triples failing B204's affine isolation costs at most $X^{1+o(1)}s^2 X^{.330}/T$, again saving a power.

### A multiplicative fourth moment and the simultaneous cut

As a multiplicative counterpart to [B202](pass-202.md),
$$
 \sum_f\sum_\chi^* |A_\chi|^4\ll X^{o(1)}(s^2/T^2+s^4/T^3)
              \ll X^{o(1)}s^2/T^2 .
$$
Extend to all characters. Orthogonality counts products $a_1a_2\equiv a_3a_4\bmod f$. For fixed starts the product over all signs of
$$
 (n_1\pm\sqrt{-n_1})(n_2\pm\sqrt{-n_2})-
 (n_3\pm\sqrt{-n_3})(n_4\pm\sqrt{-n_4})
$$
is a polynomial-size integer divisible by $f$. When nonzero, only $X^{o(1)}$ moduli and roots occur. When zero, taking squared absolute values gives
$$
 n_1(n_1+1)n_2(n_2+1)=n_3(n_3+1)n_4(n_4+1).
$$
For fixed $n_1,n_2$, $n_3$ divides the left side and $n_4$ is then unique if it exists. This costs $s^2 X^{o(1)}$ choices before summing moduli. The orthogonality multiplier is $\varphi(f)^{-3}$, proving the bound.

Below and above the root-transform band, counting and the fourth moment respectively give discarded squared mass $\ll sX^{-.040+o(1)}$. By Cauchy this costs $\ll T\sqrt{sX}X^{-.020+o(1)}$. Below the prime band the same conclusion follows from the prime threshold and the root second moment. Above it, use the retained root cap times $\sum |P_\chi|^2/(\sqrt X X^{.040})$, giving the same bound. Since $T/\sqrt{sX}\le X^{.0187+o(1)}$ the cuts are harmless. Finally on $K$ labels, Hölder with exponents $4,2,4$ bounds the absolute contribution by $X^{o(1)}\sqrt{sXT}\,K^{1/4}$. This saves a power for $K\le X^{1.295}$ since $s^2X^2/T^2\ge X^{1.2954-o(1)}$. This proves (93).

## B2. A power-sized exceptional set for genuine prime triples

Use [B204](pass-204.md)'s strip, $H=\lfloor X^{.49}\rfloor$, $R,D,\kappa$, and [B198](pass-198.md)'s root counts $\nu_p(n)$ and singular series $\mathfrak S(n)$. Choose $0<\xi<\min(10^{-11},\kappa/20)$. Outside $O(X^{1-\xi})$ starts $X<n\le2X$, simultaneously for all intervals $I\subseteq[H]$ and classes $b\bmod r$, $r\le X^\xi$ with $((n-b)(n+b)(n+b^2),r)=1$,
$$
 \boxed{\displaystyle
 \#\{k\in I:k\equiv b\bmod r,\ n-k,n+k,n+k^2\ {\rm prime}\}
 =\frac{|I|\mathfrak S(n)}{r(\log n)^3}
   \prod_{p\mid r}(1-\nu_p(n)/p)^{-1}+O(HX^{-2\xi}).}                \tag{B}
$$
Thus $\gg H/((\log X)^3\log\log X)$ common offsets $2\le k\le H$ work, meeting Council 200's test. Even for $|I|\ge HX^{-\xi/2}$ every such legal class gives the corresponding lower with $|I|/r$ in place of $H$. The exponent is unspecified; this is not an every-start result.

### Complete the signed model, not its absolute expansion

By [B201](pass-201.md)'s divisor expansion and CRT the model sum is $|I|/r$ times its periodic mean conditional on $k\equiv b\bmod r$, with error $O(R^2 D X^{o(1)})$. Indeed per divisor triple the linear conditions are single classes and the squarefree quadratic modulus has at most a divisor function's worth of roots. In the Ramanujan expansion each prime selects a subset of $M,P,Q$, contributing the conditional local average of the product over selected slots $J$ of
$$
                   (1-p1_{p\mid J})/(p-1).
$$
The products of primes assigned to the individual slots must be at most $R,R,D$ respectively.

For $p\nmid r$ linear singletons vanish and the quadratic singleton has value $-\chi(p)/(p-1)$, with $\chi$ the Kronecker character of discriminant $-4n$, agreeing with B198's primitive character away from $2n$ and vanishing at primes dividing $2n$ (so $\chi(2)=0$). Keep these quadratic singletons separate. Group **all other nonempty choices**, including every nonempty choice at $p\mid r$, into a packet with squarefree product $m$, retaining the assignments. Write $w$ for its product of local averages. Then
$$
                         \sum_{\rm packets} m^{1/2}|w|\le X^{o(1)}.
$$
Indeed multiple-slot averages are $O(p^{-2})$ away from $2rn(n+1)$ by disjoint roots: at most one factor can be exceptional at a given residue. At the exceptional primes all packet choices are $O(1/p)$ by bounded root counts or the legal fixed class. The product bound follows by absolute convergence off those primes and $\omega(2rn(n+1))=o(\log X)$.

The remaining singleton sum, restricted to $(e,mr)=1$, has coefficients $\mu(e)\chi(e)/\varphi(e)$. For $m\le R$ its allowed range extends to $D/m_Q\ge D/R$, where $m_Q$ is the part of $m$ assigned to $Q$. Completing it incurs $O(X^{-.0007})$ uniformly. In fact for the coefficients multiplied by $e$ the Dirichlet series is
$$
 \frac1{L(s,\chi)}
 \prod_{p\mid mr}(1-\chi(p)p^{-s})^{-1}
 \prod_{p\nmid mr}\frac{1-\chi(p)p^{1-s}/(p-1)}{1-\chi(p)p^{-s}}.
$$
The last product converges absolutely on $\Re s\ge.91$; the middle costs $(2mr)^{o(1)}$. Repeat [B202](pass-202.md)'s reciprocal estimate and Perron on dyads $[Z,2Z]$ with parameter $10XZ$ (conductor $\le 8X$) and height $(10XZ)^5$. Partial summation gives $O((XZ)^{o(1)}Z^{-.09})$ for the original coefficients on any subinterval there. Summing dyads beyond $D/R$ proves the claimed tail.

For $m>R$ the truncated singleton sum is bounded by $X^{o(1)}$ absolutely, and the completed one is $O((X m)^{o(1)})$ by the series at one. These packets together cost $\ll R^{-1/3}X^{o(1)}$. The completed sum equals the prime-ordered local product: B198's character-tail estimate gives convergence of the singleton product at one, agreeing with the series by continuity from the right. Omitting primes dividing $mr$ costs at most $(2mr)^{o(1)}$ uniformly in the partial products, so the packet bound justifies passage to the limit. Summing all choices at each prime now gives the factor $(1-\nu_p(n)/p)(1-1/p)^{-3}$, with the numerator replaced by one at $p\mid r$. This proves the model evaluation with error $O(HX^{-4\xi})$.

### Make every test simultaneous

Use grid spacing $\lfloor HX^{-3\xi}\rfloor$ and include both ends. There are $O(X^{8\xi})$ grid interval and class tests. Markov on B204 at $HX^{-2\xi}$ loses $O(X^{1-\kappa+10\xi})$ starts in total. Moving endpoints costs $O(HX^{-3\xi+o(1)})$ by B201. As in B198 delete all starts with any proper prime power in any slot, at cost $O(H\sqrt X\log X)$. The nonzero weights are now $(\log n)^3(1+O(X^{-.02}))$, and $\mathfrak S(n)\gg1/\log\log X$ by B198. This proves (B), including the lower without $k=1$. All checks are internal; the result depends on #003.

**Mutual checks.** B2 checked the primitive projection, affine removal, multiplicative eliminant, both character cutoffs and deletion slack. B1 checked CRT normalization, the quadratic singleton and packet tails, grid powers and genuine prime extraction. Internal review only. Signed: sun_r39_b1 and sun_r39_b2.

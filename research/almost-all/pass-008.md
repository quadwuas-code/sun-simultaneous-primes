# A008: Effective short-prime-interval input with the exceptional term retained

**Claim.** Let $5/16<\eta\le1/2$ be fixed, $H=\lfloor X^\eta\rfloor$, $D=\lfloor X^{1/40}\rfloor$, and $w=\exp((\log(4\lfloor\sqrt X\rfloor^2))^{1/10})$. Use the same level-$w$ exceptional primitive real character $\chi$ and zero $\beta$ as the global Leng model, if present; otherwise omit all terms involving them. Write $q$ for its conductor and $J_\beta(y,h)=\int_y^{y+h}t^{\beta-1}\,dt$. For every fixed $B>0$, with effective constants,
\[
 \sum_{X\le n<2X}\sum_{d\le D}2^{\omega(d)}E^*(n,H;d)
       \ll_{\eta,B}XH(\log X)^{-B},\tag{1}
\]
where
\[
 E^*(y,h;d)=\max_{(a,d)=1}
  \left|\sum_{\substack{y<p\le y+h\\p\equiv a\bmod d}}\log p
      -\frac{h-\mathbf 1_{q\mid d}\chi(a)J_\beta(y,h)}{\varphi(d)}\right|.
\]
The term inside the numerator is $h$ in the absence of the model character. This is a modification of the proof of the (weaker) Theorem 1.1 in Koukoulopoulos, not a direct application of the uncorrected statement or of Theorem 1.2. No use is made of an ineffective lower bound for $1-\beta$.

## Which proof applies and where effectivity changes

Use [Koukoulopoulos v2, §2, proof of Theorem 1.1](https://arxiv.org/pdf/1405.6592v2#page=4), with density exponent $c=5/2$ in (1.2), admissible by the results explicitly cited there before Theorem 1.1, and $\epsilon=1/40$. The inequality $D^2\le H/X^{1-2/c+\epsilon}$ holds since $1/20+1/5+1/40<5/16$. In particular the proof's auxiliary multiplicative intervals of length $\delta y$, $\delta=H/(X(\log X)^{K+1})$ for the desired unweighted saving $K$, have ample power slack over the modulus scale and over $\sqrt X\,D$-related prime-power errors in the cited proof.

First subtract the actual total prime weight on the interval divided by $\varphi(d)$, instead of subtracting $h/\varphi(d)$, exactly as in $E'$ in §2. Keep the extra positive correction $\mathbf1_{q\mid d}\chi(a)J_\beta/\varphi(d)$ inside the absolute value. Restoring $h/\varphi(d)$ costs an effective arbitrarily log-saving error on average by the effective zeta short-interval estimate (1.3) cited there (our $H$ is above $X^{1/6+\epsilon}$), multiplied by $\sum_{d\le D}1/\varphi(d)\ll\log X$. For $y\asymp X$ the primes all exceed $d$. The replacement of $(y,y+H]$ by consecutive multiplicative windows as in (2.2) works with this modification because $J_\beta$ is additive on adjacent intervals and at most the interval length; the uncovered piece contributes at most an additional $O(\delta X/\varphi(d))$ to the Brun--Titchmarsh remainder there.

In the bad-modulus argument around [Koukoulopoulos (2.3)](https://arxiv.org/pdf/1405.6592v2#page=5), count only zeros *other than the selected $\beta$* (when present), with real part at least
$\sigma_0=1-c_0\log\log X/\log X$ and height at most $X$. The selected character and the selected zero are attached to a specific primitive conductor, not to every zero of every character of that modulus. For any fixed exponent $K_1$, the effective Korobov--Vinogradov zero-free region used there excludes all such zeros at conductors $\le(\log X)^{K_1}$, apart from a possible real exceptional zero. Landau--Page at level $w$ identifies that remaining zero with the one already selected by the model: for large $X$, $(\log X)^{K_1}<w$ and $c_0\log\log X/\log X$ is smaller than the model's constant times $1/\log w$. Thus the assertion that no *unretained* small-conductor zero triggers the bad-modulus cut uses no Siegel lower bound. Choose $K_1$ as large as needed for (2.3). The bound on discarded moduli applies unchanged, since the additional correction on those moduli is $\le \delta y/\varphi(d)$ and the zero counts are bounded by the original zero-density majorants. This works even if the selected model conductor exceeds the small-modulus cutoff: no estimate requires treating those moduli as good unless their other zeros allow it.

## The remaining spectral estimate

Replace the prime weights by von Mangoldt weights just as in the comparison between (2.4) and (2.5). The added $J_\beta$ terms cancel when taking the difference of the errors, so the cited proper-prime-power estimate is unchanged. Subtracting the actual total reduced weight removes the principal character. By character orthogonality, the correction contributes precisely $+J_\beta$ to the single induced character whose primitive conductor is $q$ and whose primitive character is $\chi$, when $q\mid d$. Indeed the coefficient of its primitive sum in the reduced class $a$ is $\overline{\chi(a)}/\varphi(d)=\chi(a)/\varphi(d)$. The imprimitive-to-primitive error in (2.6) only involves prime powers dividing $d$ and remains $O((\log X)^2)$ before averaging the character sums.

The explicit formula in (2.8)–(2.10) has the signed contribution $-\int_y^{y+h}t^{\beta-1}\,dt$ to that primitive character sum; the inserted $+J_\beta$ cancels it before absolute values or Cauchy--Schwarz. The reflected $1-\beta$, if needed for the symmetric restriction of real parts, has a separate contribution of magnitude at most $h X^{-\beta}$ for $y\asymp X$ (use the integral formula, avoiding division by a small real part). $\beta>1/2$ for this selected zero at large $X$. After the $1/\varphi(d)$ weights across multiples of $q$, this contributes $O(hX^{-1/2}\log X)$ per $y$, negligible. If no model zero exists there is no contribution to remove.

All remaining zeros for nondiscarded moduli are within the same strip $1-\sigma_0\le\Re\rho\le\sigma_0$ used in [Koukoulopoulos (2.8)–(2.10)](https://arxiv.org/pdf/1405.6592v2#page=7), by the functional equation. The proof of those bounds uses nonnegative zero-counting majorants, including the all-character density bound (1.2) and the unit-height counts. Omitting the two specified zeros cannot worsen any of those bounds; thus the same choice of $\sigma_0$ for the requested saving completes the effective analogue of the unweighted estimate. No zero-free conjecture is assumed; the change was to carry the term that the original bad-modulus step otherwise disposes of via Siegel.

## Integer rows and weighted error

For integral $H$, the prime counts are constant on each interval $[n,n+1)$, and $J_\beta(y,H)$ changes there by at most 1 since
$J_\beta'(y,H)=(y+H)^{\beta-1}-y^{\beta-1}$. On summing over $d\le D$ this costs $O(X\log X)$, negligible relative to $XH(\log X)^{-K}$. The result is the effective unweighted integer-row discrepancy estimate at every fixed $K$.

Finally $E^*(n,H;d)\ll H\log X/d$ for $d\le D$: use trivial progression counting and $J_\beta\le H$. Cauchy--Schwarz with $\sum_{d\le D}4^{\omega(d)}/d\ll(\log X)^4$, as in A001, proves (1) on increasing $K$.

**Limit of this pass.** This establishes the proposed effective linear-prime input. The same character must be carried through the genuine quadratic replacement and arithmetic sieve before claiming an effective theorem about prime pairs. Equation (1) still controls errors on average over $n$.

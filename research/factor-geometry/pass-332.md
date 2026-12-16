# C332: A larger zero-tag family and the six-distinct-prime reduction

**R57 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [C331](pass-331.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Include the missing least-$P$ case at a lower joint price

Inside [C331 (500)](pass-331.md)'s exact $\mathcal R'$ let $\mathcal U^+$ keep $h\ge5$ and all prime logs $>a=.345$, **without** imposing any additional endpoint on the least $y$ log. Uniformly eventually,
\[
 \sum_{\mathcal U^+} C_+ < .02795 B,\qquad
 N_+\le(.206239+.000036+.02795)B+
          D_{527}^F(\mathcal R'\setminus\mathcal U^+).                 \tag{502}
\]
This replaces, rather than adds to, (500). The missing rows have all $y$ logs above $.34663$ but the least $P$ log at most $.34663$ by [C320](pass-320.md). We need not bound those by a separate linear mark.

Use exactly the same $(2,3)$ support, clipped identity and $.232$ upper, marking the **least $y$ prime** even if it is not least in $N$. Put $l=.01003$, $r=.011$, $d=\kappa-3a$. Now $a<x\le(\kappa-t)/3+O(1/L)$. Since $t+(\kappa-t)/3$ increases, the fixed joint radius exponent may be $R=.0838345$: $r+(\kappa-r)/3+2R=.525009<.52501$. The rounding count uses $\sum_{q\le X^r}O(X^{\kappa/3}q^{-1/3})\ll X^{(\kappa+2r)/3}$ prime pairs before the square, not the product of independent extreme cutoffs.

Bound $1/x$ by $1/a$, and $1/t$ by its chord on $[l,r]$. Thus the two-mark limiting integral is at most
\[
 \frac1{3a}\int_l^r (d-t)
      \left(\frac{r-t}{(r-l)l}+\frac{t-l}{(r-l)r}\right)dt
 =\frac{r-l}{18a}
       \left((d-l)(2/l+1/r)+(d-r)(1/l+2/r)\right).
\]
Multiplying by $(1+10^{-1000})2\kappa(.232)/R^2$ gives $<.027941$. Dropping leastness after marking may overcount the distinct [C319](pass-319.md) endpoint in the majorant, but the requested sum in (502) is only over $\mathcal R'$. Use the same single common allowance before replacing the rest by the weighted statistics. The sufficient residual price is now $.01671B$ and remains unpaid. The separate $.72B$ complement is unchanged.

## C2. Pay all shared primes and repeated slots inside the dense range

Use the actual ordered tuples of [C331 (501)](pass-331.md). For $U\ne R$, take the union of pairs with a shared prime or a repeated slot in either product. Their **combined** contribution to the left two-height kernel satisfies
\[
 \iint |K_{\rm rep}(t,t')|^2\,d\nu(t)d\nu(t')
 \ll X^{2\gamma-.47499+.060+4/9+o(1)}
 \ll X^{.58493+\gamma-.065+o(1)} .                                  \tag{503}
\]
No independence of the slots, character factors or phases is used.

Truncate at $|U-R|\le X^{1-\gamma+.00001}\le X^{.50993}$ as in [Council 330](handoff-330.md); the smooth kernel pays the tail absolutely. For fixed $U$ there are only three possible common prime factors, each $\asymp N=X^{1/3}$, so sharing costs $O(1+X^{.50993}/N)$ neighbors. If $R=r^2s$ with $r,s\asymp N$, then
\[
       \|U/r^2\|_{\mathbb R/\mathbb Z}\ll X^{.50993}N^{-2}=o(N^{-1/3}).
\]
Each such $r$ allows at most one $s$. There are $\ll N^{2/3}$ such integers $r$, even without primality.

**Short interval count.** Use $H=\lfloor N^{1/3}\rfloor$ and majorize the displayed condition by a constant times
$H^{-2}|\sum_{j=0}^{H-1}e(jU/r^2)|^2$, since the phases of its summands differ by $o(1)$ modulo one. For $1\le m<H$ the phase $f(r)=mU/r^2$ has $f''\asymp m/N$ and $f'$ crosses $O(m+1)$ unit intervals. Delete the pieces where $f'$ is within $\delta=\sqrt{m/N}$ of an integer, losing $O((m+1)(1+\delta N/m))$ points. Each remaining piece costs $O(1/\delta)$ in the exponential sum: the successive differences are monotone within one unit interval at distance at least $\delta$ from its ends; telescope by dividing by $e(f(r+1)-f(r))-1$, whose reciprocal has size and total variation $O(1/\delta)$. Endpoints cost $O(1)$ per piece. Thus the sum costs $O(\sqrt{mN})$. The normalized square gives
$O(N/H+H^{-1}\sum_{1\le m<H}\sqrt{mN})=O(N^{2/3})$.

Now use (501) with $\eta=2/9$, and its transpose for repeated $U$ (interchange heights and products). Partition overlaps before adding in norm. This proves (503). After (501) and (503), only **six distinct primes** occur in the unpaid high-gap trace. Removing repeated primes from the original tuple model would not be justified: the payment here is for the left majorant only, leaving [C330 (499)](pass-330.md)'s right masks, signed far term and all other tests unchanged.

**Mutual checks.** C2 checked the least-side extension, coupled mark count, chord integral and single return in (502). C1 checked the shared-slot count, normalized square, derivative estimate, transpose and squared price in (503). No shared credit. Signed: sun_r57_c1 and sun_r57_c2.

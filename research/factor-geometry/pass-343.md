# C343: Three-tag restoration and the long signed outer rows

**R58 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [C342](pass-342.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Restore the triple estimate on the actual 527-statistic list

Return [C342 (522)](pass-342.md) to [C320](pass-320.md)'s exact $\mathcal I$, using [C314](pass-314.md)'s original convolution with [C317](pass-317.md)'s even unimodal smooth seed. Uniformly eventually
\[
                             V_3<2.1\cdot10^{-8}B .                   \tag{524}
\]
This is the **signed** three-marker variation in [C341 (520)](pass-341.md), not an absolute estimate for triple-bearing sites.

**High arities.** Keep the three specified primes and sum over all such triples. For $h\ge400$ put $m=h-3$, $b=\lfloor.245m\rfloor$. A uniform $b$-subset of the other distinct prime factors of $N$ has expected base-$X$ product log at most $.245(2.04)=.4998$ by [C316](pass-316.md); a fraction $>1/160$ fit $d\le X^{.503}$. Impose this $d$, disjoint from the triple, and the three side conditions, retaining the original $q$ mark. If $q\mid d$ the conditional density there is $1/q$ by the unique permitted lift. No small prime through $X^\alpha$ is forced.

Use [C309](pass-309.md)'s square at radius $X^{.00249}$. Its multiplier over the complete survival is eventually below $1.12$ by the dual mean $\le3\alpha+o(1)$. Rounding costs exponent $.011+.006+.503+2(.00249)=.52498$. Drop unneeded tests only in the positive upper. The triple density sum costs $<.084$ by (522); the sum over the $b$ selected factors costs $e^{32(.503)}(10.8)^b/b!$ by [C324](pass-324.md). Divide by $\binom mb/160$ and use $|T_\psi|\le2^{m+3}$. The additional factor in $B$ units including $160$ fits $2.1\cdot10^9$ since C316 gives $160(1.12)(1.1)(50)(.1)^2/(7\cdot10^{-8})$.

As in (470), $2^m e^{32(.503)}(10.8)^b/(m)_b\le e^{g(m)}$, where
\[
 g(m)=m\log2+32(.503)+(.245m-1)\log(10.8/m)+m(.245)^2/(2\cdot.755).
\]
Here $g''<0$, $g(397)<-39.919$ and $g'(397)<-.39$. Thus the relative limsup of this entire return is below
$2.1\cdot10^9(.084)8e^{-39.919}/(1-e^{-.39})<2.02\cdot10^{-8}$.

**Remaining cuts.** At fixed $\alpha$, $h\le25302$ eventually. Thus [C310](pass-310.md)'s square collisions, primes of $n(n+1)$ and $q^2\mid Q$ still cost $o(B)$ with at most $\binom h3$ triple occurrences per mark. Arity below three and the omitted high least-prime endpoint have no such triple. This proves (524) after the triangle inequality. The full signed correction $-\sum U_4C$ remains open, as do the rest of (518) and the independent $.72B$ complement.

## C2. Pay the short outer rows and isolate the signed long ones

With [C342 (523)](pass-342.md)'s marks define
\[
 H_m(z)=\frac VX\sum_U a_0(U)b_m^\circ(U)U^{iz},\qquad
 G(U,W)=\left|\int \exp(it\log(U/W))\,d\nu(t)\right|^2,
 \quad d\nu=E^0dt .
\]
Write $\mathcal O$ for $X^{.52493}<|U-W|\le X^{.52518}$ and $(U,W)=1$. For each $j=0,1,2,3$, put
\[
 D_m=(V/X)^2\Re\!\!\sum_{(U,W)\in\mathcal O}
 a_0(U)a_0(W)b_m^\circ(U)\overline{b_m^\circ(W)}G(U,W).
\]
Then, summing over the $j$-prime marks,
\[
 \sum_m\left|D_m-\iint |H_m(t-t')|^2\,d\nu(t)d\nu(t')\right|
             \ll X^{.58493+\gamma+o(1)}.                             \tag{525}
\]
For $j=0$ this leaves the **one-sided** target $D_1\ll_{\rm upper} X^{.58493+\gamma+o(1)}$ as sufficient for the left strip. No individual lag sign is assumed.

**Row pricing.** Expanding the integral gives exactly the same sum on all pairs. Each [C267](pass-267.md) dyad in [C317](pass-317.md)'s retained list costs
$\ll_A \min(1,MT/X)(1+T|U-W|/X)^{-A}$
before squaring on $U,W\asymp X$, by parts. Hence $G\ll X^{o(1)}$, with absolute row sum $\ll M X^{o(1)}$, $M=\lceil X^{.52501}\rceil$. Beyond the upper edge $T|U-W|/X\gg X^{.00001}$, giving an arbitrary-power saving against polynomial masses. The lower interval has degree $O(X^{.52493})$ per row. Outside it but below the upper edge the shared-factor rows have only $O(1+X^{.52518-1/3})$ neighbors, by the three slot primes of $U$. These bounds are symmetric. Apply $2|xy|\le |x|^2+|y|^2$ with bounded actual ordered multiplicities, then (523); the largest price is
$(V/X)^2 X^{.52493} S^2 X^{2+o(1)}/V$.

Returning from $b_m^\circ$ to $b_m$ in the full square costs at most $X^{.55501+\gamma+o(1)}$ summed over $m$, by the full row bound and (523) on the mixed and pure zero terms. Thus (525) at $j=0$ and [C341 (521)](pass-341.md) suffice by triangle in norm if that one-sided target holds. To address the actual $(R,T)>1$ inside the two $b_1^\circ$ factors we still need control of $\sum_{m\ne1}|D_m|$ or its signed combination. No claim for coprime $R,T$ or the independent far rectangles follows.

**Mutual checks.** C2 checked the forced product, distinct-factor compression, numerical tail and exact returns in (524). C1 checked the height transform, rapid cutoff, shared-factor row degrees and zero-arc cost in (525). No shared credit. Signed: sun_r58_c1 and sun_r58_c2.

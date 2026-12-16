# B293: Sharpen both kernel cuts and absorb the least-prime charges on a larger union

**R53 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 290](handoff-290.md). Distinct classical scopes; no cross-credit.

## B1. Sharpen the two distinct fourth-order cuts at the actual replacement band

Keep [B291](pass-291.md)–[B292](pass-292.md)'s whole-cell support, original $a_i$ and $K$, including both eligible shapes, all literal masks, fixed roots and periods. These are **two different tests**. The first is sufficient and the second equivalent up to subpowers on this band. No assumption that a qualifying block is occupied.

**Kernel rectangles.** In [B289 (208)](pass-289.md) use $\sigma=.06735$ in place of $.05335$. On $r\asymp U,s\asymp W$ the resulting entire absolute bound on the trace, including $(UW)^2$, is
\[
 \ll X^{-4\sigma+o(1)}(UW)^2/(d^4 C_0^4).
\]
The tuples with any repeated kernel cost at most $X^{-4\sigma+o(1)}UW(U+W)/(d^4 C_0^4)\ll X^{-.3307+o(1)}$ since $C_0\ge X^{.0613}$. This uses the actual $J_{rs}$ and its fiber count, not a rectangularity assumption on the masks. Thus the only possible deficit in (209) is on four distinct kernels with
$UW>C_0^2d^2X^{-.00190}$, and is at most $.00380$ in exponent against $.2732$. The Möbius signs are only moved outside the entries as in B289.

**Four actual labels after summing back the dual modes.** Use [B285](pass-285.md)'s fixed character $\Psi$ and original $\mathcal F$. In [B287 (205)](pass-287.md), now
\[
 |G_{ii'}|\ll X^{-.03755+o(1)}/(dN_d^2).                           \tag{214}
\]
Indeed the B292 finite-interval estimate saves $.06735$ and all earlier dual and endpoint errors still save at least $.0684$ per retained pair, before extracting $X^{-.0298}$. This bound applies to the sum, not its summands.

In the resulting square, write $\prod_{j=1}^4 v_j c_j=r^2w$ with $w$ squarefree. Remove the entire union $rd^2\ge X^{.0020}$ at cost $X^{-.0771+o(1)}$. Indeed the product is $O(N_d^4)$ and has divisor-bounded multiplicity as an ordered eight-tuple. At most
$O(X^{o(1)}N_d^4\min(1,d^2 X^{-.0020}))$
tuples meet this cut by summing multiples of squares, and (214) twice gives the stated cost. This includes the $c$-only cut and also any large common factor across variable conductors or between a conductor and another complement. Each remaining subproduct of the eight numbers has square part with square root $<X^{.0020}/d^2$. For example the four $c$'s alone have squarefree kernel $\gg X^{.2412}d^4$. Their coefficient sign from the four convolution factors is the Möbius sign of **that** kernel, not necessarily $\mu(w)$. None of these integer restrictions determines quadratic residuosity at an exceptional prime.

This cut is made **before** [B286 (204)](pass-286.md)'s local translates. The unchanged absolute estimates on the B286 deletions then apply to the remaining sublist. The actual twisted upper $X^{-.077+o(1)}$ there is not proved. The [C292 interval estimate](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2dc3ab76c893625f4392707968ce1b28faeec3e8/research/factor-geometry/pass-292.md) uses a centered convolution on true prime products; these $J$ entries do not have that translation-invariant form. Likewise [A291](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0a269c9f308fae99df60990af33ac141e61ae367/research/almost-all/pass-291.md)'s antichains on physical short edges offer no substitution for these frequency labels.

## B2. Exact absorption of all least-prime charges on a larger, disjoint site union

Keep [B291](pass-291.md)–[B292](pass-292.md)'s upgraded significant low-true bins. Extend the *comparison*, not the $.00001$ price. Let $\mathcal C$ be the set of sites of **any** [B290 (211)](pass-290.md) $C$ incidence, with its total signed log charge $\Gamma(Q)$ before applying $\mathcal L_I/(LV_D)$. Each incidence has composite $r=Q/v$ and every prime of $r$ satisfies $\log_X p>.889-x\ge.349$. Write $s(Q)$ for the number of small primes ($\le K=X^{.502}$) **in this residual**. This number is independent of the chosen eligible mark, as follows.

* For a prime mark $v$, all factors of $Q$ exceed $X^{.349}$, so no two-prime mark fits. Each prime mark is large; $s(Q)$ counts all small factors. If $h$ prime marks contribute, [B251](pass-251.md)'s unchanged site formula gives
\[
 R-\Gamma=(h-1)\log Q+\sum_{p\mid Q,\ p\le K}\log(Q/p),
\]
since no pair fits below $K$.
* For a two-prime mark $v=ab$, $a<b$, we have $\log_X a\le.270$, $\log_X b>.252$, both small. No contributing prime mark is possible because its residual would contain $a$. Every additional contributing two-prime mark must contain $a$ since $\log_X(bp)>.601$ on the residual and any two residual primes already exceed $K$ in product by more than $.196$ in exponent. Thus $s(Q)$ is the total small count minus two. The only small pairs with product $\le K$ are $ap$, $p\mid r$, $ap\le K$, and no triple product fits. Consequently
\[
 R=\log(Q/ab)+\sum_{\substack{p\mid r\\ap\le K}}\log a
        +\sum_{\substack{p\mid r,\ p\le K\\ap>K}}\log(Q/p).
\]
Every further mark $ap$ uses its **own** term of the last sum and costs $\log(Q/p)-\log a$. The unused terms there exceed $\log a$. In particular no positive overdraw remains here even for higher arities. This does not apply to [B267](pass-267.md)'s larger low-least-prime Richert support.

In either case $R-\Gamma\ge .0464 L s(Q)$. Also $\mathcal C$ misses $W_I$: the first case allows no two-prime mark and has at least three factors, the second has at least four. It misses [B259](pass-259.md)'s entire old union: at most one prime can be as small as $X^{.04750}$, whereas [B258](pass-258.md) requires two through $X^{.04715}$ and B259 three through $X^{.04750}$; removing the largest prime still leaves a prime $>X^{.252}$. With the *same* true weights this proves
\[
 \frac{W_I+\mathcal L_I[1_{\mathcal C}R]}{LV_D}
      \ \ge\ Y+.0464\,\frac{\mathcal L_I[1_{\mathcal C}s]}{V_D}.
\]
In this alternative alone a lower $>-.00002$ on the right suffices for the strict joint deletion under B292's separate return checks. **No** $C_4^e$ or $C_S$ price can be added to this identity. No lower on that right side is proved: the residual sift ratio at $\beta=.889-x$ stays below two. Neither the original signed strip upper, the $W_I$-alone target nor the mixed upper is settled.

**Mutual checks.** B2 checked the rectangle and reconstructed-pair exponents, generalized square-part count, signs and ordering. B1 checked the signed comparison for every arity, multiple marks and literal B258–B259 disjointness. Internal checks only. Signed: sun_r53_b1 and sun_r53_b2.

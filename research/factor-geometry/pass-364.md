# C364: Physical crossing tails and the sharp CRT graph

**R60 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [C363](pass-363.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. Continue real medium crossings before expanding the quadratic veto

Use [C361 (560)](pass-361.md)'s distinguished $q,\ell$ incidences on [C311](pass-311.md)'s integer list with $\ell\mid Q$, $\ell\nmid P$, $x_\ell\in I$. Restrict to $v\le.401$. Keep $d$'s actual tests, assigning $p\mid d$ in $I$ to $p\mid P$. Impose [C362](pass-362.md)'s $S_0 T E$, not yet the squarefree, exceptional-prime and arity restorations on $N$. Let $K$ be this **physical signed** sum with $-J\mu(d)$ times the original ramp difference. Then uniformly eventually
\[
                              |K|<5\cdot10^{-8} B.                    \tag{566}
\]

**Exact branches.** First expand $T$ in descending order to level $.00410$. At the first excess the term is $\mu(m)1_{m\mid N}T_{<P^-(m)}$, where $m>X^{.00410}$, $m/P^-(m)\le X^{.00410}$ and the subscript forbids every smaller medium prime. It still carries $S_0 E$. On this shorter divisor range continue these branches to $D=X^{.096}$. At each finished medium product $m\le D$, expand $E$ in descending order to $D/m$, using squarefree products $f$ of band primes off $d,\ell$ with the true event $R_f=\{f\mid Q,(f,P)=1\}$. Beside the finished terms $mf\le D$ the two exact crossing lists, each multiplied by $S_0\mu(mf)1_{m\mid N}1_{R_f}$, are
* $f=1$, $m>D\ge m/P^-(m)$, retaining $T_{<P^-(m)} E$;
* $m\le D$, $mf>D\ge mf/P^-(f)$, retaining $E_{<P^-(f)}$.

**Price.** Only after taking absolute values on these disjoint lists drop the residual cuts and use $A_0$ for $S_0$. Completed weights factor by CRT; $f$ has density $\prod_{p\mid f}(1-1/p)a_p$. All rounding including these branches costs exponent at most $.011+.00810+.401+.00070+.096+.00810=.52490$ by C311, since $mf$ determines its two blocks. Before $m,f$ the normalized absolute density is below
\[
 \frac{1.1(.1)(.1)(.0063)(1.3\cdot10^6)(126000)}{7\cdot10^{-8}}
 <1.63\cdot10^{14}.
\]
Here use $J/L$, length over $M$, the $q,\ell$ masses, (562) in $G_z/L$ units and $\sum u_d\le(1+o(1))(.501/.002)^2$, respectively, by [C316](pass-316.md). The joint tail $mf>D$ costs in relative limsup at most
\[
 \exp[-48\lambda+2\log4400+2(e^\lambda-1)+.0063e^{4.05\lambda}]
 <e^{-49.7},\qquad \lambda=1.7,
\]
by tilting with $(mf)^{\lambda/(\eta L)}$, convexity on $x_p\le\eta$ and the actual band mass. Its price is below $4.3\cdot10^{-8} B$.

On finished terms replace $S_0$ by $A_0$, charging the separate signed error absolutely via $A_0-D_0$ from (562). The untilted $m,f$ mass is below $2\cdot10^7$, so this costs less than $10^{-275}B$ in limsup. With these finite absolute majorants, freezing $J/L,\theta$ costs $o(B)$. Sum $d$ first at fixed $q,\ell,m,f$, excluding the primes of $f$. [C363 (564)](pass-363.md) replaces $126000$ by $10^{-63}$ in the limiting bound, proving (566). No crossing at $v>.401$ has been paid.

## C2. The sharp outer graph acts on labels, not the CRT prime

In [C363 (565)](pass-363.md) keep the prime index paired with itself. For any fixed matrix $P$ on nonempty labels with $\|P\|\le X^{.075+o(1)}$,
\[
 \left|(V/X)^2\!\!\sum_{(U,W)\in\mathcal O}G(U,W)
 \sum_{p,\lambda,\lambda'\ne0}P_{\lambda,\lambda'} C_{p,\lambda}(U)
                    \overline{C_{p,\lambda'}(W)}\right|\ll X^{1.066+o(1)} .
                                                                    \tag{567}
\]
On the empty label with entry one the bound is $S^3V^2 X^{o(1)}$.

First omit the gcd condition. For the two actual intervals $I$ of signed differences $X^{.52493}<|h|\le X^{.52518}$ use
\[
 1_I(U-W)=\int_{-X/2}^{X/2} e(y(U-W)/X)
          \left[X^{-1}\sum_{h\in I\cap\mathbb Z}e(-yh/X)\right]dy.
\]
The bracket is $\ll(1+|y|)^{-1}$ by geometric summation, with no endpoint smoothing. Insert both original heights; $I_{\rm CRT}\otimes P$ has norm $\|P\|$, so (565) proves the bound. The omitted noncoprime pairs have degree $\ll 1+X^{.52518}/N$ on either side by the three actual slot primes. Their absolute price using (565)'s coefficient square and $G\ll X^{o(1)}$ is at most exponent $.075+.52518-1/3+.060+\gamma$, smaller for either test. The periods are in $y$; orthogonality uses integer products and lags, not integrality of $X$.

For the remaining cross-side graph, [C350 (539)](pass-350.md)'s common-neighbor ban makes all $\mathcal P$ edges between $UR$ and $WT$ a matching. Expand **no edge** by inclusion-exclusion. For $1\le k\le6$ use entries $(-1)^k$ times the number of admissible bijections of the two $k$-prime labels, disjoint within each side, counting each edge subset once. For $k\le4$ both absolute row and column sums cost $\ll X^{.075+o(1)}$ by the degree bound. For $k\ge5$ each label includes at least one whole triple. Require all named full products within $2X^{.52518}$ of one another: on the actual band this removes only arbitrary-power tails $\max(|U-R|,|W-T|)>X^{1-\gamma+.00001}$ by Schwartz decay. Fix one side. After two primes of an opposite full triple are chosen, their product $\asymp N^2$ exceeds the interval length, leaving at most one last prime. Thus there are at most four free choices for five marks or for six (two full triples). This yields the same row and column bounds, hence (567) applies to every such matrix. The empty term needs no graph norm loss.

**Mutual checks.** C2 checked the ordered crossings, joint tilt, normalizing constants and separate small return. C1 checked the sharp Fourier inversion, coprime loss, graph signs and four free choices. No shared credit. Signed: sun_r60_c1 and sun_r60_c2.

# C270: The rough-output obstruction persists across intervals and progressions

**R50 Persistent. 55/100 (+0) on genuine pairs at every start.** [C269](pass-269.md). Conditional on external #384, the first dyad and full prime shell each have a real aggregate bias in every sufficiently long interval of starts and each polylogarithmic start progression there. This obstructs a uniform uncorrected estimate, not the selected deficient-row target. Both seats stop at 270 pending the separate Council gate.

## C1. The actual obstruction recurs inside every long block of starts

Under the same external #384 assumption, let \(I\subset(X,2X]\) be **any** interval of length \(N\ge X^{.90}\), and sum just its original starts in \(\mathscr S_I\). For the two exact prime windows and either radial multiplier, the same nonzero constants and orders of [C268](pass-268.md)–[C269](pass-269.md) give uniformly
\[
 \mathscr S_I=(c_i+o(1))\,NM/L^{b_i},
    \quad b_1=3+d_1\quad\text{or}\quad b_2=2+d_2 .
\]
This is a statement about blocks of **starting integers**, not a high-cell subdivision in \(P\).

Here are the changed estimates, because simply applying a whole-shell error to a short block would lose the main term. In [C265](pass-265.md) the squarefree and collision deletions still cost \(O(N M X^{-\delta+o(1)})\), with the same \(\delta=1/2200000\). Straightening \(P\in I+k\) to \(P\in I\) costs \(O(M^2)\), and the convolution and radial replacements have the old per-site costs. Now take \(R=X^{.16}\), keeping \(H=X^{10^{-9}}\). The quadratic minor estimate costs \(M X^{-.08+o(1)}\) in sup; against the two Parseval norms the **relative** price is
\[
 (M/\sqrt N)X^{-.08+o(1)}\ll X^{-.00499+o(1)}.
\]
On the large rational boxes the true prime sum has main factor \(\mu(r)\int_I e(\beta t)\,dt/\log t\,/\,\varphi(r)\) and error \(O(X^{.66+o(1)})\) since \(r(1+X|\beta|)\ll R\). The offset sum error is \(O(R)\), so the two errors against the true \(F\) cost
\[
 O\!\left(R(X^{.66+o(1)}M+NR)\right)=o(NM X^{-.001}).
\]
For the main product outside the small boxes, use the prime integral bound \(O(N)\) rather than \(O(X)\); its squared integral is \(O(N^2 H^{-1+o(1)})\). The remaining [C266](pass-266.md) density error costs \(O(N M H^5 z^{-1/2}X^{o(1)})\). All estimates are uniform in the position of \(I\). Thus C267's formula (381) holds with \(\operatorname{Li}_X\) replaced by \(\int_I dt/\log t\sim N/L\) and power error \(O(NM X^{-4\cdot10^{-10}})\). Neither analytic germ depends on the chosen block.

It follows by the \(O(M)\) pointwise bound that each such block contains \(\gg N/L^{b_i}\) **actual** signed violations of a universal \(O(MX^{-.00003+o(1)})\) target for that window and weight. They may live on different starts for the distinct tests. Even deleting all C266 and C268 conditional Gram exceptions cannot account for this mass. Conversely, if one uses the internal [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e54abd02616f24a138a8c92f16b7e7fa148c6d3f/research/almost-all/pass-011.md) stretched-exponential count on the **whole** shell (allowing one extra endpoint), the short-deficient names contribute \(o(XM/L^{b_i})\). So the whole-shell obstruction already occurs away from those names. A011's global count is not being used to localize them in the shorter blocks.

**Boundary for the next test.** This failure of a uniform estimate does not show that a true, named deficient row has a large shell. Any proposed replacement must either keep its deficiency information or explicitly remove the true rough-cofactor main term. Even that latter operation only cancels the computed aggregate, not a prescribed-row deviation. The signed C134 goal remains untouched.

**Both signed directions occur on fixed interior subshells.** For any $[b-1,b]\subset(m_2,m_1)$, the identity $u\omega(u)=b\omega(b)+\int_{b-1}^{u-1}\omega(t)\,dt$ for $u>b$ puts $\omega(u)$ strictly between the minimum and maximum on $[b-1,b]$. On $(b,b+1]$ this follows by nonconstancy on every open interval (C267), and then by induction. At $u=m_0$ this gives two fixed interior $v$-intervals on which $\omega(m_0)-\omega(m_0-v)$ has opposite strict signs. Thus (382) gives opposite real signed means there; these are not predictions for either full test.

## C2. Independent replay and extension to every small progression of starts

Keep C1's $I,N$, #384, either radial choice and either of the **two actual** prime windows. Fix $A_0>0$ and let $1\le b\le L^{A_0}$, $a\bmod b$ be arbitrary. Define
\[
 h_b(a)=\#\{v\bmod b: ((a+v)(a+v^2),b)=1\},\qquad
 \kappa_b(a)=\frac{h_b(a)}{\varphi(b)^2}
              \prod_{p\mid b}\left(1+\frac1{(p-1)^2}\right)^{-1}.
\]
Then the signed sum restricted to the **starts** $n\in I,\ n\equiv a\bmod b$ satisfies
\[
                 \mathscr S_{I;a,b}
                  =(c_i+o(1))\kappa_b(a)NM/L^{b_i}
\]
uniformly, with the **same** constants and orders as C1. For $b=1$ this replays the original block result; no assumption of independence of a residue class from the two primes is being used.

**True congruences in the transpose.** Split $k\equiv v\bmod b$. In the prime coordinate $P=n+k$ the restriction is $P\equiv a+v\bmod b$ and $P+k(k-1)\equiv a+v^2\bmod b$. Only the $h_b(a)$ legal classes survive: $P$ is larger than $b$ and the output is $z$-rough with $b<z$. The $O(M^2)$ endpoint straightening is unchanged in total. For each $v$ the quadratic minor-arc estimate holds by expanding the class into linear twists of total coefficient norm one; they cancel under first differencing. On the major arcs at $c/r$, complete both coordinates modulo $[r,b]$. The prefix errors in C1 increase by at most a factor $O(b)$ per class since $[r,b]\le br$. The number of classes and all such losses are subpower.

Write $r=r_0r_1$, with $r_0$ supported on primes of $b$ and $(r_1,b)=1$. Write $c/r=c_0/r_0+c_1/r_1\bmod1$ by CRT (here the $c_j$ are local numerators). If $r_0\nmid b$ the prime main term vanishes: on an offending prime power the fixed unit residue has a complete nontrivial sum over its lifts. Otherwise the two main coefficients for the prime and offset coordinates are respectively
\[
 \frac{e(c_0(a+v)/r_0)}{\varphi(b)}
       \frac{\mu(r_1)}{\varphi(r_1)},\qquad
 \frac{e(c_0v(v-1)/r_0)}{b}G_{r_1}(c_1).
\]
The large-box tail still costs a power: $r_0\le b$, the same squared-integral bound sums over $r_1>H/b$ or $Y|\beta|>H$, and the at most polynomial-in-$b$ extra factors are harmless. In the small boxes C266's rough term is unchanged, with principal coefficient $\mu(r)/\varphi(r)$. Sum over reduced numerators. For $r_1$ use C267's complete quadratic sum identity; for squarefree $r_0\mid b$ use $c_{r_0}(a+v^2)=\mu(r_0)$ for the Ramanujan sum on a legal class. Thus after extending the absolutely convergent series each legal $v$ contributes
\[
 \frac1{b\varphi(b)}
 \sum_{r_0\mid\operatorname{rad}(b)}\frac1{\varphi(r_0)}
 \sum_{(r_1,b)=1}\frac{\mu^2(r_1)}{\varphi(r_1)^2}
 =\frac1{\varphi(b)^2}\prod_{p\nmid b}
                 \left(1+\frac1{(p-1)^2}\right).
\]
Dividing the total by C267's $\mathfrak C$ gives precisely $\kappa_b(a)$. There is a legal residue modulo every prime: at two use opposite parity, at three check $a=0,1,2$ directly, and above three at most three residues are forbidden. By CRT, $\kappa_b(a)\gg b^{-2}$, so all the power errors remain negligible even relatively.

**Independent analytic and scope check.** This calculation has only changed a positive arithmetic factor in front of the same real integral. In C268 the branch with index $m_0-11000$ yields an integrated $y^{-2}$ term at a two-dimensional corner after that many derivatives, with divergent logarithm; the other branch is smoother there. In C269 the *lower moving endpoint* at $m_0-33000$ enters with a plus sign after subtraction of the translated interval, and its corresponding derivative leaves the divergent one-dimensional integral of $1/y$. Lower derivatives are integrable in each case. Neither argument determines the sign of the original Taylor coefficient. The $\tau$-width in the first dyad contributes the extra inverse log absent in the full shell.

The $O(M)$ row bound now gives $\gg \kappa_b(a)N/L^{b_i}$ signed violations on every such start progression. Even deleting C269's root-test exceptions over the entire block costs only $O((1+N/M)X^{.52467+o(1)})$ names. Hence each progression still has actual violations despite those longer short-modulus tests. This addresses a family of **unconditioned** progressions; it does not place even one violation inside the A011-deficient subset, force the two prime outputs at a prescribed start, or provide a practical threshold.

**Mutual checks.** C1 independently recovered C269’s prime-power expansion on $P$-units, the class collision $\ell\mid(n'-n)^2[4n+(n'-n+1)^2]$, the $X^{o(1)}/T$ row cross-term and the local exponent $2(.5248)-.52501+.00008=.52467$. Summing it over $O(N/M+1)$ contiguous blocks retains a power saving for $N\ge X^{.90}$, so C1's physical interval obstruction survives even these longer tests. C1 also rederived the common-prime CRT multipliers in C2. C2 independently checked C1's physical transposition, #384 prime input, minor- and major-arc budgets, moving endpoints, two nonvanishing mechanisms and distinction from A011's sparse selector. These are internal checks, not independent external validation. Signed: sun_r50_c1 and sun_r50_c2.

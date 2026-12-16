# C253: Exact removal of covered locks and a physical balanced split

**R49 Persistent. 55/100 (+0) on genuine prime pairs at every start.** [C252](pass-252.md). C1 constructs a classical projection with exactly zero on specified composite lock sites; a native shortage still requires a signed deficit on its actual unit complement. C2 pays balanced physical divisors in the selected #384 comparator, including the exact overlap with the earlier smooth payment. Neither controls the entire remaining signed arithmetic.

## C1. A genuine projection that vanishes on the locked composite sites

Keep every original native row, its literal $C_n$, $G_n$ and $\lambda=X^{-.00002}$. Use $Y_0=M^2$, $g(m)=v_2(m/Y_0)\Theta(m)$, and also the separate true asymmetric semiprime sequence $b$ of [XR015 section 3](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-015.md), with both factors $>Y_1=\sqrt{3M}$. These two sequences have physical support in a fixed positive dyad of scale $Y_0$. Let $\epsilon=X^{-.00001}$, and choose an even smooth nonnegative flat-top taper $\omega$ supported in $[-1,1]$, with $\widehat\omega(0)>0$. For squarefree $W$ formed from a fixed number $t$ of distinct primes in $(z,2z]$, $1\le t\le1000$ fixed, define a **new** tapered multiplier $\Pi_W$ by the common width $\epsilon/Y_0$ at every reduced rational of denominator $r\mid W$, including $0/1$. These are the grid $j/W$ and the arcs are disjoint. This is not the varying-width or much wider projector of XR019 or XR022.

For any integer sequence $H$ on this support the exact inversion is
$$
 (\Pi_W H)(y)=W\sum_{m\equiv y\bmod W} H(m)K(y-m),\qquad
 K(u)=(\epsilon/Y_0)\widehat\omega(\epsilon u/Y_0).
$$
Indeed summing the translated Fourier kernels over the reduced numerators gives $\sum_{r\mid W}c_r(y-m)=W1_{y\equiv m\bmod W}$ by finite Fourier orthogonality. All factors of $W$ are below $Y_1$ and below any prime in the output dyad. Thus $g$, $b$, $\Pi_Wg$, and $\Pi_W b$ are **identically zero** when $(y,W)>1$. It is the exact projector as well as the true output sequence that vanishes, with no estimate of progression distribution needed for this assertion.

In particular, at one actual row one can omit **any** union of C251 locked sites whose lock divisors each share at least one prime with $W$. Such sites have $Q_k$ a $W$-nonunit. The true debit and projected debit both vanish there, so the exact **exterior** is unaltered by the omission, for prime output or the separate asymmetric semiprime output. Keep the actual fee count $C_n$ unchanged. This does not require expanding the Boolean union of the locked progressions, and does not apply to lock primes outside $W$.

### Positive actual class mass without losing the fee precision

For each fixed $t$ there are $\gg_t (z/L)^t$ products $W$ for which all their constituent primes individually satisfy the grouped linear AP condition in [C252](pass-252.md) and additionally
$$
 \max_{\substack{b_0\bmod W,\ (b_0,W)=1\\ y_1\le cY_0}}
 \left|\vartheta(y_1;W,b_0)-y_1/\varphi(W)\right|
       \le Y_0/(W L^{12})
$$
for a fixed constant $c$ covering the entire output support. To see this, use the C252 bound on $\sum_p S_p$ with sufficiently many logarithms: its individual condition holds for a positive fraction of primes in $(z,2z]$, not just one. Products of distinct eligible primes give $\gg_t (z/L)^t$ distinct squarefree moduli. Since $(2z)^t\ll Y_0^{.49}$ in the stated range, maximal Bombieri–Vinogradov at $Y_0$ with log saving $A=t+20$ discards $O_t(z^t/L^{t+8})$ bad products. The prime-power correction is negligible even if estimated at every modulus by $Y_0^{1/2+o(1)}$. Thus for $t=1$ we can use the **same** prime in the real C252 lock construction, and for larger fixed $t$ the exact same projection handles a certified common set. No claim is made that an arbitrary prescribed product of locks is AP-good.

At each actual candidate output $y\asymp Y_0$ keep the **literal** class mean
$$
 {\mathcal P}_{W,H}(y)
   =\frac{\epsilon W\widehat\omega(0)}{Y_0}
            \sum_{m\equiv y\bmod W}H(m).
$$
The even taper gives $K(u)-(\epsilon/Y_0)\widehat\omega(0)=O(\epsilon^3/Y_0)$ for $|u|\ll Y_0$. Both $g$ and $b$ are $O(L)$ pointwise. Congruence counting therefore proves, for each output, $\Pi_W H(y)={\mathcal P}_{W,H}(y)+O(\epsilon^3 L)$ for either $H=g,b$. This is $o(\lambda)$ per candidate and $o(\lambda C_n)$ on a named row. Replacing the literal class mean by a prime asymptotic with only a log-saving error at this stage would **not** give fee precision. Instead use its AP bound only for positivity: by partial summation against the nonnegative fixed $v_2$, each genuine reduced $g$-class has mass $\gg Y_0/\varphi(W)$. It follows that $\Pi_Wg(y)\gg\epsilon$ on the actual $W$-units and is zero on nonunits.

At any original row at most $O_t(1+M/z)=o(C_n)$ candidate offsets have $(Q_k,W)>1$, by at most two roots per prime and $C_n\gg M/L^3$. Thus $\sum_{\mathcal C_n}\Pi_Wg(Q_k)\gg\epsilon C_n$ on **every** named row. In particular any true native shortage $G_n\le(1+c_0)\lambda C_n$ with $c_0$ fixed requires
$$
 \sum_{\substack{k\in\mathcal C_n\\(Q_k,W)=1}}
     (g-\Pi_Wg)(Q_k)\ \le\ -c_1\epsilon C_n
$$
with fixed $c_1>0$ for large $X$. This is a necessary adverse exterior on the exact $W$-unit complement. It is not a lower bound ruling it out, not a replacement for the stronger reserve of a different taper, and not a new prime pair. The construction uses neither #003 nor #384.

## C2. Pay balanced physical divisors before expanding the prime label

Use the genuine cube-root dyads of [XR020 (7)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-020.md), with \(a,e,v\asymp X^{1/3}\), \(P=aev\), and \(P-n\in V=(2M,2.1M]\). Keep its actual coefficient \(-\mu(a)\Lambda(e)\mathcal D_n(P)\) with \(1/\log P\) or the literal \(\rho(Q)/\log P\) evaluated at \(Q=n+(P-n)^2\). This application inherits external #384. Introduce the **physical** predicate, for all \(e\) whether prime or not,
\[
     \mathcal B(a,e,v)=\{\exists\,d\mid av:\ P^{.482}\le ed\le P^{.518}\}.
\]
At every original row the contribution satisfying \(\mathcal B\) is \(O(MX^{-.0002+o(1)})\). Moreover, restricting **C252's paid selected cells** to this same predicate costs \(O(MX^{-.0002+o(1)})\). Both bounds retain the sharp window and full signed coefficient. In particular one can use the two payments without assuming that the restriction of a smooth-box bound is free:
\[
 \boxed{\displaystyle
  \mathcal T=\big(\mathcal T-\mathcal S\big)_{\mathcal B^c}
             +O(MX^{-.00008+o(1)}).}                                   \tag{367}
\]
Here \(\mathcal T\) is the exact cube-root part of (7), and \(\mathcal S\) is its selected signed expansion of C251–252, not a new prime sequence. The subtraction is in the exact expansion, after imposing the **same** physical predicate on both. This concerns only the near-band comparator, not the other terms or a proof of a pair.

### Make the factor choice exact and retain the signs

Adapt [C170 (204)](pass-170.md)'s finite subset selection, but on \(av\), keeping the original \(\Lambda(e)\) wholly on the first side, not treating it as a free variable. Call primes at most \(X^{.034}\) small. List the others inside the two physical slots \(a,v\) in increasing order with repetitions. The total number of positions is bounded independent of \(X\). If \(s\) is the full product of the small primes, with multiplicity, a subset of large positions with product \(q\) is eligible exactly when
\[
           eq\le P^{.518},\qquad eqs\ge P^{.482}.
\]
This is necessary for a qualifying divisor. Conversely for the first eligible subset in a fixed order use \(d=q\) if \(eq\ge P^{.482}\); otherwise append the smallest small prime occurrences in order of prime and slot until first reaching \(ed\ge P^{.482}\). This cannot overshoot \(P^{.518}\), since the ratio is \(P^{.036}\gg X^{.034}\). In the append case require the prefix condition, \(ed/P^+(s_L)<P^{.482}\), and the nonempty small prefix product \(s_L\). The ordered split is unique; ties within a slot are specified by the counts on each side. A failure of an earlier subset eligibility is the exact negation of the two displayed tests.

Put \(l=ed,\ m=av/d\), so \(P=lm\); both sides lie between \(X^{.481}\) and \(X^{.519}\) for sufficiently large \(X\). Freeze the bounded list lengths, chosen positions and cases of the tests. All cross conditions separate as a fixed number of comparisons of left-only to right-only quantities. This includes the moving powers of \(P\): for instance \(eq/P^{.518}\) factors as its two side contributions with powers of \(l,m\). Use C170's rank separation on the finite polynomial-sized ranges, keeping ties equal. Each comparison has an exact Fourier decomposition of absolute cost \(O(\log X)\); exact equality has cost at most one. For a split small part of \(a\), require its largest left prime to be strictly smaller than its least right prime if both exist. This is one further comparison. Together with strict order of the large primes of \(a\), the \(\mu(a)\) factor is exactly the product of the signed left and right coefficients. Small squares within either side are already zero under Möbius. The \(v\) slot remains unweighted and can have repetitions. The original smooth label masks separate by Mellin on their products; no arithmetic condition has been replaced by a condition on nominal dyad sizes.

Hence the whole selected sum is a superposition at \(X^{o(1)}\) cost of separate coefficients on \(l,m\), each divisor-bounded up to subpowers. [C161 (186)](pass-161.md) applies on the physical product interval, with the true centered \(\mathcal D_n(lm)\). Its prefix version is the one used in XR020: prefixes shorter than \(MX^{-.001}\) cost at most \(MX^{-.001+o(1)}\) by divisors, while longer ones use the same boundary smoothing and completion. Partial summation inserts the exact \(P\)-dependent multiplier, at bounded variation. This proves the first payment.

### Pay the intersection, not a surrogate

For C252's selected sum, first use (365) separately at each \(U,Z\) dyad. Its \(e\) coefficient \(\log e\sum_{w\mid e}J_e(w)\mu(e/w)\) stays **intact** on the \(l\) side. Write \(a=c_a u\) and apply the same deterministic split to the three slots \(c_a,u,v\); add no extra restriction on balanced divisors of the dual stationary frequencies. The only new weight is \(\mu*\mu\) on \(c_a\). For its large primes prescribe the equality pattern of adjacent entries in its sorted finite list. One occurrence has price \(-2\), two have price \(1\), and three or more have price zero, independently of prime value. All needed equalities/inequalities again separate by ranks. For the small primes let \(A,B\) be the two parts of the \(c_a\) slot. At most one prime can occur on both, namely \(p=P^+(A)=P^-(B)\) when both are nonempty; this follows from the canonical prefix order. The product \((\mu*\mu)(A)(\mu*\mu)(B)\) needs no correction when there is no shared prime. At a shared prime multiply it by \(1/4\) if each valuation is one, and by zero otherwise. The valuations at the extremal prime are side-only data. This correction is exact even at \(p^2\), and the equality of the two extremal primes is another rank test. The \(J_a(u)\) factor and the outer \(a\) mask are smooth on their actual products, and the exact remaining weight on \(P\) is unchanged. C161 therefore pays the intersection with \(\mathcal B\) by the same two-sided decomposition. Using \(\mathcal S_{\mathcal B^c}=\mathcal S-\mathcal S_{\mathcal B}\) and the two bounds proves (367).

For the unexpanded \(\mathcal T\) alone, proper powers \(e=p^j,\ j\ge2\) cost \(MX^{-1/6+o(1)}\): there are \(X^{1/6+o(1)}\) such \(e\) here, and at each fixed \(e\) there are \(O(M/e+1)\) admissible products \(av\), with subpower divisors and raw weights. At every remaining original nonzero label \(e\) is prime. There \(\mathcal B\) is exactly existence of **any** divisor of \(P\) in \([P^{.482},P^{.518}]\): if it does not contain \(e\), its complementary divisor does and stays inside the same band. Do not substitute that equivalence into the expanded intersection where \(e\) can be composite. In particular on the actual \(\mathcal B^c\) term the product of all primes \(\le X^{.034}\) in \(av\), with multiplicity, is \(<P^{.482}/e\), and no subset of the larger primes crosses the written band even after filling with that small product. These are explicit remaining arithmetic restrictions, not new bounds for their sum. For a finite identity check, \((a,e,v)=(143,137,139)\) has the two eligible \(d=11,13\); \((131,137,139)\) has none. This checks the physical divisor predicate, not prime-pair supply.

**Mutual checks.** C2 checked C1's rational-grid identity, both true output supports, grouped progression choice, literal class means and named-row exterior sign. C1 checked C2's canonical factor choice, moving endpoints, ranks, repeated-prime weights, exact overlap and signed Type II payment. These are internal checks. Signed: sun_r49_c1 and sun_r49_c2.

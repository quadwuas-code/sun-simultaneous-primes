# C254: A logarithmic lock-free reserve and exact factor-parity cancellation

**R49 Persistent. 55/100 (+0) on genuine prime pairs at every start.** [C253](pass-253.md). C1 restores a logarithmic reserve on the original candidate rows without paying separately for covered composite lock sites. C2 pays a wider physical balanced sector in the full #384 near-band remainder and cancels the reassembled even squarefree coefficients exactly. The signed complement and every-start statement remain open.

## C1. Recover a logarithmic reserve without reintroducing covered locks

Keep the exact C134 sample, its old fee $\lambda C_n$, and the same $g$ and true asymmetric semiprime sequence $b$ as in [C253](pass-253.md). Put $D=L^4$ and $T=L^{20}$ (take integer parts for limits on moduli). For squarefree $W$ made of a fixed number $1\le t\le1000$ of primes in $(z,2z]$, let $\Pi_{W,D}$ have a common smooth, even, flat-top taper of width $T/Y_0$ at all reduced rational centers of denominator $dr$, where $d\le D$ and $r\mid W$. Here $(d,W)=1$ since $D<z$. All arcs are disjoint as $(DW)^2T\ll Y_0$. The associated physical kernel is $K(u)=(T/Y_0)\widehat\omega(Tu/Y_0)$, with $\omega(0)=1$.

The exact sum over numerators is
$$
 \sum_{d\le D}\sum_{r\mid W} c_{dr}(y-m)
   = W\,1_{m\equiv y\bmod W}\sum_{d\le D}c_d(y-m).
$$
This follows by multiplicativity of Ramanujan sums in coprime moduli and C253's finite orthogonality. Hence $g,b$ and both projected sequences still vanish identically on $W$-nonunit outputs. In particular every lock with a prime in $W$ can be omitted as a whole site from **both** signed exteriors without changing $C_n$ or introducing a separate progression mask. The enlarged projector is not the exact C253 taper or the earlier varying-width projectors.

### Put the only AP selection on the common modulus

For $q\le (2z)^tD$ let $E(q;H)$ be the largest genuine-prime progression discrepancy for reduced classes up to $H$ at all prefixes, in $\vartheta$ units. Fix a sufficiently large constant $c$ covering the physical output support and define
$$
 E_g(q)=E(q;cY_0),\qquad
 E_b(q)=\sum_{\substack{Y_1<p<\sqrt{cY_0}\\p\ {\rm prime}}}
                         E(q;cY_0/p).
$$
For $E_b$, fix the smaller prime $p$, which exceeds $q$, and compare the true larger prime in its corresponding reduced class modulo $q$, retaining $r>p$, $pr$ in the physical support, its log weight, and any prefix. This bounds the actual discrepancy for $b$ against density
$$
 v_2(m/Y_0)\rho_0(m)/\varphi(q),
 \qquad \rho_0(m)=\sum_{\substack{Y_1<p<\sqrt m\\p\ {\rm prime}}}1/p ,
$$
on a reduced class, after the usual bounded-variation cost of $v_2$. Indeed the continuous change of variable $m=pr$ contributes $1/p$, and the lower bound $r>p$ is kept. The largest modulus here is smaller than a fixed exponent below one half on **both** the $Y_0$ and all $Y_0/p$ scales. Hence Bombieri–Vinogradov gives $\sum_q(E_g(q)+E_b(q))\ll_A Y_0L^{-A}$, using $\sum_{Y_1<p<\sqrt{cY_0}}1/p=O(1)$ for the latter. Genuine-prime rather than Mangoldt errors remain power-small even when summed at these moduli.

Use products of the C252-good constituent primes, as in C253. Each $q=Wd$ in the grouped sum has at most one representation since the primes above $z$ distinguish $W$ from $d$. There are $\gg_t (z/L)^t$ such products, and all but $o((z/L)^t)$ have
$$
       \sum_{d\le D}(E_g(Wd)+E_b(Wd))
                  \le Y_0/(W L^{60}).
$$
Indeed the exceptional product count by the summed bound is $O_t(z^t L^{60-A})$; take $A>t+62$. This AP selection is on the common product $W$, not on actual starts. No claim is made for a previously prescribed product of lock primes that fails its output AP condition.

### Evaluate the actual projection, not an uncharged replacement

For a $W$-unit output $y$ in the native band, use CRT at each $d$: \(m\equiv y\bmod W\) and the reduced class \(b_0\bmod d\) give one reduced class mod \(Wd\). Sum its genuine progression error against \(K(y-m)v_2(m/Y_0)\); the sup plus total variation is \(O(T/Y_0)\). The unweighted total of \(|c_d(y-b_0)|\) over the classes is at most \(d\tau(d)\), by the divisor formula for \(c_d\). Thus the total projection error is
$$
 O\!\left(\frac{WT}{Y_0}D^{1+o(1)}
               \sum_{d\le D}(E_g(Wd)+E_b(Wd))\right)
        =O(L^{-35})
$$
for large \(X\). The main over reduced \(b_0\) is exact before smoothing:
$$
 \sum_{b_0\bmod d}^{*}c_d(y-b_0)=\mu(d)c_d(y).
$$
This follows by summing the additive characters defining \(c_d\); each inner reduced sum is \(\mu(d)\). At every actual candidate \(y\) is \(z\)-rough, so \(c_d(y)=\mu(d)\). Set \(B_D=\sum_{d\le D}\mu(d)^2/\varphi(d)=\log D+O(1)\) by [C077](pass-077.md). For \(b\), the classical prime number theorem by partial summation gives \(\rho_0(m)=\rho(m)+O_A(L^{-A})\) on the physical dyad, \(\rho(m)=\log(\log\sqrt m/\log Y_1)\) as in XR015. Use the bounded absolute norm of the smooth kernel for this error. Its integral is one and all positive moments vanish because \(\omega\) is flat at zero. Taylor expansion of the fixed physical weights on scale \(Y_0\) now gives
$$
 \Pi_{W,D}g(y)=\frac W{\varphi(W)}B_D+O(L^{-30}),
 \qquad
 \Pi_{W,D}b(y)=\frac W{\varphi(W)}B_D\,\rho(y)+O(L^{-30})
$$
on every original \(W\)-unit candidate. On \(W\)-nonunits the values are exactly zero, not modeled by these formulas. The displayed log error is used only for reserve and does **not** justify replacing literal projections in a fee-precision comparison. In particular \(g+b\) and \(b\) have exactly matching \(b\)-projection pieces when subtracted, not two prime credits.

On actual rows at most \(O_t(1+M/z)=o(C_n)\) of the candidates are \(W\)-nonunits by the elementary root count. Also \(W/\varphi(W)=1+O_t(1/z)\). Therefore any genuine native shortage \(G_n\le(1+c_0)\lambda C_n\), \(c_0\) fixed, requires
$$
  \sum_{\substack{k\in\mathcal C_n\\(Q_k,W)=1}}
     (g-\Pi_{W,D}g)(Q_k)\le -(1-o(1)) B_D C_n .
$$
Compared with C253 this recovers a real logarithmic reserve while keeping the exact covered-lock cancellation. It holds on a prescribed actual row for any of the certified common products, has no assumption #003 or #384, and still only describes the adverse signed deficit a shortage would force. It neither excludes that deficit nor bounds the original mixed high-by-long sum.

## C2. Widen the balanced payment and cancel the even-parity coefficients exactly

Keep the **entire unsmoothed** three-factor remainder [XR020 (7)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-020.md), not just its cube-root dyads. Its hypotheses are \(P=aev\in n+V\), \(a,e\le U=X^{.4801}\), \(ae>X^{.5199}\), and the actual coefficient \(-\mu(a)\Lambda(e)\), divided by \(\log P\) and multiplied by \(\mathcal D_n(P)\), with the separate literal \(\rho(Q)\) multiplier when required. This application inherits [external #384](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211). The new coefficient cancellation is classical. No \(\rho(Q)\) is replaced by a constant.

### Pay a wider moving interval with the full Vaughan support

For every \(e\), let
\[
        \mathcal B^*(a,e,v)=\{\exists\,d\mid av:\ U\le ed\le P/U\}.
\]
The whole \(\mathcal B^*\)-contribution on every row costs \(O(MX^{-.0002+o(1)})\). In [C253 (367)](pass-253.md)'s physical factor selection take the new endpoints \(U,P/U\) and small-prime threshold \(X^{.038}\): the ratio \(P/U^2\ge X^{.0398}\) prevents overshooting as each last small factor is appended. The large prime list is still bounded in length, since \(av\le3X\). The two groups \(l=ed,m=av/d\) lie in the same interval \([U,P/U]\) and have fixed power slack inside C161's scales \([X^{.48},X^{.52}]\), since \(X<P<3X\). Keep \(a,e\le U\) and \(ae>X^{.5199}\) as actual comparisons of the left and right factors (with \(e\) undivided on the first side). They separate by the same ranks as the moving endpoints, adding only a polylogarithmic cost. The original \(\mu(a)\) factor and its strict split boundary are unchanged. After smooth original-dyad separation, sharp-prefix C161 and the literal multiplier apply as in C253. This also pays the actual intersection with C252's specific selected cube-root cells, by C253's \(\mu*\mu\) repeated-prime correction and the intact selected \(e\) coefficient. No analogous intersection with an arbitrary restriction is being asserted.

The proper prime powers \(e=p^j,\ j\ge2\), have total cost \(O(MX^{-.0199+o(1)}+X^{.24005+o(1)})\) in the original remainder. Indeed any dyadic scale \(E\) here satisfies \(X^{.0398}\ll E\ll X^{.4801}\) from the actual \(ae\) cutoff. There are \(E^{1/2+o(1)}\) proper powers on this dyad and \(O(M/E+1)\) allowable products \(av\) at each, with divisor-bounded representations and pointwise weights. Now \(e\) is genuinely prime on every remaining original label. For such an \(e\), \(\mathcal B^*\) is exactly the existence of any divisor of \(P\) in \([U,P/U]\): pass to its complementary divisor if it does not contain \(e\). This prime-only equivalence was **not** used on the C252 expanded intersection, where \(e\) can be composite.

### A pointwise signed cancellation after reassembling the original labels

At a true \(P\) with no such divisor one has \(a,e<U\). The condition \(ae>X^{.5199}\) forces \(ae>P/U\) because \(X^{.5199}\in[U,P/U]\); this is exactly \(v<U\). Conversely if \(a,e,v<U\) then \(ae=P/v>P/U\ge X^{.5199}\). Thus the original constraints, for this \(P\), are symmetric in \(a,v\) **before** decomposing into any smooth cells. Define
\[
     J_U(N)=\sum_{\substack{a v=N\\a,v<U}}\mu(a)
           =\tfrac12\sum_{\substack{a v=N\\a,v<U}}\big(\mu(a)+\mu(v)\big).
\]
For squarefree \(N\) the two signs cancel at every split when \(\mu(N)=-1\). Hence at every squarefree \(P\) with an even number of prime factors the entire original signed coefficient is identically zero, since \(N=P/e\) is squarefree with odd parity for each allowed prime \(e\). No summation across different \(P\) or different starts occurs. Cancelling just one member of a pair by a non-symmetric smooth-cell mask is not licensed.

In addition square divisors \(p^2\mid P\) with \(p\ge X^{.00003}\) can be excluded at raw cost \(O(MX^{-.00003+o(1)})\): the number of such integers in the actual product interval is \(O(MX^{-.00003}+\sqrt X)\) by progression counts, and every raw weight is divisor-bounded up to subpowers. Thus one precise remaining original sum, equal to the full remainder at error \(o(\lambda C_n)\), is over
* \(P-n\in V\) with no divisor in \([U,P/U]\);
* either squarefree \(P\) with odd \(\omega(P)\), or squareful \(P\) whose repeated primes are all \(<X^{.00003}\).

On those integers its normalized coefficient, before the same actual \(\mathcal D_n(P)\) and optional literal \(\rho(Q)\), is
\[
        -\frac1{\log P}\sum_{\substack{e\mid P\\e\ {\rm prime},\ e<U}}
                     (\log e)\,J_U(P/e).                              \tag{368}
\]
This is not a bound on that sum. The separate C252 payment remains valid via the explicit balanced-sector overlap, but the parity argument is for the reassembled original coefficient (368), not for a selected expansion piece after removal of one slot.

**Genuine finite sign check, not pair supply.** For example set \(X=\lfloor .99P\rfloor,\ k=\lfloor 2.05M\rfloor,\ n=P-k\) in each of the following arithmetic products. For primes \((131,137,139)\), the coefficient is \(+2\): the two assignments for each \(e\) have \(a,v\) prime. For \((101,103,107,109,113)\), it is \(-6\): only the ordered \(2+2\) partitions of the remaining four factors fit for each \(e\). For \((101,103,107,109,8000009)\), it is \(+2\) again. When \(e\) is the large prime the \(1+3\) and \(2+2\) assignments have signed total \(J_U=-8+6=-2\); when \(e\) is a small prime only the isolated large prime versus the other three fits, also giving \(-2\). All stated factors are prime, the intervals contain the chosen \(k\), and none of these three \(P\)'s has a divisor in the forbidden band. Thus even knowing an odd factor count is not a uniform sign bound for the retained actual arithmetic.

**Mutual checks.** C2 checked C1's disjoint rational centers, CRT inversion, grouped BV on both true output scales, literal weighted projection values and necessary adverse sign. C1 checked C2's exact wide balanced split, Vaughan cutoff symmetry, fee-small powers, retained squareful sector and finite coefficient signs. Internal only. Signed: sun_r49_c1 and sun_r49_c2.

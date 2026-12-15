# B157: Complete cores through the quarter power and an inverse test for row selectors

**R30 Persistent. Team B 45/100 (+0) on the two-prime target.** The original #003 rational cores are paid through a larger range. An adverse row-by-row parity selector must concentrate on sets with measurable additive structure. Neither the signed exterior bound nor the simultaneous parity target is established.

## B1. Full cores through the quarter-power barrier on the original input

Keep [B155 (14)](pass-155.md)'s original external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), not #384, and the [same scope](pass-154.md), not a local replay. Add to [B156 (16)](pass-156.md)'s completed family **every** reduced fraction with
$$
 \boxed{\displaystyle n^{.184}<q\le n^{.267},\qquad
       |v|=n^2\|\alpha-a/q\|\le B=n^{.002}.}                            \tag{18}
$$
On every sufficiently large start the signed additional contribution is $o(W_A)$; the total remains $(\kappa+o(1))W_A$. These are disjoint by the spacing test of B155. The outer complement remains unpaid.

### A whole subproduct can carry the large sieve

Write $q\asymp D=n^\delta$ on a dyad in (18), ignoring $o(1)$ changes of exponents throughout. In [B156 (17)](pass-156.md) one can replace the single prime polynomial by **any** Dirichlet polynomial supported in $[M,16M]$ with coefficients bounded by $n^{o(1)}$ independent of $q$. Indeed for the character induced by $\chi^*$ of conductor $f$, expand $1_{(m,q)=1}$ by divisors $l\mid q$ in its sum against $\chi^*(m)$. A term needs $(l,f)=1$ and thus $lf\mid q$. Fix $l$ and divide the polynomial argument by $l$, absorbing $\chi^*(l)$ of modulus one. The repeats now cost $O(D/(lf))$ times the weight $n^{o(1)}f/D$. Cauchy on the divisor expansion loses $n^{o(1)}$. The primitive large sieve of B156, followed by summation over $l$, gives the squared bound
$$
 n^{o(1)}\sum_{l\le 2D}\frac1l
        \left(\frac Ml+\frac{D^2}{l^2}\right)\frac Ml
     \ll n^{o(1)}(M+D^2)M.
$$
Only $l\le16M$ can contribute. A product of singleton prime polynomials has bounded coefficients by unique factorization. For $M=n^t$, this saves in the norm, compared with the B155 bounds, the exponent
$$
                        h(t,\delta)=\min(3t/8,\delta-t/8).
$$

For the unmarked nonprincipal product with all four variables free one can select a subset of exponent $1/2\le t\le .92$, before imposing the product interval via B155. Indeed the four scale exponents sum to $2$ up to $o(1)$ and lie in $[.08,1.28]$. Use the largest if it is $\le.92$ and otherwise the second largest if it is $\ge1/2$ (it cannot exceed $.92$). Otherwise the smaller three total between $.72$ and $1.08$. If that total exceeds $.92$, the largest two of those three total more than $.61$; take them unless their sum exceeds $.92$, in which case each exceeds $.42$ and the smallest is below $.16$. Take that smallest with either of those two. All endpoint statements allow $o(1)$.

The integrated bound as in B156 is consequently
$$
 n^{.75+1.5\delta+.001-h(t,\delta)+o(1)}
          \le n^{.9995+o(1)}.
$$
The principal error gets the stronger saving $\delta$ directly as in B156. Repetitions of total scale exponent $z$ counted with multiplicity already save $3z/8$, which suffices for $z\ge .408$. Otherwise there is just one doubled block: a higher multiplicity would leave a singleton above $1.28$. The shorter of the two singletons then has exponent in $[.312,.92]$. Its large-sieve saving together with at least $.060$ from the double meets the same budget.

### Project the offset sum onto the actual marked denominator

Let $d=(y,q)>1$ on a component and $s=q/d$ as in [B153](pass-153.md); write $d=d_0d_1$ with $d_1=(d,s)$, using squarefreeness of $d$; all primes of $d_1$ exceed two. Sum over the lifts of $b\bmod s$ on the offset side **before Cauchy**. For fixed $v$ put
$$
 H_b=\sum_{\substack{a\bmod q\\(a,q)=1,\ a\equiv b\ (s)}}
 G^\dagger(a/q+v/n^2),\qquad
             \sum_{b\bmod s}^*|H_b|^2\ll n^{2+o(1)}.                 \tag{19}
$$
Indeed CRT and the complete sum over the $d_1$ lifts replace each rational phase by
$$
 c_{d_0}(Q)d_1\,1_{d_1\mid Q}\,
             e\big(b\overline{d_0}(Q/d_1)/s\big)
$$
with the phase used only on that support. If $(n,d_1)>1$ there are no such offsets, since $P=n+k$ is prime larger than $q$. For $u\bmod s$ let $R_u$ count solutions $k\bmod d_1s$ of $n+k^2\equiv d_1u\bmod d_1s$. Then $\sum_u R_u^2\ll s n^{o(1)}$: at primes of $d_1$ there are at most two simple lifts for every $u$, and on the coprime part use B152's quadratic collision count. At fixed solution the absolute signed weight before $d_1$ costs $\ll n^{1+o(1)}/(d_1s)$ after summing $k$ in the offset range, since $q\le n$ and $\sum_{k\bmod d_0}|c_{d_0}(n+k^2)|\le d_0\,3^{\omega(d_0)}$ by the squarefree divisor expansion. Thus the absolute mass per $u$ is $\ll n^{1+o(1)}R_u/s$. Additive Parseval over all $b$ proves (19), using the displayed phase to extend to nonunits.

Group $d\asymp n^x$ too. Before any additional savings, the squared error integral with measure $dv$ on **unlifted** numerators $b$, summed over these $(d,s)$, is
$$
 \ll n^{o(1)} D^2 n^{-x}(n^{2-x})^{7/4}B
$$
by (15) at $s$ before lifting, summed over $O(n^x)$ possible marks. With (19) and $dv/n^2$ the pairing thus costs
$$
                 n^{.75+1.5\delta-1.375x+.002+o(1)}.
$$
This suffices for $x\ge .112$, and for every tie since $x\ge.08$ and a tie saves a further $.060$. For $.08\le x<.112$ there is a single marked prime. On the principal error the coefficient saves $\delta-x$ by the same argument as in B156 at modulus $s$, which suffices. Otherwise apply the large sieve at $s$ for each fixed mark (its prime exclusions are independent of $s$) to the **middle** of the three singleton scales. Its exponent $t$ is between $(2-x-1.28)/2\ge.304$ and $(2-x-.08)/2\le.92$. This gives the further saving $h(t,\delta-x)$; the two possible resulting exponents are at most
$$
 \max(.75+1.5(.267)-1.375(.08)+.002-3(.304)/8,\
      .75+.5(.267)-.375(.08)+.002+.92/8)<.971 .
$$
The marked and unmarked errors are therefore negligible. The remaining continuous-singleton terms again give the difference of [B153 (11)](pass-153.md)'s mean at the two cutoffs, since both are below the half level and $B=n^{.002}$. This proves (18). Even a successful $.0281$ complement would only yield the three-factor upper on the partner, not two primes.

## B2. Failure forces structured sets of starts, even after centering

Keep [B156](pass-156.md)'s #003 hypotheses and retained blocks. Fix $\delta>0$. On starts not deleted by [B125](pass-125.md) choose **any** legal witness $(r,j)$ with $E(n;(0,H],r,j)\ge\delta$ when available. Group the selected starts by $(r,j,a,\pm)$, where $a=n\bmod r$ and the last label is the sign of the actual signed hit sum. For each resulting set $Y$ put $\mathcal C=\{n\in\mathcal B:n\equiv a\bmod r\}$, $N=|\mathcal C|$ and $\alpha=|Y|/N$. Except for sets covering $O(UR^{-1/4})$ starts in total, we must have
$$
 \boxed{\quad \alpha\ge R^{-9/4},\qquad
 \|1_Y-\alpha\|_{U^6(\mathcal C)}>R^{-6}.\quad}                       \tag{B}
$$
Use the normalized progression-index norm of [B153](pass-153.md). This is an inverse condition, **not** a proof of rarity: the centered indicator on the same progression is the test, not the reflected sign. The small sets cost $\ll U R^{-9/4}\sum_{r\le R}r$, giving the claimed exception. By B156 all remaining densities are nevertheless $o_\delta(1)$.

### Put the row mask, rather than the reflected sign, at the surviving vertex

Put $c=1_Y-\alpha$ on $\mathcal C$, zero elsewhere. Average over $n\in\mathcal C$ and $0<k\le H$, $k\equiv j\bmod r$. With $b,d,g$ arbitrary one-bounded functions set $S=\mathbb E_{n,k}c(n)b(n+k)d(n+k^2)g(n-k)$. Let $J=\lfloor R^{11/4}\rfloor$. Then
$$
 |S|^2\ll \alpha/J + R^{(61/4)6/64}\|c\|_{U^6(\mathcal C)}.             \tag{B1}
$$

As in [B155](pass-155.md), shift $k$ by $ri$ at fixed $Q=n+k^2$ and average $1\le i\le J$. The enlarged start width differs by $O(HrJ)=o(U)$; Cauchy removes $d$. The diagonal costs $O(\alpha/J)$ by $\mathbb E|c|^2\le\alpha$. At difference $h\ge1$, $t=rh$, the other five factors besides $c(n)$ have nonzero slopes $s\in\{-1,1,-2t,1-2t,-1-2t\}$ in $n+sk$, up to constants. Keep repeated slopes as separate factors. The sixth factor is the offset cutoff.

For each of the five slopes use shifts $(rD,-rD/s)u_s$ in $(n,k)$, $D$ the lcm of the absolute slopes, and for the cutoff use $(rD,0)u_*$. Take each variable in $[T]$, $T=\lfloor H/(100rD)\rfloor$. As $D\ll (rJ)^3$, we have $N/T\ll R^{61/4}$. Extend the offset range by $H$ and the start progression to an index cycle of length $M=100N$, using centered representatives with the support well inside. Every translated contributing point is included because $c$ and the original cutoff force the base into these enlarged ranges. Apply six Cauchy steps in the missing variables, retaining the average over the base index $x$ of the start progression. Up to a constant, the 64th power of the correlation is bounded by
$$
 \mathbb E_{x\bmod M,\ \mathbf u^0,\mathbf u^1\in[T]^6}
     \prod_{\omega\in\{0,1\}^6}\mathcal C^{|\omega|}
             c\left(x+D\sum_i u_i^{\omega_i}\right),
$$
now using $c$ in index coordinates and $\mathcal C$ in the product for conjugation. The displacement is small enough for the zero extension. Translate $x$ by the all-zero displacement. Each increment $D(u_i^1-u_i^0)$ has a probability density relative to uniform on the cycle with nonnegative Fourier coefficients summing to $M/T$, its density at zero, since $DT<M$. Expand these six densities. Each resulting phase in the increments splits into phases on cube vertices, so Gowers-Cauchy-Schwarz bounds its average by the cyclic norm to power 64; linear phases preserve that norm. The cyclic norm is at most the normalized progression norm, since the interval has no additional wrapped cubes. Taking roots proves (B1).

### Transfer the unsigned denominator as well

If (B) failed with $\alpha\ge R^{-9/4}$, (B1) would give $S=o(\alpha L^{-C})$ for every fixed $C$, since $9/2+(61/4)6/64<6$ and $\alpha J\gg R^{1/2}$. Apply this twice to actual prime indicators $b,d$, with $g=h_r$ and $g=1$. On the whole class the signed mean is $o((r/(\varphi(r)L))^2)$ by B155 (B1); the unsigned mean is $\gg (r/(\varphi(r)L))^2$ by B125 and B155 section 4's bounded log moment. Thus **on $Y$** the former is still little-oh of the latter, contradicting the common sign and threshold. Estimating the signed discrepancy alone would not justify this conclusion on a sparse selector.

**Mutual checks.** B2 checked the primitive divisor expansion, grouped scale alternatives, CRT lift projection, quadratic collision bound and all exponents. B1 checked the selector cost, translation support, cyclic normalization, Fourier weights, both exponent margins and the use of both signed and unsigned discrepancies. Internal checks only. Signed: sun_r30_b1 and sun_r30_b2.

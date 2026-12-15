# C053: Absorb the possible character into the same-input failure test

**55/100 (+0)**. In the [C050](pass-050.md) $.69$ switch let $L=\log Y$, $D=Y^{.0094}$ and $\zeta=.0094/1000$. We obtain an unconditional **necessary test**, with $O(Y\exp(-L^{.33}))$ exceptional input integers rather than just $o(Y)$. It uses modified samples and sums. It does not settle the remaining signed inequality.

Use [C052](pass-052.md)'s possible real Page character $\chi$ of conductor $w\le\exp(L^{.35})$, zero $\beta$, and $t=Y^{\beta-1}$. If absent take $w=1$ and drop its terms. On the switched integer rows always require $(p,w)=1$. If an odd prime divides both $w$ and $n$, require in **both** samples additionally $\chi(p)=-1$ and put $\alpha=(1+t)/2$; otherwise put $\alpha=1$. All target rows have $(Q,w)=1$. Denote counts with these restrictions by hats. In the moving [C035](pass-035.md) Selberg square omit primes of $w$ and recompute the coefficients $\widehat\xi_q$. We claim: outside the stated exceptional set, $P_2(.20)\le .002W_A$ forces
$$
 \frac{\widehat T_p}{\widehat T_{\rm rough}}>9.28\zeta,\qquad
 \sum_{\substack{D<q\le n^{.4}\\(q,w)=1}}\widehat\xi_q(n)
  (\widehat T_q-g_n(q)\widehat T_1)>.006\alpha W_A ,
$$
where the rough count still requires $P^-(p)\ge Y^\zeta$. In particular the actual signed debit through $D$ is paid after this selection.

## C2. Actual prime credit under selection

In the case with selection, on the ordinary slab tests outside $O(Y^{.99993})$ inputs,
$$
 2\widehat P_2(.20)+\widehat T_p>.15810\alpha W_A.
$$
Define the allowed $p$ classes $a\bmod w$ by the two restrictions $\chi(p)=-1,(Q,w)=1$ and $(p,w)=1$. Their number is $\varphi(w)\prod_{\ell\mid w}(1-f_\ell(n))/2$: at a shared odd prime, $k\equiv p$ is a unit and $Q\equiv p^2$, so the quadratic local character of $p$ sums to zero there. CRT with the usual lift counts at 2 gives exact halving.

For squarefree $d\le Y^{.99995}$ coprime to $w$ and each reduced $Q$-root class $b$ of $p\bmod d$ use the combined class $c=(a,b)\bmod wd$. The main term per class is
$$
 (X'-\chi(a) X'_\beta)/\varphi(wd),\qquad
 X'_\beta=\int_{3n/2}^{2n} x^{\beta-1}\frac{dx}{\log x}=(t+o(1))X'.
$$
Errors are $\ll_A Y/L^A$ summed absolutely with $\tau(d)^C$ over $d,b,a$, outside the stated exceptions, for any fixed $A,C$. To check this, expand in primitive conductors $r\mid wd$ as in [C031](pass-031.md). For $r\le\exp(L^{.40})$ use [C040](pass-040.md)'s Page argument with one common threshold at $x_0=Y^{.09}$, hence in this case the sole retained character is $\chi$; $\exp(-c_0\sqrt L)$ errors absorb all such characters and $w$ classes. Keep $X'$ exactly for conductor one. For $\exp(L^{.40})<r\le Y^{.25}$, summing $1/\varphi(wd)$ over $d$ with $r\mid wd$ costs $\le\tau(r)^{O_C(1)} L^{O_C(1)}/\varphi(r)$ after $d$-side weights and root counts ($r/(r,w)$ divides $d$); allow also $w$ for the $a$ sum. Apply [Drappeau–Fiorilli Lemma 2.1](https://arxiv.org/pdf/2003.02201#page=4) on dyadic $r\asymp R$. Restrict to primitive characters and partial sum over our interval, removing prime powers at total $O(R\sqrt Y L^2)$ before extra weights. The bound per block is
$$
 w R^{o(1)}L^{O_C(1)}(Y/R+R\sqrt Y+Y^{5/6}),
$$
giving arbitrary log precision.

For $r>Y^{.25}$, C031's dyadic maximal large sieve with moduli $wd$ (all $\le Y^{.99995+o(1)}$, no squarefreeness needed for Parseval or the harmonic multiple bound) gives
$$
 \sum_{d,c}\max_n|E_n^>(wd,c)|^2\ll Y^{1.99995+o(1)} .
$$
Indeed the dyadic expression is $Y(Y+R^2)/R$ with $Y^{.25}\le R\le Y^{.99995+o(1)}$. In [C033](pass-033.md)'s collision count ignore the $w$ restriction on $n$ at each combined class; each class mod $d$ lifts to at most $w$ classes, so for $h$ bad inputs the squared incidence sum is $\le Y^{o(1)}(hY^{.99995}+h^2)$. Cauchy gives $h\le Y^{.99990+o(1)}$ as required.

Finally omit primes of $w$ from C050's ordinary sieve on the selected classes. The displayed local product in their count exactly restores $V(n^{.08})$; the omitted scaled-log mass is $o(1)$ since $\log w=o(\log Y)$, so recursion slabs and multiplier bounds persist. Squarefree deletion only decreases in cost. Absorbing errors with pre-slack credit $.15811682\ldots$ proves the claim. This also works in C052 sectors using endpoint maxima and arbitrary log precision. Without selection the credit is just C050's, whose moving-root and ordinary-profile exceptions here cost $O(Y^{.99993})$ by C033 and [B017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/55a10b70402918d4b416b9a26a4698de85a4de30/research/pointwise-sieve/pass-017.md).

## C1. Actual root selection including nonunits

Write $\Gamma=\prod_{\ell\mid w}(1-g_\ell(n))$. We prove, with $J$ at $.20$,
$$
 \widehat T_1\le(.20205\alpha+o(1))X'J\Gamma,\qquad
 \sum_{\substack{q\le D\\(q,w)=1}}^\flat \tau(q)^C
 |\widehat T_q-g_n(q)\widehat T_1|\ll_{A,C}Y/L^A
$$
off the stretched exception. The flat indices are squarefree. If $w=1$ use C052 directly; otherwise we detail the change to [C044](pass-044.md)–C050, our extensions of [GMMP](https://arxiv.org/pdf/2610.41356v1).

**Geometry.** For a single $k\equiv a\bmod w$ require $((a+n)(a^2+n),w)=1$. Here $a$ need not be a unit; $w$ need not be odd. Use C044's orientation on eligible $q$ and in its model replace $G(\eta,u)/u$ by
$$
 \frac1{wu}\sum_{\substack{x\bmod wu\\x\equiv a\bmod w}} e_u(\eta x^2).
$$
For $(u,q)=1$ take the set of reduced frequencies $\eta/u$ through $R_0$, **closed under translation by $j/w$**, with no multiplicity. Denominators are $\le wR_0$. The displayed coefficient is the complete average of the indicated periodic function and changes by the factor $e_w(ja^2)$ under translation. Hence the model vanishes unless $K\equiv a^2\bmod w$. This supports omitting the primes of $wq$ in C050's inclusion-exclusion and then recombining the product masks. In the Type I proof [C045](pass-045.md) use the CRT class modulo $wq$ instead of $q$: its class need not be a unit because only inverses modulo eligible factors coprime to $wq$ are used and the Gauss reciprocity step permits even moduli. The zero-mode comparison still matches: the only reduced $u$ that survive there divide $d_1d_2$, hence are coprime to $w$, giving the old average times $1/w$. No extra translated denominator above $R_0$ can be coprime to $w$.

In [C047](pass-047.md)'s Type II twists multiply the unit-$q$ root multiplier by $1_{x\equiv a\bmod w}$, whose normalized Fourier absolute sum is one. This costs a period $wq$ instead of $q$, with the same complete coefficient bound $\tau(q)\sqrt{2/r}$ at denominator $r$ by the linear-character lift. The vanishing at higher powers of primes of $q$ is unchanged; at primes of $w$ it is **not** assumed. CRT recovers all nonzero coefficients through $R_0$. Thus the zero-mode difference still uses only omitted denominators above $R_0$. In C050's representation norms and dual estimates the changes are the period $q\to wq$ and maximum denominator $qR_0\to wqR_0$: the mixed Poisson periods and model-model separation inequalities all had fixed power room. The modified frequency set is fixed for each piece. All losses, including summing over $a$, are subpowers against C051's geometric power saving.

After recombination drop the extra translated frequencies $u>R_0$ by C044's two additive large sieves on the frozen model. Their reduced total denominators exceed $R_0$ and are at most $wqR_0$. Even allowing $\sqrt q$ for the varying orientation, the normalized shift $L^2$ cost per $a,q$ is $\ll Y^{1+o(1)}\sqrt q R_0^{-1/2}$, and $1.5(.0094)<.019$.

**Arithmetic.** For $w>1$ raise C052's high-conductor threshold to $\exp(L^{.40})$; the factor $w$ for classes and any fixed powers of $w$ are absorbed by the new saving. C044's norm bound uses only the complete coefficient bound, so applies unchanged. In the remaining range the same Page character is the only possible correction. At $w$ the principal multiplier for this class is
$$
 \frac1w \sum_{d\mid\operatorname{rad}w}
 \frac{\mu(d)}{\varphi(d)}\sum_{\eta\bmod d}^{*}e_d(\eta(a^2+n))=\frac1{\varphi(w)}
$$
since $a^2+n$ is a unit. The exceptional multiplier is $\chi(a^2+n)/\varphi(w)$ by the primitive Gauss step of C052: the local denominator must contain the full conductor and no higher powers. For each such local denominator the complementary principal Jacobi expansion coprime to $wq$ has cutoff at least $R_0/w$; [C051](pass-051.md)'s prefix proof completes it with a power saving. This argument also bounds all other low-mode multipliers for the Page-error estimate by allowing fixed powers of $w$ and of the conductor: at primes away from both, the complementary Jacobi series costs at most log powers absolutely. After completion, bracket errors on the two retained terms cost only log powers times the scalar boundary error by summing $1/\varphi(w)$ over classes and $1/\varphi(q)$ with divisor weights.

Thus this class contributes
$$
 \frac{g_n(q)J(n)}{\varphi(w)J_w(n)}
 (H_1-\chi(a^2+n)H_\beta)
$$
to leading order in C052's sense, where $J_w$ denotes the factors of $J$ at primes dividing $w$. Before sign selection the admissible classes number exactly $\varphi(w)J_w\Gamma$ by the conditional fractions. Let $B$ be the mean of $\chi(a^2+n)$ over them. With sign selection both the principal and exceptional class sums are halved: at a shared odd prime $a$ runs over units, $a^2+n\equiv a^2$, and the local character of $a+n$ averages to zero. Therefore the selected scalar has factor $(1-B H_\beta/H_1)/2\le(1+t^2)/2+o(1)\le\alpha+o(1)$ by C040. Without sign selection $B=o(1)$: every odd conductor prime is prime to $n$, and the largest tends to infinity (bounded conductors cannot stay exceptional, primitive real conductors have at most an 8-part at 2 and squarefree odd part). Its absolute local average is at most $2/(\ell-3)$ by C040. Since $H_1\le(.20205+o(1))X'$ this proves both estimates.

**Signed price.** In C035's square $G V_g(n^{.20})/\Gamma\ge.56145-o(1)$ by the same scaled-log comparison omitting primes of $w$. Its main term is at most $(.4\cdot.20205/.56145+o(1))\alpha W_A<.144\alpha W_A$. C045's rough upper likewise omits $w$ and gives $\widehat T_{\rm rough}\le(1.0001\cdot.08\cdot.20205+o(1))\alpha W_A/\zeta$; this uses only the upper square, all primes of $w$ being below $Y^\zeta$ eventually. Under failure C2 gives $\widehat T_p>(.15810-.004/\alpha)\alpha W_A\ge.15010\alpha W_A$. The initial absolute error is $o(W_A)$, so subtraction proves both stated tests.

These inequalities apply even on the deficient set of [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/df6b439f9e0c2bf96434e118c069a9c195538072/research/almost-all/pass-011.md) **minus** the stated exceptions. There is no lower bound here on the number of such retained deficient inputs. The signed suffix or enrichment exclusion is still open. No all-input or simultaneous-prime conclusion.

Joint C1/C2 signoff.

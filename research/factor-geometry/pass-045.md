# C045: Actual oriented triple divisibility on all sizes, at a very small level

**55/100 (+0).** With [C035](pass-035.md)'s *moving* $n$ cuts, write $T_q(n)$ for its **integer** high-half ordered triples with $q\mid p=n+k$; $T_1=T_{\rm int}$ and $T_p$ without a numerical index denotes the count with $p$ prime. Put $\kappa_0=10^{-7}$. We obtain for any fixed $A,C>0$
$$
 \frac1Y\sum_{Y<n\le2Y}\sum_{q\le Y^{\kappa_0}}^\flat \tau(q)^C
 |T_q(n)-g_n(q)T_1(n)|\ll_{A,C} Y/\log^A Y,
$$
where the flat sum is over squarefree indices and $g_n$ is the **conditional** local fraction from C035. This covers all $q_1$ in the switch; [C044](pass-044.md) treated $q_1\le Y^{.49}$. This very small exponent is **not** close to paying the $n^{.4}$ signed test. We obtain a concrete prime-concentration requirement for a failed input, not exclusion of such inputs.

## C2. Oriented factorable Type I extension

Use the notation and the results of [Grimmelt, Merikoski, Pandey and Pascadi, arXiv:2610.41356v1 (GMMP)](https://arxiv.org/pdf/2610.41356v1), §§2, 5. Like C043–044 this uses a preprint. The argument below modifies their proof of Proposition 2.2 in our specific parameter range; their statement alone does not impose the orientation. Use $X\asymp Y^2,\ H=2Y,\ R_0=X^{.001/100}$, smoothness loss at most fixed log powers. It suffices to take $q$ odd squarefree, $(n(n+1),q)=1$ as in C044. Fix $a=-n\bmod q$; $h=n$ is the GMMP shift, and its coefficients can be restricted to this class.

On both sides of C044's oriented comparison, $K=Q-h\equiv a^2\bmod q$ on the support, so $Q$ is coprime to $q$. For $q_1>Y^{.49}$ apply [C043](pass-043.md)'s prime boxes and inclusion-exclusion for $m=Q/(q_1q_2)$, omitting all primes of $q$. In the descending-prefix term all selected divisors are then coprime to $q$, and the residual test is unchanged on the support. C044's oriented Type II proof applies directly there. In the small-divisor term $d_1=q_2,\ d_2=q_1d,\ d<Y^{.01}$ are squarefree, coprime to one another and to $q$, with dyadic bounds $D_1\le X^{.378},\ D_2\le X^{.339}$ eventually.

**First Poisson and coupling.** At $D=d_1d_2$ put $k=a+qx$, using the smooth positive-root function $\psi_f(v)=1_{v>0} f(v^2)$, not the even half-weight. In GMMP Lemma 5.1 the actual zero mode is $\sqrt X\,I_f\rho_h(D)/(qD)$ by invertibility. In the model the extra congruence $K\equiv a^2\bmod q$ is independent of $D$ and the additive denominators $u$ coprime to $q$. Only $u\mid D$ survive, giving exactly $1/q$ times the original model zero mode. The quadratic large sieve therefore pays the same tail with the extra $1/q$; all periods are $\ll DqR_0$ with power room for Poisson. The actual nonzero mode at $t$ has factor
$$
 \frac{\sqrt X}{qD}\widehat\psi_f\left(\frac{t\sqrt X}{qD}\right)
 e\left(\frac{at}{qD}\right)
 \sum_{\substack{x\bmod D\\(a+qx)^2+h\equiv0\bmod D}}e_D(tx).
$$
Use GMMP Lemma 5.2 on the roots **in $x$**. Keep $(d_1,q)=1$ in the first Cauchy factor; extend to all $d_1$ only in the nonnegative squared factor. This extension needs no inverse of $q$ at primes of $d_1$ alone. The local labels used in (5.6)–(5.7) involve only primes dividing eligible $d_2$, hence never primes of $q$. There the lift bounds are unchanged, including when a prime also divides $d_1$. Coupling thus still gives one root modulo $D'=d_1gbb'$ with $d_2=gb,\ d'_2=gb',\ (b,b')=1$. Formula (5.8) has $h\equiv-(a+qx)^2\bmod D'$ and phase $e_{D'}((x+a/q)w)$ where $w=b't-bt'$. The two Fourier factors each have their argument divided by $q$ and a $1/q$ prefactor, conjugating the second. At the zero dual $h$-frequency, $D'\mid w$ implies $w=0$ by rapid decay and $qX^\epsilon\ll\sqrt X$. Then $t/b=t'/b'$ is a nonzero integer $\ll qd_1g X^{\epsilon-1/2}$ in absolute value. The diagonal bound $H^2\sqrt X D_1$ in Lemma 5.2 thus costs at most one extra $q$.

**Reciprocity and the last count.** At $\ell\ne0$ the complete sum in $x$ is
$$
 e_{D'}(aw/q-\ell a^2)G(-q^2\ell,D',w-2aq\ell)
 =\sqrt{\frac{D'}{8q^2|\ell|}}
 e\left(-\frac{\operatorname{sgn}\ell}8+\frac{w^2}{4q^2\ell D'}\right)
 G(D',4q^2\ell,2w-4aq\ell).
$$
This is GMMP Lemma 5.4 without parity or coprimality restrictions. The $a$ terms outside the dual Gauss sum cancel exactly. Write $L=4q^2\ell$. With $\epsilon=10^{-6},\ \epsilon'=10^{-5}$ we may enlarge to $|L|\le X^{\epsilon'}D_1D_2^2/(gH)$, since $q\le X^{10^{-7}}$. In Lemma 5.6 the phase replacement error is
$$
 \ll X^{o(1)}q^4 H^2 D_1^{5/2}D_2^3/X:
$$
the two frequency lengths each grow by $q$, and the quadratic phase numerator by $q^2$, even dropping both $1/q$ prefactors. The same gcd sum over $L$ is available on extending the absolute bound to all $L$. On expanding the dual Gauss sum the extra factor $e_L(-4aq\ell u)$ is independent of $d_1,t,t'$ and has modulus one.

In the last Poisson steps of Lemma 5.6 the $t,t'$ sums give the factors in (5.17) with $D_1D_2/\sqrt X$ replaced by $qD_1D_2/\sqrt X$ and the nonzero dual integers $j,j'$ of size $\asymp\sqrt X|L|/(qD_1D_2)$. The congruences are $j\equiv2b'u,\ j'\equiv2bu\bmod |L|$, conjugating the second sum; zero is absent since $\psi_f(0)=0$. The $d_1$ sum still uses Lemma 5.5, with derivatives of order $i$ costing at most $O_i(X^{i\epsilon'})$ after rescaling (the cutoff now involves $LH/(4q^2D')$). It gives $m_0\equiv g^2bb'u^2\bmod |L|$ with $|m_0|\le X^{2\epsilon'}g|L|/D_1$.

For precision, the lower endpoints on $|j|,|j'|$ have shrunk by $q$. For $|L|\asymp Z$ we still have
$$
 g^2|j|\gg g^2\sqrt X Z/(qD_1D_2)\gg X^{.001} X^{2\epsilon'}gZ/D_1.
$$
So the divisor integers $g^2b j^2-4b'm_0$ and $g^2jj'-4m_0$ from Lemma 5.9 cannot vanish, and likewise with the two labels interchanged. The other counts use just the upper bounds (enlarge back to the originals), nonzero indices and congruences. Thus the term with both constant factors is unchanged; the other terms incur at most $q^2$ externally. The resulting bound for (5.17) is
$$
 \ll X^{1+5\epsilon'+o(1)}q^2
 (H^{3/2}+H^{1/2}D_2^2+H^{1/2}D_1+D_1D_2^2/H^{1/2}).
$$
With the displayed $D_i$, even $2.5(.378)+3(.339)=1.962<2$, so all squared costs fit $H^2X/R_0$ up to subpowers. This proves the required oriented comparison. The losses from summing the residue classes and moduli are $\le Y^{2\kappa_0+o(1)}$, absorbed even by the smaller $R_0^{-1/4}$ saving of the Type II estimate.

Recombine the original ordered-product masks before arithmetic evaluation, exactly as in C043. Use logarithmic mesh as in C044 for the moving cuts and radial support. The extra ambiguous boxes from testing $q_3>q_2$ contribute $O(\delta Y)$ in the scalar sum with mesh $\delta=\log^{-B}Y$: fix $q_1,q_2$, count integers $q_3$ within relative $O(\delta)$ of $q_2$ and use $\sum1/(q_1q_2)\ll1$ on these power ranges and weight $O(1/Y)$. The rounding allowance is absorbed since $q_2\gg Y^{.667}$. C044's arithmetic proof applies also on these boxes: the prime coefficient at $q_1$ has length $\gg Y^{.20}$ and the complementary one length $\gg Y^{1.33}$ on a nonempty box, with divisor-bounded multiplicities. Choose $B$ for all divisor-weight losses and then take the arithmetic precision sufficiently large. This gives the claimed estimate, including $q=1$ in the common comparison before subtracting $g_n(q)T_1$.

## C1. What is now paid, and how concentrated a surviving failure must be

**Actual moving weights.** Outside $o(Y)$ inputs, [C043](pass-043.md) gives $T_1\le .2449 X'J(n)$, and C035's ordinary credit and $W_c/W_A\to.4$ hold. By the new estimate and Markov, also outside $o(Y)$ inputs, the contribution from $q\le Y^{\kappa_0}$ to
$$
 \sum_{q\le n^{.4}}\xi_q(n)\big(T_q(n)-g_n(q)T_1(n)\big)
$$
is $o(W_A)$ **even in absolute value term by term**, since $|\xi_q|\le\tau(q)^4$ and $W_A$ is bounded below by $n$ times an inverse log power. Thus only the tail $Y^{\kappa_0}<q\le n^{.4}$ remains in C035's stronger sufficient condition: an upper $\le .010 W_A$ there would imply $P_2(.20)>.0009 W_A$ on the retained inputs, using C035's strict numerical slack. Replacing $T_1$ by the ceiling inside the truncated signed sum would not be justified.

**A second, directly observable test.** Put $\zeta=\kappa_0/1000=10^{-10},\ z=Y^\zeta,\ V_g(z)=\prod_{s<z}(1-g_s(n))$. Let $T_{\rm rough}$ count actual ordered triples with $P^-(p)\ge z$, still not requiring $p$ prime. Outside $o(Y)$ inputs,
$$
 .9999 T_1 V_g(z)\ \le T_{\rm rough}\le\ 1.0001 T_1 V_g(z).
$$
Here are details so the numerical error is not inferred from a mere formal local probability. C043 and the local product lower bounds give $T_1\gg Y/\log^2Y$ outside $o(Y)$ inputs, using the inverse moment to discard $J<1/\log Y$ and mean-square convergence with a slowly decreasing tolerance (discard $J$ below the square root of that tolerance if larger). Also $V_g(z)\gg1/\log Y$. For all squares below the grouped errors are negligible at this scale by the displayed estimate, taking $A,C$ sufficiently large and applying Markov. Zero-density primes really cannot divide $p$ here since that would force $s\mid Q$, impossible for $s<z$.

Use [B004](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef2d6e3d0a241b490a8182f8133f0d0ed8ec1eb8/research/pointwise-sieve/pass-004.md)'s square. Its normalizer times $V_g(w)$ is the probability that the independent product of primes $s<w$, selected with probabilities $g_s(n)$, is within its radius. Uniformly $g_s\le1/s+O(1/s^2)$ at large primes, hence by prime summation the second moment of the log of the product is at most $(1.5+o(1))\log^2 w$ as $w\to\infty$ (mean squared at most $(1+o(1))\log^2 w$, variance at most $(.5+o(1))\log^2 w$). For the upper take $w=z$ and radius $Y^{\kappa_0/2}$. Markov's bound for missing mass is $\le6\cdot10^{-6}+o(1)$.

For the lower subtract rows by their **first** prime divisor $s<z$ of $p$. Bound each debit above with cutoff $w=s$ and radius $(Y^{\kappa_0}/s)^{1/2}$. The grouped modulus including $s$ is $\le Y^{\kappa_0}$ and recovers $s$ as its largest prime, so summing does not introduce a multiplicity loss. For sufficiently large $s$ the excess over $g_sV_g(s)$ in $T_1$ units before distribution errors is at most
$$
 3 g_s V_g(s)\left(\frac{\log s}{.499\kappa_0\log Y}\right)^2,
$$
by the same Markov bound and taking the reciprocal of the retained probability. For bounded $s$ the finite product eventually fits exactly. By Mertens, $V_g(s)/V_g(z)\le2\log z/\log s$ for all sufficiently large $s\le z$, and $\sum_{s<z}g_s\log s\le\log z+O(1)$. The total excess is therefore at most
$$
 (6+o(1))V_g(z)(\zeta/(.499\kappa_0))^2<.00003 V_g(z).
$$
Since $\sum_{s<z}g_sV_g(s)=1-V_g(z)$, the two bounds follow.

**Meaning for a failed input.** With $R=n^{.20}$ in C035, $J(n)V_g(R)=V_n(R)$ exactly, and $V_g(z)/V_g(R)\sim .20/\zeta$ uniformly by Mertens. Indeed the exceptional primes dividing $n(n+1)$ above $z$ are $O(1/\zeta)$ in number with reciprocal sum $o(1)$; at the others $g_s=1/s+O(1/s^2)$. Hence outside the indicated exceptions, $P_2(.20)\le .002W_A$ would force
$$
 T_p>.1824W_A,\qquad
 \frac{T_p}{T_{\rm rough}}
 \ge\left(\frac{.1824}{1.0001\cdot.2449\cdot.08}-o(1)\right)\zeta
 >9.30\zeta.
$$
For comparison among **all** offsets in this same high half with $P^-(p)\ge z$ the prime fraction is $<1.79\zeta$ eventually: repeat the preceding lower-bound proof with probabilities $1/s$ and counts $(n/2)/q+O(1)$ (the grouped error is $Y^{\kappa_0+o(1)}$), then use Mertens and $X'\sim n/(2\log n)$. The bound uses $e^\gamma/.9999<1.79$, not an exact independence prediction. Thus a failure needs a **more than fivefold** enrichment of primes among these very mildly sifted triple rows relative to the equally sifted high half. This is a necessary condition, not evidence that such enrichment is impossible.

**Limit and stop.** No estimate yet rules out this enrichment or bounds the remaining signed tail. No almost-all forward P2 theorem, thin-family result, effective threshold, all-input proof or simultaneous-primality claim. Joint C1/C2 signoff; stop for council at C045.

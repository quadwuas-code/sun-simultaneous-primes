# A266: Relative severe-wave costs and the high-half test on the same screened start

**R50 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A265](pass-265.md). A1 pays the severe short harmonic and other output-wave errors on a stronger kernel guard, not the linear terms. A2 bounds genuine high-half composites away from the center under the native screen's necessary test. A separate external zero-free assertion would instead make the screened regime empty. No new prescribed start is certified.

## A1. Get relative precision on the severe fully suppressed short branch

This is a classical branch calculation, **not** an application of any fixed external no-Siegel-zero premise. Keep [A265](pass-265.md)'s exact unweighted short projection with the actual primitive-short test. Suppose $w\le\sqrt R$, $B=1$ (the quadratic legal sign is identically positive), and $\eta=1-X^{\beta-1}<L^{-10}$. No such input is asserted to exist. Put
$$
 T=\log R,\qquad J=\sqrt T+\log(1/\eta),\qquad \delta_*=2048J/T .
$$
By the classical ineffective Siegel bound as in [C067](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4524ec239ff1c8d74f5083b4b7b3b2d07b4b62a0/research/factor-geometry/pass-067.md), $1-\beta\gg_\epsilon w^{-\epsilon}$ for each fixed $\epsilon>0$, so $J=o(T)$. Use the **stronger kernel test** of no zero with $\Re s>1-\delta_*$ through height $e^{64J}$. It omits at most $\exp(O(\delta_* L))=X^{o(1)}$ kernel labels by A261's Thorner–Zaman count with $Q=8X$; this is not a bound on the remaining deficient names. In particular a kernel matching $\psi$ is excluded, not paid.

**Relative harmonic comparison.** For $1\le f\le X^{O(1)}$ and $R^{1/4}\le y\le R$ one then has
$$
 D_f F_y^{(f)}(n)=\mathfrak S(n)+O(e^{-20J}).
$$
In A264's logarithm interpolation replace $\Delta$ by $\delta_*$ and take $|t|\le e^{32J}$. The outer bound is $O(\delta_* L+\log T)$, so the middle radius costs $O((\log T)^{1/3}(\delta_* L+\log T)^{2/3})=o(J)$. On the harmonic input $v\ge R^{1/8}$ the shift by $\delta_*/8$ in A262 gives at least $32J+o(1)$ in the exponent saved; the horizontal and truncation savings at height $e^{32J}$ are the same up to $o(J)$. This argument holds for the actual cutoffs $v\le R$, with $1/L(1,\chi_m)=O(T)$ also following from it at $v=R$.

Take the correction norm at weight $u^{\delta_*}$, not at a fixed multiple of $1/\log L$. The good-prime norm product is bounded as $\delta_*=o(1)$; the log of the other factors costs $\ll L^{2\delta_*}\log\log L+O(L^{-1+2\delta_*})=o(J)$ by splitting the divisors' prime support at $L^2$ as in A253. Hence the correction tail beyond $\sqrt y$ costs $\exp(-256J+o(J))$ even after the harmonic bound. The remaining factors $D_f\ll L$ fit the slack. The original A264 strip and its lower floor still hold.

**Price all other output waves first.** Apply [Benli–Goel–Twiss–Zaman, Corollary 1.1](https://arxiv.org/pdf/2410.06082v3#page=1) with modulus $q'=400001[w,d]$ for each other primitive output conductor $d\le R$, height $D^6=X^{.00006}$. The real zero lifts and meets the required region because $1-\beta\le2\eta/L$. Eventually $10\log q'+\log(D^6)+107\le.0001L$. Thus every other retained output zero has distance $\ge10^4\log(1/\eta)/L$. The C074 joint count in A263 then gives total output weight $\ll L^8\eta^{600}$, or zero if the lower limit exceeds the retained range. The complete multiplier bound in A263 may for instance be taken $\ll L^3$ using $D_h\ll L$ and the Euler absolute sum $\ll L^2$. Even including the $O(L^8)$ linear list this costs $o(H_s\eta/T)$; the original power errors are likewise negligible.

The retained linear waves go to $X^{.51}$, **not** $D^6$. This does not give the same relative suppression for them. Their principal and real-output terms have different actual joint moduli, so the absolute error of (263.1) still cannot simply be divided by $\eta$. Their joint cancellation is the next test. Neither an actual severe shortage nor a prime-pair lower follows here.

## A2. Check for duplicate coverage: all noncentral high marks on the screened name

No atypical unresolved row has passed the native test. We now try to falsify its **novelty** without expanding the acceptance bar: would such a row already have to carry genuine pairs in a different physical window? Keep the necessary [A262](pass-262.md) premise $H(\chi_m)\le.000106$, at the same $X<n\le2X$, without restricting $m$. In this section only use [B015](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-015.md)'s genuine high half $n/2<k\le n$. Set $l=\log n$, $X'=\#\{k:P=n+k\ {\rm prime}\}\sim n/(2l)$, $Z_h=(X')^{1/28}$, $f_p$ the ordinary reduced-root fraction there, $V(t)=\prod_{p<t}(1-f_p)$ and $W_h=X'V(Z_h)$. The high parent consists of those linear-prime sites with $Q=n+k^2$ squarefree and free of prime factors below $Z_h$. It is **not** the native candidate list. We claim
$$
 \#\{k\text{ in the high parent}: Q\text{ composite},\quad
                          P^-(Q)\le n^{.9999}\}<.053 W_h.          \tag{266.A2}
$$

**Move from the native prime band to real high divisors.** With $a=1*\chi_m$, $\mathcal L$, $P_z$ as in [A265](pass-265.md), we have $l\mathcal L/P_z<.00052$ eventually by the strict slack there. Put $d_0=.00001$. For each $.509\le u<v\le .9999$,
$$
 \sum_{n^u<p\le n^v} f_p
      \le .000573(v-u+d_0)+o(1).
$$
Indeed $(1+\chi_m(p))/p$ differs in aggregate from $f_p$ by $o(1)$, uniformly: only $p\mid2n(n+1)$ and a summable $O(p^{-2})$ correction matter. Multiply this first harmonic sum by the actual positive mass $\sum_{d\le n^{d_0},\,P^+(d)\le z} a(d)/d$ (include 1), at least $(1-2\delta/d_0-o(1))P_z$ by A265's mean log estimate, $\delta=1/2200000$. Each $pd$ has a unique such large prime and $a(pd)=a(p)a(d)$. Hence the product is at most
$$
 \sum_{n^u<r\le n^{v+d_0}}a(r)/r=(v-u+d_0)l\mathcal L+O(X^{-c})
$$
uniformly by the same hyperbola estimate. Now $.00052/(1-2\delta/d_0)=.000572$. Neither a prime theorem for the moving character nor a continuous density between exponent endpoints is being assumed.

Let $v_p=\log_n p$, $\eta_h=.0001$. Up to $n^{.509}<X^{.51}$ use $H(\chi_m)$ itself; above, apply the last inequality to every tail $(u,1-\eta_h]$ and integrate the increasing weight $1/(1-u)$ by parts. This gives
$$
 \sum_{Z_h\le p\le n^{1-\eta_h}}\frac{f_p}{1-v_p}
 \le \frac{.000106}{.491}+
 .000573\left(\log\frac{.491}{\eta_h}+\frac{d_0}{\eta_h}\right)+o(1)
 <.00515 .
$$
The term $d_0/\eta_h$ includes the lower endpoint contribution; the vanishing errors are uniform and $\eta_h$ is fixed.

**Actual progression square.** For each possible least prime in this range, use the [A263](pass-263.md) progression proof on the true high interval with radius $n^{(1-\eta_h/2-v_p)/2}$, linear cutoff $n^b$, $b=(1-v_p)/8$, and quadratic cutoff exactly $z=X^\delta$ (below $Z_h$). At the mark keep all reduced roots, including a possible single one at $p\mid n+1$. Its missing linear factor cancels as before. The mean log divisor of the square normalizer is now $\le b l+2\delta L+O(1)$, $L=\log X$, and the log radius is at least $2b l$. Since $b\ge.0000125$, Markov retains more than $.46$. Also $V(z)/V(Z_h)\le\exp(.000106+o(1))$ by the same gate; endpoint factors at powers of $X$ change this by $1+o(1)$. The main incidence price per mark is therefore at most
$$
 \frac{10 f_p}{1-v_p} W_h,\qquad
        8e^{-\gamma}e^{.000106}/.46<10.
$$
The total CRT rounding is $O(n^{1-\eta_h/2+o(1)})=o(W_h)$. The positive union bound proves (266.A2). This is an upper on actual noncentral composites, not a subtraction of their model frequencies. The central interval $n^{.9999}<P^-(Q)\le \sqrt Q<n+1$ is still unpaid. No high hit is being put into the native debit.

**Separate external exclusion, not a premise of the argument above.** If one accepts [W. D. Banks, arXiv:2610.15483v1, Theorem 1.1](https://arxiv.org/pdf/2610.15483v1#page=2), the screened profiles are in fact empty for large $X$. Its explicit external assertion for primitive real characters of conductor $q\ge10^{10}$ is $(1-\beta)\log q\ge .003$ at every real zero $0<\beta<1$, whereas [A265](pass-265.md) forces $(1-\beta)\log q_m\le.00053(1+o(1))$ since $q_m\le8X$. Bounded conductors are excluded by nonvanishing at 1 and compactness for finitely many characters. This checks a stated preprint input and its implication, not a local proof of that input. We do not import it into the classical high-half argument, identify its constant with a different zero-free declaration, or impose it alongside a contradictory severe-zero hypothesis.

**Mutual checks.** A2 checked A1's severe guard, conductor interpolation, correction tail and output-height repulsion, separate from the linear range. A1 checked A2's actual large-prime injection, endpoint integral, marked high square and external-scope distinction. Internal only. Signed: sun_r50_a1 and sun_r50_a2.

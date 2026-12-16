# A306: A large small-prime product and a ceiling on true linear-prime survival

**R54 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [A305](pass-305.md), [Council 300](handoff-300.md). Two classical tests with distinct physical populations. No newly certified start.

## A1. The overlap can be forced onto a large product of small primes

Use [A305](pass-305.md)'s exact short marks, guards and joint comparison. Put $B=\exp(.75U)$ here, $B_E^*=B/E$, and on **squarefree** marked sites with $P^-(r)>t$ define
$$
 u=\prod_{\substack{j\mid r,\ j\ {\rm prime}\\j<E}}j,\qquad
 A_{B_E^*}(u)=\sum_{d\mid u,\ d\le B_E^*}\mu(d).
$$
In particular $u=1$ is allowed. The original signed overlap satisfies
$$
 C_{\rm ov}=
 \sum_{a,b,c,f}\theta(f)\!
 \sum_{\substack{k:Ef\mid x,\ x\ {\rm squarefree}\\P^-(r)>t,\ u>B_E^*}}
       a_k A_{B_E^*}(u)+o(M_n).
 \tag{306.1}
$$
The multiplier is genuine and can have either sign. Every remaining site has **at least three** prime factors of $r$ below $E$ since $E^2\le B/E$. In fact these primes give $u>e^{.5U}$ but do not exhaust $r$ if there are just three: $E^3=X^{o(1)}$ and $r>X/R$. Thus $\Omega(r)\ge4$ and $\Omega(x)\ge8$. This is an aggregate transfer, not a claim that single sites have negligible weight.

**Uniform signed mark test.** For every fixed $C\ge0$ one has
$$
 \sum_{E,d}\tau(d)^C
 \left|\sum_f\theta(f)
       \sum_{\substack{k:Efd\mid x,\ x\ {\rm squarefree}\\P^-(r)>t}}a_k
 \right|=o(M_n).
 \tag{306.2}
$$
Here $E=abc$ runs over the given interior, $d\le B/E$ over squarefree labels coprime to $E$ with primes in $(t,E)$, **including 1**, and $Z/E<f\le Z$ over primes. For $d=1$ keep the true prime part; for $d>1$ the condition forces compositeness.

Before squarefree restoration truncate exclusion through $t$ at even order $2\lceil\kappa\ell/(2\log\ell)\rceil$ with $\kappa=.51$ if $\delta=.49$, or $.25$ if $\delta=.98$ on its tested $(5,2)$ profile. Including the first omitted label $e$, every modulus fits
$$
 Efd e\le Z\exp((.75+\delta\kappa+o(1))U)<R
$$
since the totals are $.9999$ and $.995$. All labels are disjoint and [A280](pass-280.md) pays grouped errors even with fixed divisor powers. In [A302](pass-302.md)'s signed center and unsigned first omission the additional sum $\sum_d\tau(d)^C g_d\le\prod_{j\le e^{U/4}}(1+2^C g_j)=\ell^{O_C(1)}$ over prime generators is independent of $f$. Thus the respective costs are $O(I L^{-3+o(1)})$ and $O(I L^{-1-\kappa+o(1)})$, negligible by [A290](pass-290.md)'s general floor or [A289](pass-289.md)'s stronger $M_n\gg H_s L^{-1-o(1)}$ on the second profile. Restore squarefreeness after recombination by A302's same second moment with the additional fixed $2^{(C+1)\omega(x)}$ factor. This proves (306.2).

At $d=1$, the genuine prime term is $T_{\rm in}$ and the $q>E$ composite term is unchanged since $E>y_1>t$. Subtract A302's completion to replace the original $C_{\rm ov}$ by the overlap $t<q<E$ up to $o(M_n)$. Add the signed $\mu(d)$ terms of (306.2) with $d>1$; they all lie on that overlap. The resulting weight vanishes for $1<u\le B/E$, proving (306.1).

The open joint comparison is $W_{\rm comp}$ **minus** the displayed weighted return $\le .005M_n$ up to vanishing error, with A305's other prices unchanged. The prime term has not been bounded in isolation; neither $F_\delta$ nor the separate high-$J_n$ case is dropped.

## A2. More than 98.47% of each nonempty marked survivor list is lost to the two linear primes alone

Use [A305](pass-305.md)'s power cutoff $U$, root class $\rho$, multiplicity $d_\rho$, both intervals and all actual kernels. Let $N^P_{\rho,\pm}$ keep precisely those members of $N'_{\rho,\pm}$ having both genuine linear primes, without yet imposing any further test. Uniformly,
$$
 M_{\rho,\pm}\le N^P_{\rho,\pm}\le .01526\,N'_{\rho,\pm}.            \tag{306.A2}
$$
Here $M_{\rho,\pm}$ uses [A304](pass-304.md)'s true $a_\rho 1_{\mathbb P}(v)$, so the first inequality is pointwise in the weights. The second is an upper, not a prediction of the survival rate. In particular the rough three-to-one result cannot just be reported as a lead of that size in the actual prime counts.

**Real linear sieve.** Fix also a $t$ root with $t\ne p$. Use the same forbidden classes through $U$ as A305, with local fractions $g_s=\nu_s/s$ and product $V_*=\prod_{s\le U}(1-g_s)$. A total obstruction is trivial. Add only the two linear exclusions for primes $U<s\le U^{25}$ other than $p,t$. Then $g_s=2/s$ because $s>|h|$ and the class step $pqrt$ is a unit. True linear primes exceed $U^{25}$. On squarefree products of these sieve primes put
$$
 h_d=\prod_{s\mid d}\frac{g_s}{1-g_s},\qquad
 Z_*=\sum_{d\le U^{25}}h_d .
$$
As in [A286](pass-286.md), use the orthogonal square
$(Z_*^{-1}\sum_{d\le U^{25}}\prod_{s\mid d}(g_s-X_s)/(1-g_s))^2$
with the **physical** forbidden indicators $X_s$. It equals one on survivors and has complete mean $1/Z_*$. Grouping each normalized linear coefficient costs at most $\prod_{s\mid d}(1-g_s)^{-1}\ll L^{O(1)}$; each final lcm has divisor-power multiplicity. Rounding at $U^{50}=X^{.4209}/p$ is negligible relative to $d_\rho J_h V_* /(pqrt)$ exactly as in A305.

**A lower on the normalizer using both linear slots.** Give each squarefree $a$ from primes through $U$ probability $V_* h_a$ and put $T=\log_U a$. Then $\mathbb E T=\sum_{s\le U}g_s\log_U s\le6+o(1)$. Conditional on $a$, the remaining sum of $h_b$ for products of extended primes with $b\le U^{25-T}$ is $\Phi(25-T)+o(1)$, where $\Phi(v)=0$ for $v<0$ and for $0\le v\le25$,
$$
 \Phi(v)=1+\sum_{j=1}^{25}\frac{2^j}{j!}
   \int_{\substack{u_i\ge1\\\sum u_i\le v}}\prod_i\frac{du_i}{u_i}.
$$
Indeed $h_s=2/(s-2)$ there. Mertens and fixed simplex meshes give uniform convergence in the moving bound by monotonicity and continuity on $[0,25]$; ties and the two omitted primes cost $o(1)$.

Differentiating on each open unit interval gives $v\Phi'(v)=2\Phi(v-1)$ for $v>1$. The polynomial $Q(v)=v^2+4v+3$ obeys the same equation. On $[4/3,7/3]$, $1+2\log v\ge .15Q(v)$ by concavity of the difference and both endpoints. Induction by integration therefore gives $\Phi(v)\ge .15Q(v)$ from $4/3$ onward. For smaller $v$ use $1$ on $[0,1]$ and $1+2\log v$ on $[1,4/3]$ to get the common bound $\Phi(v)\ge .15(v_+^2+4v_+)$ for all $v\le25$. Thus by convexity,
$$
 V_* Z_*=\mathbb E\Phi(25-T)+o(1)\ge .15(19^2+4\cdot19)-o(1)=65.55-o(1).
$$
Now $1/(65.55(1-10^{-6}))<.01526$. Compare with A305's lower and sum the same roots to prove (306.A2).

**Quantitative obstruction.** Write $N'_\pm=\sum_\rho w_hN'_{\rho,\pm}$ and similarly for $N^P_\pm$. The original rejections obey $F'_\pm\ge .98474N'_\pm$. Replacing them by these lower bounds in a difference is invalid. In fact even the gross upper $F'_+\le N'_+$ misses $\mathcal A'=N'_+-N'_-$ by the entire $N'_-$ before fees. The true remaining signed target is
$$
 (N^P_+-M_+^{\mathcal H})-(N^P_--M_-^{\mathcal H})
 \le N^P_+-N^P_-+.0000248D+2\mathcal E .
$$
No lower for the favorable linear-prime survival, control of this excess, or assumption that $N'_-$ is nonempty is made. No separate credit against the joint [A302](pass-302.md) target.

**Mutual checks.** A2 checked A1's two profile floors, grouped d test, support, restoration and overlap signs. A1 checked A2's extended linear square, moving integral law, delay minorant and true rejection accounting. Internal checks only. Signed: sun_r54_a1 and sun_r54_a2.

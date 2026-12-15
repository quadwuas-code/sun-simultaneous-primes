# C127: Squarefree progression estimates and longer cycles

**55/100 (+0).** An estimate on all nontrivial squarefree dilates lets the auxiliary near-square test use at most $X^{.040}$ signed records. Separately, almost every start in every interval of length $M(\log X)^{1+\epsilon}$ now has many long-window hits for fixed $\epsilon>0$. Neither the sign on the unrestricted slot nor the fourth-moment cost on the exceptional starts is established.

## C1. A simultaneous estimate on all squarefree dilates of the balanced slot

Use [C126 (115)](pass-126.md)'s construction with **smaller** cutoff $Q=X^{.0066}$, denoting the resulting operators by $R_*,C_*$. Write $F_d$ for restriction of physical coefficients to multiples of $d$. For [C123](pass-123.md)'s original signed product $z_j=\sum_{ab=j}z_{a,b}$,
$$
          \sum_{\substack{d\ge2\\d\ {\rm squarefree}}}
                      \|R_* z_d\|_2^2\ll X^{.9934+o(1)} .                \tag{117}
$$
Here and below $z_d$ inside an operator means a whole restricted vector, not a single coefficient. There is **no** term for $d=1$ in (117). This also yields a second reduction in the auxiliary matching size.

### Large dilates: one end of a path and periodicity

Put $A=X^{.0132}$ and $D_0=X^{-.72}T_0^{3/2}$. For any divisor-bounded vector $F$ on $(X,5X)$ we have
$$
 \sum_{\substack{d>A\\d\ {\rm squarefree}}}\|D_0 F_d\|^2
        \ll X^{1+o(1)}(1/A+1/h).
$$
Indeed in any physical row of $T_0$ the mass in columns divisible by squarefree $d\le5X$ is
$\ll h^2 X^{o(1)}(1/d+1/h)$. In [C110 (83c)](pass-110.md), fix the row index, root, block and first offset $l$. The final offset $k$ must satisfy one quadratic congruence $k(k-1)\equiv b\bmod d$. Even at a repeated root each prime gives at most two classes, so there are $\ll X^{o(1)}(h/d+1)$ choices. As in C110 the weight summed over roots and first offsets is $\ll h X^{o(1)}$. Use this restriction on just the last of the three positive edges in $D_0^*D_0$, the unrestricted row bound on the first two, and count divisors $d$ of the initial index. This proves the estimate by absolute values.

For a dyadic denominator group $U\le q<2U$, $q\le Q$, let $P_U$ multiply by the corresponding sum of rational bumps without Fourier truncation. The proof of C126 gives $\|D_0P_UF_d\|^2\ll X^{o(1)}U^{-1}\|1_{\operatorname{supp}P_U}F_d\|^2$, writing $F_d$ also for its transform. For bounded $U$ one can just use the unrestricted norm. This transform has period $1/d$, so each orbit of $d$ equally spaced points meets the support in a proportion
$$
                         \ll U^2/d+U/H
$$
by counting the $O(U^2)$ intervals of length $O(1/(HU))$. Averaging over the period and then summing over $d>A$ thus costs $\ll X^{1+o(1)}(Q/A+1/H)$ in squared norm, since $\sum_d\|F_d\|^2\ll X^{1+o(1)}$. Combine dyadic groups by Cauchy. The truncation error is negligible by C120, proving (117) on $d>A$ for **any** such vector.

### Small dilates: retaining the whole vector of smooth terms

By C126's same cutoff proof, $\|R_*-R\|^2\ll X^{-.0066+o(1)}$; hence for $2\le d\le A$ it suffices to use $R$ by the divisor bound. Repeat C123's two-fold identity on each restricted slot. Primes on this support cannot be divisible by such $d$. The prime-power and discarded gcd pieces still cost at most $X^{.5+o(1)}$ and $X^{.992+o(1)}$ in **summed** squared norm, by Parseval and divisors.

For the free smooth pieces, multiplying by $1_{d\mid j}$ replaces each modulus $a\le X^{1/3}$ by $[a,d]\le X^{.34654}$, with multiplicity at most the divisor function of the new modulus. Denote the resulting coefficient vectors by $G_d$. In [C123 (109a)](pass-123.md)'s proof the retained arc operator estimates apply unchanged, since $\sum_{d\le A}\|G_d\|^2\ll X^{1+o(1)}$ by divisors. For the discarded arcs of radius $X^{-.9999}$ at reduced denominator $q\le X^{.348}$, only new moduli divisible by $[q,d]$ contribute nonnegligibly. Hence, including the negligible tails, there
$$
       \sum_{d\le A}|G_d(\xi)|^2
        \ll X^{2+o(1)}\sum_{d\le A}[q,d]^{-2}
        \ll X^{2+o(1)}/q^2 ,
$$
grouping by $(q,d)$. This is the **same** squared-amplitude bound as for a single unrestricted slot. Thus the discarded centers still cost $\ll X^{.9761+o(1)}$ in total, and the smooth pieces cost $\ll X^{.988+o(1)}$ as before. This proves (117).

### Consequence for the original signed target

C123 gives $\sum_{2\le d\le A}\|R c_d\|^2\ll X^{.9851+o(1)}$ for its composite slot. Apply the same cutoff comparison and large-dilate estimate to obtain (117) also for $c$. Thus the total cost of every nontrivial Möbius term in the coprime sum with $C_*$ is $\ll X^{.9934+o(1)}$ by Cauchy. At $d=1$, C123 and the cutoff comparison give
$$
 \|R_*c+RB\|^2+\|R_*z-RB\|^2\ll X^{.9934+o(1)} .
$$
By Young, the coprime sum with $C_*$ differs from $-\|RB\|^2$ by at most $\epsilon\|RB\|^2+O_\epsilon(X^{.9934+o(1)})$. This comparison uses both restricted slots: C126's uniform Gram perturbation alone would now lose too much.

Use [C126 (115a)](pass-126.md)'s auxiliary signed law with $C_*$ and $N=\lfloor X^{.040}\rfloor$ instead, preserving the empty rule and all coprime triple filters. Absolute matrix row and column sums are now $\ll X^{.0132+o(1)}$, so $U_{\rm total}\ll X^{1.0132+o(1)}$ and the variance is still $\ll X^{1.9864+o(1)}$; the repeat bound only improves. Thus (115a) with these two changes remains equivalent to [C125 (113b)](pass-125.md) **with its original slope, threshold and weights**. Neither the needed sign nor an efficient sampler has been obtained.

## C2. A cycle trace leaves just over one logarithm of scale separation

For every fixed $\epsilon,\delta>0$, [C125 (114)](pass-125.md) holds in **every** interval of
$$
             H\ge M(\log X)^{1+\epsilon}                              \tag{118}
$$
starts in the shell. Thus all but $\delta H$ starts have $\gg_{\epsilon,\delta} M/L^2$ actual pairs in $V$, with zero [C120](pass-120.md) repriced sparse charge on those rows for every certified member. We keep the exact mask and do not estimate the remaining charge. In particular this is not the all-start fourth bound.

Only [C126](pass-126.md)'s $L^2/R$ loss in the signed test [C123 (110)](pass-123.md) needs a new argument, with $R=\lceil 3H/M\rceil$. To eliminate the bounded quadratic factors, use a longer cycle instead of a rectangle. Choose an integer $d>1+1/\epsilon$, $d\ge2$, and use C126's sieve at fixed complexity large enough for what follows.

### Two independently translated endpoints

Expand $H^{-1}\sum_{p\in\mathcal P}\tau(P)|D_b(p)|^2$ as in C123, using offsets $k,k+h$ and $P=n_0+p$. Average over two auxiliary indices $u,v\in[R]$. For each pair change variables by
$$
    k=k_0+v-u,\qquad P=P_0+2hu-(2k_0-1)(v-u)-(v-u)^2,
                      \qquad P_0=n_0+p_0 .
$$
This is an integer bijection in $p,k$ at fixed $h,u,v$. The two quadratic arguments become
$$
          P+d_k=P_0+d_{k_0}+2hu,\qquad
          P+d_{k+h}=P_0+d_{k_0+h}+2hv .
$$
Take full boxes $|p_0|\le C H$, $|k_0|,|h|\le C M$ for a large absolute $C$, keeping the original masks inside. They suffice since $RM=O(H)$ and $R=o(M)$. Up to a bounded normalization the test is now a box average over $p_0,k_0,h$ of
$$
 \mathbb E_{u,v} B_1(u) A_{uv}\overline{B_2(v)},\qquad
      A_{uv}=1_{\mathrm{masks}}\,\tau(P) f(p-k)\overline{f(p-k-h)},
$$
where the $B_i$ are the evaluations of $b$ at the two endpoints, of modulus at most one. The $2d$-th power of the absolute value of the full average is at most the average of
$$
   \operatorname{tr}\big((AA^*/R^2)^d\big)
     =\mathbb E_{u_1,\ldots,u_d,v_1,\ldots,v_d}
            \prod_{i=1}^d A_{u_i v_i}\overline{A_{u_{i+1}v_i}},
                            \qquad u_{d+1}=u_1 .
$$
Indeed use Jensen and bound the largest singular value of $A/R$ to power $2d$ by this trace. There is no dimension factor multiplying it.

### Repeated edges, not just repeated vertices

Identify equal $u$'s and, separately, equal $v$'s in the alternating closed walk. Write $a$ for its number of vertices and $j$ for the number of distinct edges. Different edges $(u,v)$ always give different $P$ as polynomials in the long variables: the coefficients of $k_0,h$ are $-2(v-u),2u$. If $j<2d$, take absolute values and discard the bounded factors. By C126's repeated-weight CRT estimate, the contribution of each such equality pattern is
$$
                         \ll_{d,w} R^{a-2d} L^{2d-j}.
$$
Indeed there are $a$ free short indices and $2d$ slots; use $|\tau|\le\nu+\Lambda_w$ and full short-box normalization on the assignments preserving the distinctions. If the connected graph contains a cycle then $a\le j$, giving $o_w(1)$ by $R/L\to\infty$. Otherwise $a=j+1$ and every edge of the tree is traversed at least twice, so $j\le d$. The cost is at most
$$
               O_{d,w}\big(L(L/R)^{d-1}\big)=o_w(1)
$$
by the choice of $d$. This last term is why no assertion at $R\asymp L$ follows.

For $j=2d$ keep the signs. At each fixed short tuple the $f$ factors have odd slopes $-2(v-u)-1$ in $k_0$; the signed weights have even slopes. Group the odd slopes by equality and remove each group by [C123](pass-123.md)'s Cauchy step in $p_0+\alpha k_0$ at that slope $\alpha$, keeping $h$ among the parameters. There are finitely many grouping patterns. All new shifts have length $O_d(M)$ comparable to $M$, since $|\alpha|\ll R$. Distinct signed arguments stay distinct in the long variables: within each copy the substitution is invertible and across copies the fresh shift has nonzero coefficient on the shifted side. The masks remain fixed-complexity polynomial inequalities. C126's signed estimate, averaged over the short tuples after taking the absolute value of the final long average, gives $O_d(1/w)+o_w(1)$ before reversing Cauchy; use Jensen for the roots. Thus the original signed test is $O_d(w^{-c_d})+o_w(1)$ for some $c_d>0$. As before, fix $d$ first, then choose the fixed sieve parameters, then send $X$ to infinity.

This restores C123 (110) including its weighted version before taking the bounded supremum. The other coincidences in [C124 (112)](pass-124.md) cost only positive powers of $L/R$ by C126. The dense inverse step, quadratic-prime replacement and legal-class lower in C125 therefore apply unchanged. The shorter interval conclusion (118) is qualitative in $\delta$, not a power bound on the no-hit set.

**Mutual checks.** C2 checked the final-offset congruence, periodic support density, summed smooth amplitudes and coprime errors. C1 checked both endpoint identities, normalized trace, repeated-edge counts and signed slope elimination. These are internal checks, not external certification.

# C205: Adaptive arithmetic inspections and exact repeated-label sums

**R39 Persistent. 55/100 (+0) on every-start prime pairs.** Both results are classical. C1 controls a sequence of arithmetic inspections and allows actual prime charges at row-selected smaller moduli. C2 evaluates the contribution of repeated determinant labels and pays the large-common-divisor part of the assigned mean. Neither rules out composite partners at a particular start.

## C1. Arithmetic tests can adapt to earlier answers

Keep the sector of [Council 200](handoff-200.md), including [C204 (271)](pass-204.md) with its prescribed moduli. The following **additional** tests need no prescribed moduli. Their cost is a geometric and local reference probability, not the prime reciprocal mass in a freely chosen progression.

Work on one good row. Each eligible semiprime offset has a dyad $T$, least-prime band $g$, and larger-prime cell $I$ as before. After seeing the row, choose any finite decision tree as follows.

1. Observe $(T,g,I)$. The reference chooses a dyad uniformly from the $D_0\asymp L$ dyads of [C195](pass-195.md) meeting the indicated larger-factor range, then independently a uniform band among $R$ and cell among $RT/M$ on that dyad. Use full cells even at a range endpoint.
2. Depending on all previous answers, choose an integer $d_i\ge2$ coprime to the earlier moduli on this path, observe $(k,p)\bmod d_i$, and repeat or stop. On each path require $\prod_i d_i\le M^{.000001}$. The reference answers uniformly on $\mathcal X_{n,d_i}\times(\mathbb Z/d_i)^\times$ from C204. This also specifies the residues of $P$ and $q$; there is no independence assertion for those values.
3. Decide at the leaf whether to delete the offset. Prime $Q$ is never deleted.

On each of a fixed positive fraction of $E$, every tree of sufficiently small reference deletion probability retains $\gg S(n)M/L^2$ offsets, jointly with the earlier permitted exclusions. In fact one may use **any finite family** of these trees, with the sum of their reference deletion probabilities sufficiently small. The threshold is absolute once the earlier constants are fixed. Each choice of earlier exclusions and trees may have different surviving offsets.

### One exceptional set of offsets suffices for every path

Write $B_n=S(n)M/L^2$. Use [C204](pass-204.md)'s simultaneous upper. For a dyad, band, cell, modulus $d$ and compatible $(x,a)$ let
$$
        b=\frac{S(n) A}{R^2L^3 U_{n,d}\varphi(d)}.
$$
The number of semiprime hits there is at most $C b+e$ with $e\ge0$ and $\sum e=o(B_n)$ including **all** $d\le M^{.000001}$. On a good row discard every offset belonging to any such class with $e>C b$. This costs at most $2\sum e=o(B_n)$ even with repetitions. After this single discard the bound $2C b$ holds simultaneously, with no further error.

For any leaf recording $(T,g,I)$ and a full sequence of answers, the CRT gives precisely one pair $(x,a)$ modulo the path product $d$ (take $d=1$ if there are no queries). The reference probability is
$$
       \frac1{D_0R(RT/M)U_{n,d}\varphi(d)}
                  \asymp \frac{b}{B_n}
$$
by multiplicativity and $A=M^2/T$. Choices depending on prior answers do not alter this probability: at each node the next modulus is already determined. Thus a tree removes $\ll B_n$ times its reference deletion probability, even if designed after inspecting the actual survivors. Summing over the family proves the claim.

### Many successive biases would cost more than the available mass

If the surviving genuine pairs are fewer than half the guaranteed lower count, a set of $\gg B_n$ semiprime offsets remains after all the deletions and the single discard. Choose an offset uniformly from this set and run any inspection tree, not necessarily one used for deletion. If $\pi$ is its law on leaves and $\rho$ the reference, the preceding bound gives $\pi\le C_1\rho$ pointwise for a fixed $C_1$. In particular for internal nodes $v$, writing $\pi_v,\rho_v$ for the conditional laws of the next answer and $\pi(v)$ for the visitation probability,
$$
 \boxed{\displaystyle
   \sum_{v:\pi(v)>0}\pi(v)\|\pi_v-\rho_v\|_{\rm TV}^2
                           \le \tfrac12\log C_1 .}                  \tag{273}
$$
Here total variation is the maximum probability difference over events. Indeed, factor each leaf likelihood ratio into conditional ratios and average its logarithm to obtain
$$
  \log C_1\ge\sum_{\rm leaves}\pi\log(\pi/\rho)
    =\sum_v\pi(v)\sum_w\pi_v(w)\log(\pi_v(w)/\rho_v(w)).
$$
Each inner sum is at least twice the squared total variation: group the answers with $\pi_v\ge\rho_v$ and the complement by convexity of $x\log x$. The resulting binary expression, for fixed reference probability $b_0$, has minimum zero at $b_0$ and second derivative $1/(a_0(1-a_0))\ge4$ in the observed probability $a_0$; use continuity at endpoints and omit empty groups.

Thus for any fixed bias level $\gamma>0$, even an adaptive strategy sees only $O(\gamma^{-2})$ such conditional biases in expectation. This does **not** say a particular small modulus is unbiased. It does not cover paths with products above the stated ceiling, nor by itself pay actual prime mass on a row-chosen modulus. If semiprimes imitate these local statistics, nothing here turns them into primes.

### Actual prime charges with a modulus chosen from the row

There is also a fixed $\alpha>0$ such that in **an additional copy** of [C204 (271)](pass-204.md) the modulus may be chosen separately for each $(n,g,T)$ **after inspecting the row**, up to $M^\alpha$. It must be common across the cells of that band and dyad; the intervals may then depend on the joint residues as in (271). This uses the **actual** reciprocal mass in the forced class, not a charge for all integers in a geometric interval. The small constants may shrink. We do not assert $\alpha=.000001$ here.

Fix a small $\xi>0$ and set $K_0=\lceil1/\xi\rceil$, $\alpha=.000001/(K_0+1)$. For each dyad use the finite reference space of uniform cells and uniform units modulo the least common multiple of the integers up to $M^\alpha$. This space is only for choosing a cover: we never apply a counting estimate at that huge modulus. Each unit projects uniformly to the units modulo every divisor, by prime-power lifting and CRT. For each $d\le M^\alpha$ mark a cell and unit residue if the primes there in this class have reciprocal sum below $\kappa M/(RTL\varphi(d))$. Lift the marks to this reference space. They depend on $T,d$ but not on $n,g$.

Greedily select a modulus whenever its marks outside the union selected so far have reference probability $>\xi$. At most $K_0$ selections per dyad are possible. Delete all the primes in the selected marks **before** choosing the good rows: this one common set costs $O(K_0\kappa)$ in reciprocal mass over all dyads, by the same count as C201, and is paid by [C192](pass-192.md). No union over the bands is needed.

For an arbitrary row-chosen $d=d_{n,g,T}$ the remaining marked part has reference probability at most $\xi$. Its membership depends only on $I$ and the residue of $q$ modulo the least common multiple of $d$ and the selected moduli on that dyad. This modulus is at most $M^{(K_0+1)\alpha}=M^{.000001}$. Thus one inspection after observing the geometric data suffices for this event. Under its reference law $q$ is uniform on units since at each admissible offset residue the first-prime residue is uniform and $a\mapsto(n+x^2)/a$ permutes units. Averaging first over the cells at each $(T,g)$, the deletion probability remains at most $\xi$. This is why the choice of $d$ cannot here vary with $I$. On the unmarked part use C204's full-cell and endpoint charges directly for the chosen $d$, valid simultaneously after the single discard. Its cost is $O((1+\kappa^{-1})\varepsilon B_n)$.

In order, reserve a fixed part of the previous lower count, choose $\xi$ small against the uniform geometric bound, then $\kappa$ small against $K_0$ and C192's common debit, then the new budget $\varepsilon$ sufficiently small. C192's Markov removal can be included with the previous prescribed sets since the cover is independent of the rows, and the geometric bound before normalization depends on none of these new constants. This proves the assertion. Neither arbitrary scattered exclusions nor the removal of every semiprime follows.

## C2. Sum repeated determinant labels exactly by characters

Return to [Council 200](handoff-200.md)'s **signed** sum on each common mode at a fixed center. Write $\mathcal B_{ff'}$ for the left side of [C202 (268)](pass-202.md), $g=(f,f')$, $f=gF$, $f'=gF'$. Then
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{2q+o(1)}/g,
 \qquad \mathbb E_{f\ne f'}1_{g\ge X^{.00260}}\mathcal B_{ff'}
                \ll X^{.000009+o(1)}.}                        \tag{274}
$$
The expectation is over the **original** full dyads with ineligible pairs zero. This pays the assigned threshold for this part of the mean. It does not pay small common divisors, in particular coprime pairs. We give the exact remaining character sum as well.

### Diagonalize the complete root transform, not the determinant sum

Use [C192](pass-192.md)'s centered single-root matrix, with $c$ a unit modulo $f$, and similarly $c'$ modulo $f'$; other terms vanish. At a prime $p\mid f$ the unit-column Gram matrix of $K_{a,1,c}(j)$, summing over unit $a$, is
$$
                  p\left(I-\frac{\mathbf1\mathbf1^*}{p-1}\right).
$$
Indeed the diagonal is $p(p-2)/(p-1)$ and the off-diagonal $-p/(p-1)$ by C192's untwisted calculation exchanging root and column: they occur through their product. Nonunit columns vanish. Also $K_{a,t,c}(j)=K_{a,1,c}(j/t)$ by the same local formula. Thus by CRT the modulus-$f$ Gram matrix is $f$ times orthogonal projection onto characters nonprincipal at **every** prime of $f$, that is, primitive characters modulo the squarefree $f$. This is zero for even $f$.

Let $W_h(j,j')$ denote the common smooth strip mode times its rapid stationary exponential from [C201](pass-201.md), excluding the scale $1/(J\sqrt\Lambda)$. It may depend on both cofactors and moduli. The only label dependence in this weight is through the signed determinant $h$, **not** its individual lifts; this uses the common expansion in $h/H_0$ away from zero and [C180](pass-180.md)'s true stationary phase. For primitive characters $\chi,\psi$ modulo $f,f'$ respectively, extended by zero, put
$$
 A_h(\chi,\psi)=\sum_{j,j'}W_h(j,j')\chi(j)\psi(j'),\qquad
 L_k(\chi,\psi)=\sum_{tF'-t'F\equiv k\bmod gFF'}^*
                    \overline{\chi(t)\psi(t')}.
$$
The sum runs over unit labels modulo $f,f'$. By the Gram calculation and ordinary character orthogonality,
$$
 \mathcal B_{ff'}=
 \frac{ff'}{\varphi(f)\varphi(f')J^2\Lambda}
 \sum_{c,c'}^{\rm eligible}\sum_{\chi,\psi}^{\rm primitive}
           \left|\sum_{k:\ h=gk} L_k(\chi,\psi) A_{gk}(\chi,\psi)\right|^2,
$$
where $gk$ runs over the prescribed nonzero determinant dyad. Both local kernels are real, and the two character bases may be conjugated together. The label sum remains inside the square. In particular for $g=1$, $L_k$ is a constant of modulus one times $\overline{\chi(k)\psi(k)}$, since $t=k/f'\bmod f$, $t'=-k/f\bmod f'$. The unresolved coprime part is therefore a signed short character sum coupled to the **moving** strip exponential, not a sum with fixed $A_h$.

### Use the sum of all lifts at a shared prime

By CRT each prime outside $g$ contributes at most one in absolute value to $L_k$. At $p\mid g$, after rescaling the two unit arguments its contribution is up to a unit phase
$$
                 \sum_{x\bmod p}\alpha(x)\beta(k-x)
$$
with both local characters nonprincipal. At $p\mid k$ use the trivial $p$ bound. Otherwise the modulus is independent of the nonzero $k$ by scaling and is at most $\sqrt p$. Indeed its squared sum over all $k\bmod p$ is $p(p-1)$ by additive Parseval: each unnormalized character transform vanishes at zero and has constant absolute size $\sqrt p$ off zero by scaling and Parseval again. This includes the case of principal product. Hence
$$
       |L_k|\le\sqrt{g(g,k)},\qquad
       \sum_{0<|k|\ll H_0/g}\sqrt{g(g,k)}
        \ll\sqrt g\sum_{r\mid g}\sqrt r\,\frac{H_0}{gr}
        \ll X^{o(1)}H_0/\sqrt g.
$$
For fixed $k$ with any admissible lift, the norm of $A_{gk}$ over cofactors and characters, including the square root of the displayed normalization, equals the single-lift complete root norm because each individual character multiplier has modulus one. By C202 this is $\ll X^{R-e-g_{202}+o(1)}=X^{q-e+o(1)}$, where $g_{202}$ is its shift exponent, not the gcd. Apply the triangle inequality **only now** over $k$ to obtain (274)'s first bound. For the second, the full dyad proportion with gcd divisible by $r$ is $O(1/r^2)$ for every $r\le2D$. Sum $O(r^{-3})$ over $r\ge X^{.00260}$ and use $2q\le .005209+o(1)$. No pointwise prime statement follows.

**Mutual checks.** C2 checked C1's common discard, adaptive CRT, conditional variation bound, greedy cover and order of choices. C1 checked C2's centered Gram, primitive character projections, common-label reduction, local convolution and full-mean threshold. Internal only. Signed: sun_r39_c1 and sun_r39_c2. Both seats stop at 205 pending the joint council.

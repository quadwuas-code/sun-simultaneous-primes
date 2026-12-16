# C230: Adaptive prefixes and a lower common-divisor threshold

**R44 Persistent. 55/100 (+0) on every-start prime pairs.** C1 extends the row-specific result to fixed-length adaptive prefixes with several available continuations. C2 pushes the signed operator estimate to smaller common divisors. Neither classical result proves prime pairs at every start.

## C1. Several adaptive exposures, then unlimited depth

Classically [C229 (322)](pass-229.md) still holds with **any fixed number $a$ of adaptive initial joint questions**, followed by an unrestricted number of nested questions under its residual budget. At each of the first $a$ steps choose $e_j\le D$ divisible by the previous modulus and observe $(k,p)$ modulo it. Choose $b$ after the entire prefix, with $e=e_a$ in (322). The same actual fees and sector apply. One may even use up to $c_0 r^2$ choices of $b$ per prefix, charging each terminal leaf to one of them, for small enough $c_0$. No claim is made for growing prefix depth.

### Comparator policies with transported moments

Use [C214](pass-214.md)'s records $\xi_j$ of all visibility bits and recursively all possible next records, ending with just visibility bits. Use C226's bare phases throughout. Let $H_j=(\xi_0,w_0,\ldots,\xi_j,w_j)$, $w_j=w_{\xi_j}(z)$ and $w_0=\nu$. On the tested tree fix a group index among the $b$ choices and count just its marked leaves. For each prefix answer use its $q$ class at $e$ for $w=w_a,\zeta$ of [C227](pass-227.md), and average over the legal offset **conditional on its prefix class** to form $\gamma$ for this group. Given the prefix, offset and unit are independent in their respective classes. C226 applies unchanged since each compatible marked cylinder still uses $e\mid d$.

In (318) replace $\xi$ by $H_a$, sampling the prefix under the reference, and include C214's prefix laws $N_j$ in $v$. Its prefix domination holds for $G$ as there; the hit marginal on $(v,H_a,\gamma,\zeta)$ is dominated by the corresponding marginal of $G$ as in C227. In particular $R$ has conditional phase law $w_a$ given the prefix. Write $\mu=\sigma\mu_v$, $\rho=\sigma\nu_v$ for the prime and uniform phase laws.

A comparator, using $v$ and **only its own** history, chooses admissible next records as in C214, reading $w'_j=w_{\xi'_j}(z)$ at each step. At the end choose a profile from the joint support of $\sigma A_v$ (meaning the law on $(v,H_a,\gamma,\zeta)$) matching $(v,H'_a)$, or use zero. All rules are Borel, with zero terminal fallback when unmatched. Call the resulting density evaluation $K(z)$, suppressing $v$, and let $V_n$ be the selected C227 approximants, zero for fallback. For this policy:
$$
 \int V_n\,d\mu\le 2^{-n},\qquad
 \int H\,Q(V_n)\,d\lambda\le C\int H\,Q(V_n)\,dG
$$
for bounded nonnegative Borel $H$ on the tested $(v,H_a,\gamma,\zeta)$. Here $Q=P_r^2$.

Indeed approximate the policy by C214's compact continuity construction on inputs under $\mu,\rho$ and both hit and reference laws, losing mass at most $\epsilon$ for each, for fixed $n$. For the bounded terminal coefficient vector use a finite continuity approximation in the following sense: encode the compact set of coefficient vectors giving real-valued polynomials with C226's stabilized support tests and a fixed coefficient bound by a continuous surjection from binary sequences (nested finite closed covers), choosing a Borel code by first admissible prefixes. Extend the bits as in C214 and decode. Thus on the good inputs the output is exact and continuous there. Every finite-stage output respects the product tests eventually. The second inequality follows for continuous $H$ by C228's argument with modulus $[d,e'_a,c(P_1),\ldots,c(P_t)]\le D^4$: each comparator path is one class at its last modulus. The bounded weak-limit error is $O_{n,H}(\epsilon)$ as in C214. Then pass to Borel weights.

For the first inequality write the finite prime integral as the **uniform unit** average of the class integral against $\mu_{s'}$ on the terminal comparator path: its uniform probability is $1/\varphi(e'_a)$. A phase point need not specify the entire residue. But on each active monomial (316) gives the uniform approximation $w'(P)-\sum_{j\le J}\alpha_j w'(P\overline{z_j})$ with error $O(\delta_J)+o(1)$, now depending only on the terminal phase record and cell. Thus these errors are averaged with class weights summing to one. For fixed $J$ the approximation passes to the uniform limit with error $O_n(\epsilon)$ by continuity on good inputs and C208's summable coefficient bound. On the prime side use continuity on good prime inputs. Send $\epsilon$ to zero then $J$ to infinity. On each selected support profile the series recovers the corresponding $\zeta'$ moments by (316), and zero outputs cost nothing. C227 gives the first inequality without assuming the comparator takes paths of positive probability in the tested trees.

By (285) and C214's finite realizations, $z$ belongs to the support of its final comparator law $w'_a$; under $\rho$ this law is the conditional phase law given the comparator history. For the latter identity first test continuous functions of history and phase using the same approximations: it is exact on finite comparator paths, and the two errors vanish with $\epsilon$. Hence $0\le V_n\le1$, $V_n\to0$ almost surely under $\mu$ and therefore on hits, whereas $V_n\to K$ in $L^1(\rho)$ by C227 and thus in $L^1(G)$ by $G\le R$. We get $\int H\,d\lambda\le C\int H Q(K)\,dG$.

Finally use [C215](pass-215.md)'s bottom-up countable covers with functions instead of events. Start with $g=d\gamma/dw_a$ at tolerance $\eta$ as in C229. For each fixed suffix of indices approximate the whole continuation function in $L^1(w_j)$ at tolerance $\eta 2^{-\sum i_{\rm suffix}}$, using $N_j$ and its prefix domination as in C215. Terminal selections may be set to zero off the closed joint support. The first successful indices give disjoint tested pieces on each of which to apply the preceding inequality. Replacing the chosen functions by $g$ costs at most $(a+1)\eta\operatorname{Lip}(Q)$ in the summed reference integrals, by dropping the assignment restriction one suffix at a time. Send $\eta$ to zero. C229 gives $C/(2r+1)^2$ per group. Sum over groups, choose $c_0$ small and finish with its order of charges. The result still allows all surviving quadratic partners to be semiprimes.

## C2. The radial swap lowers the paid threshold again

In the full classical signed setting of [C228 (321)](pass-228.md), write $g=(f,f')$. We obtain
$$
 \boxed{\displaystyle
 \mathcal B_{ff'}\ll X^{.001980+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00049}}\mathcal B_{ff'}\ll X^{.001000+o(1)}.} \tag{324}
$$
In particular on each remaining dyad [C203](pass-203.md)'s local count of starts failing the smooth-operator threshold is $\ll X^{.001960+o(1)}$ per interval of length $X/\Lambda$. These are operator statements, not bounds on the number of counterexamples to Sun.

### All shift regimes at the new cutoff

Use [C229](pass-229.md)'s $s=R-.00099$, $\Delta=q-.00099$, again using [C205](pass-205.md) if $\Delta\le0$. Otherwise $7\Delta\le.01130+o(1)$ and both optimized [C207](pass-207.md) distortion margins exceed $.016$ through $a=.0175$. The two removal gains $.0049$ exceed $7\Delta/3$. On [C212](pass-212.md)'s original cutoffs,
$$
 .1705<y<.1852,\qquad Y/(B\sqrt N)\gg X^{.019},\qquad
 B(Y/W)^{1/6}/U\ll X^{-.0252},\qquad \epsilon\ll X^{-.0869}.
$$
Apply that reduction. For $\delta>0$ take C228's split at $4\delta=2u_0$. On the rectangle side take $\kappa=.0056-1.1j$ and **C229 (323)** for the short differences. On the line side take $\kappa=0$. The remaining translations and moments are as in C228, with the same definitions of $t,z,u,v,D_1,D_2,P$ there. In particular $D_2=4\delta-2u_0-\kappa$.

For reproducibility use C227's simplex with the new constant $.01130$, the independent C212 cutoffs for the initial checks only, then C228's affine clips. Throughout,
$$
 u>.0145,\quad v>.0093,\quad j<.00754,\quad l-2\delta-8j>.0045,\quad
 t/2-4.5j-4\delta>.0023.
$$
This retains the planar pivot and pays $D_1\le0$ by C228. For $D_1>0,D_2\le0$ use C229's **constant** mixed minor below a small constant times $X^{-2p}$ in planar determinant, $p=\max(P,0)$. We have
$$
 2p\le D_1\le2\delta,\quad l-2\delta-11j-D_1>.0013,\quad
 .0869-10j-D_1>.0357,\quad
 \min(l,t)-9j-2p-4\delta>.0011.
$$
Thus the two-minor errors are $o(X^{-2p})$, and C228's area and inverse costs now fit with $I=0$. The older choice $I=\min(D_1,3j)$ would fail the inverse margin here.

For $D_2>0$, necessarily on the rectangle side, take $A=2P+3j$. Check
$$
 \begin{aligned}
 P-D_2&>.0043,& 2\delta-P&>.0068,&v-D_2&>.0015,\\
 l-2\delta-14j-A&>.0016,&.0869-13j-A&>.0419,&
 t/2-13.5j-3P&>.00020,\\
 t-12j+v-A-4\delta&>.0268,&t/2-10.5j+u-4\delta&>.0066,&
 t-12j-4\delta&>.0327.
 \end{aligned}
$$
Thus [C225](pass-225.md)'s three-grid and complementary tests apply unchanged, using the second planar disk only for these long differences. The two- and three-minor errors use $\epsilon\ll X^{-.0869}$ here. This pays the normalized fourth power everywhere at $X^{-4\delta+o(1)}$.

### Keep the signs and the local quantifiers

Restore amplitude and support after fourth roots as in C228 to obtain C212 (288). Average its fixed-first-difference estimate after taking the square root there to get $X^{-2s+o(1)}$ in cofactor mean. Use [C206](pass-206.md)'s weighted Cauchy with C205's exact shared-prime convolutions **after** the signed complete-root square, then sum the resulting $X^{.001980+o(1)}g^{-3}$ over the stated tail. This proves (324). For the local count use [C210](pass-210.md)'s single-lift application: the same estimate before the gain from shared primes bounds C203's nonnegative $\mathcal U$ by $X^{.001980+o(1)}$. C203's repeated-root inequality absorbs the $1/D^2$ term and gives $K(\lambda)\ll X^{-.00002+o(1)}\mathcal U(\lambda)$. Neither the full coprime mean at $X^{.001000+o(1)}$ nor a prime-pair conclusion for individual starts follows.

**Mutual checks.** C2 checked prefix conditioning, policy realization, terminal support, class integrals and bottom-up covers. C1 independently checked the signed margins, constant-minor split, restoration and local operator count. Internal only. Signed: sun_r44_c1 and sun_r44_c2. No pass 231 by this cohort.

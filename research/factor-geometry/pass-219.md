# C219: Joint signed tests on all dyads and an averaged Hessian slice

**R42 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 retains the sign savings on the remaining dyads. C2 improves the complete-root exponent and pays more of the common-divisor tail. Neither gives prime pairs on every start.

## C1. Joint signed tests at every larger-factor scale

Classically [C218 (299)](pass-218.md) holds **also** for $T<M^{1.020}$. Thus, using the same $D=M^{.000001}$, any nonnegative sum on the legal reference formed from joint residue functions $|A_m|\le1$, $m\le D^4$, costs at most a constant times its reference mean plus the stated uniform aggregate error. One can multiply the functions by any fixed constant at the same cost to that error.

Use [C202](pass-202.md) and [C203](pass-203.md) on primitive classes, writing $p=F_B(u,v)$. At a prime power in the common lcm, if the column value is a nonunit, **resample both coordinates**: take a uniform legal offset and independently draw a column value with the law of $F_B$ on uniform columns conditional on being a unit. Otherwise keep that value and only resample the offset uniformly if illegal. The conditional unit law exists by primitivity: at least one of the two basis vectors or their sum gives a unit modulo the prime. Use independent resampling at different primes. This changes none of the actual hits. The expected pullback is nonnegative on all columns and offsets. Its $m$-th summand uses only residues modulo $m$ since the conditioning is local modulo primes. Crucially it needs **no** offset digit at a prime dividing $p$.

### Complete the signed expansion before dropping primitivity

Use [C199](pass-199.md)'s nonnegative block upper and [C200](pass-200.md)'s annulus. For a sieve divisor $l$ and a test modulus $m$ take $v_0=[m,l]\le M^{.0000041}$. After fixing the column modulo $v_0$, use as offset modulus its largest divisor coprime to $p$. This is enough by the resampling rule, since at a prime dividing $p$ the joint bad flag of the block upper is already set. Hence C202's lift still applies. Its two exponent checks are now
$$
 .02001+2(.0003+.0000041+.0003-.0138)<-.006,\qquad
 .0003041+(.00121-.0130)/2<-.005 .
$$
Summing the $UW M^{-.00006}$ errors costs at most $M^{.0000164+o(1)}$ from $l,m$ and $v_0^3$ classes. The annulus rounding after re-expansion costs at most $M^{.000013+o(1)}(U+W+1)$ before the width factor, by summing $v_0^2$ column classes with the offset averaged. Both are negligible by [C198](pass-198.md) and the class count. The irregular classes cost $O(A M^{-.0003+.000004+o(1)})$ since the test supremum is at most $D^4$.

In the main term, drop column primitivity **after** reassembling the upper and the test as in C199. For the complete mean condition on the local column and offset bad flags separately. At each prime the output offset is uniform legal and independent of the output first factor, whose law is the conditional column unit law. The flags have disappeared from these output laws. Consequently the mean is bounded by $O(D_B G(n))$ times the expectation of $A_*$ in that product law.

Use C202's uniform unit law at the unramified odd primes, and the factor of at most four at two. At odd primes dividing $n$, scaling the column shows the unit law is uniform in the specified square class, fixed by $\epsilon_\ell(B)$. Apply C203 (269) once to **all** odd prime divisors of $n$ on the lcm. The weighted average over forms of these product laws is bounded by $O(Z_0/L)$ times the uniform legal pair law, since equal averaging of all sign vectors restores uniform units. Here the test is nonnegative, so we may enlarge to all primitive forms. With the annulus and width factors this proves (299) on the remaining dyads.

### A common-frequency consequence

At fixed $(T,I)$ let $g(h)$ be any linear combination of unit functions of $h=q$ at moduli through $D$ with a bounded function at each modulus. On a row and band let $A_0(k,p)$ be a zero-one terminal event in any [C215 (293)](pass-215.md) tree. Then
$$
 \boxed{\displaystyle
 A_0(k,p)|1-g(q)|^2
 \quad\text{is an admissible test in (299) up to a subpower loss in the error only}.} \tag{301}
$$
Indeed write the event as a sum of disjoint final cylinders grouped by terminal modulus, each group bounded by one. Use the forced residue $q=(n+k^2)/p$ at every modulus. Group products by their lcm, at most $D^3$; the number of contributing modulus triples per group is at most the cube of the divisor count. Divide by the maximum coefficient bound and then restore it on both sides. The errors retain a power saving. The reference main term is the expectation of the **whole** nonnegative square with the event, not a sum of absolute cross terms. This still does not permit arbitrary nonlinear tests of $g$.

## C2. Average the bad area at the point of evaluation

Keep [C215 (294)](pass-215.md)'s classical signed square with all original weights and counting norms. Then
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.002840+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00092}}\mathcal B_{ff'}\ll X^{.001000+o(1)}.} \tag{302}
$$
This still leaves the small-gcd bulk. We use [C218 (300)](pass-218.md) at fixed cofactor, without assuming any independence for the dual lattice.

### Ranges

As in C215 take $s=R-.00142$, $\Delta=q-.00142>0$ (otherwise use C205), with [C212](pass-212.md)'s original cutoffs. Indeed $7\Delta\le.00829+o(1)$, C207's two distortion margins through $a=.0175$ exceed $.016$, $y=\log_XY\in(.1712,.1839)$, $Y/(B\sqrt N)\gg X^{.019}$, $B(Y/W)^{1/6}/U\ll X^{-.026}$ and $\epsilon\ll X^{-.087}$. Thus C212's reduction applies with $\delta=7\Delta-5a-3b_0-4\beta-1.5j>0$.

Use C214's notation $L=1/b_*=X^l$, $l=2s-b_0-\beta+o(1)$. Set
$$
 t=y+4\delta-2l+3j,\qquad D_1=4\delta-l+(t+5j)/2.
$$
The following inequalities use affine endpoints as in C215, now clipping C196's vertices at $q=.00142$, adjoining C212's dyadic endpoints, clipping at $\delta=0$ then at $D_1=0$ (intersecting all segments between opposite sides suffices):
$$
 \begin{aligned}
 l-10j-2\delta&>.0087,& y-31j-8\delta&>.0125,\\
 D_1\le0:\quad 2l-19j-16\delta&>.009,\\
 D_1>0:\quad 2\delta-D_1&>.0028,& t/2-7j-4\delta&>.0045,\\
 l-12j-2\delta-2D_1&>.0199,& l-17j-4\delta-2D_1&>.00065\quad(D_1>0).
 \end{aligned}
$$

### The first line and the second disk

Use squares of side $R_0=c m^7$ with smooth partitions, $c$ sufficiently small. For the first line it suffices to round the central radius $w_0$ to a direction $r$ within $c m^3$, using a lattice step of length $\asymp b_* m^{-3}$. To see this, let $M_r(h)=\nabla_w^2D_rD_h Q$. At the central point $M_{w_0}(w_0)$ has least singular value $\gg1$ by C213. Rounding in its **first slot alone** costs $O(c)$: for the homogeneous limit $M_v(w_0)=(-13/5)D_v\nabla_w^2 Q_0\ll |v|m^{-3}$ there, and the fourth derivative perturbation is $O(\epsilon m^{-7})=o(1)$. Therefore $M_r(w_0)$ remains uniformly invertible. Since $M_r(h)w_0=M_r(w_0)h$, we have $\|M_r(h)\|\gg1$ for every unit $h$. All matrices vary by at most $O(c)$ on the enlarged square.

Use $H=X^{2\delta}$ up to rounding, taking $H$ consecutive shifts on that line and a second disk of radius $H b_*$. Only for $D_1\le0$ increase $H$ if needed so $t'=y+2\log_X H-2l+3j=\max(t,8\delta+14j)$ up to rounding. Then $\log_X H<l-10j$ with slack by the first row, so both translations fit; the diagonal probabilities in the fourth power cost $O(X^{-4\delta})$ as in C214.

For relative nonzero difference sizes $t_1,t_2$ write the twice-differenced phase as $TF$ with $T$ equal to $Y$ times both actual lengths, thus $T\asymp t_1t_2 X^{t'}$ (use $t'=t$ for $D_1>0$). Its Hessian $F''$ averages the corresponding matrices $M_r(h)$ up to a fixed bounded nonzero factor, $h$ the second unit direction. Hence $1\ll\|F''\|\asymp K\ll m^{-5}$ and C218's derivative conditions hold by C216. With the normalized amplitude of C215, C218's inverse term averages $\ll X^{7j-t'/2+o(1)}$ by C214's inverse half moments. For $D_1\le0$ its line term is $\ll X^{(t'+5j)/2-l+o(1)}$. Both fit $X^{-4\delta+o(1)}$ by the margins.

### Angular averaging for $D_1>0$

Use (300) with $D=X^{-2D_1}$. At each fixed point of its enlarged square, omit the displacement of the second difference in the Hessian average, keeping its unit direction. The determinant changes by $O(H b_* m^{-12})=o(D)$ by the fifth derivative and norm bounds. The resulting determinant is a binary quadratic in $h$, with absolute size $\gg1$ somewhere by the test at $w_0/|w_0|$, even after averaging along the first difference. Thus by C215 the bad directions have total angular length $O(X^{-D_1})$ and probability $O(X^{-D_1}+1/H)$. Integrate this **pointwise** probability over the square to bound the average of $P_D$. The second term of (300) now costs $\ll X^{-4\delta+o(1)}$. Its last two terms cost at most
$$
 X^{o(1)}(X^{t+5j-2l}+X^{17j-l+2D_1}),
$$
which fit by $2\delta>D_1$ and the last margin. Take fourth roots, restore $m^{3/2}$ and apply C212's conversion and C206's weighted Cauchy after the shared-prime convolution. The mean tail costs $X^{.002840+o(1)}\sum_{g\ge X^{.00092}}g^{-3}$, proving (302). No every-start conclusion follows.

**Mutual checks.** C2 checked the nonunit pullback, ramified signs, completion, coefficient and error costs. C1 checked the clipped margins, improved radial rounding, enlarged shift choice, area averaging and restoration of the signed mean. Internal only. Signed: sun_r42_c1 and sun_r42_c2.

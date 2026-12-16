# C317: The first adverse factor profiles and an adaptive height frame

**R55 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [C316](pass-316.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified.

## C1. No adverse rows through four factors; the first five-factor signs

Use [C316](pass-316.md)'s rough midpoint list, with **squarefree** $N=P y$ after [C310](pass-310.md)'s error restoration. Choose [C314](pass-314.md)'s smooth seed even and nonincreasing for positive arguments; hence $\psi$ is too, since convolution preserves this property by writing the factors as mixtures of centered interval indicators. Put $\theta=\frac12\log_X P$, $s=\log_X y>1.039$, so $s>2(\theta+.001)$ eventually. Write $i=\omega(P),j=\omega(y)$. Then on the exact integer marks
\[
 \begin{array}{ll}
 i+j=3,4: & T_\psi\ge0,\\
 i+j=5,\ (i,j)\in\{(4,1),(3,2),(1,4)\}: &T_\psi\le0 .
 \end{array}                                                        \tag{472}
\]
Signs refer to the detector: a **negative** site raises the charge $-JT_\psi$ in (466). They are not signs for the original one-prime sieve. These are comparisons before binning; do not round across a sign boundary.

**Paired factors.** For two positive prime logs $u\le v$ write $a=(u+v)/2$, and define
\[
 g_{u,v}(t)=(a+t)_+-(a+t-u)_+-(a+t-v)_++(t-a)_+
            =\min(u,(a-|t|)_+),\qquad G_{u,v}=\psi*g_{u,v}.
\]
Thus $G$ is even, nonnegative and nonincreasing on the positive axis. Pair any two logs in $N$. If the remaining logs are $z_b$, exact expansion of [C309](pass-309.md)'s subset sum gives
\[
 \theta T_\psi=\sum_I(-1)^{|I|}G_{u,v}
                         \left(\theta-a-\sum_{b\in I} z_b\right).
\]
Every subset with sum $\ge\theta+.001$ vanishes. This formula needs multiplicative disjointness, hence the squarefree condition.

If $P$ is prime it is too large to enter. For $j=2$ the result is $G_{u,v}(\theta-a)\ge0$. For $j=3$ let $z$ be the remaining log of $y$ and $\xi=s/2-\theta>0$. The value is $G(z/2-\xi)-G(z/2+\xi)\ge0$. For $i=2,j=1$ or $2$, pair the two logs of $P$, so $a=\theta$ and at most one $y$ log $z$ contributes a nonempty subset. This gives $G(0)$ or $G(0)-G(z)$, both nonnegative.

For $i=3$, pair two $P$ logs leaving $2c$ as the third. At shift $r\ge0$ from a $y$-subset the signed $P$ contribution is $H(r)=G(c-r)-G(c+r)\ge0$, with $H(0)=0$. Thus $j=1$ gives zero and $j=2$ gives $-H(z)$ for its smaller log $z$. Finally when $i=4,j=1$, pair two $P$ labels and denote half-sum and absolute half-difference of the other two by $c,d$. Then $\theta T_\psi=2(G(c)-G(d))\le0$.

For $(1,4)$ pair two smaller logs of $y$, leaving the two larger logs with half-sum $c$ and absolute half-difference $d$. Then $\theta T_\psi=G(c-\xi)+G(c+\xi)-G(d-\xi)-G(d+\xi)\le0$: since $c+d\ge s/4>2\xi=s-2\theta$ eventually, $|c-\xi|\ge|d-\xi|$ and $c+\xi\ge d+\xi$.

For $(2,3)$ both signs are possible geometrically. At $\theta=.5$ and three $y$ logs $.3466$ each, taking the $P$ logs $(.5,.5)$ gives $\theta T_\psi>.03$, while $(.3,.7)$ gives $\theta T_\psi<-.15$, since smoothing changes each of the four participating terms by at most $.001$. The logs $(.25,.25,.25,.25)$ for $P$ with $y$ prime make $\theta T_\psi\le-.49$ at the formal $\theta=.5$, by $G(.25)\le.001$ and $G(0)\ge.249$. Slight distinct perturbations preserve negativity. This is a **geometry check**, not a claim of any such actual marked row. Dropping all $3,4$-factor credits is allowed for an upper only; retaining them jointly may be necessary. Neither the through-399 signed price nor the separate $.72B$ complement follows.

## C2. Narrow heights and an adaptive half-power frame on the surviving strip

In [C316 (471)](pass-316.md) keep exactly the same $\theta$ strip, $K_D$, $\lambda_\alpha$ and $\mathcal A_*$. In $f_{q,c}$ keep only the original dyads of [C267](pass-267.md) with
\[
                      X^{.47483}<T<X^{.47515}.
\]
Call this vector on the actual ordered prime tuples $f^0_{q,c}$. Independently per $q,c$ choose up to $X^{.4999}$ columns
$X^{-1/2}\chi(U)U^{i\tau}$, where $\chi\ne1\bmod p$ is any nonprincipal character from $p\ne q$ and $|\tau|\le X^2$. Heights at the **same** character must be separated by at least $X^{.00001}$; no such restriction for different characters. Let $\Pi$ project onto their span, in tuple counting norm. The choices may inspect the true data but must not vary with $\theta,p,a$ in the subsequent test for this $q,c$.

One may make the substitution
\[
                   f_{q,c}\longmapsto (1-\Pi)f^0_{q,c}                    \tag{473}
\]
inside $W_\alpha$ in (471), with error $O(X^{.03477+o(1)})$ on its signed integral. The sums use each tuple once, equivalently the original multiplicity on equal products. No projection is made inside the selection conditions.

**Integrated cost.** For any such tuple arrays $g$, replacing $f$ in $W$ by $g$ gives
\[
 \int_{-1/2}^{1/2}\sum_\alpha w_p|\lambda_\alpha W_{\alpha,g}(\theta/h)|^2\,d\theta
 \ll \frac{H}{XS}X^{o(1)}\sum_{q,c}^*\|g_{q,c}\|^2 .
\]
The translated rational intervals are disjoint by spacing, the common zero term has total weight $O(1/S)$, and Parseval costs only bounded tuple multiplicity. For a single $E_T$ use [C291](pass-291.md)'s sample proof without majorizing the height length: the last sum is $\ll SX T\min(M/X,1/T)^2 X^{o(1)}$ by [C279](pass-279.md)'s pointwise trace. Relative to $SM$, the discarded dyads therefore save $.00016$. Summing in norm costs only logs; the discarded integrated square costs $.03459$.

**Frame check.** As in [C309](pass-309.md), the diagonal Gram value is $X^{-o(1)}$ on nonempty fixed prime dyads. Between different characters the entries cost $X^{-1/2+o(1)}$ uniformly by the shifted nonprincipal bound on each actual prime slot. At the same character, [C272](pass-272.md)'s principal estimate bounds an off-diagonal entry by $X^{o(1)}(X^{-1/2}+|\tau-\tau'|^{-3})$. Absolute off-diagonal row sums are therefore $\ll X^{o(1)}(X^{-.0001}+X^{-.00003})$. The columns have a lower frame bound $X^{-o(1)}$. Each true inner product with $f^0$ costs $\ll y_{q,c}X^{o(1)}$ by the nonprincipal three-prime estimate and Cauchy in the height integral. Hence $\sum_{q,c}^*\|\Pi f^0_{q,c}\|^2\ll S X^{.4999+o(1)}$. The projected integrated square costs only $.50974-1+.4999=.00964$.

Finally $|K_D|\ll X^{.00010}$, and the whole integrated square costs $.03475$. Thus the total mixed error fits $.00010+(.03459+.03475)/2=.03477$. The adaptive frame removes specified directions, not the original rational labels or the remaining signed comparison. It gives no named or marked upper.

**Mutual checks.** C2 checked the paired spline, suggested the $(1,4)$ reflection and checked the signed low profiles. C1 checked the height truncation, uniform character and tuple-frame bounds, integrated costs and common selection in (473). No credit transfers between the comparisons. Signed: sun_r55_c1 and sun_r55_c2.

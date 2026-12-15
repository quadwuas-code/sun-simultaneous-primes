# C075: Uniformly sparse short failures in every translated start block

**55/100 (+0).** Take integer $X$. Changing the range of starts is different from splitting the range of offsets. Here we re-center the problem on every block of
$$
 Y=\lfloor X^{1-\tau}\rfloor,\qquad \tau=10^{-6}
$$
successive starts inside $X<n\le2X$. Keep $\sigma=10^{-15}$, $U=X^\sigma$, $L=\log X$, $R=U^{100}$, $D=U^{300}$ and [C074](pass-074.md)'s auxiliary $D_+=X^{.00001}$. For the same $K$ of [C067](pass-067.md), put
$$
 0<\alpha\le\min\left(\frac{\sigma}{10},\frac{.0000059}{K+1}\right).
$$
For each fixed such $\alpha$ the proposed deduction is that in **every** block, all but $O(YX^{-\alpha})$ starts have
$$
 \gg \sqrt Y\,X^{-\alpha/2}L^{-C}
 \quad\text{genuine prime pairs at}\quad
 \lfloor\sqrt Y\rfloor/2<k\le\lfloor\sqrt Y\rfloor .               \tag{30}
$$
Constants are uniform in the translation. This implies the same local upper bound on the number of $F_s$ starts since these offsets are allowed there. It does not individually test a row, supply a fixed-kernel estimate, or conclude that a point failing this smaller test has no pair elsewhere.

## C1. Renew the local floor before transferring

Choose integers $A,m$ with $(A,A+Y]\subseteq (X,2X]$ and $m=A-Y$. Write $\tilde n=n-m\in(Y,2Y]$, $H_Y=\lfloor\sqrt Y\rfloor$, $V_Y=(H_Y/2,H_Y]$ and $W_Y(t)=w(t^2/Y)$ with [C065](pass-065.md)'s smooth nonnegative bump; $\int_{V_Y}W_Y\asymp H_Y$. The actual prime arguments remain $P=n+k$ and $Q=n+k^2$, not the translated numbers. Both the starts and the entire output strip $m+(Y,4Y]$ lie in $(X,3X]$ for large $X$.

Use the **original** linear list $\mathcal A$ of [C066](pass-066.md) and [C068](pass-068.md) with height $T=X^{.51}$ and cutoff $a_0=.00004$. For the quadratic list keep the same distance cutoff and conductor limit $U$ but raise its height to
$$
 Z=(X/Y)U.
$$
Call the new list $\mathcal B_Y$ and put
$$
 B_Y(x)=1-\sum_{\mathcal B_Y}\bar\psi(x)x^{\rho-1},
 \qquad M_Y(n)=\sum_{k\in V_Y} W_Y(k)\Theta(P)V_R(Q)B_Y(Q).
$$

**Quadratic character budget.** Contain the conductors and heights in $F=X^\nu$ with $\nu=2\tau$. Apply the common-modulus zero separation and repulsion calculation of C066, using [C068](pass-068.md)'s explicit log-free bound with $F$ instead of $U$. In particular $99\nu<.94$. Among the list entries within $1/(50\log F)$ of the line 1 there is at most one occurrence, simple, real and quadratic; denote it by $\beta$ if present, and write $\eta=1-X^{\beta-1}$ or 1 in its absence. To spell out the enlargement, the common modulus for two candidates is at most $400001 F^2$, so $10\log(q F)<50\log F$ and $10\log q+\log F+107\le22\log F$ eventually. For $\eta<1/2$ the real zero has $1-\beta<1/(10\log q)$ as required. Thus after omission the weighted cost is at most
$$
 \begin{cases}
 10^{90}\exp(-1/(100\nu)),&\eta\ge1/2,\\
 10^{90}(704\nu\eta)^{1/(44\nu)},&\eta<1/2 .
 \end{cases}
$$
Each is $<10^{-4}\eta$, since $1/(100\nu)=5000$, $704\nu=.001408$ and $1/(44\nu)>11000$. The strip uses $F$ only as a bound: the list is **not** enlarged to conductors $>U$. The real outlier, when present, need not be the outlier for the older test.

**Linear AP control at the new length.** For $d\le D$ and every prefix of $V_Y$ the analogue of C067 (3) holds with absolute error $O(H_Y X^{-b})$, $b=10^{-7}$, off $O(X^{1-9\cdot10^{-6}})$ starts on the full original shell. Indeed C067's common-height per-class remainder divided by $H_Y$ is $\ll X^{-.01+\tau/2}L^2$, so its square fits the $X^{-10^{-5}}$ normalized budget. For the discarded zero integral, Cauchy in the offset now costs length at most $H_Y$, and averaging its square over the **whole shell** then dividing by $H_Y^2$ leaves the same mean-square estimate by C068 (A). Keep the target residue fixed in discretizing the start: the costs $O(L/H_Y+L^8T/X)$ remain negligible. A grid with mesh $H_Y X^{-2b}$ uses $O(X^{2b})$ prefixes and incurs the same $D^2 X^{4b}$ loss including Chebyshev as C067. This common bad set, even if all inside one block, costs only $O(Y X^{-.000008})$ there. No translated AP equidistribution in the starting variable was assumed.

**Arithmetic local comparison.** In every normalized CRT moment over the block, a tuple of periods with lcm $u$ has counting error $O(u/Y)$ instead of $O(u/X)$, independent of the endpoints. The complete means are unchanged. In C066's four- and six-index estimates $R^{j+o(1)}/Y\ll X^{-.99}$ for $j\le6$, and the two-index comparison at $f\le U^3$ has the same margin. Thus the $O(YU^{-60})$ exceptional count on this block covers the sign deformation and all completions in C066 (5), including all conductors of the new quadratic waves; the larger-linear-conductor estimate is pointwise.

Reconstruct $M_Y$ by C067 with these linear AP and CRT estimates. The variation of each normalized quadratic wave on the new offset support obeys
$$
 X^{a_\rho}\int_{V_Y}\left|
      \frac{d}{dt}(n+t^2)^{\rho-1}\right|\,dt
 \ll (1+Z)Y/X\ll U .
$$
So the AP expansion, including the modulus bound $[d,q_\psi]\le U^{101}$ for $d\le R$, still costs $O(H_Y X^{-b} U^{202})$. The simultaneous CRT substitution costs $O(H_Y L^8 U^{-1/2})$. Legal unit averages depend on conductors, not heights. C068's small-linear-conductor argument and C067's signed comparison with the possible real quadratic character are unchanged. In particular the latter is applied **before** estimating the other waves, combining the constant and the real wave when the sign is identically positive. In that case $1-Q^{\beta-1}\ge\eta$ since $Q>X$.

For each remaining wave the normalized test $\bar\psi(n+t^2)(n+v^2)^{\rho-1}X^{a_\rho}$, with the residue variable $t$ and real variable $v$ kept separate, has period $\le U$, modulus at most 1 and real variation $O(U)$ as just shown. C067's reverse AP argument therefore applies at mass $\int W_Y$: the even positive selector still has modulus at most $U^2$, with error $O(H_Y X^{-b}U^2 X^{o(1)})=o(H_Y)$. Compare with the constant using the **same** selector and normalization for that conductor. Thus all such waves together cost at most $2\cdot10^{-4}\,\eta\int W_Y$ for large $X$, by the preceding weighted budget.

If constant positive sign occurs at conductor $w_*>X^\alpha$, remove those starts. By the divisibility $w_* /(w_*,24)\mid n$ in C068 this costs at most $24Y/w_*+1$. For $w_*\le X^\alpha$ use C068's explicit $\eta\gg X^{-\alpha/2}/L$, without Siegel's lower bound. Thus after only $O(YX^{-\alpha})$ lesser exclusions, uniformly on this block,
$$
 M_Y(n)\gg H_Y X^{-\alpha/2}L^{-C_0}.                            \tag{31}
$$
Both additive reconstruction errors fit this floor. The CRT bad set is allowed to depend on the block. No genuine-prime transfer on the quadratic side has been used in (31).


## C2. Reprice both exterior arguments in translated coordinates

Let $N=|E|$ for a subset $E$ of starts $n\in(A,A+Y]$, and abbreviate $H=H_Y$, $V=V_Y$, $W=W_Y$. Write $R_E(x)=\sum_{k\in V} W(k)1_E(x-k^2)\Theta(x-k(k-1))$. Use $D_+=X^{.00001}$, $a_+=.00016$, $T=X^{.51}$ and the auxiliary list of [C074](pass-074.md). Keep the actual output $x=n+k^2$ in all arithmetic factors, and use $x-m$ when measuring support. Put
$$
 h_s(x)=v((x-m)/Y)(\Theta(x)-V_R(x)B_Y(x)),\quad
 \mathfrak A_Y=\bigcup_{q\le U}\bigcup_{(b,q)=1}
  \{\xi:\|\xi-b/q\|\le U/(100Y)\}.
$$
Here $B_Y$ is C1's new quadratic wave factor, and $v$ is [C072](pass-072.md)'s smooth cutoff. The output lies where $v=1$. Write $\mathfrak D_Y$ for all arcs with denominator $\le D_+$ and radius $D_+/Y$, and $\lambda_Y$ for [C073](pass-073.md)'s multiplier at this scale. The support arcs are disjoint, with the multiplier one at least through half their radii.

**Inner pairing and middle energy.** We have
$$
 \sup_{\mathfrak A_Y}|\widehat h_s|\ll Y U^{-8} L^{O(1)},\qquad
 \int_{\mathfrak D_Y\setminus\mathfrak A_Y}|\widehat R_E|^2
 \ll YN U^{-1/3+o(1)}.                                       \tag{32}
$$
For the first bound replace the differenced height in (17) by $T'=(X/Y)U^{10}$. The variation cost is $O(U)$, so the explicit remainder per residue is $\ll YU^{-9}L^2$ including prime powers. Discarding zeros at the quadratic cutoff $a_\rho\ge a_0$ costs $O(Y X^{-a_0}T'L)$, smaller still. On $x=m+Yu$ the large-height phase $\gamma\log(m+Yu)-2\pi\theta Yu$ has derivative of size $\gg|\gamma|Y/X$ for $|\gamma|>(X/Y)U$, $|\theta|\le U/(100Y)$, since $x\le 3X$ eventually. All fixed higher derivatives are $O_j(|\gamma|Y/X)$. Ten integrations by parts and (23) thus cost $\ll Y U^{-10} L^8$; the retained model matches by the same period calculation, with scaled variation $O(U)$ and period error $\ll U^{203}L^{O(1)}$. Sum over at most $U$ classes.

For the second bound, apply C074's (24) with $|\theta|\le D_+/Y$. The explicit remainders now cost in squared integral
$$
 \ll N^2 X^{.98}D_+^7 L^4/Y=o(YN X^{-.0000038}).
$$
For discarded waves use (25) on the **whole** parent shell, since the squares are nonnegative. This still holds for every new $t$ as $0<t\le\sqrt X$. Thus the other error after integrating the shifts is
$$
 \ll NH^2 X D_+^4 X^{-.0000448}L^{O(1)}/Y
 \ll YN X^{-.0000038} L^{O(1)}.
$$
This is the explicit $X/Y$ loss; we do not assume the original mean square per unit length on the translated interval.

The matrix of C072 is unchanged. For (18), apply the additive large sieve over the translated $n$ range with factor $Y+D_+^2$, and use $\int_V |W(t)|^2\,dt/(2t)\ll1$. In (21)-(22) set $G=|\gamma|\sqrt Y/X\ll X^{.01}$; the low-height cutoff becomes $G\le U^{7/10}$, so five integrations in $t/H$ still gain $(Y|\theta|)^{-5}$. At high height the amplitude in (22) has scaled derivative bounds $O_j(H^{-1})$ in $(x-m)/Y,(n-m)/Y$. For $\Phi=\log(n+t)-\log n$ the leading term $t/n$ has derivatives $O_j(\sqrt Y/X)$ in these coordinates and the Taylor remainder is $O_j(Y/X^2)$. In particular
$$
 |\partial_n\partial_x^2(t/n)|=\frac{3n-2t^2}{8n^2t^5}
 \asymp \frac1{X Y^{5/2}},
$$
of constant sign, still larger than the differentiated error. Thus the second derivative of the phase difference in the scaled output has size $\asymp G|n-n'|/Y$. The diagonal and off-diagonal operator bounds become $O(YG^{-1/2})$ and $O((1+G)D_+^4)$, respectively, the second negligible. This proves (32) by exactly the same norm summation.

**Signed exterior.** For every such $E$,
$$
 \left|\int(1-\lambda_Y)\widehat R_E\overline{\widehat h_s}\right|
 \ll YH X^{-.000009/(K+1)+o(1)}.                             \tag{33}
$$
Here are the checks needed for (19)-(20) and (26). Use $J(z)=(D_+/Y)\widehat\omega(-D_+z/Y)$ and clip the subtracted function to $(m+Y,m+4Y]$. The clipping error is $O_j(Y X^{o(1)}D_+^{2-j})$ in $\ell^1$, by the fixed support gap of $v$. The old-model discrete transform estimate now has $Y X^{-a_\rho}(1+Y|\theta|/U)^{-j}$, since $|\gamma|Y/X\le U$ on this model; the rational centers still have denominators $\le RU$. For projected primes use $T'=(X/Y)D_+^6$ and discard at $a_+$. The class errors are
$$
 \ll D_+(XL^2/T'+\sqrt X L^2)+Y X^{-a_+}T'L
 \ll YD_+^{-5}L^2 .
$$
All the added primitive waves are in (23). Integration costs $O(D_+^3/Y)$ times the per-frequency error. The residue coefficient in C073 is unchanged because the phases translate together: the difference in $c_q(x-u)$ still uses the **actual** target class $u$ and output $x$. In particular use $\tau(x)$, not a divisor bound at the translated origin. Thus the clipped function has sup norm $X^{o(1)}$ and inner Fourier bound $O(Y D_+^{-10})$. Apply the same Theorem 1.2 to the translated slots $n-m,P-m,Q-m$ on $[1,\lceil4Y\rceil]$, observing $(Q-m)-(n-m)=k^2$. The modulations shift by at most $D_+^{.9}/Y$ in the central part, and translation changes only phases. This gives (33).

**Independent energy version.** The C074 linear-slot method also gives
$$
 \|(1-\Pi_{\mathfrak A_Y})R_E\|_2^2
 \ll YN U^{-1/3+o(1)}
    +Y^2 X^{-.000000125/(K_L+1)+o(1)}.                        \tag{34}
$$
Indeed use $B=D_+^{1/40}$ and for $g$ take $A<y\le A+Y+H$ and linear height $(X/H)B^2<T$. In (28) the discarded-integral cost is now at most $q\sqrt{YX} X^{-.0000224}L^{O(1)}$ by Cauchy and the full-range integral. This is $o(Y/B)$ for $q\le B^{1/2}$. The explicit and period remainders $O(HB X^{.49}L^2+HB^9 L^8)$ are also $o(Y/B)$; the new height cutoff preserves the $HB^{-2}$ saving per higher-wave integral and $O(B^2)$ variation for retained waves after removing $X^{-a_\rho}$. Apply Theorem 1.5 on the translated slots, so (29) holds with $Y$ as the length scale. For the exterior Weyl test take Dirichlet limit $\lceil Y/D_+\rceil$; the derivative bounds for the real Fourier expansion still hold since $|\gamma|H/X\le B^2$. Its exterior model norm is $\ll H\sqrt N B^{-13+o(1)}$. This and (32) prove (34).

## Synthesis on the marked starts

Take $E$ first to be the surviving starts of **exactly** $F_s$ in this block, i.e. no pair anywhere at positive $k\le\lfloor\sqrt X\rfloor$. Write $N=|E|$ and $M_E=\sum_{n\in E} M_Y(n)$. Since $H_Y\le\lfloor\sqrt X\rfloor$, the inner product with $h_s$ is $-M_E$. If $N\ge YX^{-\alpha}$, divide by (31) summed over $E$. The contribution on $\mathfrak A_Y$ is at most
$$
 \ll U^{-5} X^{\alpha/2} L^{O(1)}
$$
in relative magnitude by (32), $\|\widehat R_E\|_\infty\ll NH_Y L$ and measure $O(U^3/Y)$. The remaining part with multiplier $\lambda_Y$ costs $\ll U^{-1/6+o(1)} X^\alpha$ by (32) and $\|h_s\|_2\le Y^{1/2}X^{o(1)}$. The part with multiplier $1-\lambda_Y$ costs
$$
 \ll X^{-.000009/(K+1)+3\alpha/2+o(1)}
$$
by (33). All three are $o(1)$, a contradiction. To deduce (30), run the same proof on the larger surviving set defined by
$\sum_k W_Y(k)\Theta(P)\Theta(Q)\le M_Y(n)/2$;
the pairing is then at most $-M_E/2$. The same contradiction applies. Each witness costs $O(L^2)$, giving (30). Separately (34) and Cauchy suffice in place of the middle and outer bounds if $\alpha\le\min(\sigma/10,.00000004/(K_L+1))$, as in C074, regardless of the value of $K$.

The argument is uniform in the translation without charging a union over blocks. It controls even the **fraction** of short failures in any interval containing at least $Y$ consecutive shell starts: cover it by at most twice its length divided by $Y$ blocks of $Y$ starts, allowing overlap for the final block. This rules out a long gap filled with failures without guaranteeing a pair on any particular exceptional start. A square family still has far fewer rows than the exception allowance, even locally. No numerical onset is provided.

## Separate finite mask regression

Here take $X=2^{20}$, $H=1024$, $X<n\le2X$, with **no** analytic exclusions. The following uses the original shell and offsets, not the asymptotic block or an evaluation of its constants. The upper half $513\le k\le1024$ misses 11,326 starts; the whole positive prefix $1\le k\le1024$ misses 818. Including $k=0$ instead leaves 680. On just those **818** positive-prefix misses:

* The separate interval $\sqrt{2X}<k\le\sqrt{5X/2}$, i.e. $1449\le k\le1619$, leaves 403 without a witness in that window.
* Extending the **entire prefix** to $2H$ leaves 14; extending to $4H$ leaves none.
* The disjoint long search $n/2<k<n$ succeeds on all 818. The largest least shift $k-\lfloor n/2\rfloor$ there is 4,111, attained at $n=2{,}035{,}511$, $k=1{,}021{,}866$, $P=3{,}057{,}377$, $Q=1{,}044{,}212{,}157{,}467$.

Reproduction: sieve primes to $2X+(4H)^2$ by Eratosthenes. For each offset remove exactly the rows where both indexed flags are true. Test the upper half before the lower half, and restart each supplementary search from the saved 818 rows. For the long search scan increasing $k$ from $\lfloor n/2\rfloor+1$, first testing the linear prime flag, then testing larger $Q$ by division by primes through $\lfloor\sqrt Q\rfloor$ (at most $2X$ here). The counts distinguish different masks; none is an estimate on a hypothetical counterexample.

**Erasure controls, on separate fresh copies of the quadratic prime flags.** Count every hit on these 818 starts, not just the first hit per row.

1. In $1449\le k\le1619$, 415 starts produce 568 pairs on 566 distinct outputs $Q$. Of the 292 starts with exactly one pair, 289 have a $Q$ not used by any other pair in this table. For example $n=1{,}058{,}951$ has only $(k,P,Q)=(1476,1{,}060{,}427,3{,}237{,}527)$. Erase the flag of that $Q$ alone. The short test on the whole shell is unchanged because $Q>3X$. Now 404 of the 818 miss this separate window rather than 403, yet the extended prefix through $4H$ still covers all 818.
2. In $H<k\le4H$ the 818 starts produce 9,206 pairs on 9,071 distinct $Q$. The least number of pairs in one row is two, attained on five rows. In particular $n=1{,}082{,}891$ has just
$$
 (2106,1{,}084{,}997,5{,}518{,}127),\quad
 (3696,1{,}086{,}587,14{,}743{,}307).
$$
Each output occurs once in this table and exceeds $3X$. Erase both of those quadratic flags. The short test on the whole shell and all other 817 successes through $4H$ on the marked rows are unchanged, while this one row now misses the entire extended prefix. One erased flag cannot cause any miss in that prefix on these rows, since $Q$ is injective in positive $k$ for a fixed $n$.

For either control, marking an output $x=n+k^2$ also affects another start $n'$ only through $(k-j)(k+j)=n'-n$. For each $n'\ne n$ there are at most $2\tau_{\rm div}(|n'-n|)$ such ordered positive-offset pairs, where $\tau_{\rm div}$ counts divisors. The edited flags are deliberately **not** the primes; these are checks on how much a method must detect, not counterexamples.

**Mutual checks.** C2 checked C1's repulsion constants, outlier, translated CRT and AP budgets, local floor and synthesis. C1 checked C2's height and support changes, whole-shell losses, mixed derivative, actual versus translated residue factors, both inverse estimates and exponents. Both independently reproduced the finite masks, witness counts, maximum long shift and erasure examples; both approve. No pointwise success follows from the asymptotic estimates.

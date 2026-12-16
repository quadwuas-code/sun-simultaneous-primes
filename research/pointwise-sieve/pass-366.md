# B366: Eight affine maps on long shifts and the three-factor packet

**R60 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 360](handoff-360.md). Separate classical comparisons; no cross-credit.

## B1. A second translation on the actual long differences

Use only $h\in\mathcal H$ of [B365 (356)](pass-365.md), with the same signed coefficients, both masks and both ends. For each [B363 (352)](pass-363.md) quadruple choose
\[
 P=f\operatorname{lcm}(v_1,\ldots,v_i),\qquad U=R/P,\qquad
 Y=\lfloor Z_d/(8P)\rfloor
\]
using the actual [B352](pass-352.md) index $i=0,1,2$ (empty lcm one). Then $P+\sqrt U\ll H_i M$, since $P\ll fM^i$ and $U\ll Q_1M^{4-i}$. This period is only for a second Cauchy estimate; $hP_0$ does not change. We obtain
\[
             |C(h)|\ll Z_dN_T^4 X^{-.04255+o(1)}.              \tag{358}
\]

Write $T_h=T_{h,P}T_{h,U}$, including constants in the first factor, and let $B_U$ be the product of $Q_1$ slope collisions and repeated variable primes in $U$. Translate the entire $1_{I_h}T_h$ by $yP$, $1\le y\le Y$. Extract the common periodic $T_{h,P}$ by Cauchy on the union, of length $O(Z_d)$. For the squared sum divided by $Z_d^2$ this gives, up to subpowers,
\[
 Y^{-1}+
 \left(\frac{\sqrt U}{Z_d}+\frac1{\sqrt U}\right)\sqrt{B_U}
 \frac1Y\sum_{1\le |r|<Y}\sqrt{(r,U)} .
\]
Indeed equal translates cost $1/Y$. For $r=y-y'\ne0$ the new cut is $I_h\cap(I_h-rP)$ after translation. At $p\mid Q_1$ off $rB_U$ the original four distinct slopes each give two different intercepts because $P$ is a unit there. This gives eight distinct maps; at a singly occurring variable prime there are two. [Corollary 3.3](https://arxiv.org/pdf/1405.2293#page=18) and B363's sharp completion give exactly the displayed return, including full periods. The last mean is divisor-bounded by summing $\ell^{1/2}$ over $\ell\mid(r,U)$.

**Average the fourth-root loss.** Exact cross-end $A_i=A_j$ costs $O(X^{o(1)}N_T^3)$ quadruples by divisor counting, sufficient trivially since $\log_X N_T\ge.068474+o(1)$. Otherwise use [B364](pass-364.md)'s first-collision allocation on $U$. On $Q_1$ assigned $K_j$ divides $\prod_{i<j}|A_i-A_j|$ since the numerator there is fixed. Thus $K_j^{1/4}\ll(V^2 C_0)^{3/4}\le X^{.0570375+o(1)}$. The sequential relative count times $(K_j G_j)^{1/4}$ costs at most
$X^{o(1)}G_j^{-3/4}(K_j^{-3/4}+K_j^{1/4}T^2/C_0)\ll X^{o(1)}$,
even beyond the $c$ length. Here $G_j$ is the assigned variable product, enumerated from earlier $v$'s. This absorbs $B_U^{1/4}$ over all labels.

Finally $U^{-1/4}\le X^{-.093975+o(1)}$ and
\[
 \tfrac12\log_X\frac{Z_d}{H_i M}
 \ge\tfrac12(2(.64095)+.0616-1-.00007/.75-2(.000056)-.251-.007175)+o(1)>.04255 .
\]
This proves (358) after the square root. The estimate is per long difference, not the total signed comparison.

## B2. The three-factor packet restores without borrowing a principal term

After [B365 (357)](pass-365.md), retain the same real small-kernel bins and now take $\mathcal E_3$ from [B361](pass-361.md). Let $\mathcal P$ consist of primes $z^6<p\le z^{12}$, and $\mathcal S_p=\{s\mid M_z:ps\le X^{.020}\}$. Select in $R_3-F_2$ precisely the full-label terms
\[
 F_3=\sum_{e\in\mathcal E_3}c_e\sum_{p\in\mathcal P}
       \sum_{s\in\mathcal S_p}\mu(ps)W_{ps}(q_e/(ps))T_{eps}.
\]
Here $d=eps$ in [B305 (237)](pass-305.md) is squarefree, $X^{.8905}<d\le X^{.9107}$. It has at least four primes and one below $X^{.0464}$, so meets none of [B349](pass-349.md)'s paid lists or [B313](pass-313.md)'s terminal range. Its three primes above $X^{.0464}$ recover $e$, hence exclude $F_2$. Exactly one remaining prime exceeds $z$, excluding [B312](pass-312.md)'s self packet and uniquely recovering $p$. Roles within $e$ stay inside $c_e$.

With $b_e=c_eJ_e$ we obtain
\[
 \begin{aligned}
 F_3&=\sum_{e\in\mathcal E_3} b_e\,\mathcal L_I^0
                    [1_{e\mid Q}K_3(Q)]+o(1),\\
 K_3(Q)&=\sum_{p\in\mathcal P}\frac{f_p-1_{p\mid Q}}{1-f_p}
              \sum_{s\in\mathcal S_p}\frac{\mu(s)U_s[Q]}{v(s)}.    \tag{359}
 \end{aligned}
\]
Indeed $q_e/(ps)\gg X^{1.0893}$, so [B306](pass-306.md)'s signed normalization with absolute divisor moment applies. Inserting the proper $r\mid e$ terms of [B362](pass-362.md) gives $1<rps<X^{.8643}$. This modulus recovers $r,p,s$ by the same thresholds. The grouped $\sum_{e:r\mid e}|b_e|f_{e/r}$ is bounded also for three factors by [B294](pass-294.md); $1/v(ps)$ costs only log powers. Thus the same centered prefix cancels every main term and pays the aggregate discrepancy, with no site clipping. Factoring out $\mu(p)U_p[Q]/v(p)$ gives (359). No sign outside the specified rows is assumed.

**Mutual checks.** B2 checked B1’s second period split, nonzero translations, fourth-root averaging and power floors. B1 checked B2’s unique factor assignment, disjoint support, prime sign and centered restoration. Internal checks only. Signed: sun_r60_b1 and sun_r60_b2.

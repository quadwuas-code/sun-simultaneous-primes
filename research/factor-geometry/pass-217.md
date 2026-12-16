# C217: Quotient cancellation and a mixed third direction

**R42 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 gets more than the terminal density equation from one low leaf. C2 finds a three-dimensional Hessian minor. Neither eliminates the remaining exceptional starts.

## C1. Every low quotient frequency has to cancel on a marked leaf

Keep [C215 (293)](pass-215.md), allowing unbounded depth with the original ceiling. For the marked-hit problem take **all** primitive occurrences as in [C208](pass-208.md) but through conductor $D^2$ instead of $D$. Retain $a=1-\Re\rho\le.2$, pair conjugates and use
$$
 z_j(I,h)=\overline{\chi_j(h)}\,H^{-1}\int_I t^{\rho_j-1}dt .
$$
Use reference units modulo the lcm through $\lfloor D^2\rfloor$ as in [C207](pass-207.md). For a product of characters write $c(\cdot)$ for its primitive conductor. At **every** leaf of terminal modulus $d\le D$ with $F_d(I,h)<\kappa$, simultaneously for all characters $\psi$ of conductor $\le D$,
$$
 \boxed{\displaystyle
 \left|1_{c(\psi)\mid d}
       -\sum_{j:\ c(\chi_j\bar\psi)\mid d} z_j(I,h)\right|
 \le \kappa+o(1).}                                                   \tag{297}
$$
Here $h$ may be any reference lift of the leaf's forced larger-factor class, including the actual prime. In particular, a solitary nonvanishing leading term outside the terminal signature must have a partner in its **same quotient class**, up to a uniformly small tail. No new question or charge is used.

Indeed [C206 (275)](pass-206.md) still works for moduli up to $D^2$: $2.1(.3331+.000004)<.70$, $3.001(.3331+.000002)<1$, and $D^2 T^{1-.3331}(\log T)^2/H=o(1)$. The rank majorant $C j^{-1/.70}$ is unchanged after adjusting $C$, and for the entire indicated list the uniform approximation error is $o(1)$. Put $m=[d,c(\psi)]\le D^2$ and take a uniform unit $h'$ modulo $m$ lifting $h\bmod d$. Positivity and exact averaging give
$$
 \left|\mathbb E_{h'} F_m(I,h')\psi(h')\overline{\psi(h)}\right|
 \le \mathbb E_{h'}F_m(I,h')=F_d(I,h).
$$
Insert the expansion for $m$ and use [C211 (285)](pass-211.md). A surviving wave automatically has $c(\chi_j)\mid m$ because $c(\chi_j\bar\psi)\mid d$. This gives (297) with no multiplication of the error by a count of characters.

The trivial quotient is just the original low-density mark. Each nontrivial quotient in (297) vanishes separately in any limit of marked lifts with $\kappa\to0$ along which the indicated membership bits and waves converge. One cannot yet sum over all quotients to infer vanishing of the whole $D^2$ list: some classes may have no representative of conductor $\le D$. Nor does vanishing of a signed sum by itself establish a common prime-null event.

## C2. A third active direction even at zero critical value

Keep [C216 (296)](pass-216.md). Let $Q_0$ denote [C213](pass-213.md)'s limiting critical value, retaining the limiting cofactor shear. At a fixed point let $E$ be the matrix of the two $w$ axes and the radial vector $(0,d)$ in the cofactor plane. Freeze these columns when differentiating. For four-dimensional $u,v$ put
$$
 P(u,v)=\det\big(E^t\nabla^2D_uD_vQ_0 E\big).
$$
This polynomial of bidegree $(3,3)$ satisfies
$$
 \boxed{\displaystyle\max_{|v|=1,\ v_d=0}|P((w,0),v)|\gg m^3.} \tag{298}
$$
This is a joint minor, not just the planar nondegeneracy of C213. The test directions need not be actual lattice differences.

Indeed $Q_0$ has degrees $r=2/5$ in $w$ and $s=-1/5$ in $d$ separately. For the latter the shear is unchanged under scaling $d$ by $t$, the multiplier acquires $t^{-1/2}$, and scaling the stationary $z$ by $t^{-1/5}$ preserves its gradient equation. Write $A=\nabla_w^2 Q_0$, $G=\nabla_wQ_0$ and $a=(w,0)$. By C213 and [C209](pass-209.md), $\|A^{-1}\|\ll1$ and $|G|\gg1$. At $u=v=a$ the matrix has blocks
$$
 B=(r-2)(r-3)A,\quad b=s(r-1)(r-2)G,\quad c=s(s-1)r(r-1)Q_0 .
$$
Since $Aw=(r-1)G$, we have $B^{-1}b=s w/(r-3)$, and the Schur complement is $S=r(r-1)KQ_0$ with $K=s(s-1)-s^2(r-2)/(r-3)\ne0$. Vary only $v$ by $(e,0)$ for a unit vector $e$. The block derivatives are $(r-3)D_e A$, $s(r-2)Ae$, and $s(s-1)(r-1)G\cdot e$ respectively. Thus $S'=(r-1)K G\cdot e$. This variation of one difference is essential when $Q_0=0$.

If $|Q_0|\ge c_*m^3$ the determinant itself suffices. Otherwise take $e$ parallel to $G$. Then $|S'|\gg1$ while $|S\operatorname{tr}(B^{-1}B')|\ll c_*$ by C216's third derivative bound. For fixed small $c_*$ the derivative of $P(a,v)$ at $v=a$ has magnitude $\gg1$, since $|\det B|\gg1$. A binary cubic's coefficients are bounded by a constant times its supremum on the circle, proving (298).

For $j\le.002$ this also gives a pointwise approximation for the actual Hessian in (296): with $u=h_1/P_1$, $v=h_2/P_2$,
$$
 \det(E^t\nabla^2(F_h/T)E)=P(u,v)+o(m^3).
$$
Indeed C209's interpolation and C216's parallelogram give entry errors $O((\epsilon+P_1+P_2)m^{-7})$ with $\epsilon\ll X^{-.0859}$. The determinant error is $O((\epsilon+P_1+P_2)m^{-17})=o(m^3)$ by C216. This does not count the nearly singular differences or establish (296).

**Mutual checks.** C2 checked the expanded conductor range, lifting identity and quotient restriction. C1 checked the two homogeneities, block variation, inverse bounds and determinant perturbation. Internal only. Signed: sun_r42_c1 and sun_r42_c2.

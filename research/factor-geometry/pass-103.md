# C103: Matched frequency lattices and a larger exterior band

**55/100 (+0).** Near squares we can remove two independent short matches between frequencies by counting solutions of a modular hyperbola. Separately, the full single-start test can move one slot outside a much larger rational band, provided a signed pair correction is kept. Neither bound reaches the missing start.

## C1. A nonlinear two-frequency deletion by a short modular-hyperbola count

Use the remaining kernel $P_h S Q$ from [C101 (65)](pass-101.md) and the energies of [C102 (67)](pass-102.md). Here is a different deletion, using the **two original frequencies**, not solely their difference. In the block product a shift by $u,v$ in its two offsets changes the quadratic phase by a linear phase with coefficients $2u\xi,-2v\eta$. A near match can leave a slow phase along the common direction of length $H$ and in the transverse direction of length $h$. We remove pairs of frequencies supporting **two independent** matches of this kind at short shifts.

Fix $C\ge1$. For $i=1,2$ suppose there are integers $r_i,a_i,t_i,b_i$ with
$$
 |r_i|,|t_i|\le Ch,\quad
 e_i=\xi r_i-a_i,\quad f_i=\eta t_i-b_i,\quad
 |e_i|,|f_i|\le C/h,\quad |e_i-f_i|\le C/H.
$$
Require $r_1a_2-r_2a_1\ne0$ and $J=t_1b_2-t_2b_1\ne0$. The shifts $2u,2v$ are included; no parity condition is imposed. On $|\xi-\eta|\le1/(4h)$ modulo one, the set of such pairs has
$$
 \boxed{\displaystyle
 \sup_\xi\operatorname{meas}\{\eta\}+\sup_\eta\operatorname{meas}\{\xi\}
      \ll_C X^{-.580+o(1)}.}                                             \tag{69}
$$
Consequently the absolute kernel outside (65) on these pairs has row and column integrals $\ll_C X^{.476+o(1)}$, by C102's $X^{1.056+o(1)}$ pointwise bound. It costs $\ll X^{1.476+o(1)}$ even with the genuine prime transform on both sides. This does not require that *all* large block products admit these matches.

### A line constraint with a large intercept

Fix $\xi$ and lift the other point near it. All integers and interval centers below have size $X^{O(1)}$, taking $\xi$ in a fixed unit interval. There are $O_C(1)$ choices of the first two vectors $(r_i,a_i)$ once an independent pair exists. Indeed $(r/h,h(\xi r-a))$ has bounded coordinates here. Its determinants with a fixed independent pair are bounded integers and determine the vector uniquely. Also $\max|e_i|\gg_C 1/h$ by that nonzero determinant. Relabel so $|e_1|$ is maximal. Likewise $1\le |J|\le 2C^2$ and $\max |t_i|\gg_C h$. Since $J=t_2 f_1-t_1 f_2$,
$$
 t_2=\alpha t_1+J/e_1+O_C(h^2/H),\qquad \alpha=e_2/e_1.
$$
Choose coprime integers $A,B$ with $1\le B\le X^{.140}$, $|B\alpha-A|\ll X^{-.140}$. Put
$$
 V=B t_2-A t_1,\qquad Y=B b_2-A b_1 .
$$
There are $O_C(X^{.100}+B X^{-.020})$ possible $V$ by the line constraint, since $h^2/H\ll X^{-.020}$. Moreover $|V|\asymp_C Bh$ by the nonzero intercept, and $|Y-\xi V|\ll_C B$ by proximity of the frequencies.

For fixed $V$ choose $\lambda A\equiv1\bmod B$ with $|\lambda|\le B$ (take zero at $B=1$). Then $x=(t_1+\lambda V)/B$ and $(b_1+\lambda Y)/B$ are integers and $t_1 Y-b_1V=BJ$, hence
$$
             xY\equiv J\bmod |V|.
$$
Here $x$ ranges over an interval of length $O_C(h/B)$, $Y$ over one of length $O_C(B)$. Each solution determines the original integers: recover $t_1$ from $x$, $b_1$ from the determinant, then $t_2,b_2$ from $V,Y$.

### Count the modular hyperbola inside this thin rectangle

Write $U=h/B$, $E=U^{1/3}$, $m=|V|$. We claim at most $X^{o(1)}\min(B,E)$ solutions in the indicated intervals. The bound $O_C(B)$ follows by fixing $Y$: its gcd with $m$ divides $J$, and $U\ll_C m$. Assume now $B\ge E$. Use nearby integer endpoints $x_0,Y_0$ and $x=x_0+u$, $Y=Y_0+v$. By simultaneous pigeonholing choose
$$
 1\le d\ll h/E^2,\quad a\equiv dY_0,\quad b\equiv dx_0\pmod m,\qquad
 |a|\ll mE/U,\quad |b|\ll mE/B.
$$
Indeed split the two fractional-part coordinates of $(Y_0/m,x_0/m)$ into $\lceil U/E\rceil,\lceil B/E\rceil$ bins and difference two multiples in the same box. Take $c$ a least absolute residue of $d(x_0Y_0-J)$ modulo $m$. Then
$$
 d u v+a u+b v+c=j m,\qquad |j|\ll_C E
$$
since $d h/m\ll_C U/E^2=E$. For each such integer $j$,
$$
 (d u+b)(d v+a)=ab+d(jm-c)\equiv d^2J\bmod m .
$$
The right side is **nonzero**: $d^2|J|/m\ll_C U/E^4=1/E=o(1)$, whereas $d^2J\ne0$. The divisor bound gives $X^{o(1)}$ choices per $j$, proving the claim.

Now $\min(B,E)\le h^{1/4}\ll X^{.060}$ and $B X^{-.020} E\ll X^{.154}$. Thus there are at most $X^{.160+o(1)}$ configurations in total. Each permits length $O_C(1/(Hh))$ in $\eta$ by the matched residual on the larger $|t_i|$. This gives (69) and the reverse bound by symmetry. The remaining single-direction and diffuse cases are open. In particular no inference about a witness at a square follows.

## C2. Push one full slot beyond a much larger rational band, pricing the isolated-slot correction

Return to [C096 (56)](pass-096.md) **without changing** its $\mathcal G_n$, $\mathcal C_z^*$, $x_k$, $.80$, or $1_{S_n>0}$. Write $T=D^{2500}=X^{2.5\cdot10^{-12}}$. On every active offset put
$$
 c_k=(\Pi_T F)(Q)-(\Pi_D F)(Q)+.80(\Pi_D g)(Q),\quad
 y_k=x_k+c_k=((\Pi_T-1)F)(Q),\quad C_n=\sum_k c_k .
$$
The multiplier in $y$ vanishes throughout the inner half-widths $T/(2M^2)$ at every denominator through $T$. This assertion is **before** multiplying by the actual arithmetic selector. Uniformly, including the possible suppressed sign,
$$
 \boxed{\quad c_k>.799\,(\Pi_T g)(Q)\gg\log L .\quad}                       \tag{70}
$$
The coefficient improves to $.883$ if the enlarged list below has no outlier of conductor $\le T$ or if its character takes value $-1$ here. Thus on every selected start even the **unshifted** exterior loss $\sum y_k$ must exceed this new charge $C_n$.

### Check the larger scale and compare the two prices before bounding the error

Use [C093 (50)](pass-093.md)'s $F,g,H_j,b_j,Y$ unchanged. At scale $T$ take height $T^7$, cutoff $1-\Re\rho<.00008$. For a dyadic prime variable of size $A\gg z$, the per-unit-class cumulative error after differencing [Thorner-Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9) and dropping the other zeros is
$$
 \ll AL^3/T^7+\sqrt A\,L^2+A^{1-.00008}T^7 L\ll AT^{-6},
$$
since $.00008/2200000>13(2.5\cdot10^{-12})$. Modulation costs $O(T)$ in variation, summing classes costs $O(T)$ and arc measure is $O(T^3/M^2)$. Hence the ordered-products transfer in C093 costs $O(T^{-1}L^{O(1)}+T^3L/z)$ including repetitions.

Take the joint list for both computations, enlarging conductors to $T^7$ in the bound. Relative to $z$ the height exponent is $\tau=.0000385$. With $\eta=1-z^{\beta-1}$ for the possible real outlier of [C077](pass-077.md)'s proof (one if absent), the remaining sum of $z^{\Re\rho-1}$ is $<10^{-12}\eta$. Indeed [Thorner-Zaman Theorem 1.2](https://arxiv.org/pdf/2208.11123#page=2) gives $\le10^{89}(T^7)^{99a}$ for distances $\le a$ through $.00008$ by a right limit. Summing in bins of width $1/\log z$ with the C077 exclusion and [repulsion](https://arxiv.org/pdf/2410.06082v3#page=1) gives respectively $10^{90}e^{-1/(100\tau)}$ if $\eta\ge1/2$ and $10^{90}(704\tau\eta)^{1/(44\tau)}$ otherwise, both sufficient. The smaller $D$ list still uses C093's original cutoff and height.

For $U=D,T$ write
$$
 B_U(Q)=C(U)-1_{w\le U}\psi(Q)Q^{\beta-1}C_w(U),\qquad
 f(Q)=\sum_j b_jH_j(\log_Y Q),
$$
omitting the second term if absent. By C093's common-character inversion on these rough numbers,
$$
 (\Pi_U F)(Q)=(f(Q)+O_*(10^{-6}))B_U(Q),\qquad
 (\Pi_U g)(Q)=(1+O_*(10^{-6}))B_U(Q)
$$
where $O_*(e)$ denotes modulus at most $e$. Indeed the same simplex bound $\sum j|b_j|A_j<3$ and kernel norm give the same $10^{-7}\eta C(U)$ allowance as in C093. The transfer and real-wave smoothing errors are $o(B_U)$ since $B_U\gg\log L$ by C077 (5) and its small-conductor bound. Crucially the **same** $f$ occurs twice, with $.8836<f\le1+o(1)$ by the $.11635$ tail there.

We have $B_D\le(1+o(1))B_T$. For a positive exceptional sign put $s=Q^{\beta-1}$ and use
$$
 B_U=(1-s)C(U)+s(C(U)-1_{w\le U}C_w(U)).
$$
The second bracket is $(1+o(1))\log\min(w,U)$ for growing $w$ by (5); for bounded $w$, $s=o(1)$ by the real-zero floor. Without a suppressing sign at $T$, $B_D/B_T\le(2+o(1))/2500$. Subtracting at fixed $f$ gives
$$
 c_k\ge(f-10^{-6})B_T-(f-.80+2\cdot10^{-6})B_D ,
$$
which gives both assertions. One cannot assign the ratio $2/2500$ to a severely suppressed output.

### The signed mixed sum and the necessary pair correction

Let $\Gamma_n=\sum_{i,j\ {\rm incompatible}}x_i x_j$ sum over ordered offsets failing C096's first pair rule, including equality. Set
$$
 \mathcal E_n=\sum_{\mathcal G_n}x_{k_1}x_{k_2}x_{k_3}y_{k_4}.
$$
For every fixed $\epsilon>0$,
$$
 \left|\mathcal A-\sum_{S_n>0}\big\{\mathcal E_n+
                3S_n\Gamma_n C_n-S_n^3 C_n\big\}\right|
 \le\epsilon\mathcal H+O_\epsilon(X^{1.0495+o(1)}M^2).                       \tag{70a}
$$
In fact subtract the term with $c$ in the last slot. In inclusion-exclusion for that term, graphs with slot four isolated give $C_n(S_n^3-3S_n\Gamma_n)$ up to $O(L^4 M^2J^2)$, $J=X^{.024}$: two or three edges on the first three slots force a connected triple with $O(MJ^2)$ choices. If slot four is not isolated, **all isolated slots give $S_n$**. The same spanning-tree and Young bounds as in (56) give $\epsilon S_n^4+O_\epsilon(L^4M^2J^2)$ since $|c_k|\ll L$. The four-slot resonance cost is unchanged. This proves (70a).

Thus the same one-sided $X^{1.0498}M^2$ bound on the sum in braces is equivalent to the target by (56), taking $\epsilon<1/2$. The sign of $\Gamma_n$ has not been assumed; discarding its term just by size could swamp the singleton budget. The favorable $S_n^3 C_n$ term alone does not control the remaining exterior.

**Mutual checks.** C2 checked the determinant, intercept, inverse congruence, nonzero hyperbola and exponents of (69). C1 checked the explicit-formula scales and zero count, common density, suppression comparison and signed pair correction of (70)-(70a). Neither result assumes a prime pair at the original missing start.

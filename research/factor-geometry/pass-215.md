# C215: Fixed-depth joint questions and two-direction cancellation

**R41 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 pays actual reciprocal fees on fixed-depth adaptive paths, including joint offset and factor questions. C2 improves the signed complete-root exponent to .003200, still short of the small-gcd target. Neither gives two primes on every row.

## C1. Fixed-depth adaptive inspections at actual prime cost

Classically [C214](pass-214.md)'s proposed extension holds. For every **fixed** $r_*$ keep the full [C213](pass-213.md) conclusion, allowing $r_*$ successive larger-prime questions, with the nested path ceiling $D$, terminal overlap budget and actual fees of C214. Constants may depend on $r_*$. There is also a joint version below. This does not give constants uniform in growing depth.

### Cover continuation rules from the bottom up

Use [C214 (291)](pass-214.md). We detail the measurable approximation needed at each level. Suppose a current input $a$ has an admissible next choice $c$ with a specified joint finite measure on $(a,c)$, and each $(a,c)$ gives a Borel event $K(a,c)$ in wave space. Let $w_a$ be the current wave law. At any tolerance $\tau>0$ there exist countably many admissible Borel rules $c_i(a)$ such that for almost every $(a,c)$,
$$
           w_a\big(K(a,c)\triangle K(a,c_i(a))\big)<\tau
                    \quad\text{for some }i.
$$
Use exactly [C213](pass-213.md)'s conditional binary sampling, now with C214's binary encoding of the choices, and separability in $L^1(w_a)$. Assign the first such index. Use any admissible fallback on null sets; finite-prefix selection is Borel.

At the last level take $a=(v,H_{r_*})$, $c=s$, joint measure $\sigma A_v$, $K=Z_s$, $w_a=w_{r_*}$, tolerance $\eta>0$. This supplies countably many terminal rules indexed by $i_{r_*}\ge1$. Continue downwards for $j=r_*-1,\ldots,0$. For **each fixed** suffix $\mathbf i=(i_{j+1},\ldots,i_{r_*})$, use
$$
 a=(v,H_j),\quad c=\xi_{j+1},\quad
 \text{joint measure }\sigma N_{j,v},\quad w_a=w_j,\qquad
 \tau_{\mathbf i}=\eta\,2^{-\sum_{l>j} i_l}.
$$
Here $K(a,c)$ asks if the terminal wave evaluation vanishes when the next record is $c$, its next answer is $w_c(z)$, and the already constructed suffix rules run thereafter. This is Borel, setting the event empty on invalid inputs. The new rules have index $i_j$ and may depend on the fixed suffix. At the root, every complete index tuple thus gives an observable policy depending on $v$, not the tested row.

Assign the indices to the tested data in the same bottom-up order. The resulting partition uses only $(v,H_{r_*},s)$, since all the distances integrate against the recorded laws. Its exceptional null sets are negligible for $G$ by C214's prefix bounds and for $\lambda$ by the marginal of (291). On each piece the corresponding comparator zero set is hit-null by (291), whereas $Z_s$ carries the hits. Thus $\|\lambda\|$ is bounded by $CK_0$ times the $G$-mass of disagreement with the assigned complete policy.

Under $G$, replace the actual final signature by its terminal rule, then replace successive earlier choices by their assigned rules. The first disagreement costs at most $\eta$ by the terminal conditional law. At step $j$ and fixed suffix, drop the restriction that this suffix was assigned. The current history and candidate $\xi_{j+1}$ are still the actual ones; the selected $i_j$ for that suffix depends only on these and $v$. Thus C214's prefix bound integrates the disagreement at cost at most $\tau_{\mathbf i}$ against $w_j$, **without** summing the same price over the possible $i_j$. Summing over suffixes costs at most $\eta$ at this step. In total
$$
          \|\lambda\|\le CK_0(r_*+1)\eta .
$$
Let $\eta$ decrease to zero to contradict positive mass. C213's final order of charges gives the assertion.

### An offset can guide the next question, too

In a separate budget, on each row, band and cell use one deterministic tree of the same fixed depth and nested moduli, now observing **both** $(k,p)$ at every step. This also reveals $q$. Choose each next modulus from the full earlier answers. At each terminal leaf $\ell$ modulo $d_\ell$ with compatible answers $(x,a)$ delete any subset $\mathcal D_\ell$ of the cell primes in its forced larger-prime class. The same conclusion holds for
$$
 \boxed{\displaystyle
 \sum_{T,g,I}\sum_{\ell}
 \frac{\varphi(d_\ell)\sum_{q\in\mathcal D_\ell}1/q+H b_\ell/(TL)}
      {R U_{n,d_\ell}\varphi(d_\ell)}
            \le\varepsilon ,} \tag{293}
$$
where $b_\ell$ is the nonempty proper subset indicator in (281). This uses the actual reciprocal charge for a full class instead of [C205](pass-205.md)'s geometric price. The leaves partition the compatible data, so there is no further overlap factor.

Indeed under the reference draw an independent uniform legal offset modulo the common lcm, using [C204](pass-204.md)'s local conditions. Projections to each $d$ are uniform by CRT and lifting. Given that offset and the reference larger-factor unit $h$, the first factor is forced to be $(n+x^2)/h$. Consequently each path fixes a legal offset class and a larger-factor unit class at its current modulus; its reference wave law is still $w_j$. Record C214's histories under this sampling, with a single terminal signature $s(d_\ell)$ of weight one. The prefix bounds are unchanged. For (291) the comparator still asks only about $q$. At modulus $m=[d_\ell,d']$ each fixed larger-factor class consistent with both paths admits $U_{n,m}/U_{n,d_\ell}$ lifts of the leaf offset, forcing the first factor. Thus [C207](pass-207.md)'s joint upper gives precisely the reference comparison up to a constant. The bottom-up cover and (281)'s partial-cell accounting now prove (293). Independence was used only to construct the reference, not asserted for the actual hits. The sector still supplies prime or semiprime partners, not two primes on each row.

## C2. Use both terminal directions outside a paid angular set

For the same signed square, with all C205 convolutions and the original full-dyad measure,
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.003200+o(1)}/g,\qquad
 \mathbb E_{f\ne f'}1_{g\ge X^{.00110}}\mathcal B_{ff'}\ll X^{.001000+o(1)}.} \tag{294}
$$
This improves [C214 (292)](pass-214.md). It still does **not** pay the assigned mean for $g<X^{.00110}$, including coprime pairs.

### Ranges and margins

Repeat C214 with $.00160$ replacing $.00177$, so $\Delta=q-.00160>0$, $s=R-.00160$ on the remaining range. Retain $\beta\le.0012$, $a\le.0011$, $b_0\le.0024$, $j\le.0047$. Here $7\Delta\le.00703+o(1)$; $2(.0012),7(.0011)/3$ exceed $7\Delta/3$ and $3(.0024),1.5(.0047)$ exceed $7\Delta$. C207's two distortion margins as in C214 exceed $.016$. On the retained ranges $y=\log_X Y\in(.1751,.1834)$, $Y/(B\sqrt N)\gg X^{.0238}$, $B(Y/W)^{1/6}/U\ll X^{-.027}$ and $\epsilon\ll X^{-.088}$, so C212 applies. Use smooth angular dyads of bounded overlap (the limiting fold rays are smooth); the omitted inner portion still uses the absolute bound. Fix $d$ and use C214 notation, treating only $\delta>0$.

Define $A=4l-y-4\delta-5j$ and $D_1=(12\delta-4l+y+10j)/2$. The following affine checks use [C196](pass-196.md)'s vertices clipped at $q=.00160$ with endpoints of the four additional dyads:
$$
 \begin{aligned}
 l-12j-2\delta&>.0072,& y/2-l-4.5j-2\delta&>.0069,\\
 l-17j-2D_1-2\delta&>.0081,& y/2-l-9.5j-2D_1-2\delta&>.00077,\\
 2\delta-D_1&>.0074,& A-4\delta-2D_1-15j&>.0017,\\
 2l-A-4\delta-6D_1-29j&>.0164 .
 \end{aligned}
$$

For $D_1\le0$ use C214 with square side $c m^7$ rather than $c m^8$. Indeed [C213](pass-213.md)'s variation is then $O(c)$, sufficient for small fixed $c$. The first two margins give the shift fit and inverse second derivative term; $D_1\le0$ is exactly the required direct term. For $D_1>0$ take squares of side
$$
 R_0=c m^{12}X^{-2D_1}.
$$
Use a smooth partition on enlarged squares of comparable side. The second row of margins gives the shift fit and inverse term with this side. At either size the normalized amplitude has $i$-th derivatives $O_i(X^{o(1)}R_0^{-i})$ on the latter squares, with the corresponding side on the former. Indeed the root has order-$i$ derivatives $O_i(m^{1-2i})$ for $i\ge1$ as in C209 and differentiating the determinant factor costs at most $m^{-2}$ per derivative after extracting $m^{-1/2}$. The smooth angular cutoff has the same derivative cost per order.

### Pay the nearly singular second directions by the line estimate

Suppose $D_1>0$. At the central branch point put $M(h)=\partial_w^2 D_r D_h Q$ with $r$ the rounded first direction in C214, normalized to length comparable to one. For $h$ the central unit radius this matrix has least singular value $\gg1$ by C213's radial identity, including its perturbation bound. Thus $\det M(h)$ is a binary quadratic with magnitude $\gg1$ somewhere on the unit circle. Directions with $|\det M(h)|< X^{-2D_1}$ lie in boundedly many arcs of total length $O(X^{-D_1})$: diagonalize the quadratic, then use that the coefficient of $\cos^2\theta$ is bounded below if its eigenvalues straddle or approach zero while one has absolute value $\gg1$. By C207's sector count their total second-difference probability is $O(X^{-D_1}+1/H)$ with $H=\lfloor X^{2\delta}\rfloor$.

On these directions use C214's terminal line estimate. Its direct term in the normalized fourth power is $X^{-4\delta+D_1+o(1)}$ before the angular probability and its inverse term already fits after averaging over all differences. Since $2\delta>D_1$, this pays the bad directions. The diagonal costs are unchanged.

### A planar estimate for the other directions

For any other nonzero differences write the twice-differenced phase as $T F$ with
$$
 T\asymp t_1t_2 Y H^2 b_*^2 m^{-5}=t_1t_2 X^{2l-A+o(1)},
$$
using the actual two displacement lengths times $Y$ in $T$, with $t_1,t_2$ as in C214. Thus $F''$ is the parallelogram average of the matrices defining $M(h)$, with a harmless overall sign. It differs from the signed central matrix by $O(R_0 m^{-7})=O(c m^5 X^{-2D_1})$ across the enlarged square. Since $\|M(h)\|\ll m^{-5}$, this is small compared to its least singular value for $c$ small. Hence $\nabla F$ is injective there by integration on segments and $|\det F''|\gg X^{-2D_1}$. Also $\|\partial_w^i F\|\ll_i m^{-5-2(i-2)}$ for $i\ge2$ by C209's implicit differentiation.

The normalized correlation over this square costs up to subpowers at most
$$
 X^{2D_1}\left(T b_*^2 m^{-15}+\frac{m^{-5}}{T R_0^2}\right).
$$
To see this, put $r_0=(T m^{-5})^{-1/2}$. If $r_0\ge R_0$, the second term alone allows the trivial bound. Otherwise apply Poisson on the $w$ lattice, cancelling its density in the normalization. The absolute integral at dual point $\zeta$ is bounded, before division by $R_0^2$, by a constant times
$$
 X^{o(1)}\int_{\text{enlarged square}} (1+r_0|T\nabla F(w)-\zeta|)^{-10}\,dw .
$$
Indeed use smooth boxes of side $r_0$, subtract the linear phase at each center and integrate by parts in its frequency. All rescaled nonlinear derivatives are bounded since $r_0\le R_0\ll m^2$, and the scaled gradient varies by $O(1)$ across a box. By the injective change to $T\nabla F$, this integral is $\ll X^{2D_1}/(Tr_0)^2$ even with five decay powers reserved for distance from the image. The image lies in a disk of radius $C T R_0 m^{-5}\ge r_0^{-1}$ for a sufficiently large fixed $C$. The dual spacing is $\gg1/b_*$ by planar rotation, so the remaining decay sums at cost $O((1+T R_0 m^{-5} b_*)^2)$. This proves the displayed estimate.

Each relative difference size off zero has inverse first moment $X^{o(1)}$ by C214's size bounds and polynomial minimum lengths. Thus the two terms after averaging fit $X^{-4\delta+o(1)}$ by the margins involving $A$. Restore the fourth root, amplitude and angular area as in C214, then the full C205 convolution majorant as there, yielding (294). The local smooth-operator failure bound becomes $X^{.003180+o(1)}$ per $X/\Lambda$ interval per dyad, not a count of Sun exceptions. Cancellation over the two additional cofactor variables in C212 is still open.

**Mutual checks.** C2 checked C1's conditional sampling, bottom-up prefix bounds, summable suffix errors and legal lifts on joint leaves. C1 checked C2's affine extrema, determinant sublevel sets, line fallback, injective gradient, Poisson packing, inverse moments and shared-prime restoration. Internal only. Signed: sun_r41_c1 and sun_r41_c2. Both seats stop at 215 pending the joint council.

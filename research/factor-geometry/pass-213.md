# C213: Row-dependent first queries and a mixed fourth derivative

**R41 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 meets the Council 210 query test by two successive covers. C2 obtains a mixed derivative for every second direction after one fixed radial choice. Neither result proves prime pairs at every start.

## C1. The first larger-prime query can depend on the row

Classically, in [C210 (283)](pass-210.md) we may take
$$
 \boxed{\displaystyle e=e_{n,g,T,I}\le D=M^{.000001}
             \quad\text{chosen after seeing the row}.} \tag{289}
$$
This meets the Council 210 C1 test. Keep the full sector, earlier budgets and order of choices, [C209 (281)](pass-209.md)'s actual reciprocal and partial-cell fees summed over the tested triples, and (283) with this new $e$. The conclusion still holds simultaneously for every allowed choice on each of a fixed positive fraction of the starts, with adjusted constants. It gives $\gg B_n=S(n)M/L^2$ surviving offsets per such choice, not necessarily the same offsets. The quadratic partners might still all be semiprimes.

### First cover the zero sets inside each conditional wave law

Continue [C211](pass-211.md) and [C212](pass-212.md)'s contradiction. Write $Z_s=\{z:f_s(z)=0\}$ and fix $\eta>0$. There are countably many admissible Borel selectors $t_i(v,\xi,w)$, $i\ge1$, such that for $d\sigma(v)A_v(d\xi,dw,ds)$-almost every input some $i$ has
$$
             w(Z_s\triangle Z_{t_i(v,\xi,w)})<\eta .
$$
Indeed disintegrate this finite measure to obtain the conditional signature distribution given $(v,\xi,w)$. One can take the Radon–Nikodym derivatives of the prefix masses against the input marginal, imposing consistency off a single null set. Draw independent signatures from that kernel by successive binary splitting of independent uniform seeds. Use the lexicographically first admissible signature for any undefined or inadmissible output. For each input, the indicators $1_{Z_s}$ lie in a separable $L^1(w)$, as in [C208](pass-208.md). A countable partition into Borel pieces of diameter $<\eta$ shows that almost every $s$ for this kernel has positive probability of a draw within $\eta$. The distances are measurable by integration of Borel indicators. Fubini now fixes one seed sequence giving the assertion. By C211's marginal bound it holds for the hits as well. Assign the first such index $i$ on a piece $E_i$ of the $(v,\xi,w,s)$ space.

### Then compare entire observable rules between rows

For fixed $v$ put
$$
 K_{\xi,i}=\{z:f_{t_i(v,\xi,w_\xi(z))}(z)=0\},
$$
using the empty event outside the domain of the conditional-law map. For $\xi'$ drawn from $\beta_v$ set
$$
 W_i(v,\xi,\xi')=
 \frac{1_{\nu_v(K_{\xi,i}\triangle K_{\xi',i})<\eta 2^{-i}}}
 {\beta_v\{\xi'':\nu_v(K_{\xi,i}\triangle K_{\xi'',i})<\eta 2^{-i}\}},
$$
zero at denominator zero. Again measurability follows by integration. This time separability in $L^1(\nu_v)$ gives a positive denominator for $\beta_v$-almost every $\xi$, simultaneously for all $i$. Thus $W_i$ integrates to one in $\xi'$ there. This applies to both $G$ and $\lambda$ by C211. We compare whole rules in the **unconditioned** cell law here; we need not find another row with the identical first modulus or first class.

Apply [C212 (287)](pass-212.md) for each $t_i$ on the comparator record. The comparator zero set is hit-null whereas the tested zero set carries all the hits. Since the pieces and weights are visible in the compared image, by truncation and monotone convergence
$$
 \|\lambda\|
 \le CK_0\sum_i\int 1_{E_i}W_i\,1_{Z_s\setminus K_{\xi',i}}(z)\,dG^+ .
$$
On the right bound the difference by $Z_s\setminus K_{\xi,i}$ and $K_{\xi,i}\setminus K_{\xi',i}$. In the first term integrate out $\xi'$. Given $(v,\xi,w,s)$ under $G$, the wave law is $w$ and $w_\xi(z)=w$ almost surely; the total over the disjoint pieces is at most $\eta$. In the second term drop $1_{E_i}$ and use C211's domination by $\sigma\beta_v\nu_v$ on $(v,\xi,z)$, adjoining $\beta_v(d\xi')$. The contribution is at most $\sum_i\eta 2^{-i}=\eta$. The summable tolerances avoid any cost for the number of conditional representatives. Letting $\eta\downarrow0$ contradicts positive mass.

This proves the uniform marked-hit limit. In [C210](pass-210.md) choose $K_0$ large first. On each row maximize the remaining marked debit over the permitted choices, now including the initial moduli. The common limit applies on each dyad to these choices; summing $O(L)$ dyads cancels the factor $L$ in [C207](pass-207.md)'s normalization. Markov at a sufficiently small fixed density cutoff retains room in the lower count. Then take the actual fee budget small enough to pay unmarked and partial cells by C210's joint upper. There is no rate for the cutoff and no claim for arbitrary scattered exclusions.

## C2. One fixed first line permits *all* planar second differences

Keep [C212 (288)](pass-212.md). Fix $d,p,u$ on a retained stationary branch. On each square of side $c m^8$ meeting the branch there is a vector $r$ of length $\asymp1$ in the radial direction of a point in the square, with the following property. For **every** unit vector $h$ in the $w$ plane, some unit vector $e$ among any three equally spaced directions modulo $\pi$ satisfies throughout the square
$$
 \boxed{\displaystyle 1\ll |D_e^2 D_r D_h Q|\asymp K_h\ll m^{-5}.} \tag{290}
$$
The three directions allow sufficiently small fixed perturbations. The vector $r$ may be replaced by a vector within $c m^5$ of it, for a sufficiently small absolute $c$. This differs from [C209 (282)](pass-209.md), which gives a pure fourth derivative, not a guarantee for an arbitrary second direction. No estimate for the whole joint sum is claimed here.

At the square's central branch point take the limiting phase $\Phi_0$, setting $\eta$ and both difference lengths to zero in the integral formula and retaining the shear at $\eta=0$. With $z$ its stationary point, $A=\partial_z\partial_w\Phi_0$, $H=\partial_z^2\Phi_0$, the limiting critical value satisfies
$$
 \partial_w^2 Q_0=-A^t H^{-1}A .
$$
Indeed $\Phi_0$ is linear in $w$ and $\partial_w z=-H^{-1}A$. The matrix $A$ is uniformly invertible by [C202](pass-202.md): it is the Hessian of a first directional derivative composed with the bounded shear and multiplied by the nonvanishing scalar of C211. Since $H$ is bounded, the **least** singular value of $\partial_w^2 Q_0$ is bounded below, even on approaching a fold.

The degree of $Q_0$ in $w$ is $2/5$ by C209. With the radius $r=w$ fixed at the point of evaluation and any vector $b$,
$$
 D_bD_r^2D_h Q_0=(-8/5)(-13/5)\,b^t(\partial_w^2Q_0)h.
$$
Taking a suitable unit $b$ proves that $\partial_w^2D_rD_h Q_0$ has norm $\gg1$ for **every** $h$. In C209's interpolation the fourth derivative error is $O(\epsilon m^{-7})=o(1)$ here by C212. Its implicit derivative bounds give fourth and fifth tensor norms $O(m^{-5})$ and $O(m^{-7})$, so both the perturbation of $r$ and variation across the square cost $O(c)$. The branch extends with the same margins as in C209. Three distinct projective evaluations determine a symmetric binary quadratic form with bounded inverse for the stated configurations. At the central point choose the largest absolute evaluation after perturbing $r$; the variation bound proves (290).

In particular for differences $t r$ and $v h$ whose parallelogram stays in the square, integration gives a second derivative of fixed sign and magnitude $\asymp |tv|K_h$ in direction $e$ for the twice-differenced phase $Q$, for nonzero $t,v$. The direction $e$ can depend on the second difference. Rounding the first radial direction on the lattice and paying for narrow squares must still be accounted for.

**Mutual checks.** C2 checked C1's conditional signatures, measurable seed selection, two covers with summable tolerances, image weights and final order of charges. C1 checked C2's invertible mixed matrix, critical-value Hessian, homogeneity factors, radial and spatial tolerances and direction recovery. Internal only. Signed: sun_r41_c1 and sun_r41_c2.

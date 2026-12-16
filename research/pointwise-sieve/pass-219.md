# B219: Larger spectral deletions and low-twist prime replacement

**R42 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B218](pass-218.md). The marked lines use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) or separately [external #384 primitive Dirichlet GRH including zeta](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L163-L177). No local replay. Notation is separate.

## B1. Average a sixteenth moment before deleting arbitrary labels

In [B218 (106)](pass-218.md) keep the entire conductor deletion and replace the arbitrary list size per $r,d$ by either
$$
 \boxed{K=\lfloor X^{.273}\rfloor\quad\text{classically},\qquad
        K=\lfloor X^{.359}\rfloor\quad\text{on \#384 only}.}          \tag{107}
$$
No common exception list or smoothness of the masks is required. Neither estimate pays the whole residual moment.

### Classically

Write $\mathbb E$ for the sum over the original $r,d$ divided by $T$. For a list $J$ let $P=\sum_J|A_\chi|^4$ and put
$$
 Z=\sum_{\chi\bmod d}\left(\frac{c_\chi}d\right)^8|B_\chi|^{16}
$$
with B218's transforms and conductors. We have
$$
 \mathbb E Z\ll X^{.0016+o(1)} H^8(D+H^8/D).
$$
Indeed put $d=jc$ for the conductor $c$. At each fixed $r,j$ we have primitive characters modulo $c\asymp D/j$ evaluated on frequencies coprime to $rj$. Split signs. Remove $e(-hLv/f)$ by partial summation at cost $X^{.0001}$ in norm. To be explicit, integrate prefixes up to $H$ against a density bounded independently of the varying modulus by $O(X^{.0001}/H)$, plus the endpoint atom. For each common prefix the eighth power is a character sum of length at most $H^8$ with divisor-bounded coefficients independent of $c$, since nonunits modulo $c$ already vanish. By [B017](pass-017.md)'s multiplicative large sieve the sum of its squared magnitudes over $c$ and primitive characters is
$$
           \ll X^{o(1)}\left((D/j)^2+H^8\right)H^8 .
$$
Use the norm triangle inequality for the prefix integral. Summing with weight $j^{-8}$ and over $O(R)$ choices of $r$ proves the claim, also for conductor one directly.

Use B218's projection inequality retaining $c_\chi/d$ inside the $B$ square sum. By Hölder, the latter sum is $\le K^{7/8}Z^{1/8}$. Also
$$
       P\le K s^4 X^{o(1)},\qquad \mathbb E P\ll X^{o(1)}Ds^2(1+s^2/D).
$$
Thus the fourth moment on the list divided by $TD(sH)^2$ is at most, up to subpowers,
$$
 \frac{K^{7/4}}{D^2s^2 H^2}\mathbb E(P Z^{1/4})
 \ll X^{.0004}\frac{K^2\sqrt s}{D}
                  (1+s^2/D)^{3/4}(1+H^8/D^2)^{1/4}.
$$
Here bound $P^{1/4}$ pointwise and average $P^{3/4}Z^{1/4}$ by Hölder. The part from $1$ in the last parentheses costs at most $X^{.0915}$, since $D\gg X^{.6403}$. For the other part substitute $H^2\le X^{-.9998}T^2$ and $D\ge T X^{-.026}$. Its exponent is bounded by
$$
 .0004+.546+.1664-.9998+.039+\tfrac12 t+
                \tfrac34(.6916-t)_+\le .10413+o(1),
 \qquad t=\log_X T\in[.6663-o(1),.6851].
$$
Together with B218's low conductors this proves the first line.

### Separately on #384

For nonprincipal $\chi$ we have $B_\chi\ll H^{1/2}X^{.00012+o(1)}$. Use [B202](pass-202.md)'s reciprocal argument on $L(s,\chi)$ itself, now with outer disk radius $1.49999$ about $2+it$ and inner radii $1.49995,1.4999$ in Borel–Carathéodory and three circles. The removed Euler factors of imprimitive characters have no zeros there. Induce also away from primes dividing $r$. Perron to $.5001$ at height $X^5$ bounds every untwisted prefix by $H^{.5001}X^{o(1)}$; partial summation adds $X^{.0001}$, and $H\ll X^{.1852}$. The principal label belongs to the prior conductor deletion. Now B218 bounds the relative cost of the extra list by
$$
 \ll X^{.00048+o(1)}K^2 D^{-1}(1+s^2/D)
 \ll X^{.10348+o(1)}.
$$
This uses a stronger premise only for the indicated larger deletion.

## B2. Small twists for genuine pairs, with two separate premises

The triple test was met in [B218](pass-218.md). Here we return to the original **two-prime** problem. Use either line, fixed $0<h\le .15$:
$$
 \begin{array}{c|c|c}
 \text{premise}&\text{extra restriction}&g\\ \hline
 \#003\text{ and Chen--Gupta--Li v2}&h>2/15&h-2/15\\
 \text{external }\#384&\text{none}&h
 \end{array}
$$
The second line assumes [primitive Dirichlet GRH including modulus one](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L163-L177), not locally replayed. It does **not** lower the first line's exponent on #003. Unlike [B103](pass-103.md), the target here uses power accuracies and power moduli.

Set $\rho=g/1000$, $R=\lfloor X^\rho\rfloor$, $D=\lfloor X^{10\rho}\rfloor$, $U=X^{1-h+g/2}$. For fixed smooth $\psi$ compactly supported in $(1/2,4)$, $R\le E\le D$, $q\le R$, $a\bmod q$, we get
$$
 \boxed{\displaystyle
 \int_{-U}^U\left|\sum_{m\equiv a\ (q)}
  \psi(m/X)(\Lambda-C_E)(m)m^{-1-iu}\right|^2du\ll_{h,\psi} X^{-g/10}.} \tag{B}
$$
No large translate as in B217 is claimed.

**Zero budget.** For any primitive character of conductor $d\le R$, counting nontrivial zeros $s_j=\beta_j+i\gamma_j$ with multiplicity,
$$
             \sum_{|\gamma_j|\le 2U} X^{2\beta_j-2}\ll_h X^{-.12g}.
$$
On #384 the ordinary count gives $X^{-1+o(1)}U$. On #003 the same count pays $\beta_j\le .51$, and $\beta_j\le7/8$ always. For $.51\le\sigma\le7/8$ use [Chen--Gupta--Li v2, Theorem 1.2, p. 3](https://arxiv.org/pdf/2507.08296v2#page=3) with $d<2U$, hence $2U$-smooth. The count above $\sigma$ is at most $(2dU)^{(30/13)(1-\sigma)+o(1)}$. Its exponent relative to $X^{2-2\sigma}$ saves at least
$$
       \frac{30}{13}(.5g-\rho)(1-\sigma)>.143g
$$
before the vanishing loss. Fixed bins of width $\le .005g$, with the lower endpoint for counting and the upper for weighting, suffice.

**Smooth explicit formula.** With $\widehat\psi(s)=\int\psi(t)t^{s-1}dt$ and primitive character $\chi$ as above,
$$
 \sum_m\psi(m/X)\Lambda(m)\chi(m)m^{-1-iu}
 =1_{d=1}X^{-iu}\widehat\psi(-iu)
 -\sum_j X^{s_j-1-iu}\widehat\psi(s_j-1-iu)
 +O(X^{-15/16+o(1)}).
$$
Indeed insert Mellin inversion on $\Re s=2$ with integrand $(-L'/L)(s,\chi)X^{s-1-iu}\widehat\psi(s-1-iu)$ and shift to $1/16$. Both premises place the nontrivial zeros in $1/8\le\Re s\le7/8$ by reflection. For details of the contour estimates, on disks of radius four about $2+it$ the pole-removed function $(s-1)^{1_{d=1}} L(s,\chi)$ grows at most polynomially in $d(3+|t|)$ by Euler summation for the residue-class Hurwitz zeta series, and is bounded below at the center by the Euler product. Jensen gives $O(\log(d(3+|t|)))$ zeros within radius three, including the nontrivial zeros at distance at most one in ordinate. Divide out their Blaschke factors on that disk. The remaining logarithm has derivative $O(\log(d(3+|t|)))$ within radius $5/2$ by Borel-Caratheodory and Cauchy. Restoring the factors gives the same bound for $L'/L$ on the new line, and a squared-log bound on horizontal edges tending to infinity chosen at reciprocal-log distance from the zero ordinates. Rapid vertical decay now justifies the shift. Removing Euler factors to treat an induced character costs $X^{-1+o(1)}$ in the original sum, by counting prime powers over $q$.

Above $2U$ in absolute ordinate the zero tail is negligible. Cauchy with weights $(1+|u-\gamma_j|)^{-2}$ costs $X^{o(1)}$ by the unit-interval count. Integrating the resulting sum of squares thus costs at most the zero budget times $X^{o(1)}$. Expand a unit class by characters with total coefficient mass one. For nonunits only powers of primes dividing $q$ contribute, so in either case only the main term with factor $1_{(a,q)=1}/\varphi(q)$ needs matching.

**Model.** Apply [B201](pass-201.md)'s divisor expansion. In each compatible progression of step $l\le qD$ the zero Poisson mode is $X^{-iu}\widehat\psi(-iu)/l$. The other modes together are $O_{A,\psi}(l^{-1}(l(1+U)/X)^A)$ for each integer $A\ge2$ by integration by parts. Here $l(1+U)/X\ll X^{11\rho-g/2}$, so even after summing divisors these modes are negligible. The zero modes match the exact class means by B201. This proves (B).

**Mutual checks.** B2 checked the primitive lifting, prefix loss, coupled moments and both deletion exponents. B1 checked the two zero budgets, explicit formula, Poisson error and native external statements. Internal review only. Signed: sun_r42_b1 and sun_r42_b2.

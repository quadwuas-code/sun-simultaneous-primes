# A170: Past the one-third endpoint and a shifted Type II reduction

## A1. A stretched-log extension past the one-third endpoint

Keep [A169](pass-169.md)'s exact A1 input, premises, cutoffs and radii, but enlarge the top strip. Write $\eta=.005$ and $E=\exp(L^\eta)$. Under #003 alone we get for each fixed $A>0$
$$
 \boxed{\displaystyle
 Q_0=Y^{1/3}/L^A<q\le Q_1=Y^{1/3}E:\qquad
 \sum_D\mathcal T_D(f_{\rm strip})^4\ll L^{.998+o(1)}=o(L).}          \tag{1}
$$
This is larger than every fixed log multiple, **not** a larger fixed exponent. Use $U=Y^{1/3}/L^B$ for a sufficiently large fixed $B>A$, not $Q_1/L^B$.

### Make the low-frequency replacement uniform

[A164](pass-164.md)'s sparse reduction still applies: the exponents $2/3$ for the minimum slot-product scale $X$ relative to $Y$, and $1/3$ for the maximum primitive conductor relative to $X$, change only by $o(1)$, within both strict density margins. The kernels and pole-tail argument of [A167](pass-167.md) still have $L^{O(1)}$ costs, since divisor moments there were taken up to $3Y$ and the normalized slot factors remain bounded up to log powers. Only the principal squarefree terms survive to the required precision. For $m>U$ one has $t\le Q_1/U=L^B E<Y^{.042}$, hence again only $h=1$. Use exactly [A167 (1)](pass-167.md) with the new endpoints. The intermediate $k\le U$ estimate there is unchanged: it used $\sum_{t\le Q_1}1/\varphi(t)\ll L$ and the **same absolute upper limit $U$ for the operator**.

Here is the new budget at the small frequencies and in the complete energy. In [A168](pass-168.md)'s general $k$ version of A167 (1d) one may use
$$
 \left|\sum_{w\le x,\ (w,ke_2t)=1}\frac{\mu(w)}{\varphi(w)}\right|
       \ll G(k)G(t)x^{-\nu},\qquad G(l)=\prod_{p\mid l}(1-p^{-.98})^{-1}
$$
for $x\ge1$, by retaining the same Euler bound also on primes dividing $t$. In particular this is $O(G(k)G(t))$ even with either sharp endpoint. Moreover $\sum_{t\le L^B E}\mu^2(t)G(t)/\varphi(t)\ll L^\eta$ by the Euler product.

* For $k\le U/L^F$ use the **same** split $e_2\le U/(k L^F)$ as in A168 with fixed $F\nu>20$. The lower range saves $L^{-F\nu}$ before $t$ summation. The upper range has $O(L^\eta)$ dyads of rough factors $e_2\ge Y^{.042}$ and thus reciprocal totient mass $O(L^{-1+\eta})$. With (1a) of A167 this gives $|\beta_k|\ll G(k)L^{-2+2\eta}/\varphi(k)$. For $k\le L^N$ one has $G(k)=L^{o(1)}$ by splitting the prime factors at $\log L$. Thus A167's final two-floor estimate still pays the entire tiny-frequency error to $O(L^{-1/2})$ in $\mathcal T_D$.
* For $U/L^F<k\le U$, necessarily $e_2=1$. The same partial sum bound gives $|\beta_k|\ll G(k)L^{-1+\eta}/\varphi(k)$. The sum of $G(k)^2/\varphi(k)$ on this **shorter** strip is $O(\log L)$ over squarefree $k$: convolve $1/n$ with the multiplicative correction with local polynomial $(1-z/p)(1+zG(p)^2/(p-1))$. Its absolute sum converges by the $O(p^{-1.98})$ local error; the inner harmonic sums cost $O(1+F\log L)$.
* For $k>U$ these are exactly the original smoothed coefficients, zero below or at $Q_0$, and $\ll1/(L\varphi(k))$ otherwise by (1a) of A167 and boundedly many rough marks. Here the squarefree reciprocal totient sum is $O(L^\eta)$.

Consequently the complete sum (1a) of A168 is $\ll L^{-2+2\eta+o(1)}$. The shifted-neighbor estimate in that pass still has a fixed margin with $Y^{2/3+o(1)}$ in place of $Y^{2/3}$. Hence $\sum_{D,a,b}|W(P)|^2\ll YL^{-3+2\eta+o(1)}$.

### Pay all four corners

In the support proof of A168 the only new cost is $O(L^\eta)$ integer dyads for the eligible $m$; $Q_1<Y^{.34}$ still. Therefore the support costs $\ll YL^{-1.08+\eta+o(1)}$. By Cauchy the aggregate absolute first moment is $\ll YL^{-2.04+1.5\eta+o(1)}$. At the other three corners each entry is bounded by $L^{-1+2\eta+o(1)}\Delta(\operatorname{rad}(P))$ since both the reciprocal $t$ sum and the log width for $m$ cost $O(L^\eta)$. Apply [A169 (1a)](pass-169.md) unchanged to the same anchored three corners. The normalized fourth sum is thus
$$
   \ll L^{8-2.04+1.5\eta-3+6\eta-2+o(1)}=L^{.9975+o(1)}.
$$
Restoration of the replacement errors gives (1). The strip and its removal leave the complementary spectrum open.

## A2. Remove both short divisor legs from the actual shifted-prime test

Use [A169 (2)](pass-169.md)'s $x,Y,D,\xi,w$ and all its scales. Here we use the separate [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211) including modulus one, not just RH, and no LPZ conjecture. We did not replay Lean. Put
$$
 E=e^{10\lambda},\quad \mathcal H=\{h\in\mathbb Z:D/E<h<DE\},\quad
 R=X^{.125+\epsilon}\sqrt D\,e^{-40\lambda},\quad U=\sqrt R.
$$
Thus $R\ge X^{.1374}$ for large $X$ and $R\le X^{.1525+\epsilon/2}e^{-34\lambda}$. Define
$$
 \begin{split}
 W_h(n)&= A_M(x/n)\frac B{\sqrt{n(n+h)}}\,
 \psi\left(\frac{x}{Kn}\right)
 \Re\left[(1+h/n)^{i\xi}\ell_w(Y\log(1+h/n))\right],\\
 \mathcal B(F,G)&=\frac1{BD}\sum_{h\in\mathcal H}\sum_{n\ge1}
                      W_h(n)F(n)G(n+h),\\
 V(n)&=\sum_{\substack{ab=n\\a,b>U}}\alpha_U(a)\Lambda(b),\qquad
 \alpha_U(a)=\sum_{\substack{l\mid a\\l>U}}\mu(l).
 \end{split}
$$
Then throughout the specified range
$$
 \boxed{\displaystyle
 \mathcal B(\Lambda,\Lambda)
             =\mathcal B(V,V)+O(\delta e^{-10\lambda}).}              \tag{2}
$$
In particular a failure of Council 165's exclusion forces $\mathcal B(V,V)\gg\delta e^{-5\lambda}$ for some A169 packet; the higher prime powers on the left cost $O(B^{-1/2}L^3)$ by A169. This is a signed Type II against Type II reduction at the **same shift**, not its solution.

### Elementary weight prices

On $n\asymp B$, write $W_h(n)=A_M(x/n)\Psi_h(n)$. The factor $\Psi_h$ has fixed compact support in $n/B$ bounded away from zero, and its scaled derivatives through each fixed order $j$ are $O_j(X^{.04j})$. Indeed $Yh/B\le E$ and $\xi h/B\le ET_0/H=X^{.030-\epsilon+o(1)}$. These estimates allow products with a fixed number of factors $\log n,\log(n+h)$ at an extra fixed log power. Write $L^C$ for such costs, with $C$ allowed to change. Since $A_M$ has no constant term and Fourier coefficient absolute sum at most one, repeated integration by parts against its frequencies $j x/n$, $j\ne0$, gives
$$
  \left|\int W_h(n)\,dn\right|\ll BX^{-5}.
$$
Here and below the same bounds allow the indicated log factors, absorbed by increasing the number of integrations. Also $\operatorname{Var}(W_h)\ll K L^C$ in total variation. Indeed $x/n$ traverses $O(K)$ periods; on one period the variation of $A_M$ is $O(1)$ by Cauchy on the normalized geometric sum and its derivative, whose $L^2$ norms are $M^{-1/2}$ and $O(\sqrt M)$. The other factor contributes at most $X^{.04}L^C$.

Put $P_*=KM$. In the coordinate $u=\log(m/B)$ with **either** $m=n$ or $m=n+h$, denote the resulting weight by $g_h(u)$. Then
$$
 \|g_h\|_2+P_*^{-1}\|g'_h\|_2\ll L^C/\sqrt M.                          \tag{2a}
$$
In fact $\|A_M\|_{L^2(\mathbb T)}\ll M^{-1/2}$ and $\|A'_M\|_{L^2(\mathbb T)}\ll\sqrt M$ by the Fourier coefficients. The map $u\mapsto x/n$ has derivative of modulus $\asymp K$ throughout the support, and $P_*\gg X^{.04}$.

### Mixed legs: average characters and Mellin frequencies together

Allow a divisor polynomial
$$
        C(n)=\sum_{d\le R,\ d\mid n}(a_d+b_d\log n),
       \qquad |a_d|+|b_d|\le L^{C_0}
$$
for any fixed $C_0$. We show $|\mathcal B(C,\Lambda)|+|\mathcal B(\Lambda,C)|\ll\delta e^{-10\lambda}$. Fix $d$; the argument $m$ of $\Lambda$ must satisfy $m\equiv\pm h\bmod d$. For $(h,d)>1$ only higher prime powers can occur since $m\asymp B>d$; the total normalized cost even summed over $d$ is $\ll ER B^{-1/2}L^C$, negligible.

Use character orthogonality on the units. For a fixed smooth compact cutoff $\Omega$ on the positive half-line equal to one on the needed $m/B$ ranges, uniformly in real $t$,
$$
 \sum_m\Lambda(m)\chi(m)\Omega(m/B)(m/B)^{it}
 =1_{\chi=\chi_0}B\int\Omega(v)v^{it}\,dv
        +O(\sqrt B\log^2(2dB(2+|t|))).                               \tag{2b}
$$
Indeed shift Mellin inversion for $-L'/L(s,\chi)$ to $1/2+1/L$. The pole term is as stated. On the new line the logarithmic derivative is $\ll L\log(2d(2+|\Im s|))$ by the primitive partial fraction expansion under #384: zeros within one cost $O(L)$ each, and the rest after subtraction at $2+i\Im s$ cost the inverse-square sum by the unit-height count. Removed imprimitive Euler factors cost $O(\log(2d))$. Rapid decay of the shifted Mellin transform gives (2b).

After Fourier inversion in $u$, the pole contributes just the preceding negligible integrals divided by $\varphi(d)$ for unit shifts. For the error set $g_\chi=\sum_{h\in\mathcal H}\overline{\chi(\pm h)}g_h$ (include the relevant logarithm in $g_h$). By character orthogonality and (2a),
$$
 \frac1{\varphi(d)}\sum_{\chi\bmod d}
  \left(\|g_\chi\|_2^2+P_*^{-2}\|g'_\chi\|_2^2\right)
 \ll \frac{L^C}{M} DE(1+DE/d).
$$
Only pairs with $h\equiv h'\bmod d$ occur. By Cauchy jointly in the normalized character measure and $dt$, using Plancherel and
$\int\log^4(2dB(2+|t|))(1+t^2/P_*^2)^{-1}dt\ll P_* L^4$,
the error in (2b) integrated against $\widehat g_\chi$ and averaged over characters is bounded by
$$
       \ll L^C\sqrt{BK}\,DE/\sqrt{\min(D,d)}.
$$
Since $R\gg D$, summing over $d$ and normalizing costs
$$
        \ll L^C\sqrt{K/B}\,ER/\sqrt D
                   \ll L^C\delta e^{-30\lambda}.
$$
Using only one character estimate for each $h$ separately would lose the gain in $\sqrt D$.

### Two divisor polynomials, then Vaughan's exact identity

For $\mathcal B(C,C')$ with either polynomial of the indicated kind, fix $d,d',h$. If compatible, the two congruences give one residue class modulo $[d,d']$. Summation on it costs $O(K L^C)$ by the integral and variation estimates, with **no dependence** on the size of the lcm. The normalized total is
$$
          \ll L^C ER^2K/B\ll L^C\delta e^{-58\lambda}.
$$
Finally on the actual range $n>U$,
$$
 \Lambda(n)-V(n)
 =\sum_{\substack{d\mid n\\d\le U}}\mu(d)\log(n/d)
   -\sum_{\substack{ab\mid n\\a,b\le U}}\mu(a)\Lambda(b).
$$
This follows from $\Lambda=\mu*\log$ and $\log=\mathbf 1*\Lambda$ by splitting the Mobius and von Mangoldt slots at $U$. The second sum has index $ab\le R$ and grouped coefficient bounded by $\sum_{v\mid ab}\Lambda(v)=\log(ab)$ with the product held fixed. Thus both subtractions fall in the proved ranges. Expand $\mathcal B(V,V)$ about $\mathcal B(\Lambda,\Lambda)$ to obtain (2).

**Mutual checks.** A2 checked the strict density margins, small and intermediate frequencies, retained Euler factors, energy and all four endpoint losses. A1 checked the detector variation and Sobolev prices, character and shift orthogonality, the principal terms, mixed and double divisor budgets and exact Vaughan identity. Signed: sun_r32_a1 and sun_r32_a2.

**Milestone 50/100 (+0).** The A1 extension does not settle the complement. The A2 shifted Type II correlation has not been excluded. Neither proves an every-start prime pair.

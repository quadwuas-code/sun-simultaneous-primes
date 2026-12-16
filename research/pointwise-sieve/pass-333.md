# B333: Reassembling the physical slots and signing the restored triple

**R57 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 330](handoff-330.md). Separate classical comparisons; no cross-credit.

## B1. Return to the physical two-slot union, with the new weights

In [B332 (290)](pass-332.md) use the same full smooth $C$ and **only** the new $B'_g$. The large sieve on a dyad $r\asymp R_*$ costs $X^{-1+o(1)}(X+R_*^2)^{1/2}\|\Lambda-\Theta\|_2\le X^{-.10196+o(1)}$ for substituting $\Lambda$. Apply [B270](pass-270.md)'s order-three identity with $\mu$ truncated at $(4X)^{1/3}$, not an independence hypothesis. Restore sparse primitive labels on each restricted product by (290). For a free slot of dyadic length $\ge X^{.6485}$, B270's actual unit inversion cancels the integral and costs $X^{.3515+.64804-1+o(1)}$ after all conductors: there are $O(X^{.3515})$ complementary products and the $r^{1+o(1)}$ counting error per root cancels the $X^{o(1)}/r$ coefficient. This also works for a cutoff solely on those complementary variables.

**Reassemble before taking frequencies.** For $c\le X^{.0615}$ and two free slots $a,b$ in the remaining dyads, both are $\gg X^{.290}$, so the pair is unique. At $\nu=\mu*\mu$, order two contributes $-3\nu(c)\log b$ and order three $2\nu(c)\log b+(\nu*\Lambda)(c)$ after summing the slot choices. The unselected cutoffs are automatic. Symmetrize the two identical free ranges, using $\nu(c)\log c=-2(\nu*\Lambda)(c)$, to recover [B280](pass-280.md)'s $-\nu(c)\log(abc)/2$. It kills cubes and gives $\nu(s^2 w_0)=(-2)^{\omega(w_0)}$ on coprime squarefree $s,w_0$. Extend to all positive $a,b$, insert [B276](pass-276.md)'s smooth partitions and remove smooth long slots: both differences have the preceding long-slot price, even with the total log. No product endpoint is sharpened.

For each true unit root $u\bmod r$, exclude nonunit $c$, invert primitive characters over $h\mid r$ and scale $a,b$ by $\alpha,\beta$ independently dividing $\prod_{p\mid r,p\nmid h}p$. For free scales $A,B$, put $G_c(x,y)=\psi(x)\psi(y)w(cABxy)\log(cABxy)$ with the original physical translation in $w$. Poisson gives $S(j,ku\overline{c\alpha\beta};h)$ times
\[
 D_c(j,k)=\frac{AB}{\alpha\beta h^2}
   \widehat G_c\left(\frac{jA}{\alpha h},\frac{kB}{\beta h}\right).
\]
After the unit sums the zero density $\varphi(r)^2/(r^2\varphi(h))$ cancels against $\mu(r/h)\varphi(h)$ over **all** $h$, before any residual cuts. Single axes cost $X^{o(1)}(A+B)/h$ by the Ramanujan bound, hence $\ll X^{.0615+.6485-1+o(1)}$ globally. Since $cAB\asymp X$, $X/H_C\le L^J$, all fixed derivatives of $G_c$ cost subpowers; the tails beyond $X^3$ are negligible. On nonzero sign dyads $J_1,J_2$ and $h\asymp H$, for $i,j'\in\{0,1\}$,
\[
 J_1^i J_2^{j'}|\partial_j^i\partial_k^{j'}D_c|
 \le X^{o(1)}\min\{1/(J_1J_2),AB/H^2\}.
\]
This follows from rapid decay including differentiated transforms. Thus common rectangle cuts keep all faces, corner and mixed derivative at that envelope in scaled coordinates; their coefficients may depend on the moving conductor and $c$.

Write $h=h_2\ell q$ with $h_2$ dyadic and $\ell=(j,k,h/h_2)$. Then $q\mid g\mid d_0e$ for each nonzero extension. At odd $\ell$-primes the local sum is $p-1$; elsewhere at least one index is a unit, so inversion gives the normalized $S(1,\cdot;p)$ even if the product is zero modulo $p$. Dyadic classes cost logarithms. Set $Z=J_1J_2/\ell^2$, $C_0\asymp c$, $\rho=\log_X q,\ \gamma=\log_X C_0,\ z=\log_X Z$. Before any cancellation in the normalized traces the physical exponent is at most
\[
 b=\gamma+\tfrac32\rho-1+\min(0,z-z_*),\quad
 z_*=2\rho+\gamma-1,\quad \rho\le.64804+o(1).                   \tag{292}
\]
Indeed $\varphi(h)\sqrt{h\ell}\, Z/(J_1J_2)\ll X^{o(1)}q^{3/2}$; the second envelope uses $H^2/(AB\ell^2)\gg q^2 C_0/X$. The $O(R_*)$ conductors cancel $1/R_*$, all divisor and root choices are subpower, and $A_C^{-1}=X^{-1+o(1)}$. In particular $q<X^{.5}$ costs at most $X^{-.1885+o(1)}$. The larger conductors still require an actual saving.

## B2. A strict negative weight before discarding any real triple

On [B332 (291)](pass-332.md), write $l=.00005627$, $u=.000063668$ and
\[
 \lambda(a)=
 \begin{cases}
 \log\big((.540-a)/\max(.504-a,.0464)\big),&a<.4936,\\
 0,&a\ge.4936.
 \end{cases}
\]
The kernel $C(v)$ of B332 satisfies $l<C(v)<u$ throughout $.504\le v\le.540$: the endpoints
\[
 \frac{1.781(1.3)}{28}\frac{.0002(1.46)}{1.1095(.3867)}
 \quad\text{and}\quad
 \frac{1.782(1.3)}{28}\frac{.0002(1.496)}{1.1093(.3505)}
\]
enclose it. Integrating $C(v)/(v-a)$ over $v>\max(.504,a+.0464)$ through $.540$ gives $l\lambda(a)\le U(a)\le u\lambda(a)$.

On the two small logs $\lambda$ is increasing and convex, so their sum of $\lambda$ is at most $\lambda(.3505)+\lambda(.1895)$: raise the total to $.540$ then move to the edges. The other term peaks at $.4576$ where the lower cutoff changes. By [B294](pass-294.md)'s 40-term outward rule these three logs are below $.210688458,.108376631,.574285978$, respectively. Thus the positive increments total $<.000056878$, and $F<-.00000338$ eventually by $S\ge.00000399+o(1)$. This signs the **restored** coefficient, not every retained $F_*$.

Only now use $I_d\ge0$. In the same normalized units the lower-side contribution is at most
\[
 \begin{split}
 &\int_{.504}^{.540}\frac{\log(.3505/(w-.3505))}{w}
 \left[A(w)\left(\log\frac{.504}{.3867}
       +\log\frac{1.109-w}{.540}\right)-lJ\right]\,dw+o(1),\\
 &A(w)=.00000404+u-2l\lambda(w/2),\qquad
 J=\int_{.3867}^{.4936}\lambda(y)\,\frac{dy}{y}.                \tag{293}
 \end{split}
\]
Indeed convexity now gives the **lower** $2l\lambda(w/2)$ for the two small increments. The entire low $y$ band fits and supplies the $lJ$ deduction. For the high band $U(y)=0$, so we may extend just its positive upper $A(w)$ to $1.109-w$; no real modulus beyond depth enters (291) by this extension. The harmonic integral over $w-.3505\le x_1<w/2$ is $\int dx_1/(x_1(w-x_1))=\log(.3505/(w-.3505))/w$. The [B306](pass-306.md) product law applies to this bounded weighted model on positive bands, with prime diagonals negligible and $T_1=1+o(1)$. The cutoff transition with $x_2+y>.8905$ is still unpaid.

**Mutual checks.** B2 checked B1’s slot identity, long-slot and axis costs, inversion and common frequency envelope. B1 checked B2’s outward constants, opposite convexity uses, harmonic weight and direction of the high-band extension. Internal checks only. Signed: sun_r57_b1 and sun_r57_b2.

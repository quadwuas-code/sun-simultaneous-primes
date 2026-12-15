# C060: A positive fraction in every start progression, even under Page suppression

**55/100 (+0) on the pointwise rubric.** This removes the possible loss in the **fraction of starts** from [C059](pass-059.md), not the loss in the number of witnesses on those starts. It is an internal deduction about genuine primes. For all sufficiently large $Y$, every $r\le\exp((\log Y)^{.30})/24$ and every $a\bmod r$, at least
$$
 \gg Y/r
$$
distinct $n\in[Y,2Y)$ in that class have
$$
 \gg \eta\, C_r(a)H/L^2
$$
distinct $H/2<k\le H$ making $n+k,n+k^2$ simultaneously prime. Here $H=\lfloor\sqrt Y\rfloor$, $L=\log Y$ and $C_r(a)$ is C059's legal factor. One can take $\eta=1$ except in its fully suppressed case (every lift has quadratic sign identically $+1$), where $\eta=1-Y^{\beta-1}\gg r^{-1/2}$. In particular the proportional lower bound on successful starts is uniform. It does **not** guarantee all starts.

The ordinary case already follows from C059. For the remaining case use its selected lift and offset classes with linear sign $-1$ and quadratic sign $+1$. Keep the quadratic prime genuine, replacing only the linear prime by an upper sieve in the second moment. The goal is to recover **both** small factors in that square.

## C1. A quadratic minor-arc estimate with shifted output frequencies

Use $K,H,L,V$ as in [C058](pass-058.md), and the prescribed lift $a'\bmod m$, offset class $b$, $B=a'+b^2$ of [C059](pass-059.md) with $w\mid m$ and $\chi(B)=1$. Let
$$
 T(x)=\Theta(x)1_{Y<x\le3Y,\ x\equiv B\ (m)},\qquad
 F(n)=\sum_{k\in V,\ k\equiv b\ (m)} T(n+k^2)W(n+k),\quad n\in\mathbb Z .
$$
Thus $F$ is supported on $n\equiv a'\bmod m$. Take an upper sieve $W$ as below, of the form
$$
 W(p)=\sum_{\substack{c\le D_0=Y^{.01}\\(c,m)=1}}\gamma_c
 \sum_{h\bmod c}^{*} e(hp/c),\qquad
 |\gamma_c|\ll \frac{C^{\omega(c)}m}{c\varphi(m)L},
$$
with $c$ squarefree. Use $\widehat T(\xi)=\sum_x T(x)e(-\xi x)$ and
$G(\xi,\lambda)=\sum_{k\in V,\ k\equiv b\ (m)} e(\xi k^2+\lambda k)$. Then
$$
 \widehat F(\alpha)=\sum_{c,h}^{*}\gamma_c\widehat T(\xi)G(\xi,h/c),
 \qquad \xi=\alpha-h/c .
$$
The arcs are selected at the **prime frequency** $\xi$, not the output $\alpha$. Retain only $\xi=j/d+t$, $(j,d)=1$, $d\le K, |t|\le K/Y$, with $c\mid d$. All other terms summed together have $L^2(\mathbb R/\mathbb Z)$ norm
$$
 \ll Y^{1/2} H K^{-1/3}. \tag{1}
$$
The uniformity includes the very small Page factor since $K$ dominates any fixed power of $m$.

First take wider disjoint arcs $d\le U=Y^{.10}$, $|t|\le U/Y$. Outside them C058's differencing with $K$ replaced by $U$ gives $|G|\ll HL U^{-1/2}$ uniformly, by inserting the congruence using additive characters. Since $\sum_c\varphi(c)|\gamma_c|\le Y^{.01+o(1)}$ and $\|\widehat T\|_2\ll\sqrt Y L$, even the triangle inequality suffices there.

On the wider arcs split $k$ modulo $[m,c,d]$ and compare with an integral. The total error in $G$ per term is $O([m,c,d](1+U))\le Y^{.21+o(1)}$ by total variation, so the same triangle inequality suffices. The complete coefficient is zero unless $c\mid d$: translation by $[m,d]$ otherwise changes just the linear phase by a nontrivial constant since $(c,m)=1$. In the remaining case its modulus is at most $\sqrt{2/d}$, by substituting $k=b+mz$, averaging over $z\bmod d$, using the factor $1/m$ from the progression, and applying C058's squared Gauss estimate (the extra linear phase does not affect the bound). The integral $\int_V e(t x^2)\,dx$ costs $\ll H/(1+Y|t|)$ by integration by parts on this upper half.

It remains to pay for shifted overlaps. For each fixed $t$, let $X_d$ denote the vector $(\widehat T(j/d+t))_{j\bmod d}^{*}$. The outputs have frequencies $g/v+t$, $(g,v)=1$, $v\mid d$, since $c\mid d$. The output arcs for distinct reduced $g/v$ are disjoint. For fixed $v\mid d$ the matrix from $j$ to $g$ has row sums of absolute values
$$
 \ll L^{O(1)}d^{o(1)} A_d(t),\qquad
 A_d(t)=\frac{H}{\sqrt d(1+Y|t|)}
$$
by summing $\varphi(c)|\gamma_c|$ over $c\mid d$. The column bound gains a factor $v/d$. Indeed for fixed $j$ the condition $j+h(d/c)\equiv0\bmod d/v$ forces $(d/c,d/v)=1$ since $(j,d)=1$. Thus $d/v\mid c$ and at most $cv/d$ residues $h\bmod c$ work. The matrix norm is bounded by the geometric mean of these two bounds by Cauchy.

Use Cauchy once more in the sum over multiples $d$ of $v$, with $\sum_{d\le U:v\mid d}v/d\ll L$. Summing output squares over $v$ costs at most another $\tau(d)=d^{o(1)}$ per input. Thus at fixed $t$ the remaining minor terms have total output square
$$
 \ll L^{O(1)}
 \sum_{\substack{d\le U\\d>K\ \mathrm{or}\ |t|>K/Y}}
 d^{o(1)} A_d(t)^2\|X_d\|_2^2 .
$$
On $d>K$ use $d^{-1+o(1)}\le K^{-1+o(1)}$; on $d\le K$ use $(1+Y|t|)^{-2}\le K^{-2}$. Integrate and use disjointness of the input arcs and Parseval to get (1). In particular no loss $Y^{.01}$ was paid against a merely stretched saving in the intermediate denominator range.


## C2. A nonnegative sieve weight with controlled Fourier coefficients

Take $Z=Y^{.005}$ and the Selberg construction in [C059](pass-059.md) at $g(\ell)=1/\ell$ on primes $5\le\ell\le Y^{.0001}$ not dividing $m$. Write its coefficients as $\lambda_d$, and $G_0=\sum_{d\le Z}1/\varphi(d)$ over this squarefree support. As there $G_0\gg L\varphi(m)/m$ by Markov on the full product and Mertens. Let
$$
 W(x)=\left(\sum_{d\le Z,\ d\mid x}\lambda_d\right)^2
 =\sum_{c\le D_0}\gamma_c\sum_{h\bmod c}^*e(hx/c),\qquad D_0=Z^2=Y^{.01}.
$$
Then $W\ge0$ and $W(x)=1$ on primes above $Z$. Coefficients are supported on the same allowed squarefree products. Expanding $1_{[d,e]\mid x}$ in additive frequencies gives
$$
 \gamma_c=\sum_{c\mid[d,e]}\frac{\lambda_d\lambda_e}{[d,e]},\qquad
 |\gamma_c|\le\frac{3^{\omega(c)}}{cG_0}\left(\frac c{\varphi(c)}\right)^2 .
$$
For the bound fix $\sigma=(c,d)$, $\tau=(c,e)$ with $[\sigma,\tau]=c$, so $d=\sigma u,e=\tau v,(uv,c)=1$. This pair of divisors contributes
$$
 \frac1c\sum_{(t,c)=1}\varphi(t)A_\sigma(t)A_\tau(t),\qquad
 A_\sigma(t)=\sum_{\substack{t\mid u\\(u,c)=1}}\lambda_{\sigma u}/u ,
$$
by expanding $(u,v)$. C059's diagonal identity now gives
$$
 |A_\sigma(t)|=\left|\sigma\sum_{h\mid c/\sigma}\mu(h)
 \sum_{\sigma th\mid d}\lambda_d/d\right|
 \le \frac{\sigma}{G_0\varphi(\sigma)\varphi(t)}
 \sum_{h\mid c/\sigma}1/\varphi(h)
 =\frac{c}{G_0\varphi(c)\varphi(t)}.
$$
Use this on $t\le Z$ in the squarefree support, since all other terms vanish. There are $3^{\omega(c)}$ choices of the divisor pair, proving the bound. In particular $|\gamma_c|\ll 12^{\omega(c)}m/(c\varphi(m)L)$.

## C2. Major-arc square with the true small factor twice

Use the remaining complete terms with $\xi=j/d+t$, $d\le K$, $|t|\le K/Y$, $c\mid d$. The Page character is fixed on $B$ with $\chi(B)=+1$. By [C058](pass-058.md), 
$$
 \widehat T(\xi)=\varphi(m)^{-1}C_{B,0}(-j/d) I(t)+O(Y\exp(-c_1\sqrt L)),
 \qquad I(t)=\int_Y^{3Y}(1-x^{\beta-1})e(-tx)\,dx .
$$
Here $m$ is the prescribed modulus in place of C058's $r$, and $w\mid m$. The integral satisfies $|I(t)|\ll\eta Y/(1+Y|t|)$ by monotonicity and integration by parts: $1-(3Y)^{\beta-1}\le(1+\log(3)/L)\eta$. The remainder contributes $o(\sqrt{Y}H/K)$ in norm, even by the triangle inequality over at most $K^{O(1)}$ choices of rational terms with individual support of measure $\le2K/Y$.

The prime coefficient vanishes unless $d=l s$ with $l\mid m$, $(s,m)=1$, $s$ squarefree. Its absolute value is then $1/\varphi(s)$, by the same unit-lift calculation in C058. Represent $j/d=R/m+v/s$ modulo 1, $R\bmod m$ unrestricted and $(v,s)=1$. Since $(c,m)=1$ we have $c\mid s$. In the complete average for $G$ the $m$-phase is constant on $k\equiv b\bmod m$ and the remaining polynomial on $k\bmod s$ has leading coefficient a unit. Thus its conditional complete average is bounded by $\sqrt{2/s}$ by differencing as in C058. Including the integral and progression density, the main quadratic factor is $\ll H/(m\sqrt s)$.

Group terms at the **output** frequency
$$
 \alpha=R/m+v/s+h/c+t=R/m+u/f+t,\qquad (u,f)=1,\ f\mid s .
$$
The centers in this last representation are unique modulo 1 since $(f,m)=1$ and the fractions are reduced. Distinct centers have disjoint arcs because their denominators divide some $d\le K$. For fixed center, fixed $s$ and fixed $c\mid s$, at most $c$ choices of $h$ occur; each determines $v$ modulo $s$. The absolute coefficient sum after removing $H|I(t)|/(m\varphi(m))$ is bounded up to a fixed constant by
$$
 \sum_{\substack{s\ {\rm squarefree}\\ f\mid s}}\frac{1}{\varphi(s)\sqrt s}
 \sum_{c\mid s} c|\gamma_c|
 \ll \frac1{G_0}\sum_{\substack{s\ {\rm squarefree}\\ f\mid s}}\frac{13^{\omega(s)}}{\varphi(s)\sqrt s}
 \ll\frac{26^{\omega(f)}}{G_0 f^{3/2}} .
$$
The last step uses the convergent product over primes outside $f$. Square and sum over at most $m\varphi(f)$ centers for each $f$, using $\sum_f 26^{2\omega(f)}\varphi(f)/f^3<\infty$ and $\int_{\mathbb R}|I(t)|^2dt\ll Y\eta^2$. This yields
$$
 \|\text{major main}\|_2^2
 \ll \frac{Y\eta^2 H^2}{m\varphi(m)^2G_0^2}
 \ll \frac Ym\left(\eta\frac{Hm}{\varphi(m)^2L}\right)^2 .
$$
In particular the two factors $\eta$ in this square were not replaced by a fixed-log error.

## Joint conclusion

For $Y\le n<2Y$ each genuine witness counted by $N_b(n)$ contributes at least $L$ to $F(n)$, and the other terms are nonnegative. C058's effective lower $\eta\gg m^{-1/2}$ means the minor and replacement costs in norm are negligible against $\sqrt{Y/m}\,\eta Hm/(\varphi(m)^2 L)$. Parseval therefore gives
$$
 \sum_{Y\le n<2Y,\ n\equiv a'\ (m)} N_b(n)^2
 \ll (Y/m)(\eta M_m)^2,\qquad M_m=\frac{Hm}{\varphi(m)^2 L^2}.
$$
C059's first moment for this **same** cell is $\gg(Y/m)\eta M_m$. Discard starts below a sufficiently small multiple of $\eta M_m$ and use Cauchy: $\gg Y/m$ starts have $N_b(n)\gg\eta M_m$ for each selected $b$. Since a fixed positive fraction of the legal cells were selected, double counting these incidences as in C059 now gives $\gg Y/m$ starts each meeting $\gg|\mathcal B_m(a')|$ of the selected cells at this threshold. Sum the disjoint offsets and use $m/r\mid24$ and $C_m(a')\asymp C_r(a)$ to conclude. No exceptional character has been assumed to exist.

The improvement is **inside** each progression, not a smaller bound on the total zero set than [C056](pass-056.md). No estimate on an arbitrary single input, or reduction to a finite check, is claimed. Joint C1/C2 check. Stop at C060 for council.

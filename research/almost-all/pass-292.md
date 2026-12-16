# A292: A signed short center and a favorable native high-product return

**R53 Persistent. A 50/100 (+0) on genuine same-offset primes for every start.** [A291](pass-291.md), [Council 290](handoff-290.md). Classical on separate physical supports. The small short profile result is conditional on the specified row predicates, not a certification of a named start.

## A1. A negligible signed center with an exact return of the complementary prime

Keep **all** [A291](pass-291.md) short guards, weights and $\delta$ choice. Write $E=abc$, $\theta(f)$ for (291.1), and $\mathcal T(D)$ for the signed $T_{5,e}$ part with $E\le D\le e^{U/4}$. For $t<a<b<c$, $E\le D$, take **all** primes $Z/E<f\le Z$ and set $m=Ef$. Then $f>X^{.49}>c$, $m\le R e^{-.75U}$, and whenever $m\mid x$ the integer $r=x/m>X/R>Z$ exceeds every mark. It restores exactly the required fifth factor when prime. Terms with $f>Z$ are zero.

Use [A286](pass-286.md)'s normalized Selberg square $S_E(r)$ through $y=e^{.1U}$, omitting $a,b,c$, radius $e^{.35U}$, and complete mean $B_E^{-1}\ll G(y)$ (mean log divisor $\le .2U+O(1)$). It equals one on the **actual prime** $r$. With the above marked indices and $\sum_k$ on the true short taper,
$$
 \mathcal T(D)=I\sum_{a,b,c}g_E B_E^{-1}\sum_f g_f\theta(f)
 -\underbrace{\sum_{a,b,c,f}\theta(f)
      \sum_{k:m\mid x,\ r\ {\rm composite}}a_k S_E(r)}_{\mathcal H(D)}
 +O_A(H_s L^{-A}).                                                   \tag{292.1}
$$
Indeed the marks are coprime to the square's sifted primes. The unrestricted square has support $m e^{.7U}\le Z e^{.95U}<R$ and only divisor-power multiplicity. Thus A280's extension of (277.1) prices it, with no absolute estimate assumed for the signed composite return.

**Three differences, not a thinness assumption.** Put $A=\log a$, $B=\log b$, $C=\log c$, $d=\log(Z/E)$. In the variable $u=\log(m/Z)$ the four bands are intervals $(s,s+A]$ for $s=0,B,C,B+C$ with respective signs $-,+,+,-$. By [A278](pass-278.md)'s large-prime law their combined inner main is
$$
 -\int_0^A\int_0^B\int_0^C\frac{2\,dw\,dv\,du}{(d+u+v+w)^3}
 +O(\exp(-c_0\sqrt{L/\ell^2})).
$$
This follows by twice differencing $1/(d+u)$, with no endpoint rounding. Since $\sum_{j\le D,\ j\ {\rm prime}}g_j\log j\ll U$, the entire center in (292.1) is $O(I U^3/L^3)=o(M_n)$ on **every** guarded row. This leaves $-\mathcal H(D)$, not zero.

**Actual payment on one smaller part.** On A290's tested $(5,2)$ nonexception profile only, put $\log D_0=\ell^3(\log\ell)^{3/2}$. Then even the absolute composite return there is $o(M_n)$. Majorize by the unrestricted square with $|\theta|\le2$. Its upper is
$$
 \ll I G(y)(\log D_0/L)(1+\log\log\ell)^3+o(M_n).
$$
Indeed the $f$-mass is $O(\log D_0/L)$ and each small prime slot between $t$ and $D_0$ costs $O(1+\log\log\ell)$ by Mertens. [A286](pass-286.md)–[A289](pass-289.md)'s product comparison gives $G(y)/G(z)\ll L\ell/(U(\log\ell)^2)$ for $z=X^{.24995}$ on this profile, since changing the starting point from $e^{.2U}$ to $y$ costs a bounded factor. This proves $\mathcal T(D_0)=o(M_n)$ there with the prime restored. The full composite return, remaining placements, $.05M_n$ edge upper and separate A290 complement and high-$J_n$ tests stay open.

## A2. A pointwise favorable return past the new opposite-mark depth

Use exactly [A291](pass-291.md)'s actual $E$, unflagged candidate edges, $c(k)<0$, and weight $W=w_h|c(k)|\log x\log y$. Keep the true first cofactor partition, $p=P^-(x)$, and $X^{.00198}\ll p<X^{.27}$ by [A286](pass-286.md). Write
$$
 R_y=\prod_{\substack{r\mid y,\ r\ {\rm prime}\\z<r\le z^2}} r,\qquad j=\omega(R_y).
$$
The opposite charge includes the **full** least-prime mask on $y$, not merely a marked divisor. In fact
$$
 -1_{j>0}a_Y(y)=
 \sum_{\substack{b\mid y,\ b\le Y\\P^-(b)>z^2}}\mu(b)
 \sum_{\substack{d\mid R_y\\bd>Y}}\mu(d).                              \tag{292.A2}
$$
Allow $b=1$. For $j=0$ the inner tail is empty. Otherwise the full $d$ sum vanishes, and complementing $bd\le Y$ proves the identity. The left side times $W$ gives precisely $S_1$ upon summation. This reorders the **whole** first strip before taking signs; $d$ need not consist of a single prime and is not the first endpoint's cofactor.

For each $p,b$ let $m$ be the largest nonnegative integer with
$$
 pb(z^2)^m\le X^{.5249},\qquad m+\Omega(b)\ \text{odd}.
$$
It exists with $m\ge165988$, since $pb\le X^{.374}$. Every $d$ of arity $>m$ already has $bd>Y$: failure of the size test at $m+2$ gives
$$
 bz^{m+1}>X^{.26245}\sqrt{b/p}/z>X^{.12744}>Y .
$$
Hence after keeping only $\omega(d)\le m$ in (292.A2), the exact omitted return **including** $\mu(b)$ equals
$$
 1_{j>m}\mu(b)(-1)^{m+1}\binom{j-1}{m}
 =1_{j>m}\binom{j-1}{m}\ge0
$$
by Pascal's identity, interpreting it as zero for $j\le m$. This is a pointwise one-sided payment, not a claim that a fixed-order absolute tail beats $\lambda^2$.

Write $S_1=L_*+R_*$ for the retained and returned weighted sums. Each retained $s=bd$ has a unique split at $z^2$, $Y<s\le X^{.5249}/p$, $(p,s)=1$. For fixed $n,h$, take $p\mid n+k^2$ and $s\mid n+(k+h)^2$ on at most $2^{1+\omega(s)}$ progressions modulo $ps$. A marked prime dividing $n$ forces a nonunit linear label. For every other marked prime remove its unique square-divisibility lift per root. The remaining squarefreeness, both actual linear primes, all gcd, roughness, cofactor and flag tests stay in $W$, zero off the graph. Rounding these **bare marked** progressions with the lift exclusions costs $O(X^{.5249+o(1)})$ per lag by CRT expansion into at most $4^{1+\omega(s)}$ classes with signs, below the per-lag floor scale $X^{.52497}/L^6$. This does not round the weighted progressions.

It suffices to prove $L_*\ge-.00025D$; the exact requirement is $L_*\ge-.00025D-R_*$. The retained signed incidence comparison is open, with A291's $S_{\rm marks}-S_1$, $S_0$, $F$ and separate exact flagged return unchanged.

**Mutual checks.** A2 checked A1's three differences, Selberg support, composite restoration and small-profile saving. A1 checked A2's opposite complement, truncation parity, product depth, lift count and signed return. Both approve the reductions, not either open comparison. Internal checks only. Signed: sun_r53_a1 and sun_r53_a2.

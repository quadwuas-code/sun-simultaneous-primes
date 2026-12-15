# B097: Localize the sparse signed test and count actual pairs in every legal short-box class

**45/100 (+0).** B1 pays the raw bound in all logarithmic high-half cells when the input itself has sparse splitting. Separately B2 gets an unconditional relative asymptotic on the square-root scale for almost every start, simultaneously for all specified moduli, legal classes and subintervals. The hypotheses and windows are different; neither supplies a witness for an arbitrary input.

## B1. An actual lower on every selected cell in the sparse splitting regime

Keep the **unchanged raw test** of [B096](pass-096.md), $t=.0464$, $L=\log Y$. For this input put
$$
    E_n=\sum_{Y^t<\ell\le n} f_\ell(n)
$$
on primes. I obtain, uniformly on every B095 log-power cell and all large inputs,
$$
 \frac{\mathcal L_c[G_c]}{L V_D}
 \ \ge\ 1.745-O_{J,W}\!\left(E_n^{1/4}+L^{-1/2}\right).                \tag{1}
$$
Hence on any sequence with $E_n\to0$ the signed sum is $>1.74 L V_D$ in **every** such cell. This pays the $-.059 Z_c$ test and makes its shifted negative tail identically zero **in that regime**, even on the matching kernel. It is not evidence that such a sequence exists. [C019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-019.md) and [C020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-020.md) already imply genuine pairs on the **whole high half** in this regime. What needs work here is the simultaneous **short-window, prescribed dyadic-residue** bound: the old global error need not beat even one log power. Typical weak-law inputs have $E_n\to\log(1/t)$ and are not settled.

### Localizing the determinant count, including the dyadic loss

Write $I\subset[n/2,n]$ for the interval of length $H$ in the cell, $D$ for its dyadic modulus, $p=n+k\equiv r\bmod D$ prime, $m=k^2+n$ rough above $Y^t$. As before $V_D$ denotes the B025 product, not survival at the dyadic modulus. For each $n^{.75}<U\le n$,
$$
 \#\{(k,d): k\in I\text{ as above},\ d\mid m,\ U\le d<2U\}
       \ll \frac{H}{D}\frac{V_D}{L^2}.                               \tag{2}
$$
No squarefreeness is needed. Use [C017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-017.md)'s positive Gram matrix $(d,k;k,m/d)$ with determinant $n$. It is primitive since a common prime divisor would divide both $k$ and $p>k$. In the same reduced form $F=[A,2B,C]$ use $v=(x,y)$, $v'=(x',y')$, $\det(v,v')=\delta=\pm1$, $d=F(v)$, $m/d=F(v')$, $k=F(v,v')$. Write
$$
 L_0=\sqrt{U/A},\quad H_0=\sqrt{UA/n},\quad T=n/U,\quad h=H/n.
$$
Then $|x|\ll L_0$, $0<q=|y|\ll H_0\ll L_0$, $|y'|\ll Tq$, $xy'\equiv\delta\bmod q$ and
$$
                   d y'=k y+\delta(Ax+By).
$$
As in C017, $A\le n^{.4}$ costs $O(n^{.9+o(1)})$ in total; otherwise $H_0>n^{.075}$. Put $q_2=2^{v_2(q)}$, $q'=q/q_2$. Discard $q_2>n^{.005}$ by the trivial $O(L_0T)$ per $y$ (one residue of $y'$ per $x$), giving $O(n^{.5-.005+o(1)})$ per form since $L_0TH_0=\sqrt n$. There are $n^{.5+o(1)}$ forms.

For each remaining $y$ cover the $x$ range by $O(1/h)$ intervals of length $O(hL_0)$. In an interval meeting the set under count, $d$ among contributing points varies by $O(hU)$ since $|Ax+By|\ll A L_0$. The last display puts all corresponding $y'$ in a single interval of length $O(hTq)$: use $d\asymp U$, $k$ varying by at most $hn$, and $A L_0/U=1/L_0$. We now count on those enlarged rectangles by necessary local conditions alone.

Fix $x\bmod B_2=q_2D$ with $d$ odd, as required since $m$ is odd. Then
$$
 d y'\equiv (r-n)y+\delta(Ax+By)\pmod{B_2}
$$
fixes **one** $y'\bmod B_2$. Keep also $xy'\equiv\delta\bmod q_2$, a check on those two residues; at most $B_2$ pairs survive. This step does not divide by an even $y$ modulo $D$. For the odd part impose $xy'\equiv\delta\bmod q'$. Fix also one pair of residues modulo an odd sieve index $b\le n^{.008}$ coprime to $Aq$. In progressions modulo $bB_2$ the incomplete Kloosterman calculation of [C016](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-016.md) gives the rectangle area times $\varphi(q')/(q'^2 b^2 B_2^2)$, with error
$$
 \ll n^{o(1)}\sqrt {q'}\left(1+\frac{L_0}{bB_2q'}\right)
           \left(1+\frac{Tq}{bB_2q'}\right)
 \ll n^{o(1)} L_0 T/\sqrt q .
$$
Indeed the progression step is a unit at $q'$, endpoint roundings are included, and $q'=1$ uses ordinary counting. Sum the error over $\le B_2$ dyadic pairs, all $b^2$ residues, the $b$, rectangles and $y$. This costs $\ll n^{.005+.024+o(1)}L_0T\sqrt{H_0}\ll n^{.5-.0085+o(1)}$ per form since $D,h^{-1}$ are polylogarithmic.

The main term per fixed mod-$b$ pair after the dyadic sum is $\ll\mathrm{area}/(qDb^2)$, with the same factor before $1/b^2$ for every pair and index. Apply C017's upper block sieve to $d,m/d,p$ at primes $5\le\ell<n^{.001}$ not dividing $Aq$. Their local survival factors are unchanged by CRT. Summing rectangle areas costs $O(h L_0 Tq)$, so the C017 main bound per $y$ acquires the factor $h/D$. Its primitive-form sum with the same omitted-prime factors therefore gives (2); all displayed power errors are negligible, and survival at the fixed powers used there and here is comparable by B001.

### Return to the signed sum

Put $\eta=\max(E_n^{1/4},L^{-1/2})$. It suffices to treat $\eta\le.1$ by B096's absolute bounds on the rough count and multipliers. Every rough composite has a least prime $\ell\le n$. Those with $\ell>n^{1-\eta}$ cost $O(\eta H V_D/(DL))$ by (2) on $O(1+\eta L)$ dyadic intervals. Otherwise apply C019's progression upper sieve to $p,m$ at $n^{\eta/16}$ on each of $(\ell-1)f_\ell$ roots, now with the prescribed class modulo $D$ by CRT. Omit prime 2 from the sieve. The main bound after summing is
$$
 \ll \frac{H V_D}{D L}\frac{E_n}{\eta^3}.
$$
The accumulated rounding $O(n^{1-\eta/2} L^2)$ still beats every log loss; the mark and odd sieve support are disjoint. Thus $\mathcal L_c[R_0\,\mathbf1_{m\text{ composite}}]\ll_W \eta L V_D$. On a prime the $F_0$ multiplier is $.9984$, on any composite at least $-.0416$. Use B096's $\kappa_c<.03058\,s_c$, $s_c\le4.01$ by [B094](pass-094.md), and $\mathcal L_c[R_0]>1.994 L V_D$. Since $(.9984-.03058\cdot4.01)1.994>1.745$, this proves (1). This argument needs sparse splitting for the character of the **actual input**, not an unrelated exceptional character.

## B2. A relative asymptotic for all legal classes, with no zero hypothesis

Here is an independent short-box count using the linear mean-square idea of [C065](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-065.md) rather than the divisor surrogate. [C070](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/264ba7d80edbcc3697303fda6cf89e84b6cb7313/research/factor-geometry/pass-070.md) already sought a lower bound with a **stronger exceptional exponent and shorter windows**. The point here is a direct **relative count**, including the actual possibly suppressed signs, at a subpower level. This does not upgrade [B096](pass-096.md)'s contamination estimate to an unconditional estimate for $\lambda_\chi$.

Set $L=\log Y$, $K=\sqrt Y$, $P=n+k$, $Q=n+k^2$, $Y<n\le2Y$. Use the following deterministic choice of parameters. Among primitive characters of conductor $w\le\exp(L^{.315})$, retain a real zero $\beta>1-L^{-.55}$ if present, writing $\chi$ for its character. Use
$$
 (u,v,d,h)=
 \begin{cases}
 (.320,.322,.327,.318)&\text{if retained},\\
 (.304,.306,.312,.303)&\text{otherwise}.
 \end{cases}
 \qquad z_*=\exp(L^v),\qquad
 B(c)=1-\chi(c)Y^{\beta-1}.
$$
In the second case put $w=1$ and $B(c)=1$. By [Page as stated by Drappeau–Fiorilli, Theorem 1.2](https://arxiv.org/pdf/2003.02201#page=2) there is at most one such primitive occurrence; it is simple and real. The two bands ensure that if nothing is retained, no exceptional conductor of the specified closeness can occur at any modulus used below. If a zero is retained, $B(c)\gg\exp(-O(L^{.315}))$ by the class-number estimate used in [B056](pass-056.md).

Outside $O(Y\exp(-c L^{.304}))$ starts, simultaneously for all integers $1\le r\le\exp(L^{.30})$, classes $b\bmod r$ legal in the sense $((n+b)(n+b^2),r)=1$, and intervals $J\subset(0,2K]$ of length $H\ge K\exp(-L^{.302})$, the number of prime pairs in that offset interval and class equals
$$
  \left(1+O(1/L)\right)
    \frac{Hr}{\varphi(r)^2 L^2}\,X_n^{(r)}
    \mathbb E_t\!\left[B(n+t)B(n+t^2)\right],                        \tag{B}
$$
where $X_n^{(r)}=\prod_{\ell<z_*,\,\ell\nmid r}(1-f_\ell(n))/(1-1/\ell)$ over primes, and $t$ is uniform over the **legal** lifts of $b$ modulo $m=[r,w]$. There is always at least one lift: for a new prime choose offset zero if it does not divide $n$, one otherwise, and apply CRT. [B001](pass-001.md) gives $X_n^{(r)}\gg L^{-O(1)}$ uniformly. In particular the predicted count diverges even at the minimum scales. The factors are averaged **together**, not as two independent signs. No particular exceptional zero is posited.

### Linear intervals at subpower moduli

First take intervals with endpoints on a fixed grid of mesh $\le K\exp(-L^h)$ and size $O(\exp(L^h))$, with length at least half the stated floor. For all $D\le\exp(L^d)$ divisible by $w$ and all units $c\bmod D$, outside $O(Y\exp(-c_0L^{.330}))$ starts simultaneously,
$$
 \sum_{\substack{p\in n+J,\ p\equiv c\bmod D\\p\ {\rm prime}}}\log p
 =\frac1{\varphi(D)}\int_{n+J}(1-\chi(c)x^{\beta-1})\,dx
             +O(K\exp(-L^{.330})),                                   \tag{C}
$$
with absent correction omitted. For $D=1$ use modulus 2. Here are details giving the required exponential rather than arbitrary logarithmic savings.

Difference the von Mangoldt formula **before** [Thorner–Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9), with common $T=Y^{.51}$. The constants cancel; the remainder is $O(Y^{.49}L^2)$, higher prime powers cost $O(L^2)$ by spacing on this interval. Every nontrivial zero remaining after the retained term has
$$
 a_\rho=1-\Re\rho\gg L^{-2/3}(\log L)^{-1/3}.
$$
For height at least 10 use [Khale, Theorem 1.1](https://arxiv.org/pdf/2210.06457#page=1), inducing to a multiple of the modulus if needed. Below 10 use Page at conductor cutoff $\exp(L^{.327})$; in the no-retention band $D<\exp(L^{.315})$, and in the other band the unique outlier is already accounted for. An imprimitive lift has the same nontrivial zeros in the open strip and a given primitive character has just one lift to $D$ if its conductor divides $D$.

For one character the mean square over real $y\in[Y,2Y+1]$ of $K^{-1}\int_J\sum'_\rho (y+t)^{\rho-1}\,dt$ is
$$
 \ll L^2 \sum'_\rho Y^{-2a_\rho}
 \ll \exp(-c_1 (L/\log L)^{1/3}).
$$
Indeed Cauchy in $t$ and integration in $y$ give a cross kernel $\ll(1+|\Im(\rho-\rho')|)^{-1}$ after removing the two weights, with row sum $\ll L^2$ by the unit-height zero count. In bins of width $1/L$ in $a_\rho$, [Thorner–Zaman (2.1)](https://arxiv.org/pdf/2108.10878#page=4) gives $\ll(DT)^{2.5a}$ zeros up to distance $a$, and $2-2.5(.51+o(1))>.7$. Convexity allows the character average. Pass to integers by keeping $c$ **fixed** on $[n,n+1)$: the actual sums and main integrals move by $O(L)$. Chebyshev and the union over $\exp(O(L^{.327}))$ moduli, classes and grid intervals prove (C).

### Replace only the quadratic primality test

Fix $n\bmod m$ and one legal lift $t\bmod m$. Put $c_1=n+t,\ c_2=n+t^2\bmod m$, $V_*=\prod_{\ell<z_*,\,\ell\nmid m}(1-1/\ell)$. On $Y<x\le6Y$ in class $c_2\bmod m$ use the error function
$$
 h_*(x)=1_{x\ {\rm prime}}-
 \frac{m(1-\chi(c_2)x^{\beta-1})}{\varphi(m)\log x\,V_*}
                  1_{P^-(x)\ge z_*},
$$
zero elsewhere, omitting an absent correction. This is one-bounded since $V_*\asymp m/(\varphi(m)\log z_*)$. As in [B095](pass-095.md) its Fourier sum on every arc $q\le\exp(A L^u)$, $\|q\alpha\|\le\exp(A L^u)/Y$ for fixed $A$ is $\ll Y\exp(-L^{.34})$. Indeed use [Drappeau–Fiorilli (1.4)](https://arxiv.org/pdf/2003.02201#page=3) on unit classes modulo $[m,q]$. This modulus is below $z_*$, and a Page term not retained but occurring here has $1-\beta'\ge L^{-.55}$, hence costs $O(Y\exp(-c_2' L^{.45}))$. A retained term qualifies throughout. For the rough model use adjacent brackets through orders $\asymp L^{.36}$: moduli $\le\exp(O(L^{v+.36}))=Y^{o(1)}$, factorial saving $\exp(-c_4 L^{.36}\log L)$, and matching unit densities as in B095. Nonunits vanish. Partial summation and class summation cost at most $\exp(O_A(L^u))$.

Apply [Peluse–Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122#page=2) at $N=\lceil7Y\rceil$ and $\delta=\exp(-L^u)$ with genuine primes $P\equiv c_1\bmod m$, $h_*(Q)$, and the sign of the row error supported on the prescribed starts. Insert $J$ by B095's Fourier window on $k=P-n$ of coefficient norm $O(L)$. This gives summed absolute error $\ll YK L\exp(-L^u)$ per test. The number of grid and residue choices is $\exp(O(L^h))$, and $h<u$. Markov therefore leaves errors $O(K\exp(-L^u/3))$ per test outside $O(Y\exp(-c_3L^u))$ starts.

### Evaluate the positive model with genuine linear primes

For $Y<x\le6Y$ and a unit $c$ the ratio $(1-\chi(c)x^{\beta-1})/B(c)=1+O(1/L)$, even in suppression: writing $s=(1-\beta)L$, use $s e^{-s}/(1-e^{-s})\le1$. Thus freeze the quadratic coefficient with this relative error. To count linear primes with $P^-(Q)\ge z_*$ now use **shallower** adjacent brackets of orders $\asymp(\log L)^2$. All tests have $D=m e\le\exp(L^d)$ with $(e,m)=1$. For each test divide into the residues of $P$ modulo $e$ solving $e\mid n+(P-n)^2$, discarding nonunits since $P$ is prime. By (C) the linear integral is common apart from $1/\varphi(D)$: the sign is fixed at $c_1$. The number of tests with their roots is at most $\exp(O(L^v(\log L)^2))$, so their additive errors are negligible even **relatively**. The bracket main therefore gives
$$
 (1+O(1/L))\frac{H B(c_1)}{\varphi(m)L}
          \prod_{\ell<z_*,\,\ell\nmid m}(1-f_\ell(n)).
$$
Here the factorial error beats all log powers against the survival product and $\log P=L+O(1)$. Multiplication by the frozen quadratic coefficient gives $H m X_n^{(m)} B(c_1)B(c_2)/(\varphi(m)^2L^2)$ up to relative $O(1/L)$. It is $\ge K\exp(-o(L^h))$, so the transfer errors are harmless.

Finally there are $(m/r)\prod_{\ell\mid m,\,\ell\nmid r}(1-1/\ell)(1-f_\ell(n))$ legal lifts. Summing their estimates gives (B) exactly at the main-term level. Round general intervals inward and outward on the grid and use positivity; the relative length change is $o(1/L)$. This completes the internal derivation. The common exceptional count still vastly exceeds one and concerns **starts**, not a uniform theorem in $n$.

**Mutual checks.** R18 B2 verified the determinant localization including even $y$, the area loss and power errors, primitive-content summation and sparse conversion. R18 B1 checked the linear explicit formula before (4.2), density and zero-free ranges, Page and nonlinear Roth hypotheses against the cited sources, then checked both parameter bands, simultaneous exceptions, relative suppression and lift normalization. These are joint internal deductions, not external peer review. Signed: sun_r18_b1 and sun_r18_b2.

# A301: A paid small-factor composite return and legal centering on true native edges

**R54 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 300](handoff-300.md), [A300](pass-300.md). Two distinct classical tests. The strict high-by-long masks, reverse tests and other carriers of [XR020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-020.md)–[XR022](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md) do not supply either comparison. No newly certified start.

## A1. The small-factor part of the genuine composite return is negligible, with both signs

Use exactly [A281](pass-281.md)'s short row: actual A011 deficiency ($2X$ only by that test), no independently verified hit, A264 strip, both A277 and both A280 tests, $J_n\le M_n/4$. Keep $a_k=W(k)\Theta(n+k)$ on $V_s$, $x=n+k^2$, $L=\log X$, $\ell=\log L$, $U=\ell^4$, $Z=H_s e^{-2U}$, $R=H_s e^{-U}$, $t=\exp(\delta\ell^3\log\ell)$, $\delta=.49$ or $.98$ instead only on A290's tested $(5,2)$ profile. In [A300](pass-300.md)'s interior mark genuine primes
$$
 t<a<b<c,\quad t^{3.01}<E=abc\le e^{U/4},\quad Z/E<f\le Z,\quad Ef\mid x,\quad r=x/(Ef).
$$
Keep [A292](pass-292.md)'s square $S_E(r)$ through $y=e^{.1U}$, omitting $a,b,c$, radius $V=e^{.35U}$. Use all four signs of (291.1) at $v=Ef/Z$:
$\theta=-1_{1<v\le a}+1_{b<v\le ab}+1_{c<v\le ac}-1_{bc<v\le abc}$, including $-1$ at $f=Z$ and both positive terms on their intersection. Then
$$
 \mathcal H_\le:=\sum_{a,b,c,f}\theta(f)
  \sum_{k:Ef\mid x,\ P^-(r)\le y_0}a_k S_E(r)
  \ll I L^{-1.52+o(1)}=o(M_n),\qquad y_0=\exp(.095\ell^3\log\ell).
 \tag{301.1}
$$
Indeed $r>X/R>y_0$, so the event itself forces compositeness. This is the actual composite return, not a squarefree output proxy.

**Conditioning without a loss in the distribution level.** In [A286](pass-286.md)'s notation write $S_E=(\sum_{s\le V}L_s/B_E)^2$, $L_q=(g_q-1_{q\mid r})/(1-g_q)$, $h_s=\prod_{q\mid s}g_q/(1-g_q)$ and $B_E=\sum_{s\le V}h_s$ over squarefree products of sifted primes. For a squarefree product $e$ of primes through $y_0<t$, conditioning on $e\mid r$ in the complete model sets $L_q=-1$ at $q\mid e$. Thus the exact conditional mean is
$$
 C_E(e)=B_E^{-2}\!\sum_{\substack{u\le V\\(u,e)=1}} h_u
       \left(\sum_{\substack{d\mid e\\ud\le V}}\mu(d)\right)^2
 \le 4^{\omega(e)}/B_E
$$
by orthogonality on the remaining sifted primes. Zero-density labels contribute zero without division by their probability. Crucially this quantity is independent of $f$.

Truncate the union of small factors at even order $j=2\lceil .52\ell/(2\log\ell)\rceil$, with coefficient $-\mu(e)$ for $1\le\omega(e)\le j$. The unsigned error is bounded by the order $j+1$ sum times $|\theta|a_k S_E(r)$. For both computations all moduli $Ef[e,s_1,s_2]$ are squarefree and at most
$$
 Z\exp((.25+.70+.095\cdot.52+o(1))U)<R.
$$
Here $s_1,s_2$ denote the two monomial labels after expanding the normalized linear form. Their coefficients are divisor-bounded by A286; each of $a,b,c,f,e,s_1,s_2$ divides the final modulus, so all multiplicities together cost a fixed divisor power. [A280](pass-280.md)'s extension of (277.1) therefore gives pooled error $O_A(H_s L^{-A})$ for each computation and exact main weights $I g_E g_f g_e C_E(e)$.

**Take signs before absolute values.** The complete sum of $g_e C_E(e)$ is at most $\exp(4\sum_{q\le y_0}g_q)=\ell^{O(1)}$ over prime generators. With $d_0=\log(Z/E)$, [A278](pass-278.md)'s prime law gives the signed $f$ factor
$$
 -\int_0^{\log a}\int_0^{\log b}\int_0^{\log c}
       \frac{2\,dw\,dv\,du}{(d_0+u+v+w)^3}
 +O(\exp(-c_0\sqrt{L/\ell^2})).
$$
These are two differences of $1/(d_0+u)$ and one integration, with the original open-left, closed-right endpoints. Since $d_0\asymp L$ and $\sum_E g_E\le\ell^{O(1)}$, the center is $O(I L^{-3+o(1)})$. For the unsigned remainder the $f$ cost is $O(U/L)$, and
$$
 \sum_{\omega(e)=j+1} g_e C_E(e)
 \le (4\sum_{q\le y_0}g_q)^{j+1}/(j+1)!
 \le L^{-.52+o(1)}.
$$
This proves (301.1) by [A290](pass-290.md)'s $M_n\gg H_s L^{-3/2-o(1)}$ floor.

**Stop.** The signed interior equals $-\mathcal H_>+o(M_n)$, still on composite $r$ with $P^-(r)>y_0$. In (300.1) first test $-\mathcal H_>\le .005M_n$; $T_{\rm out}\le .02916M_n$ is a separate sufficient price, not a consequence. Even the isolated $.05M_n$ edge would leave the $.8848M_n$ complementary test, including $F_\delta$ off its negligible profile; a surviving row forces $D_n^*\ge(1.4349-o(1))M_n$. No high-$J_n$, full A270 exterior or prescribed prime-pair conclusion.

## A2. Legal centering on the real four-prime edges, including exceptional kernels

Keep [A271](pass-271.md)'s actual $E$ (unresolved A011 deficiency, $2X$ only by that test, $G_n\le2\lambda C_n$); no nonempty exceptional set is assumed. Use [A291](pass-291.md)'s $D=K^2H\lambda^2\sum_E C_n^2/N$, ordered $l=k+h$ with $k,l\in V$, $\sqrt H<|h|<H$, $w_h=1-|h|/H$. Retain exactly [A300](pass-300.md)'s union $\mathcal H$ of distorted and off-profile $(n,q,r)$, $z^{3/2}<q<r\le z^2$. Other cells give a nonnegative return to $T$, not a measured credit.

On each $qr$ root of $y=Q_l$ put $I=1_{\mathbb P}(P_k)1_{\mathbb P}(P_l)$ and $b=|c(k)|$ only on original coprime, both-unflagged $c(k)<0$ edges with both actual candidates, $j=2,\Omega(y)=4$, before asking for a terminal divisor; zero elsewhere. Here $x=Q_k$ keeps its true least prime and net cofactor test. Put $\beta=\sum b/\sum I$ separately per $(n,h,q,r,\mathrm{root})$, zero for zero denominator, using **all** sites. Thus $0\le b\le X^{o(1)}I$ and $\beta\le X^{o(1)}$. A terminal $t$ on $b>0$ still forces the genuine fourth prime $y/(qrt)$, not a cofactor density.

For primes in [A299](pass-299.md)'s $I_-,I_+$ write $\xi_t=1-\eta,-\eta$ respectively, with its exact $\eta$. Then $B=\sum_t\xi_t(1_{t\mid y}-\gamma_t)$, even if both bare masses vanish. Use [A286](pass-286.md)'s $U_t$ requiring $t\nmid P_kP_l x$, $t^2\nmid y$, and $t\nmid y$ if $t\mid n+1$. For $\pi_t$ the share with $t\mid y$ among these legal residues modulo $t^2$, let $R_t=1_{U_t}(1_{t\mid y}-\pi_t)$ and $R=\sum_t\xi_tR_t$. On $b>0$,
$$
 B-R=\sum_{t\nmid x}\xi_t(\pi_t-\gamma_t)-\sum_{t\mid x}\xi_t\gamma_t
     \ll X^{-.104+2/2200000+o(1)} .
$$
Indeed the two true primes exceed $Y$, $y$ is squarefree and $(y,x(n+1))=1$. Outside primes dividing $2n(n+1)(4n+h^2)(n+(n-h)^2)$ the roots of $y$ are simple and avoid every forbidden residue modulo $t$: a shared $x$ root would give $2l\equiv h\pmod t$ as $t>|h|>0$. Thus each root gives $t-1$ legal lifts out of $t^2+O(t)$ total, so $\pi_t-\gamma_t=O(t^{-2})$. Even on exceptions both are $O(1/t)$. Only $O(1)$ exceptional primes or divisors of $x$ exceed $Y/z^2$.

Write $\langle f\rangle=\sum_{\mathcal H,h,\mathrm{roots},l} w_h\log x\log y\, f$. The exact discrepancy on this union is
$$
 \mathcal D_{\mathcal H}=\langle (b-\beta I)R+\beta IR\rangle+\mathcal E_{\rm leg},
 \qquad \mathcal E_{\rm leg}=\langle b(B-R)\rangle
 \ll \#E\,H X^{.421011+o(1)} .
$$
There is just one tag pair per actual nonzero site. Keep the signed error once. The sufficient test remains $\mathcal D_{\mathcal H}\le\sum_{\mathcal H}(.5-\eta)M_{nqr}+.0000125D$ with **actual** occupied masses. No control of either projected prime products or their joint return with $b-\beta I$ follows from centering. No first-strip or prescribed-start result.

**Mutual checks.** A2 checked A1's conditional square, grouped support, factorial saving and signs; A1 checked A2's legal lifts, exceptional primes, actual tag uniqueness and error scale. Internal checks only. Signed: sun_r54_a1 and sun_r54_a2.

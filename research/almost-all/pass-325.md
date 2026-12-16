# A325: Signed first-band arity tails and physical additive rectangles

**R56 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [A324](pass-324.md). Separate classical comparisons; no new prescribed start.

## A1. An actual signed payment uniform even in the large prime

On [A324](pass-324.md)'s guarded short rows let $\mathcal D_E$ denote its true screened list with specified first triple $E=abc$. For $p\in\mathcal B$ prime define
$$
 V_{E,p,j}=\!\!\sum_{\substack{Z/(pE)<f\le Z/p,\ P^-(f)>E\\
                       f\ {\rm sf},\,\omega(f)=j}}
    \mu(pf)A_{Z/(pf)}(E)
          \sum_{\substack{k:\ x\in\mathcal D_E\\pf\mid x}}a_k .
$$
Thus $S_{\mathcal B}=\sum V_{E,p,j}+o(M_n)$. Use $(\delta,b_0,\gamma,\kappa,\sigma,\tau)$ equal to
$$
 (.49,1.5,1.60,.62,.02,4)\quad\text{or}\quad
 (.98,1,3.20,.31,.08,2.5)
$$
only on their respective profiles. Then
$$
 \sum_{\substack{E\le\exp(\gamma\ell^3 J),\ p\in\mathcal B\\
                  j\notin(\sigma\ell,\tau\ell)}} |V_{E,p,j}|=o(M_n).
 \tag{325.1}
$$
This retains the sign **inside** each fixed $(E,p,j)$ block. Unlike [A296](pass-296.md), the exclusion is through $E$, not $c$, and the specified large prime is not differenced across the edges of $\mathcal B$.

Indeed $X^{.008}<f<X^{.011}$. For $1\le j<10\ell$ use A296's partition of unity on $q\mid f$ with smooth numerator $\psi(j\log q/L)$, now zero through $.004$ and one from $.006$. Its denominator is at least one. Fix $f/q$ and vary $q$: nonzero shares have $q>\exp(.004L/j)>\exp(L/\ell^2)$ eventually. Removing collisions with $f/q$ costs $O(j\exp(-.004L/j))$. In $\log(Epf/Z)$ the share divided by $\log q$ has second derivative $O((j/L)^3)$. Thus [A278](pass-278.md)'s prime law, partial summation and [A292](pass-292.md)'s two differences and one integration give $L^{-3+o(1)}$ signed and $L^{-1+o(1)}$ unsigned in this slot. Here $\mu(pf)$ has fixed sign, and the product of the three log widths is $L^{o(1)}$.

The remaining $j-1$ primes cost $L^{\xi+o(1)}$ on summation, with $\xi=.107$ or $.283$ respectively: apply the factorial majorant with total prime mass $(b_0+o(1))\ell$ and maximize $s(1+\log(b_0/s))$ outside $(\sigma,\tau)$. Above or at $10\ell$ the absolute factorial tail alone beats $L^{-8}$ even before screening. Both $E$ and $p$ masses are bounded by Mertens. Truncate the exclusion of primes below $E$ outside $E$ at even order $2\lceil\kappa\ell/(2J)\rceil$. Through the first omission the full modulus is at most $Z\exp((\kappa\gamma+o(1))U)<R$. All labels are disjoint; grouped errors cost divisor powers by [A280](pass-280.md). The retained exclusion mass is $\ell^{O(1)}$, the first omitted mass at most $L^{-\kappa+o(1)}$ by the factorial bound. Thus the retained main and omitted upper divided by $I$ cost respectively
$$
 L^{\xi-3+o(1)},\qquad L^{\xi-1-\kappa+o(1)},
$$
both $o(L^{-b_0-\epsilon_0})$ for some fixed $\epsilon_0>0$. Restore squarefreeness on the unexpanded screen by A280's rough square count and divisor moments. The middle arities on these triples and **all** larger triples remain in the signed test.

## A2. Genuine exceptional rectangles must also nearly close in physical position

Assume [A324](pass-324.md)'s positive excess $\Xi_{\rm ex}^\dagger\gg D$. Use its retained edges on one kernel carrying $\gg D$ in net positive mass, possible by the same finite-kernel argument. At each $j$ keep one root per $p$ and one per $t$ so at least a quarter of that row's mass remains (successively maximize each side). Write $l=l_0+qr b$ with $0\le b<N=\lceil M/(qr)\rceil$ and $w_{pt}(b)=\eta_i W(l)$ on these actual sites, zero elsewhere. Put $F_{pt}(s)=(pt/N)\sum_b w_{pt}(b)e(bs)$ and $\mu_j=\sum_{p,t}F_{pt}(0)/(pt)$.

Take $R=\lfloor X^{.1192}\rfloor$, $R_0=X^{.1190}$. In each ordered rectangle require different $p,p'$ and different $t,t'$. Choose a genuine site at each corner in the order $(p,t),(p,t'),(p',t),(p',t')$ and put $\Delta=b_1-b_2-b_3+b_4$. Then
$$
 \sum_j\frac1{qr}\frac{N}{R}
 \sum_{R_0<|\Delta|<R}\frac{pp'tt'}{N^4}\prod_{a=1}^4 w_a
 \gg \#E\,H X^{-.000160-o(1)},
 \tag{325.A2}
$$
where the inner sum includes the ordered labels. If such excess is already carried by $p\le X^{.2104}$, one may restrict to them and use $R=\lfloor X^{.000170}\rfloor$, $R_0=1$.

**Positivity.** Start with repetitions allowed and weight $(1-|\Delta|/R)_+$. Before multiplying by $N/R$, this equals the integral over $s\bmod 1$ of the Fejér kernel of order $R$ times
$$
 \sum_{p,p',t,t'}\frac{F_{pt}\overline{F_{pt'}}\overline{F_{p't}}F_{p't'}}{pp'tt'}.
$$
The sum is nonnegative by grouping squares. For $|s|\le1/(20N)$ every real product part is at least a constant times its zero-frequency value and the kernel is $\gg R$. A324's two Cauchy steps give $\gg\mu_j^4$ after normalization. Sum by Hölder since $\sum_j\mu_j/(qr)\gg\#E\,H X^{-.00004-o(1)}$.

**Repeated labels.** For $t=t'$ write $b_1-b_2=ptu$, $b_3-b_4=p'tv$. Each choice gives $O(N^2/(pp't^2))$ site tuples by CRT; with the displayed weights this costs $\ll X^{o(1)}/N^2$ before $N/R$. For fixed $t$, nonzero $pu$ has $X^{o(1)}$ representations by divisors, zero at most $P_*=\max p$. Since $|pu|,|p'v|\le N/t$ and $|pu-p'v|<R/t$, there are at most
$$
 X^{o(1)}[(N/t)(1+R/t)+P_*^2]
$$
choices including both labels, as $P_*\le N/t$. Sum over $t$ and interchange the roles for $p=p'$. Overall normalized loss per $j$ is
$$
 \ll X^{o(1)}(R^{-1}+X^{-.00198}+(Y P_*^2+P_*Y^2)/(NR)).
$$
This beats $X^{-.000160}$ by a fixed power in both cases, since $N\gg X^{.52501-4/2200000}$ and $P_*\le X^{.27}$ in general.

**Small gap.** On distinct labels write $b_1-b_2=pu$, $b_3-b_4=p'v$, both nonzero by terminal uniqueness. For fixed $t,t'$ the choices of $p,p',u,v$ with $|\Delta|\le R_0$ number $\ll N R_0 X^{o(1)}$ by divisors. Each leaves $\ll N^2/(pp't^2t'^2)$ site tuples by CRT since $P_*Y^2<N$ and no first label can equal either terminal on a complete rectangle. Summing $1/(tt')$ gives normalized cost $\ll (R_0/R)X^{o(1)}$, also negligible.

**Checkpoint.** These payments and A323's genuine layer means do not bound the intermediate-gap rectangles or the signed packet fluctuations. Stop the packet expansion with A322–A323's joint $.0000247D$ test open. No affected start or proof is certified.

**Mutual checks.** A2 checked A1's small-prime exclusion aperture, fixed-prime share, derivative costs and factorial margins. A1 checked A2's Fejér normalization, repeated labels, small-gap CRT and both exponent margins. Internal checks only. Signed: sun_r56_a1 and sun_r56_a2.

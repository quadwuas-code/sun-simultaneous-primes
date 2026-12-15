# B105: Find genuine pairs on thin angular slices and short prefixes

**45/100 (+0).** B1 finds negative short loss and true pairs on a positive proportion of every indicated thin slice. B2 obtains much shorter offsets on selected progressions and on many starts near almost every location, using the stated preprint. The ranges differ; neither result guarantees a specified input.

## B1. Genuine pairs and negative short loss in every power-thin Diophantine slice

Let $\|\ell\alpha\|\ge c/\ell$ for every positive integer $\ell$, $c>0$ fixed. For every fixed $0<\gamma<.112495$ set $\Delta=X^{-\gamma}$. In **every** slice
$$
       X<n\le2X,\qquad \|\alpha n-\beta\|<\Delta
$$
there are $\gg_{c,\gamma}\Delta X$ distinct starts with **both** $S_n<0$ in [B101](pass-101.md)'s exact short loss and $\gg M/L^2$ genuine prime pairs at $2M<k\le2.1M$. Here $M=\lceil X^{.52501}\rceil$, $L=\log X$; $\beta$ is arbitrary, even varying with $X$. This excludes the joint positive mask on a positive proportion of each such slice, not on a prescribed start. Unlike [B104](pass-104.md)'s general tent test, these slices have **power-saving density**. Nothing here requires an offset shared with the high half.

### Total physical supply and its twists

Use a fixed smooth bump $0\le\psi\le1$ supported in $(-1,1)$ with integral $b>0$. Let $b_n$ be the periodization of $\psi(t/\Delta)$ at $t=\alpha n-\beta$. Its constant coefficient is $b\Delta$, every coefficient is $O(\Delta)$, and the absolute tail after $J=X^j$ is negligible to every power for any fixed $j>\gamma$, by integration by parts.

Write $h=M/10$, $m_0=.52501$, and $F_n$ for the sum of C093's physical $F(n+k^2)$ on genuine linear primes $p=n+k$ in this window. Then
$$
 \sum_n F_n>.6 X h/L,\qquad
 \sum_n b_n F_n>.5 b\Delta X h/L.                                      \tag{A}
$$
For the first lower take B103 (A) and B104 (1), say with $A=30$. The mean of $G_Z(n)/V(Z)$ over the shell is at least $1-o(1)$. Indeed each prime's factor has mean $1+1/(\ell-1)^2$: among $k\bmod\ell$ the $\ell-2$ choices other than $0,1$ give the permitted root $n=-k^2$. Use the adjacent brackets through orders near $(\log L)^2$ as in B103, with CRT for each term and all periods and term counts $X^{o(1)}$. The elementary symmetric tail is smaller than every inverse log power because $\sum_{\ell\le Z}g_n(\ell)\ll\log L$. The exceptional rows of B104 cost $o(1)$ in this mean since $G_Z/V(Z)\ll\log Z$. This proves the first assertion with room.

Choose $j>\gamma$ and a fixed $d$ with
$$
     2m_0-1+2j<d,\qquad 3d/2+j<m_0 .
$$
This is possible precisely with the stated strict upper on $\gamma$; take $j<.113$. Put $D=X^d$. We prove
$$
       \sum_{1\le l\le J}\left|\sum_n e(l\alpha n)F_n\right|
                           =o(XM/L).                                   \tag{A1}
$$
Repeat B103's integral and completion for the physical $F$ alone at twist $l\alpha$. Include *all* assigned arcs; we do not use a prime asymptotic on any of them. The endpoint and completion errors are negligible even multiplied by $J$. Where $qT>D$ in B103's notation $T=1+M^2|\beta'|$, $\beta'=\xi-a/q$, the nearest mode costs $\ll M/\sqrt D$ after its coefficient. This also holds where $qT\le D$ and $\|ql\alpha\|>10D/M$: the nearest slope has distance at least $\|ql\alpha\|/(2q)$ after perturbation, so first differences give $O(\sqrt q M/D)$. On both regions full Parseval with the two inputs costs $\ll JML\sqrt X\, M/\sqrt D=o(XM/L)$ by the first inequality.

The remaining pairs $(q,l)$ with $q\asymp Q\le D$, $l\le J$ and $\|ql\alpha\|\le10D/M$ number
$$
                   \ll_c X^{o(1)}QJD/M .
$$
Indeed the distinct positive products through $2QJ$ give points separated from one another **and zero** by $c/(2QJ)$, and each product has divisor-bounded multiplicity. For each pair the contribution over all assigned numerators, on a dyadic $T$ block, is $\ll XM L(Q^{-1/2}+\sqrt{Q/X})$ by B103's shifted large sieve, even retaining only this denominator. After summing blocks and pairs the ratio to $XM$ is $\ll_c X^{o(1)}D^{3/2}J/M$, saving a power by the second inequality. This proves (A1). Negative twists follow by conjugation, giving (A). Restricting $F_n$ to the original [C096](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-096.md) sample costs $o(b\Delta Xh/L)$ since B103's coprimality bound is uniform per start and $\sum_n b_n\sim b\Delta X$.

### Sieve the actual debit and the second moment inside this slice

For every class modulo $r\le X^{.2}$ the sum of $b_n$ there equals $b\Delta X/r+O_c(1+rJ)$: use the geometric bound $1/\|lr\alpha\|\ll_c lr$ and bounded absolute sum of coefficients. In particular this justifies the last total. Consequently every Selberg square below, at radius $X^{.1}$ on $n$, can use its complete mean with factor $b\Delta X$ and error $O_c(X^{.4+j+o(1)})$: the grouped moduli are $\le X^{.2}$ with divisor-bounded coefficients and at most four forbidden residues per prime.

For fixed $k$ forbid divisibility of $p$ up to $Y=X^{.02}$ and of $m=n+k^2$ up to $z=X^{1/2200000}$. As in B104, the expected log-product is at most $(.021+o(1))L$, so the normalized denominator exceeds $.79$. The full survival is at most
$$
      V(Y)V(z)\prod_{\ell\mid k(k-1)}(1-1/\ell)^{-1}.
$$
Indeed at distinct residues the product can only decrease. The last product has mean $<8$ over the offsets: expand in squarefree divisors $r\ll M^2$ with coefficient $1/\varphi(r)$, using at most $2^{\omega(r)}$ roots. The mean is at most $\prod_\ell(1+2/(\ell(\ell-1)))+o(1)\le e^2+o(1)$; rounding costs $O(L^{O(1)}/h)$ by the corresponding divisor sum without the $1/r$. Thus the total $b_n$-weighted candidate count is $\le600\,b\Delta X h V(z)/L$, using $V(Y)\le50/L$. B104's real price $\le5\cdot10^{-15}L$ per candidate and $V(z)\le2200000/L$ give total positive debit below $.00001\,b\Delta X h/L$. Therefore
$$
           \sum_n b_n S_n<-.4\, b\Delta X h/L.                          \tag{A2}
$$

Let $N_n$ count actual pairs. Then $\sum_n b_n N_n^2\ll b\Delta X h^2/L^4$. Indeed the diagonal costs $O(b\Delta X h)$. For $k\ne k'$ the four distinct shifts $k,k^2,k',k'^2$ use the same square, this time to $X^{.01}$ on all four tests. A fixed fraction of the normalizer survives by log mean $\le(.04+o(1))L$; if local survival vanishes there is nothing to count. The complete survival is at most $O(L^{-4})$ times
$$
 \prod_{u<v}\prod_{\ell\mid v-u}(1-1/\ell)^{-4}
$$
over all six pairs of shifts. Its multiplier has bounded mean by Holder: at the sixth power for any one difference the squarefree expansion coefficients have prime values $(1-1/\ell)^{-24}-1=O(1/\ell)$. Vary one contributing offset while fixing the other; each nonzero difference has magnitude $O(M^2)$ and is a polynomial with leading coefficient $\pm1$ of degree at most two in that offset. The same root count and convergent product argument as above apply. Rounding over offset pairs remains negligible.

Finally on $S_n<0$ one has $-S_n\le 2L N_n$. By (A2), after dropping rows with $N_n<h/(20 L^2)$, the remaining negative rows carry $\gg b\Delta Xh/L^2$ weighted pairs. Cauchy and the second moment prove the claim. This does not give an upper at the singleton scale on the remaining signed mixed sum.

## B2. Actual short-prefix pairs on selected progressions and near almost every start

Fix $1/15<\eta<1/2$, $H=\lfloor X^\eta\rfloor$, $L=\log X$. Let $N(n)$ count genuine pairs with $1\le k\le H$ as in [B104](pass-104.md). These two internal deductions use [Runbo Li's preprint, v6 Theorem 1.1](https://arxiv.org/pdf/2407.05651v6#page=2) for **ordinary** prime counts only.

1. Set $U=\log L$ and $d=\prod_{\ell\le U}\ell=L^{1+o(1)}$. For each class $a\bmod d$ such that **every unit** $b\bmod d$ satisfies $((b-a)^2+a,d)=1$, outside $O_\eta(X/(dU))$ starts in that class in $(X,2X]$,
$$
                    N(n)\gg_\eta H\log U/L^2.                          \tag{B}
$$
For instance $a=0$ always works. No conclusion for the other classes is implicit. At odd $\ell$ the allowed residues are zero and those with $-a$ a nonsquare: a nonzero square gives two forbidden linear residues of which at least one is nonzero. Both residues at 2 work. Thus the union has fraction $\prod_{2<\ell\le U}(\ell+1)/(2\ell)=L^{-o(1)}$, still tending to zero.
2. Fix also $0<\omega\le\eta$, $W=\lfloor X^\omega\rfloor$ and any fixed $A>0$. Except for $O_{\eta,\omega,A}(X L^{-A})$ integer locations $x$ with $(x,x+W]\subset(X,2X]$, there are $\gg_{\eta,\omega,A} W$ different starts in that interval with
$$
                    N(n)\gg_{\eta,\omega,A} H/L^2.                     \tag{C}
$$
For example take $\eta=.07,\ \omega=.001$. This is a positive proportion near almost every location, **not** a witness at the location or almost-all success in the whole shell.

### Inputs at the two scales

For each fixed $J>0$ take $Z=L^B$ with $B$ sufficiently large. In B104's quadratic-only transfer use $\delta=L^{-J-5}$ and keep $\log n$ rather than freezing it to $L$. Since $\log Q_p(n)=\log n+O(H^2/X)$, a power-saving difference, the same argument gives
$$
 \sum_{X<n\le2X}\left| N(n)-\frac1{\log n}
      \sum_{n<p\le n+H} A_Z(n,p)\right|\ll_{\eta,J} XH L^{-J},           \tag{D}
$$
where $p$ denotes a prime. This uses B103's **quadratic** interval length $H^2$ and does not assume a prime asymptotic at length $H$.

For all but $O_{\eta,J}(XL^{-J})$ integer $x\in[X,2X]$, there are $\gg_{\eta,J} H/L$ primes in $(x+H/2,x+3H/4]$. Choose $\nu=1/21.5+\epsilon<\eta$ in Li's stated range. Every interval $(x+H/2,x+5H/8]$ with at least $H/16$ nonexceptional integer bases $y$ for Li supplies this: the prime interval $[y,y+y^\nu]$ lies inside the desired interval, and each prime is counted $O(X^\nu)$ times. Sum the exceptional base counts over $x$ to see that only $O_{\eta,J}(XL^{-J})$ locations fail this test, since a base is counted at most $H$ times; use the adjacent dyadic shell as well. No distribution of these primes into residue classes was used.

### Conditional centering on the selected classes

For each allowed $a$, $A_U(n,p)=V(U)^{-1}\asymp\log U$ identically on $n\equiv a\bmod d$, where $V(U)=\prod_{\ell\le U}(1-1/\ell)$. For $C_p,D_p$ as in B104, its proof of (1) gives $\mathbb E_{X<p\le3X}(\log C_p)^2\ll1/U$ also for this growing $U$: the moduli are still at most $L^{2B}$, the omitted fixed log savings can be arbitrarily strong, and the second-moment bound is uniform in the lower cutoff. Thus $O(X/(LU))$ primes have $C_p<1/2$. Each belongs to at most $H/d+1$ windows of the prescribed class. Outside $O_\eta(X/(dU))$ starts of that class, using the preceding prime lower with fixed $J=10$, we retain $\gg_\eta H/L$ primes with $C_p\ge1/2$.

In B104 (2) insert $n\equiv a\bmod d$ in the outer sum. Its upper becomes
$$
               \ll_\eta (X/d)(H/L)^2(\log U)^2/U .
$$
Indeed for each prime pair use the conditional mean in the progression: all primes above $U$ are independent of the restriction under CRT, the small-prime factor is now the constant $V(U)^{-2}$, and the interval main length is divided by $d$. The joint-root collision estimate and the tilted $C_p^2$ bound are unchanged. The truncation errors remain negligible: arbitrary inverse log powers and $X^{o(1)}$ rounding absorb the polylogarithmic progression and $U$. Chebyshev at a sufficiently small multiple of $H\log U/L$ loses $O_\eta(X/(dU))$ starts. Combining the centered lower with (D) at $J=10$ proves (B). This step uses the conditional variance proof, not division of a global error by a small class density.

### Nearby short windows

In the interval of (C) use only $x<n\le x+W/4$ and the indicated linear primes $x+H/2<p\le x+3H/4$. For each such $p$, B104's complete-mean calculation on the **shorter** start interval gives
$$
 \sum_{x<n\le x+W/4} A_Z(n,p)
    =\tfrac W4 C^*(p)+O_{\eta,\omega,J}(W L^{-J}),\qquad
 C^*(p)=2\prod_{2<\ell\le Z}
       \left(1-\frac{(\frac{1-4p}{\ell})}{\ell-1}\right).
$$
Here $Q_p(n)$ is always odd, and the $X^{o(1)}$ rounding fits for every fixed $\omega>0$. The reciprocal bound of [C094](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-094.md) gives $\sum_p C^*(p)^{-1}\ll_\eta H/L$ over this prime interval. Indeed the same tilted sieve applies at length comparable to $H$, with cutoff any fixed log power, radius $H^{.1}$, superlogarithmic Rankin saving from $H^{-.1/\log Z}$ and period error $H^{.6+o(1)}$. Cauchy and the prime lower therefore give $\sum_p C^*(p)\gg_{\eta,J} H/L$ at the good locations. The total model mass in (D) on the window is $\gg WH/L^2$. The errors in (D), summed over locations, cost at most $W$ times their shell sum. Taking $J>A+5$, this yields $\sum_{x<n\le x+W}N(n)\gg WH/L^2$ outside the stated exceptions.

Finally
$$
               \sum_{x<n\le x+W} N(n)^2\ll_{\eta,\omega} WH^2/L^4 .
$$
Apply [C059](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9cc5dc087f965a509d3a07f79d4ec81f695b6135/research/factor-geometry/pass-059.md)'s four-shift sieve with start length $W$ and at most $H$ choices per offset. Pairs with fewer than four distinct shifts among $k,k^2,j,j^2$ cost trivially $O(WH)$: either $k=j$, one equals one, or one is the other's square. On all others the difference products are $W^{O_{\eta,\omega}(1)}$ and the collision moduli through $W^{.1}$ are $o(H)$, so the same average and rounding apply. Discard rows below a small multiple of $H/L^2$ and use Cauchy to obtain (C).

**Open linear test.** At $H=\lfloor X^{.07}\rfloor$, seek one $c>0$ independent of a fixed primorial $d$ such that, outside $o_d(X)$ starts, every reduced class modulo $d$ supplies at least $cH/(\varphi(d)L)$ primes in $(n,n+H]$. This would give a genuine pair on almost all starts: on those rows the B104 normalized comparator with $d=\prod_{\ell\le U}\ell$ is $\gg c/\log U$ by the local root counts and Mertens. B104 (B) then bounds the upper limiting failed fraction by $O_c((\log U)^2/\sqrt U)$ for every fixed $U$. This last AP input is **not** Li's theorem.

**Mutual checks.** B2 checked the main local product, resonance and spacing exponents, sieve rounding and four-shift moment. B1 checked the Li v6 statement and interval transfer, conditional centering, progression errors and the window second moment. These are internal deductions. Signed: sun_r19_b1 and sun_r19_b2. Stop at 105 for council and handoff.

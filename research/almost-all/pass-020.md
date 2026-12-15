# A020: How often real rows have extremely many or few witnesses

**Joint result.** Take any fixed admissible exponents of [A019](pass-019.md), with $H=\lfloor X^\eta\rfloor$, $Y=\lfloor X^\theta\rfloor$, $J=(X,X+Y]$ and $L=\log X$. Write $N_n$ for the number of $1\le k\le H$ with **both** $n+k$ and $n+k^2$ prime. Put $F_n(s)=(N_n L^2/H)^s$, $s\in\{1,-1\}$, with reciprocal $+\infty$ when $N_n=0$. Use natural logarithms throughout. For every fixed $a>0$ and either sign,
\[
 \frac1Y\#\{n\in J:F_n(s)>C_s\tau_a\}=L^{-a+o(1)},
 \qquad
 B=\log\log L,\quad \tau_a=B+\log B+\log a+A. \tag{1}
\]
Here
\[
 C_+=e^\gamma,\qquad
 C_-=\frac{2 e^\gamma}{9}\prod_{p\ge5}\frac{(p-1)^3}{p^2(p-3)},\qquad
 A=\int_0^\infty\frac{\tanh u-1_{u>1}}u\,du .
\]
The transfer avoids Siegel's ineffective lower bound for $0<a<2$; we use that bound for general $a$. The argument also controls subwindows and legal residue slices as detailed below.

Thus the **logarithmic frequency** of both tails is determined down to a constant shift of the threshold. This is stronger than [A017](pass-017.md)'s examples up to constant factors; it is not a relative asymptotic for the exceptional-set size and not a pointwise assertion. In particular the lower tail $N_n<H/(L^2 C_- \tau_a)$ consists overwhelmingly of rows with many genuine witnesses by A019. It does not detect whether any row has *zero* witnesses.

## A2. The cumulant of the row product

Let $w=\exp(L^{1/10})$, $f_p(n)=(1-\nu_n(p)/p)/(1-1/p)^2$ as in A017, $G_s(n)=C_w(n)^s=\prod_{p\le w}f_p(n)^s$. The idea of tilting an Euler product and the integral $A$ have a classical precedent in [Granville–Soundararajan, Proposition 1](https://arxiv.org/pdf/math/0206031#page=3). Their distribution theorem is not applied here; the local variables, sampling and transfer to primes require their own argument.

For $p\ge5$, over $n\bmod p$, the probabilities of $\nu_n(p)=1,2,3$ are respectively
\[
 (p+1)/(2p),\qquad 1/p,\qquad (p-3)/(2p).
\]
Indeed at $n=0$ both forms have only the root 0. At $n=-1$ one of the quadratic roots is the linear root, and outside these cases the quadratic contributes either zero or two distinct additional roots according to the Legendre symbol of $-n$. At 2 the count is always 1 and at 3 its minimum and maximum are 1 and 2. Thus, with $g_{p,s}=\max_{n\bmod p} f_p(n)^s$,
\[
 C_s=e^\gamma\prod_p (1-1/p)g_{p,s},\qquad
 \sum_{p\le r}\log g_{p,s}=\log(C_s\log r)+o(1/\log r).
\]
The factors inside the infinite product are $1+O(p^{-2})$; the error follows from Mertens with the classical prime number theorem remainder by partial summation.

Let $\mathbb E_J$ denote the uniform average on $J$. For $r$ any fixed positive multiple of $(\log L)B$ we claim
\[
 K_s(r):=\log\mathbb E_J G_s^r
 =r\log(C_s\log r)+(A-1+o(1))\,r/\log r. \tag{2}
\]
First, writing $\mathbb E_p$ for the uniform average modulo $p$, the block moment equals $\prod_{p\le w}\mathbb E_p f_p^{sr}$ up to $o(1)$ additive error. Handle $p\le r^2$ in one period of size $\exp(O(r^2))$ with supremum $\exp(O(r\log\log r))$. For $p>r^2$, expand using $f_p^{sr}-1=O(r/p)$. The sum of suprema is $O(r\log L)$; truncation beyond $\lfloor L^{.05}\rfloor$ factors has absolute factorial tail $\le\exp(-c L^{.05}\log L)$, more than paying for the small-prime factor. The retained periods are $\le\exp(O(r^2+L^{.15}))$, and the sum of suprema of all terms is $\le\exp(O(r\log L))$, so the error of completing their averages is $o(1)$ against $Y$. CRT gives the stated product. Its evaluation next shows it tends to infinity, so the logarithmic error is $o(1)$ too.

For $p\le\sqrt r$,
$\log\mathbb E_p f_p^{sr}=r\log g_{p,s}+O(1)$
because the maximizing event has probability at least $1/5$. For $p>\sqrt r$ the same logarithmic moment equals
\[
 \log\cosh(r/p)+O(r/p^2).
\]
In fact the three log values before multiplying by $r$ are $s/p,0,-s/p$ up to $O(p^{-2})$. Replacing their probabilities by $1/2,0,1/2$ alters the exponential average relatively by $O(p^{-1}\min(1,r/p))$: the changes sum to zero and the spread of the exponentials is $O(\cosh(r/p)\min(1,r/p))$. This accounts for both signs.

Set $h(u)=\log\cosh u-u1_{u\ge1}$. After subtracting $r\log g_{p,s}$ for $p\le r$, the sum of the remaining logarithmic moments is
\[
 \sum_p h(r/p)+O(\sqrt r+r^2/w)
 =\frac{r}{\log r}\left(\int_0^\infty h(u)\frac{du}{u^2}+o(1)\right).
\]
Here $\sum_{p>\sqrt r}r/p^2\ll\sqrt r$; reinserting $p\le\sqrt r$ uses boundedness of $h$, and extending past $w$ uses $h(u)=O(u^2)$ near zero. For the equality on the right use the prime number theorem first on $r/M\le p\le Mr$ for fixed $M>1$; the omitted ends cost $O(r/(M\log r))$ as $r\to\infty$ by prime counting and partial summation. Let $M\to\infty$. Integration by parts separately at $1$ gives $A-1$, including the jump. This proves (2).

## A2. A tail exponent in each individual block

Write $Z=\log G_s$, $r=a(\log L)B$, $z_r=\log(C_s(\log r+A))=\log(C_s\tau_a)$. Markov and (2) give
$\mathbb P_J(Z>z_r)\le\exp(-(1+o(1))r/\log r)$.
For the matching bound multiply the uniform measure on $J$ by $\exp(r Z-K_s(r))$, a probability density. For any fixed $c>0$ the logarithm of the tilted expectation of $\exp((c-1)r(Z-z_r))$ is
\[
 K_s(cr)-K_s(r)-(c-1)r z_r
 =(c\log c-c+1+o(1))\,r/\log r.
\]
For any fixed $\delta>0$, taking $c$ just above and just below 1 in Markov shows that $|Z-z_r|\le\delta/\log r$ with tilted probability $1-o(1)$, since $c\log c-c+1=O((c-1)^2)$.

Now tilt instead at $r'=e^{2\delta}r$. The corresponding band lies strictly above $z_r$ for all large $X$, because $z_{r'}-z_r\sim2\delta/\log r$. Undoing the tilt at its upper edge gives
\[
 \mathbb P_J(Z>z_r)\ge(1-o(1))
 \exp\!\left(-(1+\delta+o(1))\,r'/\log r'\right).
\]
Since $r/\log r\sim a\log L$, taking $\delta$ arbitrarily small proves the model version of (1) for $G_s$, at every fixed $a>0$.

## A1. Simultaneous transfer, including rare rows and adaptively chosen slices

Fix exponents in either [A019](pass-019.md) region. Fix $c,M\ge0$. Let $I$ range over all integer intervals in $(0,H]$ of length $h\ge H L^{-M}$ and $m\le L^c$ over positive integers. Use $\ell_n(m)$ for the number of legal residues $r\bmod m$, i.e. those with $\gcd((n+r)(n+r^2),m)=1$. Let
\[
 D_n(I;m,r)=\frac{L^2\ell_n(m)}h\,
 \#\{k\in I:k\equiv r\bmod m,\ n+k,\ n+k^2\text{ both prime}\}.
\]
In particular $D_n((0,H];1,0)=N_n L^2/H$. For any fixed $d>0$ we obtain, **simultaneously** for all such choices with $r$ legal,
\[
 D_n(I;m,r)=C_w(n)(1+O(L^{-\xi})) \tag{S}
\]
for some fixed $\xi>0$, outside $O(Y L^{-d})$ rows. This step uses only the effective treatment of the real zero from A009 when $c+d<2$. For arbitrary fixed $c,d$ we give a second, **ineffective** argument.

**Grid and progression costs.** Use complete consecutive offset cells of length $b=\lfloor H L^{-M-c-4}\rfloor$ from zero, discarding a possible incomplete last cell for now. For one such cell $(j,j+b]$ and one $(m,r)$, proceed as in [A014](pass-014.md), now using A019:

* The linear input A016 (A) as proved in A019 holds on $(n+j,n+j+b]$, averaged over $n\in J$, with $b$ in the denominator instead of $H$. In A017 (4) the integration range shifts by $j\le H$, still of length $Y$ around $X$, and the squared shift-integral factor is now $b^2$. The explicit-formula truncation loss increases by $H/b=L^{O(1)}$, harmless even at $\eta=3/8$ by the strict margins. Proper linear prime powers still cost $O(L^2)$ per interval.
* Apply A019's quadratic transfer by blocks of $H^2$ starts with the extra bounded offset weight $1_{j<k\le j+b}1_{k\equiv r\bmod m}$ in [MTW v3, Proposition 3.1](https://arxiv.org/pdf/2405.12190v3#page=6). Do not translate the polynomial. Normalization by $b$ costs only $H/b$ compared with A019. Use the row sign of the discrepancy restricted to legal rows. The mean absolute transfer error still has a stretched saving.
* Use each block's $w_i$ and common Page strip as in A019. With no retained sign the sieve main term for the log-weighted count divided by $b$ is $C_{w_i}(n)/\ell_n(m)$. An omitted Page conductor $q>w_i$ can affect a sieve modulus $me$ only if $q/\gcd(q,m)\mid e$; this divisor exceeds $w_i/L^c$, so [A014's overlap estimate](pass-014.md) still gives stretched decay. With both signs retained put $u=[m,q]$ and $\vartheta=X^{\beta-1}$. As in A014, each legal residue lifts to $\ell_n(u)/\ell_n(m)$ legal residues $z\bmod u$. The unsigned main term is unchanged; multiply it by
\[
 S_n(m,r)=\operatorname{Avg}_{z\bmod u:\ z\ {\rm legal},\ z\equiv r\ (m)}
 (1-\vartheta\chi(n+z))(1-\vartheta\chi(n+z^2)).
\]
Indeed on each lift both signs freeze as in A019 and all remaining sieve primes are coprime to $u$. The sieve moduli are at most $\exp(O(L^{.15}))$, with $u\le L^c w_i$ lift cost in the progression errors, absorbed by (A); the factorial tail is averaged over the legal lifts as in A016. Use $S_n=1$ for blocks with no sign. Replace $C_{w_i}$ by $C_w$ at relative error $O(1/w)$ by A019.

Markov at $L^{-c-3}$ for each normalized log-weighted discrepancy and a union bound over the polynomial-in-$L$ number of cells and classes cost $o(Y L^{-d})$ rows for every fixed $d$. After multiplying by $\ell_n(m)\le L^c$ the absolute error is $O(L^{-3})$. Both logarithms in the weights are $L+O(Y/X)$, so the same conclusion holds for the corresponding unweighted $D_n$ on complete cells. For arbitrary $I$ at most $2b$ positions are not in fully contained cells. Their trivial normalized upper bound is $2b L^{2+c}/h\ll L^{-2}$ and the relative loss of length is $O(b/h)$. Because $C_w(n)\gg L^{-1/10}$, it remains only to show $S_n(m,r)=1+O(L^{-\xi})$ simultaneously.

**Uniform treatment of the sign.** Let $q>1$ be the common Page conductor if retained in any block. Put
\[
 q_*=\prod_{\substack{p\ {\rm odd},\ p\mid q\\p\nmid n}}p .
\]
Whenever $q_*>L^{c+\gamma}$, the product of its prime factors not dividing $m$ exceeds $L^\gamma$. At each such prime the legal lift is unrestricted apart from the local legality conditions, so [A016's three character bounds](pass-016.md) apply. Each average has modulus $\le p^{-1/3}$ for sufficiently large $p$, and all other averages have modulus at most 1. CRT thus gives $S_n(m,r)=1+O(L^{-\gamma/3})$ uniformly, including arbitrary overlap of $m,q$. The count of rows with $q_*\le L^{c+\gamma}$ is
\[
 \ll \sum_{\substack{v\mid q\\v\le L^{c+\gamma}}}(Yv/q+1)
 \ll_\gamma Y L^{c+\gamma}q^{-1+\gamma}+\tau(q), \tag{R}
\]
since the odd part of $q$ divided by $q_*$ divides $n$, and the 2-part is at most 8. No further union over moduli is needed here.

If $c+d<2$, take $\gamma=(2-c-d)/8$. For $q>L^{2-\gamma}$, (R) is $O(YL^{-d})$ since $c+\gamma-(2-\gamma)(1-\gamma)<-d$. Otherwise [A009](pass-009.md) gives $\vartheta\le\exp(-c' L^{\gamma/2}/(\log L)^2)$, so every lift is harmless. This proves the first version of (S).

For general $c,d$, put $\gamma=1/4$ and $E=2(c+d+3)$. Above $q=L^E$, (R) again suffices. Below it use [Siegel's theorem as recalled by Tao--Teräväinen, p. 7](https://arxiv.org/pdf/2107.02158#page=7), $|L(1,\chi)|\gg_{\rm ineff}q^{-1/(2E)}$. Together with the near-one derivative bound $|L'(\sigma,\chi)|\ll\log^2(2q)$ for $\beta\le\sigma\le1$ (sum to $q$ then use character periodicity for the tail, since $(1-\beta)\log q\ll1$), this gives $(1-\beta)L\gg_{\rm ineff} L^{1/2}/(\log L)^2$. This version of (S) is therefore ineffective.

**Passing the tails to genuine counts.** Fix $s=\pm1$, with a zero count inverted to $+\infty$. For a fixed $a>0$ choose $d>a$, with $d<2-c$ whenever $a+c<2$. On the rows in (S) all $D_n(I;m,r)^s$ equal $G_s(n)(1+O(L^{-\xi}))$. For fixed sufficiently small $\delta>0$, the model thresholds $C_s\tau_{a e^{\pm\delta}}$ differ from $C_s\tau_a$ by $\pm C_s\delta$, dominating the multiplicative error at this scale. Hence the fraction where **every** such normalized slice exceeds $C_s\tau_a$ after powering is at least $L^{-a e^\delta+o(1)}-O(L^{-d})$, and the fraction where **some** such slice does so is at most $L^{-a e^{-\delta}+o(1)}+O(L^{-d})$. Take $a e^\delta<d$, then let $\delta$ tend to zero. Both fractions are $L^{-a+o(1)}$, in particular the claimed fraction for the full count. Thus even choosing the offset window and legal class after seeing the row does not change this logarithmic tail exponent.

## Joint checks and boundary

A1 checked the probabilities, constants, moment completion and tilt; A2 checked the short-window normalization, incomplete-cell errors, overlap of character and residue moduli, and uniform exceptional-row count. The quantitative transfer in (S) is crucial: a positive-proportion theorem alone could discard the entire tail. These conclusions use offsets no larger than $H$, not the high-half sample in B or C. Neither (1) nor (S) implies that any prescribed row succeeds.

**Milestone: 50/100 (+0).** Sharper distribution for genuine counts within almost-all success, not a finite reduction. Stop here for council and handoff.

# B013: Evaluate the complete signed long remainder on nonsquarefree rows

**35/100 (+0).** Uniform arithmetic main term, not a cancellation estimate on an individual box. Both researchers checked the two parts below.

Use [B010](pass-010.md): sum over $n/2<k\le n$ with $p=n+k$ prime, $Q=k^2+n$, actual count $X'$, and $D=n^{.49}$. For a row condition $F$ let
$$R_D(F)=-\sum_{p:\,F(Q)}\sum_{d\mid Q,\ d>D}\mu(d)\log d.$$
The unrestricted short main term is $M_D=-X'\sum_{d\le D}\mu(d)b_n(d)\log d$. For **all** moduli let $b_n(q)=\rho_n(q)/\varphi(q)$, counting reduced roots of $H_n(a)=(a-n)^2+n$ as in [B001](pass-001.md). Set $f_\ell=b_n(\ell)$ and $h_\ell=b_n(\ell^2)$. For squarefree $d$ put
$$G_n(d)=\prod_{\ell\mid d}(f_\ell-h_\ell)\prod_{\ell\nmid d}(1-h_\ell),\qquad
 M_D^{\rm sf}=-X'\sum_{\substack{d\le D\\d\ {\rm squarefree}}}\mu(d)G_n(d)\log d.$$
Then, uniformly in $n$ for every fixed $A>0$,
$$
\begin{aligned}
 R_D(Q\ {\rm nonsquarefree})&=M_D^{\rm sf}-M_D+O_A(n/\log^A n),\\
 \sum_p\Lambda(Q)&=M_D^{\rm sf}+R_D(Q\ {\rm squarefree})+O_A(n/\log^A n).
\end{aligned}
$$
These are **signed sums over all long divisors together**. The first line includes the complement of the central box. The first difference is not asserted small or of either sign.

## B1: Actual-prime transfer, including squareful moduli

Let $Y=(\log n)^{2A+134}$. Replace the squarefree indicator on the short part by $\sum_{b\le Y,\ b^2\mid Q}\mu(b)$. The replacement is exact unless $U(Q)>Y$, where $U(Q)$ is the maximal square-divisor root. On that exceptional set the product of the absolute short cost and the indicator error is $\ll\log n\cdot4^{\omega(Q)}$.

For $r=\omega(Q)$, pair complementary divisors of $\operatorname{rad}(Q)$ in the middle two cardinality layers as in [B012](pass-012.md). At least one member is $\le n$ since $Q<(n+1)^2$. Hence
$$16^r\ll\sum_{a\mid\operatorname{rad}(Q),\ a\le n}(64.5)^{\omega(a)},$$
since $\binom r{\lfloor r/2\rfloor}\ge2^r/(r+1)$ and $2\sqrt{64.5}>16$. For actual offsets $a$ is odd and coprime to $n$, so there are at most $2^{\omega(a)}$ classes of $k$ modulo $a$. Summation over integers in those classes and Mertens give
$$\sum_p16^{\omega(Q)}\ll n\prod_{\ell\le n}(1+129/\ell)\ll n\log^{129} n.$$
Together with [C006](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/780262eeb38e85c93c82a0408148f1f7023c64dd/research/factor-geometry/pass-006.md), Cauchy–Schwarz bounds the total error by
$$\ll_A n\log^{65.5} n\sqrt{\log(2Y)/Y}=o(n/\log^A n).$$

Each surviving condition is $[d,b^2]\mid Q$ with $[\, ,\,]$ denoting lcm. These moduli $q\le DY^2\le n^{.495}$ eventually need not be squarefree. At each endpoint $t=\lfloor3n/2\rfloor,2n$, put $E_t(q)=\max_{(a,q)=1}|\pi(t;q,a)-\pi(t)/\varphi(q)|$. The [classical Bombieri–Vinogradov theorem for all moduli](https://personal.science.psu.edu/rcv4/Bombieri.pdf#page=3), by partial summation and the $q=1$ estimate, gives $\sum_{q\le n^{.495}}E_t(q)\ll_B n/\log^B n$ for any fixed $B$. For fixed $q$, squarefree $b$ is determined by the primes with exponent 2, and squarefree $d$ has at most $2^{\omega(q)}$ choices. The root count is $\le2^{\omega(q)}$ by the lifting argument below. Thus the total AP error is bounded by the sum over endpoints of
$$
 \log n\sum_{q\le n^{.495}}4^{\omega(q)}E_t(q)
 \ll\log n\left(\sum_q E_t(q)\right)^{1/2}
 \left(n\sum_q\frac{16^{\omega(q)}}{\varphi(q)}\right)^{1/2}
 \ll_A n/\log^A n.
$$
Both right sums retain the same cutoff. We used the trivial $E_t(q)\ll n/\varphi(q)$, an Euler product $O(\log^{16}n)$ for the last arithmetic sum, and sufficiently large $B$. This step does not reuse a squarefree-only BV statement on a nonsquarefree modulus.

## B2: Local product and uniform extension

For $\ell=2$ or $\ell\mid n$ the reduced root counts vanish. Otherwise each permitted root has $a-n\ne0\bmod\ell$, so lifts uniquely and remains reduced. Thus $h_\ell=f_\ell/\ell\le3/\ell^2$. CRT gives the absolutely convergent identity
$$\sum_{b\ {\rm squarefree}}\mu(b)b_n([d,b^2])=G_n(d).$$
Indeed, a prime dividing $d$ gives $f_\ell-h_\ell$ rather than $f_\ell(1-h_\ell)$: the overlap of the two divisibility tests is essential. For example if $n\equiv2\bmod3$ then $f_3=1/2$, $h_3=1/6$, and requiring $3\mid Q$ but $9\nmid Q$ gives local mass $1/3$.

For fixed squarefree $b$ the primes of $b$ may be included or omitted in $d$ without changing $[d,b^2]$. Therefore the absolute arithmetic cost of extending $b$ beyond $Y$, before the $X'$ multiplier, is at most
$$
 \log D\prod_{\ell\le D}(1+f_\ell)
 \sum_{\substack{b>Y\\ b\ {\rm squarefree}}}2^{\omega(b)}\prod_{\ell\mid b}h_\ell
 \ll(\log(2D))^3\frac{\log^5(2Y)}Y.
$$
Here $f_\ell\le2/(\ell-1)$, and the final series is bounded by $\sum_{b>Y}\tau_6(b)/b^2$ via the sixfold divisor function and partial summation. Thus this extension also meets the error budget.

## What has and has not been removed

The squarefree short sum is now $M_D^{\rm sf}$ up to the stated error. On nonsquarefree rows $\Lambda(Q)=0$ except at proper prime powers, whose total is negligible by B010. Subtract the two short sums and reverse the sign to obtain the first identity, then substitute in B010. In particular, small repeated factors can be removed **after summing every long range**, not by deleting one orientation in the raw pilot. The squarefree long sum including $m=1$ still contains the primality problem. The BV constants here give no effective cutoff.

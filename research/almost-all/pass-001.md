# A001: Prime-pair witnesses for almost every starting integer

**Scope.** This is an unconditional, ineffective asymptotic consequence of cited inputs, not a novelty claim or a proof of Sun's Conjecture 2.18 for every starting integer. It completes the conservative first gate of the almost-all lane, not its exceptional-set gate.

## Statement

For every $A>0$ and all sufficiently large integers $X$, all but $O_A(X/(\log X)^A)$ integers $X\le n<2X$ have
\[
 \#\{1\le k\le \lfloor\sqrt X\rfloor:\ n+k,\ n+k^2\text{ both prime}\}
 \gg \frac{\sqrt X}{(\log X)^{21/10}}.
\]
In particular these offsets satisfy $k\le n$. The threshold in $X$ is ineffective. A density-zero set of exceptions could be infinite, and this theorem does not decide the status of any specifically chosen large $n$.

## Setup and stronger averaged statement

Write $H=\lfloor\sqrt X\rfloor$, $T=4H^2$, $z=\exp((\log T)^{1/10})$, $W=\prod_{\ell<z}\ell$ (products over primes), $\Psi(t)=W\mathbf 1_{(t,W)=1}/\varphi(W)$, and $\Theta(t)=\mathbf 1_{t\ \mathrm{prime}}\log t$. Let $\nu_n(\ell)$ be the number of roots of $(n+k)(n+k^2)$ modulo $\ell$, and define
\[
 C_z(n)=\prod_{\ell<z}\frac{1-\nu_n(\ell)/\ell}{(1-1/\ell)^2}.
\]
We prove that for every $B>0$,
\[
 \frac1X\sum_{X\le n<2X}\left|
 \frac1H\sum_{k=1}^H\Theta(n+k)\Theta(n+k^2)-C_z(n)
 \right|\ll_B(\log X)^{-B}.\tag{1}
\]
The stronger row estimate in [MTW's Theorem 1.3(2), second assertion](https://arxiv.org/pdf/2405.12190v3#page=4) is *not* a direct citation for (1). Its corrected all-degrees-equal hypothesis excludes $k,k^2$.

## 1. Replace only the quadratic prime weight

The displayed plain Cramér-model bound in [Kravitz--Woo--Xu, proof of Theorem 3.1](https://arxiv.org/pdf/2512.03292#page=11) is
\[
 \|\Lambda-\Psi\|_{U^s[T]}\ll_{s,L}(\log T)^{-L}
 \quad (s\ge2,\ L>0).
\]
It uses [Leng v5, Theorem 7](https://arxiv.org/pdf/2312.10772v5#page=32) for the model with a possible exceptional zero, and [Tao--Teräväinen, Theorem 2.5 (2.9)](https://arxiv.org/pdf/2107.02158#page=9) to control the correction by $O_s(q^{-c_s})$, where $q$ is the exceptional primitive conductor. Both use the roughness cutoff $z=\exp((\log T)^{1/10})$. The ineffective step is that a conductor of a zero with $1-\beta\ll 1/\log z$ must exceed any desired fixed power of $\log T$: combine that upper bound with Siegel's $1-\beta\gg_\epsilon q^{-\epsilon}$ and choose $\epsilon$ small enough. If there is no exceptional zero the correction is absent. This application uses the cited Gowers estimate, not the linear-forms theorem in Kravitz--Woo--Xu.

For large $X$, $2X+H^2\le 4H^2$ since $X\le H^2+2H$. Thus all positive arguments are in $[T]$. Extend the weights by zero as needed. Consider the row error
\[
 d_n=\frac1H\sum_{k=1}^H\Theta(n+k)(\Lambda-\Psi)(n+k^2).
\]
In [MTW v3, Proposition 3.1](https://arxiv.org/pdf/2405.12190v3#page=6), use degree $2$, length $H$, support constant $4$, leading coefficient $1$, $P_1(k)=k$, $P_2(k)=k^2$, and auxiliary $k$-weight $1$. The needed top-degree difference $P_2-P_1$ has degree $2$; the other polynomial need not have degree $2$. Take $f_0(n)=\mathbf 1_{X\le n<2X}\operatorname{sgn}(d_n)$, $f_1=\Theta\,\mathbf 1_{[T]}$ and $f_2=(\Lambda-\Psi)\mathbf 1_{[T]}$. The last two are divided by a common $O(\log T)$ bound before applying the proposition and this factor is restored afterward. The normalization $H^3$ is comparable with $XH$. For $f_2$, the unnormalised Gowers sum is unchanged on extending by zero; changing the normalizing interval from $[T]$ to $[-T,T]$ affects only a fixed factor. If order $1$ occurs, use the order-$2$ estimate by embedding the supported function in a cyclic interval of length comparable to $T$ (the average is bounded by its order-$2$ norm; the chosen interval can be more than $4T$ to avoid wraparound). Since the exponent in Proposition 3.1 is fixed, choose $L$ sufficiently large. We obtain
\[
 X^{-1}\sum_{X\le n<2X}|d_n|\ll_B(\log X)^{-B}.
\]
Taking an arbitrary bounded sign here is essential: a signed average in $n$ would not bound the number of bad rows.

Replace the remaining quadratic $\Lambda$ in the original count by $\Theta$. Holding $k$ fixed, proper prime powers at $n+k^2\le T$ occur at $O(\sqrt T\log T)$ choices of $n$ (sum over all allowable exponents and over integer bases rather than just prime bases). The product of the two log weights is $O(\log^2T)$. After division by $XH$, the total cost is $O(X^{-1/2}\log^3X)$. The linear prime weight was never replaced by $\Lambda$ or by a model.

## 2. Prime distribution in short arithmetic progressions

Let
\[
 E(n,H;d)=\max_{(a,d)=1}
 \left|\sum_{n<p\le n+H,\ p\equiv a\bmod d}\log p
                    -H/\varphi(d)\right|.
\]
Use $D=\lfloor X^{1/10}\rfloor$. [Koukoulopoulos v2, Theorem 1.2](https://arxiv.org/pdf/1405.6592v2#page=3) applies with $x=X$, $h=H$, $Q=D$, $\epsilon=1/40$: the exponent $\log H/\log X$ lies between $1/6+2\epsilon$ and $1/2$ for sufficiently large $X$, and $D^2\le H/X^{1/6+\epsilon}$. Since $H$ is integral the integrand is constant on each real unit interval $[n,n+1)$, so the theorem gives
\[
 \sum_{X\le n<2X}\sum_{d\le D}E(n,H;d)\ll_M XH(\log X)^{-M}
\]
for arbitrary $M$. It uses prime logs, matching $\Theta$. Trivial counting gives $E\ll H\log X/d$ for $d\le D$ (use $d/\varphi(d)\ll\log X$ and $d<H$). Also $\sum_{d\le D}4^{\omega(d)}/d\ll(\log X)^4$, since $4^{\omega(d)}\le \tau_4(d)$ and the harmonic sum of $\tau_4$ is bounded by the fourth power of an ordinary harmonic sum. By Cauchy--Schwarz,
\[
 \frac1{XH}\sum_{X\le n<2X}\sum_{d\le D}2^{\omega(d)}E(n,H;d)
 \ll_B(\log X)^{-B}.\tag{2}
\]
Indeed, use $\sum E$ for one term and $\sum4^{\omega(d)}E\ll XH(\log X)^5$ for the other, then increase $M$.

## 3. Evaluate the roughness model on the real linear primes

For prime $\ell<z$, the one class $k=-n\bmod\ell$ is unavailable when $n+k$ is prime $>X>z$. Among the remaining classes exactly $\rho_n(\ell)=\nu_n(\ell)-1$ make $\ell\mid n+k^2$. Thus for squarefree $d\mid W$, exactly $\rho_n(d)=\prod_{\ell\mid d}\rho_n(\ell)$ reduced classes of $n+k\bmod d$ make $d\mid n+k^2$. The expected weighted count is $H g_n(d)$ with $g_n(d)=\rho_n(d)/\varphi(d)$; its error is at most $\rho_n(d)E(n,H;d)$.

At $\ell=2$, parity gives $\nu_n(2)=1$. At $\ell=3$, the union of roots cannot fill all classes: if $3\nmid n$, $k=0$ survives, and if $3\mid n$, $k=1$ survives (the multiple root of the quadratic then also overlaps the linear root). In general $\nu_n(\ell)\le3$. It follows that $0\le g_n(\ell)\le 1/2$ and $g_n(\ell)\le2/(\ell-1)$, and that $\rho_n(d)\le2^{\omega(d)}$.

Set $r=2\lfloor (\log\log X)^2/2\rfloor$. For the indicator $\mathbf 1_{(n+k^2,W)=1}$, adjacent orders $r$ (upper) and $r+1$ (lower) of inclusion-exclusion give bounds because the weights on the linear primes are nonnegative. All moduli appearing have $d<z^{r+1}<D$ for large $X$. With $S=\sum_{\ell<z}g_n(\ell)\ll \log\log X$, the *deterministic* error of either truncated main term compared with $\prod_{\ell<z}(1-g_n(\ell))$ is at most $S^{r+1}/(r+1)!$ (the difference of the adjacent truncations). This is $O_B((\log X)^{-B})$ for every $B$. The sum of arithmetic errors on each row is bounded by the corresponding row of (2). Multiplication by $W/\varphi(W)\ll\log z$ costs only a fixed log power, and
\[
 \frac W{\varphi(W)}\prod_{\ell<z}(1-g_n(\ell))=C_z(n).
\]
This proves (1) by Step 1 and (2).

## 4. From weighted rows to actual prime pairs

The $\ell=2,3$ factors of $C_z(n)$ have uniform positive lower bounds. For $\ell\ge5$, each factor is at least $(1-3/\ell)/(1-1/\ell)^2=1-1/\ell+O(1/\ell^2)$. Taking logs and applying Mertens gives $C_z(n)\gg(\log z)^{-1}\asymp(\log X)^{-1/10}$ uniformly. Apply Markov to (1) with, for example, $B=A+2$ and threshold half of that uniform lower bound. Outside $O_A(X/(\log X)^A)$ rows the weighted count divided by $H$ is at least a constant times $(\log X)^{-1/10}$. Each witness's weight is at most $\log^2 T$, giving precisely the asserted exponent $21/10$.

**Limit of the pass.** No estimate bounds the quadratic replacement error on every specific row. A single bad $n$ per shell would be consistent with (1), and the proof does not supply an effective enumeration of its exceptional set.

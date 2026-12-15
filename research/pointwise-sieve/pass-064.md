# B064: Control both orientations of the aligned, suppressed cell

**45/100 (+0).** These are internal deductions using B062's spectral input and a hypothetical close Page zero. B1 bounds concentration per offset class. B2 obtains a positive weighted lower on actual linear-prime rows after changing the averaging variable. The new weight still counts composites.

## B1. A uniform relative cap inside each aligned offset class

Under [B063](pass-063.md)'s hypothetical Page assumption $\Delta\le L^{-4}$ put $\mathcal N=\{Y<n\le2Y:w\mid n\}$ and fix **any** unit $b\bmod w$. In the high half let $C_{n,b}$ count rows $k\equiv b\bmod w$ where $Q$ is prime and $p$ is squarefree with at most two prime factors, all $\ge Y^{.10}$. This majorizes the genuine pair count. Write
$$
 X_n=\frac{\varphi(w)L}{w}V_n(Y^{.10}),\qquad
 D_*=\frac{\Delta Y w}{\varphi(w)^2 L^2}.
$$
Uniformly outside [B061](pass-061.md)'s one possible matching kernel, for some fixed small $a_0>0$,
$$
 C_{n,b}\le
 \sum_{\substack{n/2<k\le n,\ k\equiv b\ (w)\\P^-(pQ)\ge Y^{a_0}}}
 \lambda_\chi(Q)
 \asymp \frac{\Delta H_n}{\varphi(w)L}\asymp D_* X_n.                \tag{1}
$$
Moreover for **each fixed** integer $j\ge1$, now including any matching kernel,
$$
 \mathbb E_{n\in\mathcal N}(X_n^j+X_n^{-j})\ll_j1,\qquad
 \mathbb E_{n\in\mathcal N} \max_{(b,w)=1}(C_{n,b}/D_*)^j\ll_j1.      \tag{2}
$$
The maximum inside (2) is intentional. Concentration on an $o(1)$ fraction of aligned starts cannot produce a main term on this scale, even with an adaptively chosen unit class. The comparability in (1) is on the larger parent only.

**Class restriction.** In [B062](pass-062.md)'s (B) impose $k\equiv b\bmod w$ instead of $(k,w)=1$. This replaces $\varphi(w)/w$ by $1/w$ without changing any other Euler factor or additive error: $(d,w)=1$ for contributing divisors of $Q$, the complement still uses $\chi(Q)=1$, and the oriented group already preserves $k\bmod wr$ at the test modulus $r$. Apply B063's same sieve, before multiplication by the log weight. Even after division by $\varphi(w)$ the power errors are negligible since $w,\Delta^{-1}=Y^{o(1)}$. On the counted prime-$Q$ rows $\lambda_\chi(Q)=2$. This proves (1).

**All fixed moments.** For primes $s\mid w$ one has $f_s(n)=0$. For other primes, on a full period of $n$ modulo $s$, the mean of $f_s(n)$ is $(s-2)/(s(s-1))$: take $n=-k^2$ and exclude $k=0,1$. Thus $Z_s=(1-f_s(n))/(1-1/s)$ is bounded above and away from zero, $Z_s=1+O(1/s)$ and $\mathbb E Z_s^{\pm j}=1+O_j(s^{-2})$ on the period. By Mertens $X_n$ is comparable to the product of $Z_s$ over $s<Y^{.10}$ away from $w$. For each fixed $j$ it remains comparable, with constants depending on $j$, on reducing the cutoff to $Y^\delta$ for any sufficiently small fixed $\delta=\delta(j)>0$, by [B001](pass-001.md).

Choose $h=2j+2$ and $\delta<1/(4h)$. Up to $s\le L/10$ the joint period is $\le Y^{.2}$ by the prime number theorem, coprime to $w$. The product's moments on this part are bounded by CRT and the displayed local means. Above that cutoff through $Y^\delta$ the sum of the centered $\log Z_s$ has $2h$-th moment
$$
 \ll_h L^{-h}+Y^{2h\delta-1+o(1)}.
$$
Indeed on complete periods every singleton index vanishes, and a multiplicity $i\ge2$ costs $\ll_h\sum_{s>L/10}s^{-i}\ll_h L^{1-i}$. For the incomplete periods the product of distinct primes is at most $Y^{2h\delta}$, the progression has length $\asymp Y/w$, and the absolute coefficient sum costs at most $(O(\log L))^{2h}$. The removed means sum to $O(1/L)$. Unless this centered tail has magnitude $>1$, the tail product and reciprocal are bounded. On the exceptional event use the full crude bound $X_n^{\pm1}\ll L^2$ from B001 and Mertens; its contribution to either $j$-th moment is bounded. This proves the first part of (2). Finally a matching kernel accounts for at most $O(\sqrt Y)$ starts; even the trivial $C_{n,b}\le 2Y/w+1$ loses only $Y^{o(1)}$ against $D_*$. Now (1) proves the second part of (2).

## B2. Transpose the exceptional weight while keeping genuine linear primes

Assume the hypothetical [B061](pass-061.md) Page regime $\Delta=1-Y^{2(\beta-1)}\le L^{-4}$, $w\le\exp(L^{.30})$. Fix **any** unit class $b\bmod w$ with $\chi(b)=-1$. Write
$$
 \mathcal P_b=\{1.90Y<p<2Y:\ p\ {\rm prime},\ p\equiv b\bmod w\}.
$$
For each $p\in\mathcal P_b$ use $k\equiv b\bmod w$ with smooth nonnegative weight $W(k/Y)$, fixed with positive integral and support inside $(.75,.85)$. Then $n=p-k$ is an aligned input in $(Y,2Y]$, $n/2<k\le n$, and $Q=k(k-1)+p$ has $\chi(Q)=1$. For an absolute sufficiently small fixed $a>0$ and $z=Y^a$ define
$$
 R_p=\prod_{\substack{2<s<z\\s\nmid w}}
 \left(1-\frac{1+(\frac{1-4p}{s})}{s}\right)
$$
over odd primes. The **same** selected offsets satisfy
$$
 \sum_{\substack{k\equiv b\ (w)\\P^-(Q)\ge z}}
 W(k/Y)\lambda_\chi(Q)\asymp\Delta\frac{Y}{w}R_p,\qquad
 R_p\gg\left(\frac{w}{\varphi(w)L}\right)^2                      \tag{B}
$$
for every such $p$. Moreover
$$
 |\mathcal P_b|\asymp\frac{Y}{\varphi(w)L},\qquad
 \sum_{p\in\mathcal P_b}R_p\gg|\mathcal P_b|\frac{w}{\varphi(w)L}. \tag{C}
$$
This is a positive weight on genuine linear-prime rows, **not yet** a prime-$Q$ count. It does not prescribe the start $n$. The roughness exponent is not $.10$.

**Transposed local estimate.** Take $h=4p-1$, $v=2k-1$, so $4Q=v^2+h$. The real character $\xi_h(d)=(\frac{-h}{d})$ on odd integers (zero on even integers) is nonprincipal, and its primitive character cannot equal $\chi$: the squarefree kernel $m$ of $h$ is $3\bmod4$, so equality would give $w=m\mid 4p-1$, forcing $\chi(p)=\chi(4^{-1})=1$. Thus [B063](pass-063.md)'s three-character argument applies with $\chi$ restricted to odd integers, $\xi_h$, and their product; the missing Euler factor at 2 is bounded above and below. In the conductor bounds $4nw$ there can be replaced by $8hw$.

Here is the precise adjustment to [B062](pass-062.md). Only **odd** $d\mid Q$ occur. For squarefree $r\le Y^{.004}$ coprime to $2w$ test $r\mid Q$, not $r\mid pQ$. In the $v$ coordinate put $v\equiv 2b-1\bmod 2w$; the inverse mapping to $k$ is exact. For $d$ coprime to $2w$ the complete density factor for this restriction is $1/(2w)$; other $d$ vanish. Thus B062's Euler calculation works with the odd roots of $v^2+h$, replacing $\nu_s$ by $1+(\frac{-h}s)$ for $s\nmid 2w$, since all those roots are now forbidden. The density prefactor becomes $1/w$ in the $k$ coordinate.

For clarity, use the matrices
$$
 \begin{pmatrix}4Q/d&v\\v&d\end{pmatrix},\qquad\det=h.
$$
Conversely for odd $d$ the integral determinant equation in this progression forces $d\mid Q$. For the oriented smooth-root estimate use $R=2wr$ in B062's conjugation: $v\bmod R$, the parity of $d$ and $\chi(d)$ are invariant. The length-$B$ test is $(Y/B)W((v/B+1/Y)/2)$ at $B=Y,Y^{1.05}$; its integral in $v$ is $2Y\int W$ at both lengths and rescaled derivatives are bounded. All of B062's powers persist since $h\asymp Y$, and $V(d/D)$ switches to $1-V((v^2+h)/(4dD))$ with the same support and variation bounds. This proves the analogous local estimate with additive error $O(Y^{.99})$ per $r$, relying on the same spectral preprint. B063's blocks at sufficiently small $a$ now give the first part of (B): both small-character tails together are comparable to $\Delta$, and the survival product away from $2w$ is just $R_p$. Even the worst product is bounded below by replacing each numerator by 2 and applying Mertens with the primes of $w$ omitted; this proves the second part. As $w=Y^{o(1)}$ and $\Delta\ge Y^{-o(1)}$, the summed additive errors remain negligible.

**Average the local factor with the linear variable prime.** The first part of (C) follows from [B056](pass-056.md)'s Page estimate on this negative class. Put
$$
 Z_p=\sum_{\substack{2<s<z\\s\nmid w}}\frac{(\frac{1-4p}{s})}{s-1}.
$$
Then $\log R_p=\log(w/(\varphi(w)L))-Z_p+O_a(1)$ by Mertens and log expansion. For $s\le E_0=\exp(L^{.34})$, $s\nmid 2w$, apply the same Page estimate modulo $sw$. The correction is constant on the chosen unit fiber modulo $w$, and the mean of the symbol over the other unit classes is $-1/(s-1)$. The total errors summed over all these classes and primes are $o(|\mathcal P_b|)$ since any fixed powers of $w,E_0$ are absorbed by $\exp(-c\sqrt L)$. For $s\asymp E>E_0/2$ above the cutoff, Cauchy and the primitive character large sieve on the coefficients at $4p-1$ as in [B056](pass-056.md) give
$$
 \sum_s\frac1{s-1}\left|\sum_{p\in\mathcal P_b}(\tfrac{1-4p}{s})\right|
 \ll E^{-1/2}\sqrt{(Y+E^2)|\mathcal P_b|}.
$$
The sum of these bounds is $o(|\mathcal P_b|)$ since $E\le Y^a$ and $E_0$ dominates $wL$. Hence the mean of $Z_p$ is bounded. Jensen's inequality for $\exp(-Z_p)$ proves (C).

In particular the pooled weight on this fixed progression pair is $\gg\Delta Y^2/(\varphi(w)^2L^2)$. Composite $Q$ still contributes to this weight.

Joint B1/B2 signoff.

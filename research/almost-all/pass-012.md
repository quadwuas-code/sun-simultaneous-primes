# A012: A pointwise model floor and the deficit a bad row must sustain

**Result.** Put $L=\log n$, $z=\exp(L^{1/10})$, and use $W,\Psi=\Psi_z,\Theta,C_z(n)$ from [A001](pass-001.md) with this cutoff. Fix $0<\epsilon<1/10$. For **every** sufficiently large $n$, every integer interval $I=(a,a+h]\subset (0,n]$ with $h\ge n^{17/30+\epsilon}$, and $Q_k=n+k^2$,
\[
 M_I:=\sum_{k\in I}\Theta(n+k)\Psi(Q_k)\gg hC_z(n)\gg h L^{-1/10}.
\]
This is a pointwise lower bound on **modeled** mass, not prime pairs. It also holds in legal residue slices with the correct normalization below. A row with no witness must exhibit almost complete negative cancellation against that mass simultaneously in every such window and slice. In particular the unpaid term on these longer windows is now entirely on the quadratic side. This is a deduction from the stated inputs, not a novelty claim.

## A2: Linear-prime control without averaging the starting point

Let $D=\exp(L^{1/5})$, $T=n^{13/30-\epsilon/2}$, $y=n+a$. For $d\le D$, $(b,d)=1$, we use
\[
 \sum_{y<p\le y+h,\ p\equiv b\ (d)}\log p
 =\frac{h-\mathbf1_{q\mid d}\chi_*(b)J(y,h)}{\varphi(d)}
    +O_\epsilon(h\exp(-c_\epsilon L^{1/4})),\qquad
 J(y,h)=\int_y^{y+h}t^{\beta-1}dt.\tag{1}
\]
Here retain a possible Landau–Page zero $\beta$ for primitive real $\chi_*$ of conductor $q\le D$ in a fixed sufficiently narrow strip $1-\beta<c_0/\log(10D)$, or omit its term if absent. This is a **linear-only** correction; the quadratic model in this pass is plain. There is no need to identify the zero with a Gowers-model zero.

To verify (1), take the difference of the two prime explicit formulas [Thorner–Zaman (4.2)](https://arxiv.org/pdf/2108.10878#page=9), with the same height $T$, recombining any separated real zero into the sum before singling out the chosen one. The near-zero constants cancel. Apart from the specified main terms the error is bounded by
\[
 O((n/T+1)L^2+\sqrt n)
  +\frac{1}{\varphi(d)}
     \sum_{\chi\bmod d}\sum_{|\Im\rho|\le T}'\left|\int_y^{y+h} t^{\rho-1}dt\right|
\]
over the remaining nontrivial zeros. For $d=1$ use modulus 2 since all primes here are odd. The first error divided by $h$ is power-saving. Bound each integral by $h n^{\Re\rho-1}$, including the reflection of any exceptional zero. The following checks give the saving in the second term:

* For $\Re\rho\le1/2$ use $O(T L)$ zeros per character, giving $O(T L/\sqrt n)$ after normalization. For $1/2<\Re\rho\le9/10$, use [Chen–Gupta–Li, Theorem 1.2, final smooth-modulus bound](https://arxiv.org/pdf/2507.08296#page=3) for all characters of the fixed modulus $d$, which is $T$-smooth since $d\le D<T$. The count above $\sigma$ is at most $(dT)^{(30/13)(1-\sigma)+o(1)}$. Since $(30/13)(13/30-\epsilon/2)<1$, the saving after multiplication by $n^{\sigma-1}$ is a fixed power of $n$ here. One may partition into finitely many bins of width sufficiently small in terms of $\epsilon$ and use the estimate at the lower endpoints, with zero count $O(dTL)$ at $1/2$. This does not require uniformity of the $o(1)$ as $\sigma\to1$.
* Above $9/10$ use instead [Jutila, Theorem 1, p. 46](https://journals.msp.org/mscand/article/download/1943/1942/1974#page=2), with parameters $Q=D$ and density exponent $2+1/10$ for all primitive conductors up to $D$. This majorizes the nontrivial zeros for one modulus, since each inducing character occurs at most once. The bound $(D^2 T)^{2.1(1-\sigma)}$ times $n^{\sigma-1}$ is $\ll n^{-c(1-\sigma)}$ for an absolute $c>0$ since $2.1\cdot13/30<1$. By [Khale, Theorem 1.1](https://arxiv.org/pdf/2210.06457#page=1) for heights at least 10 and the classical zero-free region with Landau–Page below 10, all unremoved zeros have $1-\Re\rho\gg L^{-3/4}$ as in [A011](pass-011.md). Sum bins of width $1/L$, costing a constant factor each and $O(L)$ bins. This proves (1). Equivalently, the low-height count for the principal character uses the ordinary zeta zero-free region.

## A2: Normalize the legal slices and quarantine the exceptional sign

Allow $m\le\exp(L^{.04})$, with $(m,q)=1$ if the Page zero is present. Let $\mathcal L_n(m)$ be the residue classes $r\bmod m$ with $((n+r)(n+r^2),m)=1$, and $\ell_n(m)=|\mathcal L_n(m)|$. Write $M_{I,r}$ for $M_I$ restricted to one such class. We claim uniformly
\[
 M_{I,r}\gg h C_z(n)/\ell_n(m).\tag{2}
\]
This includes $m=1$. All prime factors of $m$ are below $z$. Illegal classes have zero modeled mass.

First suppose the Page term is absent. With $k\equiv r\bmod m$, sieve $Q_k$ only at primes $p<z$ not dividing $m$, using adjacent Bonferroni orders around $L^{.05}$ as in A011. For squarefree $e$ from that expansion, the linear output occupies $\rho_n(e)=\prod_{p\mid e}(\nu_n(p)-1)$ reduced classes modulo $me$ making $e\mid Q_k$. Thus the main term, after resumming, is
\[
 \frac{h}{\varphi(m)}\frac{W}{\varphi(W)}
       \prod_{\substack{p<z\\p\nmid m}}(1-g_n(p))
 =\frac{h C_z(n)}{\ell_n(m)},\qquad
 g_n(p)=\frac{\nu_n(p)-1}{p-1}.
\]
Indeed $\ell_n(m)=\varphi(m)\prod_{p\mid m}(1-g_n(p))$ by CRT, including prime powers. The deterministic product tail is $\le\exp(-cL^{.05}\log L)$ before the displayed prefactor, since $\sum g_n(p)\ll\log L$. The additive error in (1) summed over the moduli and classes costs at most $h\exp(-c_\epsilon' L^{1/4})$: there are $\exp(O(L^{.15}))$ terms even counting classes, and the normalization $W/\varphi(W)\ll L^{.1}$ is absorbed. Both errors are $o(h C_z(n)/\ell_n(m))$ by the uniform A001 local floor.

If $q>z$, the dropped correction, normalized by $h$, is bounded by
\[
 \frac{W}{\varphi(W)}\sum_{\substack{e\le D\\q\mid e}}\frac{2^{\omega(e)}}{\varphi(me)}
 \ll \frac{L^{O(1)}}{\varphi(m)\sqrt q}
\]
by $(m,q)=1$ and [A009](pass-009.md). This too is negligible. The same estimate applies to $q=z$ if needed.

If $q<z$, fix the legal classes modulo $q$ as well, with all remaining sieve primes coprime to $mq$. All moduli $mqe\le\exp(O(L^{.15}))<D$. Summing (1) now multiplies the previous main term by
\[
 \frac1{\ell_n(q)}\sum_{s\in\mathcal L_n(q)}
      \left(1-\frac{J(y,h)}{h}\chi_*(n+s)\right).
\]
This sign factor belongs to $[0,2]$ per class, so the Bonferroni tail estimate applies after summing the weighted main terms, and the progression errors still obey the same bound. By the conductor structure and effective zero spacing in [A010](pass-010.md), a Page conductor has a prime factor $p\ge101$ for all sufficiently large $n$: bounded conductors cannot have such a zero as the strip shrinks. At that factor the linear sign is balanced over $s\ne-n\bmod p$; legality removes at most two additional residues. Fixing all the other components, the magnitude of its mean is at most $2/(p-3)$. Thus the displayed multiplier is at least $1-2/(p-3)$. This completes (2), with no exceptional progression of starting integers removed.

## A1: What failure would force on the same individual row

In any slice $S=\{k\in I:k\equiv r\bmod m\}$ define
\[
 R_S=\sum_{k\in S}\Theta(n+k)(\Lambda(Q_k)-\Psi(Q_k)),\quad
 M_S=M_{I,r},\quad R_S^-=\max(0,-R_S).
\]
Proper powers on the quadratic side contribute at most
\[
 E_h=O((\sqrt n+h^{2/3}L)L^2)
\]
even on the whole interval. Squares satisfy $(u-k)(u+k)=n$, giving at most $\tau(n)\le 2\sqrt n$ offsets. For exponent $j\ge3$, the possible bases lie in an interval of length
\[
 (n+(a+h)^2)^{1/j}-(n+a^2)^{1/j}
 \le (a+h)^{2/j}-a^{2/j}\le h^{2/j}
\]
by concavity, and there are $O(L)$ exponents. Each weight is $O(L^2)$. Consequently $E_h/M_S\ll_{\epsilon,B}L^{-B}$ for every fixed $B>0$ uniformly in all allowed slices. Absence of a prime pair forces
\[
 -M_S\le R_S\le -M_S+E_h,\qquad
 R_S/M_S=-1+O_{\epsilon,B}(L^{-B})
\]
**simultaneously** on all of them, since $M_S+R_S$ counts only primes and prime powers with nonnegative weights.

In particular a sufficient, not necessary, new target for each fixed $n$ is to find disjoint slices $\mathcal S$ of positive total mass and a fixed $0<\delta<1$ with
\[
 \sum_{S\in\mathcal S}\frac{(R_S^-)^2}{M_S}
   \le (1-\delta)\sum_{S\in\mathcal S}M_S.\tag{3}
\]
For example take $\lfloor n/h\rfloor$ consecutive intervals of length $h$ and all legal classes for one modulus. Cauchy gives genuine prime-pair weight at least $(1-\sqrt{1-\delta}-o(1))\sum_S M_S$. The power error is uniformly negligible before summing; disjointness avoids multiplicity. An average over different starting integers in (3) does not suffice.

**Checks and scope.** The lower-height saving, the separate near-one density bound, the CRT normalization and the proper-power estimate are essential. The window length exceeds $\sqrt n$, so A011's Gowers estimate for shorter offsets is not a bound on (3). The pointwise statement is about a model and a necessary deficit, not the existence of a true prime pair. **Milestone: 50/100 (+0).**

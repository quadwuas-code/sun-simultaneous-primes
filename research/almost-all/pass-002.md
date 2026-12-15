# A002: A power-shorter witness window

**Result.** Fix $5/16<\eta<1/2$. For every $A>0$, outside $O_{\eta,A}(X/(\log X)^A)$ integers $X\le n<2X$ at sufficiently large integral $X$, there are
\[
 \gg_\eta X^\eta/(\log X)^{21/10}
\]
distinct offsets $1\le k\le\lfloor X^\eta\rfloor$ with $n+k$ and $n+k^2$ both prime. The exception and threshold qualifications are unchanged from [A001](pass-001.md); the admissible search window is polynomially shorter. This uses the October 2026 short-interval result of Teräväinen and is not a pointwise claim.

## Quadratic replacement with shorter blocks

Put $H=\lfloor X^\eta\rfloor$, $w=\exp((\log(X-1))^{1/10})$, $W=\prod_{\ell\le w}\ell$, and use $\Lambda_w=W\mathbf 1_{(\cdot,W)=1}/\varphi(W)$. Here $\le w$ (rather than A001's $<z$) follows [Teräväinen v2's definition](https://arxiv.org/pdf/2610.03707v2#page=1). The product $C_w(n)$ now likewise ranges over $\ell\le w$.

Partition the starting integers into contiguous blocks $b+[L]$ with $L=H^2$, except possibly a shorter last block, so $b\ge X-1$. On each block all tested arguments lie in $I_b=b+[2H^2]$. For large $X$, $I_b\subset [X-1,3(X-1)]$ since $H^2=o(X)$. Choose a fixed small positive $\epsilon$ with $5/8+\epsilon<2\eta<1-\epsilon$. [Teräväinen v2, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2) applies on $(b,b+2H^2]$: $b^{5/8+\epsilon}\le2H^2\le b$ for large $X$ and $w\le\exp((\log b)^{1/10})$. It bounds $\|\Lambda-\widetilde\Lambda_w\|_{U^s(I_b)}$ by $O_{\eta,s}(w^{-a_s}+\exp(-(\log b)^{c_{\eta,s}}))$ for fixed $s\ge2$. This is smaller than all inverse powers of $\log X$.

The potential correction $\Lambda_w-\widetilde\Lambda_w=\Lambda_w\chi(\cdot)(\cdot)^{\beta-1}$ has, by [that paper's Lemma 6.3](https://arxiv.org/pdf/2610.03707v2#page=33), norm at most
\[
 O_{\eta,s}\big((X-1)^{\beta-1}q^{-a_s}
                 + \exp(-c_{\eta,s}(\log(X-1))^{4/5})\big).
\]
For this application use base $X-1$, interval $I_b$, cardinality $2H^2$, $3\le q\le w$ when the exceptional conductor exists, and $1/2<\beta<1$. The length is between $(X-1)^{1/2+\epsilon}$ and $(X-1)^{1-\epsilon}$. As in A001, $q$ is larger than all fixed powers of $\log X$ for large $X$ by Siegel's lower bound for $1-\beta$ combined with $1-\beta\ll1/\log w$; this step is ineffective. It follows that
\[
 \|\Lambda-\Lambda_w\|_{U^s(I_b)}
   \ll_{\eta,s,B}(\log X)^{-B}
\]
uniformly in the block for every $B$.

For each block translate $n=b+j$. Apply [MTW v3, Proposition 3.1](https://arxiv.org/pdf/2405.12190v3#page=6) with $N=H$, fixed support constant $4$, polynomials $k,k^2$, initial weight equal to the sign of the row error on $j\in[L]$, and translated arithmetic functions $t\mapsto\Theta(b+t)$ and $t\mapsto(\Lambda-\Lambda_w)(b+t)$ supported on $[2H^2]$. Both weights are $O(\log X)$ pointwise and the interval Gowers normalization changes only by a constant. As in A001, if the order is $1$ the $U^2$ estimate suffices. Each block contributes $O_{\eta,B}(H^3(\log X)^{-B})$ to the unnormalised $L^1$ error. There are $\lceil X/H^2\rceil$ blocks, and $\lceil X/H^2\rceil H^3=O(XH)$. This gives
\[
 (XH)^{-1}\sum_{X\le n<2X}
 \left|\sum_{k=1}^H\Theta(n+k)(\Lambda-\Lambda_w)(n+k^2)\right|
       \ll_{\eta,B}(\log X)^{-B}.
\]
The last partial block is legitimately covered by the same estimate: its sign weight is zero outside $[L]$ and the interval of the arithmetic weight remains length $2H^2$.

Proper prime powers in $n+k^2\le 3X$ cost $O(X^{-1/2}\log^3X)$ after division by $XH$: fix $k$, then use the same count as A001. This leaves the same $L^1$ estimate with $\Theta$ instead of $\Lambda$.

## Arithmetic step with a reduced modulus level

In [Koukoulopoulos v2, Theorem 1.2](https://arxiv.org/pdf/1405.6592v2#page=3) use $h=H$, $x=X$, $Q=\lfloor X^{1/20}\rfloor$, and $\epsilon'=1/40$. The height exponent is between $1/6+2\epsilon'$ and $1/2$; moreover $1/10+1/6+1/40<5/16$, so $Q^2\le H/X^{1/6+\epsilon'}$. Discretize and weight by $2^{\omega(d)}$ exactly as in A001. The trivial estimate still has $d<H$. In the roughness-model inclusion-exclusion the largest modulus used is at most $w^{O((\log\log X)^2)}<Q$ for sufficiently large $X$. All local roots and relative factors are unchanged. Thus the rest of A001 applies verbatim with cutoff $w$, yielding
\[
 \frac1X\sum_{X\le n<2X}
 \left|\frac1H\sum_{k\le H}\Theta(n+k)\Theta(n+k^2)-C_w(n)\right|
 \ll_{\eta,B}(\log X)^{-B}.
\]
The uniform lower bound $C_w(n)\gg(\log X)^{-1/10}$ followed by Markov and removal of the individual log weights proves the statement.

**Threshold and limitation.** The strict bound $\eta>5/16$ is required by the available short-interval Gowers input for the quadratic argument's length $O(X^{2\eta})$. For example $\eta=1/3$ is valid. This is an unconditional almost-all consequence of the cited preprint theorem, not an assertion that an individual large $n$ has a short witness. The exceptional set is still controlled only in aggregate.

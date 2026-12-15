# C007 — Uniform squarefree high-half prime count after fixed filtering

Keep exactly the C001 high-half window: $n/2<k\le n$, actual prime $p=n+k$, $Q=n+k^2$, and $\gcd(Q,30030)=1$. Let $\delta_{13}(n)$ be the proportion of reduced $p\bmod 30030$ surviving the latter condition; C002 gives $\delta_{13}(n)\ge 1/9$. For a prime $\ell>13$, let $\sigma_n(\ell)$ be the number of reduced $p\bmod \ell^2$ satisfying $(p-n)^2+n\equiv0\bmod\ell^2$. This is zero if $\ell\mid n$; otherwise there are at most two simple lifted roots. Then the number of such active offsets with **squarefree** $Q$ is uniformly
$$\left(\delta_{13}(n)\prod_{\ell>13}
\left(1-\frac{\sigma_n(\ell)}{\ell(\ell-1)}\right)+o(1)\right)\frac{n}{2\log n}.$$

For a fixed $L>13$, the analogous count with just $\ell^2\nmid Q$ for $13<\ell\le L$ is exact asymptotically by CRT and the prime number theorem in the finite set of reduced classes modulo $30030\prod_{13<\ell\le L}\ell^2$. Its relative $o(1)$ is uniform over the differing $n$ residue classes since there are finitely many for fixed $L$.

Now put $D=(\log n)^6$. A prime square with $\ell>D$ occurs on $o(n/\log n)$ offsets by C006. For $L<\ell\le D$, impose the Y=13 gate and the congruence modulo $\ell^2$. CRT gives exactly $\varphi(30030)\delta_{13}(n)\sigma_n(\ell)$ reduced classes modulo $30030\ell^2$. [Siegel–Walfisz](https://web.math.princeton.edu/mathlab/jr02spring/plfrmt.pdf#page=164), by partial summation, applies uniformly on both endpoints, as the moduli are $O((\log n)^{12})$. Take an arbitrary log saving larger than 8 in each class, then sum over $\ell\le D$, using at most $2\varphi(30030)$ classes per prime. The cutoff tail costs at most
$$O\left(\frac n{\log n}\sum_{\ell>L}\frac{2}{\ell(\ell-1)}\right)+o(n/\log n)
=O(n/(L\log n))+o(n/\log n).$$
The same upper bounds the total omitted terms in the uniformly convergent Euler product. Take $n\to\infty$ first at fixed $L$, then $L\to\infty$. All factors are bounded away from zero in aggregate by $\sigma_n(\ell)\le2$ and convergence of the reciprocal-square sum.

Subtracting C003 or any fixed union of C004 narrow ratio rays gives the same main term for the disjoint union of prime pairs and **wide squarefree composites outside those rays**. This is a squarefree theorem at fixed initial filter, not a primality theorem (a wide semiprime is squarefree), not a growing roughness asymptotic, and no effective all-$n$ cutoff is supplied. E.g. $n=42,k=31$ gives $p=73,Q=17\cdot59$, already an actual squarefree wide composite.

**35/100 (+0).** Closed the exact squarefree distribution on this denominator, not the prime-versus-wide-squarefree split.

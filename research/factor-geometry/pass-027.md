# C027: A priced all-kernel zero test and the two-factor boundary on small kernels

**55/100 (+0), jointly checked.** These are conditional estimates on genuine rows. They do not assert the parameter hypotheses occur, and give no prime-pair lower bound for ordinary splitting.

Use [C026](pass-026.md) and [B024](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bf49810f95beb95a41a8bd8ad4001bd1f357554c/research/pointwise-sieve/pass-024.md): $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $P$ the count with $Q$ prime, $X'$ the count before sieving $Q$, $z=(X')^{1/28}$, $D=z^{1.3}$, $A=n^{.08}$, $V(C)=\prod_{\ell<C}(1-f_\ell)$ for reduced-root fractions, $W=X'V(z)$ and $W_A=X'V(A)$. For $n=mr_0^2$ with $m$ squarefree, use [C020](pass-020.md)'s character $\chi$, $a_\chi=1*\chi$, $M(n)$, $L=L(1,\chi)$ and $\lambda_n=L\log n/M(n)$. The condition $\mathcal H_K$ means $\lambda_n\le K/(1+K)$ or a real zero $\beta<1$ with $(1-\beta)\log n\le K$ of that input's $L(s,\chi)$.

## C1: no kernel restriction for a smaller, explicit parameter

**Claim.** On every sufficiently large $n$ under $\mathcal H_{10^{-50}}$, one has $P>.57W$. Compare [C019](pass-019.md)'s unspecified threshold. We pay the entire determinant region with the zero parameter itself.

Take a subsequence as in [B023](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bf49810f95beb95a41a8bd8ad4001bd1f357554c/research/pointwise-sieve/pass-023.md) at kernel exponent 1, so $\lambda_n\to\lambda\le10^{-50}$ by C020. All limsup bounds below hold along every such extraction.

**Large marks.** Reuse C026's dyadic proof for $n^{.75}<U\le2n$, improving just the form count. Set $g=J\rho^*$ as there and write $g=a_\chi*b$. For $\sigma=.8$,
$$\sum_{d\ge1}|b(d)|d^{-\sigma}\le n^{o(1)}.$$
Indeed each Euler series for $b$ is the series for $g$ times $(1-t)(1-\chi(\ell)t)$ with $t=\ell^{-s}$. For $\ell\nmid 2n$, the linear coefficient is $O(1/\ell)$ and higher coefficients are uniformly bounded since $\rho^*(\ell^j)=1+\chi(\ell)$. On the remaining primes $g(\ell)\le44$ and $g(\ell^j)\le44\ell^{\lfloor j/2\rfloor}$; hence their absolute local factors at $\sigma$ are $1+O(\ell^{-.6})$, giving $n^{o(1)}$ by splitting at a fixed large prime or $\omega(2n)=o(\log n)$.

Write $H=\sum b(d)/d$ and $R=2\sqrt n$. B023's [Burgess](https://ora.ox.ac.uk/objects/uuid%3Ab63b8b4f-ad21-4de4-a86b-c82fdfc87997/files/m23439806c997d19e6ad333ac00b75a12#page=7) estimate for $\sum_{r\le x}a_\chi(r)$ at $x\ge n^{.4}$ yields
$$\sum_{r\le R}g(r)=R L H+O(R n^{-c})$$
for some $c>0$. Use the estimate for $d\le n^{.1}$ in the convolution, and $\sum_{d>n^{.1}}|b(d)|/d\le n^{-.02+o(1)}$, $a_\chi\le\tau$, $L\ll\log n$ for the other terms. The latter bound follows from periodicity and partial summation.

Crucially $M(n)$ is bounded by the full harmonic Euler product of $a_\chi$ through $n$. Thus, with $P_0$ as in C026,
$$
 \frac{M(n) H}{\log n}
 \le\frac{1+o(1)}{\log n}\prod_{\ell\le n}\left(1+\sum_{j\ge1}g(\ell^j)/\ell^j\right)
 <10^{19}P_0.
$$
Here $H$ has positive local factors and tail $1+o(1)$ past $n$, and C026's bound for the product still works with $R$ replaced by $n$ and the Mertens tail factor 2000 replaced by 3000. Since $P_0\gg 1/\log n$, we obtain
$$
 \limsup\frac{\sum_{r\le R}g(r)}{\sqrt n P_0}\le2\cdot10^{19}\lambda.
$$
Inserting this into C026 gives dyadic cost in units of $W/\log n$ of limsup $\le10^{46}\lambda$ uniformly. Indeed the other multipliers are at most $25\cdot4\cdot2.5\cdot10^{13}\cdot2e^{20}\cdot2\cdot3$ including $n/(X'\log n)<3$. The total cost of least prime factors above $n^{.75}$ is at most $.0001W$ in limsup, as fewer than $\log n$ bins suffice.

**Other marks.** With B023's limit measures $\mu,\nu=h(t)dt$, $\mu([0,1])=1$, $\mu|_{(1/4,\infty)}=\lambda\,dt$ and $t\mu=\mu*\nu$. Write $I=[1.3/28,.75]$. Restrict $\mu$ initially to $[0,1]$ and convolve six times with $\nu|_I$. The resulting measure is dominated by $5.5^6\mu$ since all intermediate sums are at most $5.5$ and $\mu*\nu=t\mu$. Its support is strictly above $1/4$. Hence
$$\nu(I)^6\le5.5^7\lambda,\qquad
\lim\sum_{D<\ell\le n^{.75}} f_\ell=\int_I h(t)\,dt/t<10^{-6}.$$
Use [B019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bf49810f95beb95a41a8bd8ad4001bd1f357554c/research/pointwise-sieve/pass-019.md)'s integer square at radius $n^{.112}$ for $p$ and cutoff $z$ for $Q$. Omit the mark $\ell$ itself if needed: in the harmonic inner sum this costs $O((\log n)/(\ell-1))$ by removing its prime factor, negligible uniformly. The normalizer multiplied by $V(z)$ is at least $(.112-2/28-o(1))\log n$ by the first moment, so the incidence multiplier is below 25. The total CRT error is $O(n^{.974+o(1)})$. These marks cost at most $.000025 W$ in limsup.

Finally [B021](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bf49810f95beb95a41a8bd8ad4001bd1f357554c/research/pointwise-sieve/pass-021.md)'s starting squarefree $P^-(Q)>D$ count has liminf in units of $W$ at least $.9687/1.3^2$ by Mertens and $f_\ell\le2/(\ell-1)$. Subtracting both debits proves the claim by contradiction along any hypothetical failure sequence.

## C2: a matched debit past the two-thirds threshold

Let $S_r$ count genuine squarefree semiprime $Q$ with smaller factor $>n^r$ on the same high half. Under $\mathcal H_1$ there exists $\delta>0$ so that for sufficiently large $n$ with $m\le n^\delta$,
$$P+S_{.667}>.032W_A,\qquad P+S_{.674}>.003W_A.$$
Thus on the matched $>n^{.399}$ sample all semiprimes through the latter threshold are together at least $.003W_A$ short of its whole count. No sign on the remaining debit follows.

As in B024, extract subpower-kernel failures with $h(t)=1-\exp(-\kappa t)$, $0\le\kappa\le1$. Write $b(t)=h(t)/t$, $b(0)=\kappa$, $B(v)=\int_0^v b(t)\,dt$, $W_*=W_A\exp(B(.08))$. For every fixed $c>0$, $X'V(n^c)/W_*\to\exp(-B(c))$. The count with least factor $\ge n^c$ divided by $W_*$ has liminf tending to at least 1 as $c\downarrow0$. Indeed run [B017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bf49810f95beb95a41a8bd8ad4001bd1f357554c/research/pointwise-sieve/pass-017.md)'s unmarked Bonferroni lower at $n^c$ with ratio 2 and even $h_j=2J+2j$, $J=\lfloor c^{-1/2}\rfloor$. The modulus exponent $c(1+4J+4)<.49$ eventually as $c\downarrow0$. All block means and inverse survival factors are uniformly bounded by Mertens and the dimension-two bounds, so the sum of relative factorial errors vanishes with $c$. Defer square deletion until reaching the final floor above $z$, where [B007](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bf49810f95beb95a41a8bd8ad4001bd1f357554c/research/pointwise-sieve/pass-007.md) applies on the $W_A$ scale.

Use B019's Selberg sum $G_{n^x}(n^x)$ on squarefree odds $f_\ell/(1-f_\ell)$, and $V_*=W_*/X'$. For each fixed $x>0$ we claim
$$V_*G_{n^x}(n^x)\to 1+\kappa x.$$
By B023's Laplace argument the independent $\log_n d$ with $\ell<n^x$ included with probability $f_\ell$ converges to the law with transform $\exp(\int_0^x(e^{-st}-1)b(t)\,dt)$. Multiply the limiting law by $\exp(B(x))$, corresponding to $V_*/V(n^x)$; this gives the convolution exponential $\sum_{j\ge0}(b(t)1_{[0,x]}\,dt)^{*j}/j!$, starting with $\delta_0$. Its restriction to $[0,x]$ is unchanged by removing the upper cutoff (no positive atom at $x$). The untruncated series has Laplace transform $\exp(\int_0^\infty e^{-st}(1-e^{-\kappa t})\,dt/t)=1+\kappa/s$ for $s>0$, by integrating in $\kappa$. Hence its measure is $\delta_0+\kappa\,dt$. Integrate on $[0,x]$ to get the claim, uniformly on compact positive $x$ by monotonicity. B019's integer lcm lower with radius $n^x$ on $p$ and $Q$ now gives $\liminf V_*G_{\rm int}/\log n\ge x+\kappa x^2/2$: integrate $(x-t)_+$ against that same measure using its uniform harmonic estimate.

Charge each least factor $\ell$, $u=\log_n\ell\in[c,r]$. For fixed small $\epsilon>0$, use B019's prime square up to $.5-2\epsilon$ with radius and $Q$ cutoff $n^x$, $x=\min(u,(.5-\epsilon-u)/2)$; sieve strictly below the cutoff so $\ell$ is the largest prime in the grouped modulus. Then to $r$ use its integer square with $x=(1-\epsilon-u)/2<u$ and sieve both $p,Q$ through the radius. Same BV/CRT errors save by the fixed gaps. Let $n\to\infty$ then $\epsilon,c\downarrow0$. In units of $W_*$ the debit has limsup at most
$$
 \int_0^{.5}\frac{b(u)\,du}{1+\kappa\min(u,(.5-u)/2)}
 +\int_{.5}^r\frac{b(u)\,du}{x+\kappa x^2/2},\qquad x=(1-u)/2.
$$
Both integrands increase in $\kappa$ since differentiating $b(u)/(1+\kappa y)$ gives sign $u-y(e^{\kappa u}-1-\kappa u)>0$ for $0<u\le1$, $0\le y\le1/4$. At $\kappa=1$, 10,000 equal cells per integral, $b$ at left and denominator minimum of endpoints, give $<.41016$ then $<.55724$ ($r=.667$) or $<.58585$ ($r=.674$), exponentials as B024. Subtract from 1; above either floor three prime factors are impossible. Since $W_*\ge W_A$ the claims follow. Remaining actual semiprime range $n^{.674}<d\le\sqrt Q$ not excluded.

# C121: One product modulus near squares and a local exceptional-set bound

**55/100 (+0).** The entire near-square chain is equivalent to one central edge or a median upper with an arbitrary residue permutation. Separately, every interval of length at least $X^{.85315}$ contains only an inverse-log share of possible nonzero sparse bills, using the C117 preprint. Neither argument controls a specified start.

## C1. One central edge suffices, even with a data-dependent permutation

Use exactly [C120 (103b)](pass-120.md)'s $R,C_{mm'},b_m,\mathcal P_i,V_i,U_i,B_0$ and ordered composite slots. No new cutoff, prime mask or deletions. We prove
$$
  \boxed{\displaystyle
   U_i=\|B_0\|^2+O(X^{.9905+o(1)})\quad(10\le i\le14).}                \tag{105}
$$
For $i=12$ the exponent is $.990$. Thus the one-sided $.9935$ target on the full alternating chain is **equivalent to the same upper on any one of these five individual edges**. For example one may use just $q\in(X^{.26},2X^{.26}]$, $r\in(2X^{.26},4X^{.26}]$ prime and $m'=m+qrt$ for even $0<|t|<X^{.221}$. Keep the signed matrix entry, all multiplicities and the $1/(V_{12}V_{13})$ normalization. This is not the positivity-only sufficient test of C120: one also obtains the reverse implication.

### A local large sieve without subdividing the prime coefficients

Put $Z_m=b_m R e_m$ and $F(\alpha)=\|\sum_m e(m\alpha)Z_m\|^2$. This scalar nonnegative polynomial has integral $\sum_m\|Z_m\|^2\ll X^{.470+o(1)}$ by C120 and divisors. Crucially, its degree is $\le W_0=\lceil X^{.7405}\rceil$ by the **Gram** bandwidth, even though no bandwidth was asserted for $R$ itself. For any distinct reduced fractions in a list $\mathcal J$ with denominators $\asymp T$,
$$
                  \sum_{\alpha\in\mathcal J}F(\alpha)
                     \ll (W_0+T^2 L)\int F .
$$
Indeed reproduce $F$ by convolution with the Dirichlet kernel of order $W_0$. At any translate the closest fraction costs $O(W_0)$ and the others cost $O(T^2 L)$ by the geometric bound and separation $\gg1/T^2$. Now integrate against the nonnegative $F$.

Choose $q,r$ independently with probabilities $1/(qV_i),1/(rV_{i+1})$ in the two adjacent pools and put $d=qr$. Write $Z(d,j)=\sum_{m\equiv j\bmod d}Z_m$. Orthogonality gives
$$
       d\sum_{j\bmod d}\|Z(d,j)-B_0/d\|^2=\sum_{a=1}^{d-1}F(a/d).
$$
In expectation each of the three possible reduced denominator types $q,r,qr$ costs
$$
                     \ll X^{.470+o(1)}(W_0/T+T)                         \tag{105a}
$$
with $T$ the scale of that type. For $qr$ the representation is unique within that edge since adjacent pools are disjoint; for $q$ or $r$ the irrelevant draw integrates to one. Each relevant probability is at most $X^{o(1)}/T$. For $10\le i\le14$ the individual exponents are in $[.22,.30]$, and the products have exponent $.48$ or $.52$. This gives $.9905$ as claimed; for the central edge the two individual terms cost only $.9505$.

### A test on just one product modulus at a time

For any permutation $\pi$ of the residues modulo $d$ set
$$
     J_d(\pi)=d\!\!\sum_{\substack{m\ne m'\\m'\equiv\pi(m)\bmod d}}
                   b_m b_{m'} C_{mm'} .
$$
The notation $\pi(m)$ uses $m\bmod d$. With the diagonal restored the difference from $\|B_0\|^2$ is the centered inner product sum times $d$. Its absolute value is at most the preceding centered square by Cauchy, **simultaneously for all permutations**. The diagonal costs at most $d\sum_m\|Z_m\|^2\ll X^{.990+o(1)}$. Consequently
$$
 \mathbb E_{q,r}\max_\pi\big|J_d(\pi)-\|B_0\|^2\big|
            \ll X^{.9905+o(1)} ,
$$
which gives (105) by averaging the identity permutation. On the central edge even the following is equivalent to (103b)'s target:
$$
   \exists K>0:\quad
   \Pr_{q,r}\!\left(\min_\pi J_{qr}(\pi)\le K X^{.9935}\right)\ge1/2
                   \quad\text{on all sufficiently large shells}.       \tag{105b}
$$
Indeed Markov gives simultaneous error at most $X^{.992}$ with probability tending to one; the median event must intersect that event. A favorable permutation is allowed **after** seeing $q,r$ and the full composite data. No such upper has been proved. The implication remains for many starts in the first $X^{.24}$ integers after most squares, not for the squares themselves.

## C2. Every long subinterval has few nonzero repriced bills

Use [C120](pass-120.md)'s **replacement** with $\lambda=X^{-.00002}$, uncensored starts, $M=\lceil X^{.52501}\rceil$, $2M<k\le2.1M$, $P=n+k$, $Q=n+k^2$ and true log-prime $g$; write $L=\log X$. Keep [C115](pass-115.md)'s certified family with the extra balance for $x'$ required in C120. For each fixed $A>0$, in **every** interval of $H\ge X^{.85315}$ consecutive starts in $(X,2X]$, outside $O_A(HL^{-A})$ starts,
$$
 \boxed{\displaystyle
     \#\{k:P,Q\text{ both prime}\}\gg_A \frac{M}{L^2\log L},
     \qquad S'_n\le -c_A \frac{M}{L\log L}.}            \tag{105}
$$
On every such good row the actual summand of $\mathcal W'_{\rm s}$ is zero on **every** member. This first localization uses the same preprint and ineffective Siegel input as [C117](pass-117.md). Compare [B120 (A)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/05a7b4047c0a583f6bcd67e9ef18a8044d660669/research/pointwise-sieve/pass-120.md)'s stronger power saving on the full shell; its unspecified saving does not supply this uniform interval length. Neither estimate controls an individual exceptional start.

Here are details of the change to C117 (98a). Translate the interval to $1\le n-n_0\le H$, and use arbitrary one-bounded linear coefficients. For fixed $J>A+10$ keep $w=L^B$, $B=B(J)$ sufficiently large, and take offset slabs $k=k_0+t$, $1\le t\le K=\lfloor X^{.328135}\rfloor$. The last incomplete slab costs $O(HKL)$ trivially. The quadratic argument relative to $n_0+k_0^2$ is now in $[1,2H]$ since $MK=o(H)$. C117's two Cauchy steps, with $\delta=L^{-J-3}$ and $R=\lfloor K\delta^{100}\rfloor$, apply on support of length $O(H)$: the linear argument relative to $n_0+k_0$ is in $[1,2H]$ too. A slab correlation of size $\ge\delta H$ for the $t$-average with normalized discrepancy $h=(\Lambda-\Lambda_w)/(10L)$ translated by $n_0+k_0^2$ would give
$$
 \mathbb E_{u,v\in[-R,R]}
 \|h\|_{2(u+v)[\pm R],\,2v[\pm R],\,2u[\pm R]}^8
          \gg \delta^{O(1)} H .
$$
All constants produced by the two differences may be absorbed into translates within $O(H)$; the $2k_0$ coefficient is no longer a slope.

Use [Kravitz–Kuca–Leng, Theorem 1.10](https://arxiv.org/pdf/2407.08636v3#page=7) with **degree one**, $r=2,s=3$, not degree two. For precision take $u=h_1,\ v=h_1+h_2$, extend both parameter ranges to $[-2R,2R]$ and the three direction intervals to $[\pm2R]$, losing at most a constant by nonnegativity and enlargement (their Lemma 3.5(iv)). Every slope in these variables has a nonzero $h_1$ coefficient. Thus $(2R)^2\cdot4\ll H$ is the required size condition; a cubic restriction on $R$ would not fit. Each output direction contains a fixed nonzero multiple of $[\pm(2R)^2]$ and otherwise only a bounded number of such summands. In particular its difference law has nonnegative Fourier transform of integral $O(R^{-2})$ and support $O(R^2)$.

Take $h$ supported on full consecutive blocks of length $D'=(2R)^2$ covering $[1,2H]$, as in (98a). At the true output scale $Y_0\asymp M^2$, we have $D'=X^{.65627+o(1)}\ge Y_0^{5/8+.000001}$ since $1.05002(5/8+.000001)<.65627$. Hence [Teräväinen v2, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2) and C117's removal of the level-$w$ correction give arbitrary inverse-log uniformity for the resulting fixed Gowers degree on each block by choosing $B$ sufficiently large. The block decomposition and Fourier inversion of the difference laws in (98a) cost $O(H/D')$ block choices and one $O(1/D')$ per direction. This contradicts the concatenated lower, proving (98a) with $H$ in place of the outer length $X$.

Use actual linear primes and the **unchanged** pointwise wheel lower in (98). Per start, at most $X^{o(1)}$ square outputs occur by $(\sqrt Q-k)(\sqrt Q+k)=n$, and $O(M^{2/3}L)$ higher prime powers by size alone. These errors, the model error $O(M/L^4)$ off the stated exceptions by Markov, and the total price $\le\lambda M$ all fit below the positive model mass $\gg_B M/(L\log L)$. Genuine hits are candidates. This proves (106); the strict margin divided by $64\lceil X^{.02485}\rceil$ dominates the $L^2\sqrt N$ role errors in (94b), so every training positive part vanishes. No rows are dropped from the open fourth-moment target.

**Mutual checks.** C2 checked the Gram bandwidth, scalar large sieve, prime pool exponents, diagonal and simultaneous permutation error. C1 checked the two Cauchy steps, linear reparametrization and KKL ranges, output block size, short-interval uniformity and prime-power removal. These are internal deductions.

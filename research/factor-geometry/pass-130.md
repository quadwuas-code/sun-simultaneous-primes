# C130: One parity coefficient and joint local Gaussian laws on actual hits

**55/100 (+0).** The near-square test can use one parity sign instead of a sum over factorizations of different kinds. On the long window the genuine hits obey a joint normal law for prime-factor counts in any fixed list of additional linear expressions, outside an arbitrarily small share of starts in every sufficiently long interval. Neither the signed lower nor the unrestricted repriced fourth bound is established.

## C1. A canonical product coefficient with just one parity sign

Keep [C125 (113b)](pass-125.md)'s original operator $C$, prime field size, nonzero slope and multiplicity rule. Here is an equivalent test with a **new eligible list**. There is no choice of identity boxes, no smooth dyadic partition and no sum of competing coefficients at the same ordered pair. The only arithmetic sign in the new product coefficient is the parity of the number of prime factors of $a$. The kernel remains signed.

Set $D=X^{.21}$, $L=\log X$, $w(j)=v(j/X)\log j$, $\chi(j)=\mu^2(j)1_{P^-(j)>L^{18}}$. Use [C123](pass-123.md)'s $c_m$ at stopping level $X^{.19}$. The eligible triples of positive integers obey
$$
 \begin{gathered}
 X<m,ab<5X,\qquad |m-ab|\le X^{.7405},\qquad
 c_m w(ab)\ne0,\qquad \chi(mab)=1,\\
 p=P^-(ab),\qquad p\mid a,\qquad a/p\le D<a,\qquad b>1.
 \end{gathered}
$$
The flag forces all three entries squarefree, pairwise coprime and free of primes through $L^{18}$. Draw a uniform prime $d\in(X^{.7934},2X^{.7934}]$, independent uniform residues $i,j$ and uniform **nonzero** slope $t\bmod d$ conditional on $d$. Keep $m\equiv i,\ a+tb\equiv j\bmod d$. At each nonempty row choose one pair uniformly, pairwise independently between rows conditional on the draw. Let $r_m$ be the row size on **this list before that choice**, and put
$$
  Y_{\rm par}=\sum_{\rm chosen} r_m c_m\,\mu(a)w(ab)\, C_{m,ab}.
$$
Then on every sufficiently large shell
$$
 \boxed{\displaystyle
   \text{C125 (113b)}\quad\Longleftrightarrow\quad
   \exists K>0:\quad \Pr\{Y_{\rm par}\ge-KX^{-.5933}\ \text{and at most }
                      X^{.154}\text{ records used}\}\ge\tfrac12 .}       \tag{123}
$$
The proof compares the two signed sums, not their individual records. In contrast to C129 the list changes **before** the draw. Each coordinate separately still has no reuse.

### An exact crossing of the divisor cutoff

For squarefree composite $j$ and $p=P^-(j)$ pair divisors $e\mid j/p$ with $pe$. The two signs cancel in the partial divisor sum unless $e\le D<pe$. Hence
$$
           -\sum_{\substack{e\mid j\\ e\le D}}\mu(e)
             =\sum_{\substack{ab=j,\ p\mid a\\a/p\le D<a}}\mu(a).
$$
Here $a=pe$ and $\mu(a)=-\mu(e)$. On our support $b>1$ is automatic for composite $j$: if $p\le D$ then $a\le D^2$, and otherwise $e=1$ so $a=p\le\sqrt{5X}$. In both cases $b<5X^{.79}$, so $a,b<d$ for large $X$. Thus [C124](pass-124.md)'s nonzero-slope argument still prevents repeated factors in either coordinate, using the unchanged bandwidth. We impose $b>1$ explicitly to exclude prime $j$.

### Enlarged sieve budget without changing the output operator

Use $u_m=\chi(m)c_m$ and let $z_j$ denote the sum of the new ordered product coefficients at $j$, including $\chi(j)$ but no condition involving $m$. As vectors in physical coordinates, writing $B$ for C120's prime vector, we have
$$
 (z-B)_j=-w(j)\chi(j)\sum_{\substack{e\mid j\\e\le D}}\mu(e),\qquad
 (u+B)_j=w(j)\chi(j)\sum_{\substack{e\mid j\\e\in\mathcal D_+}}\mu(e).
$$
The first also holds on primes since $z$ vanishes there, and the second is [C114](pass-114.md)'s stopping identity at level $X^{.19}$ since $\chi$ absorbs the original presieve.

In [C129 (121a)](pass-129.md) use the atoms $p$ through $L^{18}$ and $p^2$ thereafter, truncating products at $X^{.1245}$ with Rankin exponent $.054$. The log of the small-prime product is $O(L^{.972})$ and the squared-prime product converges. This leaves at most $X^{1-.1245(.054)+o(1)}=X^{.993277+o(1)}$ exceptional integers. Put $A=X^{.0132}$. For either difference vector $G=z-B$ or $u+B$ we claim
$$
       \sum_{e\le A}\|R(G1_{e\mid\cdot})\|^2
                     \ll X^{.993277+o(1)} .                             \tag{123a}
$$
The truncation costs this much in summed squared norm by divisors. The truncated smooth vectors use lcms of size at most $X^{.21+.1245+.0132}=X^{.3477}$, with divisor-bounded multiplicity. Apply [C127](pass-127.md)'s simultaneous version of [C123 (109a)](pass-123.md): each modulus on restriction to $e$ remains a multiple of $e$, so the squared amplitudes summed over $e$ at center denominator $q$ are bounded by
$X^{2+o(1)}\sum_e [q,e]^{-2}\ll X^{2+o(1)}/q^2$.
The summed physical energy before applying $R$ is $\ll X^{1+o(1)}$. Thus both discarded-center and retained-arc estimates apply with the same $X^{.988+o(1)}$ total cost.

### Return to the median

At $e=1$ use (123a) and Young. For $2\le e\le A$ the prime term vanishes on multiples of $e$; (123a) and Cauchy pay the entire short Möbius correction enforcing $(m,ab)=1$. For $e>A$ use C129's $X^{.9934+o(1)}$ summed squared norm estimate on each slot over squarefree dilates. Since $\chi(mab)=\chi(m)\chi(ab)1_{(m,ab)=1}$, the full eligible signed sum $S_{\rm par}$ therefore satisfies
$$
   |S_{\rm par}+\|RB\|^2|
       \le\epsilon\|RB\|^2+O_\epsilon(X^{.9934+o(1)}).
$$
All ordered coefficients are divisor bounded with at most divisor multiplicity for each product. The signed marginal bounds of C124 (111a) apply by the same coprime inversion. With the original $C$, [C125 (113)](pass-125.md) gives squared-entry budget $X^{.400+o(1)}$. The bandwidth still allows at most $X^{.7405+o(1)}$ pairs per row before congruences; given one survives, any other has probability at most $1/(d-1)$ to share its line. Thus C125's two variance bounds give
$\mathbb E|d^2Y_{\rm par}-S_{\rm par}|^2\ll X^{1.9868+o(1)}$
and the expected count is $\ll X^{.1537+o(1)}$. The same median proof yields (123). Neither this parity-weighted lower nor the original sign is established. The geometric consequence would concern the first neighborhoods after most squares, not the square centers.

## C2. Local joint Gaussian statistics on the genuine hits

Use [C129 (122)](pass-129.md)'s $M,V,L,I,\mathcal C$ and assume the set $\mathcal D=\mathcal C\setminus\{0,1\}$ is nonempty. Write $\ell=\log L$, and let $\omega$ count **distinct** prime factors. On a uniformly chosen **actual** hit $k\in V$ in row $n$, put
$$
                Z_c(k)=\frac{\omega(n+ck)-\ell}{\sqrt\ell},
                            \qquad c\in\mathcal D .
$$
For every fixed $\delta,\eta>0$ and integer $J\ge1$ there is a constant $C=C(\mathcal C,\delta,\eta,J)$ such that in **every** interval of $H\ge C M L$ consecutive starts inside the shell, all but $\delta H$ starts have $\gg_\delta M/L^2$ hits and
$$
 \boxed{\displaystyle
   \sup_{\mathbf x\in\mathbb R^{\mathcal D}}
       \left|\Pr_{\rm hit}\{Z_c\le x_c\ \forall c\}
                        -\prod_{c\in\mathcal D}\Phi_{\rm normal}(x_c)\right|
       \le\eta .}                                                       \tag{124}
$$
On the same starts every mixed moment of total degree at most $J$ differs by at most $\eta$ from that of independent standard normals. The limit is not asserted on individual exceptional starts. The proof below works on every sequence with $H/(ML)\to\infty$, enough as in [C128](pass-128.md).

This gives a **local** and joint form of the reflected distribution in [A125 (3)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c178d6a4e10a27ce5484998336b2ec3f41d87a09/research/almost-all/pass-125.md) when $-1\in\mathcal D$. Its column count $\omega_0(k)$ may replace $\omega(n-k)$: a hit cannot have a divisor prime of $n-k$ dividing $2n(n+1)$, since that would divide the larger prime $P$ or $Q$, and primes above $M^{.001}$ add only $O(1)$. This does not give A125's full-shell power exception or its quantitative mean error, nor the shorter-window law of [B125](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f269be7fd4f6369e7c3f45e548a2538839a39ee3/research/pointwise-sieve/pass-125.md).

### A centered indicator has small local cube norms

For fixed real $x$ let $b(m)=1_{(\omega(m)-\ell)/\sqrt\ell\le x}-\Phi_{\rm normal}(x)$. For each fixed $s\ge2$ and interval $J_0\subset[X/2,3X]$ of length comparable to $M$,
$$
                        \|b1_{J_0}\|_{U^s(\mathbb Z)}^{2^s}=o(M^{s+1})
                                                                         \tag{124a}
$$
uniformly. Indeed sample the integer cube vertices $m_{\mathbf e}=a+\mathbf e\cdot\mathbf h$, $\mathbf e\in\{0,1\}^s$, uniformly over tuples with all vertices in $J_0$. There are $\asymp_s M^{s+1}$ tuples up to the fixed length constants. Their normalized counts have joint independent standard normal limits, as follows.

To check mixed moments through degree $j\ge1$, first keep primes through $z=M^{1/(8j)}$. For each product of up to $2j$ prime-divisibility indicators replace the tuple by uniform residues modulo their product of distinct primes $d\le M^{1/4}$. The error is $O_s(d/M)$ by tiling the bounded polytope by boxes of side $d$ and counting its boundary boxes. Summing over the prime indices costs at most $O_{s,j}(M^{-1/2})$ before harmless centering powers of $\ell$. Under CRT the vectors from different primes are independent. For one prime every vertex has mean $1/p$ and every distinct pair of vertices has independent flags, because their rows $(1,\mathbf e)$ have rank two modulo every prime. All joint cumulants at any fixed positive order are $O_{s,j}(1/p)$ by the moment formula. Thus the means and diagonal variances are $\ell+O_j(1)$ by Mertens, the off-diagonal covariances are zero and all normalized cumulants above order two tend to zero. This proves the required moment convergence for the truncated counts. The omitted primes add $O_j(1)$ per vertex, so the bounded moments through degree $2j$ also justify their removal at degree $j$. The Gaussian law is moment determinate. The product of centered indicators therefore has limiting mean zero, giving (124a).

### Keep the actual linear prime on each fixed wheel

Take a product of one-bounded functions $h_c(n+ck)$ for $c\ne1$, with $h_0$ supported on $I$. Suppose one $h_{c_0}$, $c_0\in\mathcal D$, is the centered indicator just considered. We claim that for **fixed** $v$,
$$
  \frac1{HM}\sum_{n\in I,\ k\in V}\Theta(n+k)\Lambda_v(n+k^2)
                          \prod_{c\ne1} h_c(n+ck)=o_v(1)                 \tag{124b}
$$
uniformly in the other inputs. Expand the fixed periodic wheel in characters of $(n,k)$; each phase separates into one on $n$ and one on $P=n+k$. Absorb the first into $h_0$. Write
$$
                   D(P)=M^{-1}\sum_{k\in V}
                                 \prod_{c\ne1}h_c(P+(c-1)k).
$$
We have $H^{-1}\sum_{P\in n_0+\mathcal P}|D(P)|^2=o(1)$. Indeed $|D|\le1$, and the first absolute moment is controlled by testing against any bounded input at $P$. Split $I$ into length-$M$ blocks, padding with zero. On each block the affine inputs can be restricted to length $O_{\mathcal C}(M)$ intervals. If a block contributed $\gg M^2$ in modulus, [KKL Lemma 4.4](https://arxiv.org/pdf/2407.08636v3#page=27) as in C129 would give a box power $\gg M$ for the centered slot with the $r-1$ directions $(c_0-c)[\pm D_1]$, $c\ne c_0$, $D_1\asymp M$ sufficiently small. These are nonzero fixed multiples. Each difference law has nonnegative Fourier transform of integral $O(1/M)$, so [C122](pass-122.md)'s Fourier argument bounds this by $O_{\mathcal C}(M^{-(r-1)})$ times the order-$(r-1)$ cube power on a containing interval of length comparable to $M$, contradicting (124a). One may leave the centered slot uncut on that containing interval since the zero-extended row factor already enforces the block.

For $\tau=\nu-\Lambda_w$ from [C123](pass-123.md), we also have
$$
               H^{-1}\sum_{P\in n_0+\mathcal P}\tau(P)|D(P)|^2
                           \ll_{\mathcal C} w^{-c'}+o_w(1)
$$
for some $c'>0$. The two long variables $k,k'$ give distinct slope vectors $(c-1,0),(0,c-1)$ for $c\ne1$, all different from zero. Apply the shear and Cauchy steps of [C128 (120a)](pass-128.md) with no short parameters, then C123's signed CRT bound. Weighted Cauchy using $\Theta\ll(1+\log w)\nu$ now bounds the square of each phase test by
$$
 (1+\log w)^{O_{\mathcal C}(1)}
        \left(H^{-1}\sum_P |D(P)|^2+w^{-c'}+o_w(1)\right)
$$
up to a fixed constant. Take $X$ large, then $w$ large with $v$ fixed. This proves (124b) without assuming linear-prime uniformity on the prescribed short interval.

Apply [C129 (122)](pass-129.md), then (124b) on each fixed wheel, to get the same vanishing with **both** prime weights. Expand any joint lower-orthant indicator minus its normal probability into products containing a centered slot. Taking $h_0$ to be the row signs gives absolute mean discrepancy $o(1)$ in units $M$ of log-weighted mass. On the rows of C128 the denominator is $\gg_\delta M$. Both prime logs have fixed relative variation $O(1/L)$ on the window. Markov and a finite normal-quantile grid, using monotonicity between grid points, prove (124), splitting the exceptional budget between the lower and the discrepancies.

### Uniform integrability on the same interval scale

Here is the extra bound needed to infer moments, which do not follow from distributional convergence alone. For any fixed $m\ge1$ and $c\in\mathcal D$,
$$
 \frac1{HM}\sum_{n\in I,\ k\in V}\Theta(P)\Theta(Q)
                |\omega(n+ck)-\ell|^{2m}\ll_{c,m}\ell^m .                \tag{124c}
$$
Use [C123](pass-123.md)'s positive upper $\nu(P)\nu(Q)$ with fixed $w$ and $z_*=X^{\rho/B}$, taking $\rho$ sufficiently small for $m$. Here is a conditional centering as in the [C125 handoff](handoff-125.md), extended with A2. For $p\le z_*$ let $I_p=1_{p\mid PQ}$ and put
$$
 r_p=\Pr_{n,k\bmod p}(n+ck\equiv0\bmod p\,\big|\,I_p=0),\qquad
 Z_p=(1-I_p)(1_{p\mid n+ck}-r_p),
$$
where the probability means conditioning on $I_p=0$ under independent uniform residues. Then $r_p=1/p+O_c(1/p^2)$: the intersections with the linear and quadratic forbidden classes have probability $O(1/p^2)$ outside the finitely many divisors of $c-1$. The conditioning is legal even at $2$ since $P=Q=0\bmod p$ has probability $2/p^2$ from $k=0,1$. On hits all $I_p=0$ and the omitted primes add $O_{m,c}(1)$, so
$$
                    \omega(n+ck)-\ell=\sum_{p\le z_*} Z_p+O_{m,c}(1)
$$
by Mertens. Thus majorize the weighted moment by a constant times $\nu(P)\nu(Q)(1+(\sum Z_p)^{2m})$.

Expand and take complete means. The CRT error is power small: at most $z_*^{2m}$ extra choices of prime indices and the same factor in the lcm bound, with the two original expansions costing at most $X^{16\rho}$ in each and both sides of length $\gg M$; choose $32\rho+4m\rho/B<.5$. In the complete mean condition on **both** divisibility flags of $P,Q$ at every prime. The positive upper depends only on these flags. The $Z_p$ are conditionally independent and centered, being zero on a forbidden prime and centered by $r_p$ otherwise. Each fixed absolute moment of integer order at least one is $O_c(1/p)$, absorbing the finitely many primes dividing $c-1$ into the constant. In the expansion of the conditional $2m$-th moment no singleton index survives, so it is $O_{c,m}(\ell^m)$ uniformly in the flags. The unconditioned complete mean of $\nu(P)\nu(Q)$ is bounded by C123's distinct-forms calculation. This proves (124c).

By Markov and the hit lower, outside another arbitrarily small fixed fraction of the interval the conditional $2m$-th moments of all $Z_c$ are bounded by a fixed constant. Choose $2m>J$. Truncate to a sufficiently large fixed cube using this bound, then approximate each of the finitely many moment functions there by a rectangular step function and use (124) at sufficiently fine tolerance. Split the exceptional budget accordingly. This proves the simultaneous moment assertion. The local law concerns only actual good rows: every other row is still present in the C120 fourth test.

**Mutual check.** C2 checked the divisor pairing, factor sizes, two filtered identities, sieve cutoff, summed restrictions and matching law. C1 checked the cube independence and CRT error, affine test, two-prime comparison, conditional centering and moment tails. A2 also checked the local law and supplied the conditional-centering suggestion for (124c). Both checks are internal.

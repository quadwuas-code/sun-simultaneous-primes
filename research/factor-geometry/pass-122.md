# C122: Coprime composite shifts and shorter uniformly covered intervals

**55/100 (+0).** The near-square signed test now retains only coprime pairs of composites. On the separate all-start problem, the repriced sparse bills vanish on almost all starts in every interval of length at least $X^{.65627}$, shortening the previous $.85315$ threshold. No estimate on an individual exceptional row follows.

## C1. Remove every shared factor from the signed chain

Use exactly [C120 (103b)](pass-120.md)'s $C_{mm'},R,B_0,b_m$ and [C121 (105)](pass-121.md)'s middle edge. If $U_i^\perp$ denotes the same sum as $U_i$ on **coprime** pairs of composites only, then
$$
  \boxed{\displaystyle
   U_{12}^\perp=\|B_0\|^2+O(X^{.99342+o(1)}),\qquad
   \sum_{i=0}^{24}(-1)^i U_i^\perp
          =\|B_0\|^2+O(X^{.99342+o(1)}).}                               \tag{107}
$$
In particular either one-sided $.9935$ upper on these sums is equivalent to the original (103b) upper. On the middle edge every retained $m'=m+qrt$ now satisfies $(mm',qrt)=1$. This is a signed removal, not an absolute bound on the pairs with a small common factor.

### Control all short common-divisor vectors

Write $Z_m=b_mR e_m$ and $B_d=\sum_{d\mid m}Z_m$. We prove
$$
                        \sum_{2\le d\le X^{.22}}\|B_d\|^2
                                 \ll X^{.99342+o(1)}.                    \tag{107a}
$$
Because $d>1$ is a proper divisor on this support, there is **no prime correction** in [C114](pass-114.md)'s expanded sieve here. In $b_m1_{d\mid m}$ replace $1_{P^-(m)>L^2}$ by [C115](pass-115.md)'s truncated presieve with $E=X^{.0132}$. Its exception count is
$$
 \ll X E^{-.499}\prod_{p\le L^2}(1+p^{-.501})\le X^{.9934132+o(1)},
$$
since $\sum_{j\le L^2}j^{-.501}\ll L^{.998}$. The errors remain within this squared-norm budget summed over $d$, by the divisor bound, Parseval and $\|R\|\ll X^{o(1)}$. The replacement coefficients also have total squared mass $\ll X^{1+o(1)}$ summed over $d,m$.

For a fixed $d$ the replacement is a signed combination of smooth multiples of moduli
$$
                [d,e,d_0]=dj,\qquad j\le J=X^{.2332},
$$
where $d_0\le X^{.220}$ is the C114 node and $e\le E$. Thus its Fourier transform $G_d$ is negligible to any power outside
$$
 \mathcal A_d=\bigcup_{j\le J}\bigcup_{a\bmod dj}
                  \{\xi:\|\xi-a/(dj)\|\le X^{-.9999}\} .
$$
Indeed [C112](pass-112.md)'s smooth-multiples estimate applies with $(X/(dj))\|dj\xi\|\ge X^{.0001}$ outside, and polynomially many terms. We can use $\phi$ in place of $\phi_0$ at the same negligible cost by C120.

### Restricted-arc mass for a whole family of denominators sharing $d$

For one original offset block $j_0$ let
$$
 W(p)=\sum_s\Phi((p-s^2-u_{j_0})/h-3/2),\qquad
 A(\xi)=\sum_{p\in\mathbb Z}a_p\sqrt{W(p)}e(p\xi).
$$
The indices $p$ here are all integers, not just primes. By the decay of [C101](pass-101.md)'s $\Phi$,
$$
 \sup_p W(p)\ll1,\qquad
 \sup_{a\bmod d}\sum_{p\equiv a\bmod d}W(p)\ll Hh/d ,
$$
by spacing of squares and $d\le X^{.22}<h$. We claim
$$
                   \int_{\mathcal A_d}|A|^2
                      \ll X^{-.0267+o(1)}\sum_p|a_p|^2 .                \tag{107b}
$$
Truncate at $|p|\le X^3$ first; the omitted supremum of $W$ is $O(Hh^2/X^6)$, so Parseval pays this error. At a fixed displacement $\beta$ from each rational center sum the squared amplitudes over all centers, retaining unreduced fractions and repetitions. By orthogonality the matrix before the two factors $\sqrt W$ has entries of magnitude
$$
                 \sum_{j\le J} dj\,1_{dj\mid p-p'} .
$$
On the off-diagonal this is at most $dJ X^{o(1)}1_{d\mid p-p'}$ by divisors. On the diagonal it is $O(dJ^2)$. Thus the weighted matrix has norm
$\ll X^{o(1)}(JHh+dJ^2)$: on each residue use Cauchy against $\sqrt W$ separately, or the rank-one majorant there. Integrating over the displacement proves (107b), since $.2332+.5+.24-.9999=-.0267$ and $.22+2(.2332)<.74$.

On the support of $\phi$ we have $\sum_j|K_j|^2\ll H L^2$ by [C095 (53b)](pass-095.md): off center use that estimate, and at a centered assignment the denominator must exceed $X^{.24}$, so completion gives $O(\sqrt h L)$ per block. For $f=1_{\mathcal A_d}\phi G_d$, dualize [C101](pass-101.md)'s positive quadratic form against the $A$ above, with independent coefficients on each block and total squared mass one. By (107b) and Cauchy in frequency and block,
$$
 \langle T_0 f,f\rangle\ll X^{.4733+o(1)}\|f\|_2^2,\qquad
 X^{-1.44}\langle T_0^3 f,f\rangle
        \ll X^{-.0067+o(1)}\|f\|_2^2
$$
using $\|T_0\|\ll X^{.48+o(1)}$ and positivity. Sum over $d$ and restore the presieve error to get (107a).

### Invert by the gcd, keeping the same physical shifts

For each $2\le d\le X^{.22}$ apply C121's central-edge proof to $Z_m1_{d\mid m}$, and C120's alternating-chain proof to the same vectors. Each error is $O(X^{.52+o(1)}\sum_{d\mid m}\|Z_m\|^2)$: all internal nodes still telescope in the latter calculation. Summing these errors costs at most $X^{.990+o(1)}$ by divisors and the trace. Thus all short $d>1$ terms in Möbius inversion fit (107a), even with arbitrary bounded coefficients in place of $\mu(d)$.

For $d>X^{.22}$, at each fixed $m,d\mid m$, there are at most $2X^{.7405}/d$ distinct partners $m'\ne m$ divisible by $d$ in the bandwidth. The multiplicity on each edge, including its normalization, is $X^{o(1)}$ by divisors of $|m'-m|$. Use $2|\langle Z_m,Z_{m'}\rangle|\le\|Z_m\|^2+\|Z_{m'}\|^2$ and sum over $d\mid m$ at cost $X^{o(1)}$. This costs at most $X^{.7405-.22+.470+o(1)}$, now absolutely. The $d=1$ terms are C121 and C120 themselves. This proves (107) with the stated margin; the coprime signed upper itself is still open.

## C2. Keep full differencing shifts before localizing the output

The whole conclusion [C121 (106)](pass-121.md), including vanishing of the **repriced** sparse bills on the good starts, holds in every interval of
$$
                    \boxed{H\ge X^{.65627}}                              \tag{108}
$$
consecutive starts in $(X,2X]$. This uses the same ineffective input, [Teräväinen v2, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2). The point is to retain $M$-scale slopes, rather than $(H/M)$-scale slopes, when testing a function on an $H$-scale interval. The resulting short directions cannot use [KKL](https://arxiv.org/pdf/2407.08636v3#page=13)'s Theorem 1.10 directly with the parameter side longer than the shift side; use their Corollary 2.1 instead.

### The dual box on one interval

Let $n=n_0+a$ with $a\in[H]$, $V=(2M,2.1M]$ as before. For arbitrary one-bounded $f,g$ supported on $[H]$ and $\mathcal P=[1,H+3M]$ respectively, suppose
$$
  \left|\sum_{a,\ k\in V} f(a)g(a+k) b(n_0+a+k^2)\right|
                      \ge \delta HM,\qquad \delta=L^{-J-3},
$$
where $a$ ranges over the integers and $b$ is any one-bounded function; later take $b=(\Lambda-\Lambda_w)/(10L)$ on the range in question. Cauchy in $a$ and enlargement to all integers on the square, then $p=a+k,\ k'=k+u$, give
$$
 \left|\sum_{|u|\le M,p\in\mathcal P}
  g(p)\overline{g(p+u)}
  \sum_{k,k+u\in V} b(n_0+p+d_k)
       \overline{b(n_0+p+d_k+2uk+u^2)}\right|\ge\delta^2 HM^2,
 \qquad d_k=k^2-k.
$$
Cauchy in $u,p$ and opening with $k'=k+v$ gives an absolute sum $\gg\delta^4 HM^3$ over $|u|,|v|\le M$, $p\in\mathcal P$ and $k,k+u,k+v,k+u+v\in V$. Its four arguments, with the middle two conjugated, are
$$
 y=n_0+p+d_k,\quad y+2uk+u^2,\quad y+2vk+v^2-v,\quad
 y+2(u+v)k+(u+v)^2-v .
$$

Only now split $k$ into slabs of length $K=\lfloor\delta^{10}H/M\rfloor$. For each $u,v$ discard the at most two partial end slabs at cost $O(HK)$, negligible since $H/M^2\ll X^{-.05002}$. Drop coincident slopes at relative cost $O(1/M)$. In a full slab $k=k_0+t$, $1\le t\le K$, replace the interval in $y$ by $I=n_0+d_{k_0}+\mathcal P$ at cost $O(MK)$ positions per $k$, also negligible. Hence for some fixed slab, a proportion $\gg\delta^4$ of all $(u,v)$ give absolute correlation $\gg\delta^4 H$ summing over $y$ and **averaging** over $t$. All use the same base function $b1_I$.

Apply KKL Lemma 4.4 with $D_1=\lfloor\delta^{100}K\rfloor$ as the small parameter. Shift the origin of $y$ by the first nonzero slope times $t$ to make **that** function the zero-slope slot and $b1_I$ a nonzero-slope target. Constants may be absorbed into the other three functions for each $(u,v)$; cut them to the necessary translates of an interval of length $O(H)$ since $MK\le H$. Thus a common translation puts the supports in $[1,O(H)]$. The resulting three target differences are $2u,2v,2(u+v)$ up to signs. By nonnegativity this proves
$$
  \mathbb E_{u,v\in[-M,M]}
   \|b1_I\|_{2u[\pm D_1],\,2v[\pm D_1],\,2(u+v)[\pm D_1]}^8
                 \gg\delta^{O(1)}H .
$$

### Flatten the sums of directions, not individual directions

Apply KKL Corollary 2.1 with eight summands, three directions, dimension one, fixed support ratio. The resulting average of unnormalized box powers is $\gg\delta^{C}H$ for some fixed $C$. There are a bounded number of directions, each a sum of eight independent-index multisets $2a_i[\pm D_1]$, where all $a_i$ in this direction are independent copies of $u$, $v$ or $u+v$. Directions may share indices.

For any such sum let $\nu$ be the difference law, conditional on the indices. We have
$$
                 \mathbb E\nu(0)\ll D_1^{-8}+(MD_1)^{-1}
                                      \ll \delta^{-O(1)}/H .
$$
Indeed draw independent differences $h_i$ of uniform elements of $[\pm D_1]$. For a nonzero vector $h$, put $Q=\max|h_i|$, $e=\gcd(h_i)$. The probability that $\sum a_i h_i=0$ is $\ll e/(MQ)$. Keep an index of maximum modulus for last. The other seven variables modulo $Q$ have atom bounds $O(1/Q)$ since $Q\le 2D_1\ll M$. The prescribed congruence therefore costs $O(e/Q)$ by the image of the homomorphism; the last exact value costs $O(1/M)$. For $Q\asymp W$ the sum of $e/Q$ over vectors is $\ll W^7$ by summing $j(W/j)^8/W$ over possible common divisors $j\le2W$. Each vector has mass $O(D_1^{-8})$. The zero vector gives the first term. Finally $(H/M)^8\gg H$ in (108).

Discard tuples on which any $\nu(0)$ exceeds $\delta^{-C'}/H$ for a sufficiently large fixed $C'$; Markov and the trivial $O(H)$ bound on each normalized-shift box preserve half the lower. For every other tuple expand each shift law by Fourier inversion. The transforms are nonnegative and have integrals $\nu(0)$. Each shift phase is a product of two vertex modulations, so Gowers Cauchy-Schwarz bounds the cube by
$$
              (\delta^{-C'}/H)^s\,\|b1_I\|_{U^s(\mathbb Z)}^{2^s}
$$
for a fixed $s\ge3$. The interval $I$ is at scale $M^2$ and length $H+3M\ge X^{.65627}$, within the range checked in C121. Its normalized $U^s$ discrepancy for the stated prime input is $\ll_E L^{-E}$ for arbitrary fixed $E$ by increasing the fixed power in $w=L^B$. This contradicts the lower. Now the same actual linear-prime lower, prime-power removal, role errors and Markov argument as in C121 apply. This is a local exceptional-set estimate, not an upper at singleton scale.

**Mutual checks.** C2 checked the divisor-restricted sieve, orthogonality on the short arcs, dual quadratic form, exponent margins and the large-divisor tail. C1 checked the two Cauchy steps, full slopes, support localization, KKL concatenation, eight-index flattening and prime uniformity range. These are internal deductions, not external certification.

# A120: The unweighted square deficit and a pointwise reflected comparison

## A1. Test the diagonal with one unweighted population of actual double composites

Return to the **original** [A115](pass-115.md) square box, uniform tiles and $B=10000$. On each tile let $N$ be the number of positions in the box at which
$$
   P,Q\ \text{are both composite},\qquad P^-(P)\ge Y^{.0725},\quad P^-(Q)\ge Y^{.0535}.
$$
No squarefree or order restrictions, isolation, auxiliary starts, prime-bearing observations or divisor weights. Put
$$
   c=N/B,\quad D=64.0339,\qquad
   K_{\rm cc}=\frac{\mathbb E(640339-N)_+^2}{\mathbb E N}.
$$
Here $640339=BD$ is the independent rough-products benchmark rounded down, **not** the actual mean; the denominator is exactly the pooled diagonal of the unit counts. This changes the statistic from [A116](pass-116.md), not just its threshold.

For $x$ the genuine pair mass of this same square box,
$$
   \boxed{62.93970-o(1)\le\mathbb E c-x\le63.12728+o(1).}               \tag{1}
$$
Thus a simple unweighted sufficient test is $\liminf\mathbb E c\ge63.23$, giving $\liminf x>.1027$. As a **stronger** test, $\limsup\mathbb E(640339-N)_+\le8000$ gives $\liminf x>.1066$. Here are separate quadratic tests:
$$
 \begin{array}{c|rrrr}
   \limsup K_{\rm cc}\le &2&50&100&130\\\hline
   \text{then }\liminf x> &.7935&.3432&.1113&.00070
 \end{array}
$$
Indeed if $x$ tends to a limit at most $z$ with $63.12728+z<D$, Jensen and (1) force a ratio at least $B(D-63.12728-z)^2/(63.12728+z)$ in the limit inferior. In particular $x\to0$ forces $\liminf K_{\rm cc}>130.20$. Neither a sufficient mean nor deficit bound is proved. A zero-hit scenario is compatible with the actual mean lying within two percent of the benchmark. This is a calibration, not a claim of closeness to a proof.

### Bracket the three margins in the same units

Write $a=.0725,b=.0535$. In the same units let $G$ count both rough values without compositeness, $e$ prime $P$ and rough $Q$, $f$ prime $Q$ and rough $P$. Then $\mathbb E c-x=G-e-f+o(1)$ by exact inclusion-exclusion: as in [A109](pass-109.md), the uniform number of tiles is $(1+o(1))\mathcal N/(BL^2)$ and $\log P,\log Q=L+O(1)$. The gross upper below ensures bounded masses.

* Use A109's single-position sieve with floors $a,b$ and levels $.443,.3335$ respectively, since $1.5(.443)+.3335=.998<1$. If $p,P_+$ are the linear lower and upper prices and $q,Q_+$ the corresponding norm prices, $G$ lies between $pQ_++P_+q-P_+Q_+$ and $P_+Q_+$ up to $o(1)$.
* Use [A067 (2)](pass-067.md)'s genuine linear prime distribution at level $.2499$ for $e$, and [A066 (2)](pass-066.md)'s genuine norm prime distribution at level $.333$ for $f$. The conditional one-side probabilities are respectively $g_*$ and $b(\ell)$ from those files. The common numerator of each local survival factor counts joint units, so the first product includes the local factor $F_1$ and the second includes $F_1/(4/\pi)$ canceled by the norm-prime density $4/\pi$. Thus use the same normalized linear sieve prices for $e$ at floor $b$ and $f$ at floor $a$, with no tilewise distribution claimed.

Outward replay: take [A100](pass-100.md)'s rational $lo,hi$ enclosing $e^{-\gamma_{\rm E}}$; then [A095](pass-095.md)'s $N=200000,S=10^{12},l,H,up$ through $7N$ (here $N$ is the mesh).

~~~python
from fractions import Fraction as F
a,b,t,u=14500,10700,88600,66700
def UK(r,z):return F(2*N*H[up(r*N,z)],r*S)
def LK(r,z):return F(2*N*l[r*N//z],r*S)
P,Q=UK(t,a),UK(u,b)
p,q=LK(t,a),LK(u,b)
e,f=LK(49980,b),LK(66600,a)
E,F0=UK(49980,b),UK(66600,a)
K=P*Q-e-f
k=p*Q+P*q-P*Q-E-F0
def vol(x):return (x*N/a-1)*(x*N/b-1)
assert 3*t+2*u<2*N
assert F('62.93970')<k<K<F('63.12728')
assert F('64.0339')<vol(lo)<vol(hi)<F('64.0340')
m=F('63.12728')
D=F('64.0339')
for j,z in [(2,'.7935'),(50,'.3432'),(100,'.1113'),(130,'.00070')]:
 z=F(z)
 assert m+z<D and 10000*(D-m-z)**2>j*(m+z)
assert 10000*(D-m)**2>F('130.20')*m
~~~

## A2. A reflected comparison on every start, no split-prime hypothesis

Change windows. Let $n$ be **any** sufficiently large integer, $L=\log n$, and $I=(a,a+h]$ an interval of consecutive offsets with integer endpoints, $0\le a<a+h<n$ and $h\ge n^{7/12+\epsilon}$, $0<\epsilon<1/12$ fixed. Write $P=n+k$, $Q=n+k^2$, $C(k)=1_{\{P,Q\ {\rm both\ composite}\}}$, and $N(I)$ for the number of genuine pairs. Negative offsets are only auxiliary as in [A119 A2](pass-119.md). Define
$$
 D_0=n^{.03},\quad R=n^{.015},\quad Z=n^{.0015},\quad
 U=\frac h{L^2}\prod_{p\le Z}\frac{1-\nu_p/p}{(1-1/p)^2},
 \qquad \nu_p=\#\{k\bmod p:p\mid PQ\}.
$$
This is a **finite** scale, $U\gg h/L^3$ by Mertens since $\nu_p\le3$ and $\nu_2=1,\nu_3\le2$. No uniform infinite-product estimate is used.

Trim $I$ to $I^\circ=\{k\in I:n-k>D_0\}$. For $1<d\le D_0$, $(d,2n(n+1))=1$, and any subinterval $J\subseteq I^\circ$ (integer endpoints in the same convention), set
$$
 B_d(J)=\frac1{\varphi(d)}\int_J\frac{dt}{\log(n+t)}
       -\sum_{\substack{k\in J\\ d\mid n-k}}\big[C(-k)-C(k)\big],
 \qquad H_d=\max_{J\subseteq I^\circ}|B_d(J)|.
$$
Thus the data are double-composite counts and an explicit integral. Each difference inside the sum is zero or one. In particular we can test the all-prime-modulus statistic
$$
 V=\sum_{\substack{p\le D_0\\p\nmid 2n(n+1)}} H_p .
$$
Uniformly for every such $n,I$, for every fixed $A>0$, we get
$$
 \boxed{N(I)-O_\epsilon(U\log L/L)\le V
 \le C_A\log L\cdot N(I)+O_{A,\epsilon}(h L^{-A}).}                 \tag{2}
$$
With **signed** coefficients $w_d$ specified below, $|w_d|\le\tau(d)^6$, the statistic $T=-\sum_{d>1}w_d H_d$ satisfies
$$
 \boxed{-O_{A,\epsilon}(h L^{-A})\le N(I)-T
                    \le O_\epsilon(U\log L/L).}                    \tag{3}
$$
One may also use $B_d(I^\circ)$ in place of any or all $H_d$. For any fixed $b>0$, **either** $V\ge U/L^b$ **or** $T\ge U/L^b$ would force a genuine pair for that start, for sufficiently large $n$, taking $A>b+4$. Neither lower is established. In particular this is not a test of individual rare hits at unit precision.

### Pay the remaining linear margin even for selected subintervals

For these $k$, $d\mid n-k$ makes $n-k$ composite. Hence $C(-k)-C(k)$ counts exactly prime $P$ with composite $Q$. Let $N_d(J)$ count genuine pairs there with $d\mid n-k$. We have
$$
 \sum_d\tau(d)^6\max_{J\subseteq I^\circ}|B_d(J)-N_d(J)|
          \ll_{A,\epsilon} h L^{-A},                                \tag{4}
$$
with the displayed restrictions on $d$. Indeed the discrepancy is just the integral minus the prime count for $P\equiv2n\bmod d$, a unit. Use [Timofeev, Theorem 1 and Corollary, pp. 317-318](https://doi.org/10.1070/IM1988v030n02ABEH001013), also summarized in [Koukoulopoulos (1.1)](https://arxiv.org/pdf/1405.6592#page=1). In Timofeev take $x=2n$, fixed exponent $y=x^{7/12+\epsilon/2}$ and $\delta=.001$; $yx^{-11/20-\delta}>D_0$. His sum over moduli of the maximum discrepancy for $\Lambda$ allows every left endpoint between $x/2$ and $x$ and lengths up to $y$, with error $O_{A,\epsilon}(y L^{-A})$. Split any longer interval into $\le1+h/y$ pieces. Removing prime powers costs $O(D_0\sqrt n L^2)$ in total, and partial summation on the same subintervals supplies the integral for ordinary primes. Cauchy inserts the divisor weights with arbitrary spare log powers: the individual discrepancy is $O(hL/d)$ trivially and $\sum_{d\le D_0}\tau(d)^{12}/d\ll L^{O(1)}$ by Euler products.

By positivity $\max_J |N_d(J)|=N_d(I^\circ)$. Thus (4) pays the replacement of $H_d$ by $N_d(I^\circ)$ even for all the signed coefficients at once. At prime moduli this makes $V$ an incidence count, counting each true pair at most $\omega(n-k)$ times, where $\omega$ counts distinct prime factors. For $\omega>c\log L$ we have $\omega\ll 2^\omega L^{-c(\log 2)/2}$ and $2^\omega\le\tau(n-k)$. In the mean, $\sum_{k\in I}\tau(n-k)\le2\sum_{j\le\sqrt n}(h/j+1)\ll hL$. Taking $c$ sufficiently large proves the upper in (2).

### Restrict a three-polynomial square to genuine pairs

For $p\le Z$ put $I_p=1_{p\mid PQ(n-k)}$ and let $g_p$ be its uniform probability modulo $p$. Here
$$
 p g_p=\nu_p+1_{p\nmid 2n(n+1)}
$$
because $k=n$ collides precisely when $p\mid 2n(n+1)$. In particular $g_p<1$, including at $3$ (the extra root there occurs only for $n\equiv1\bmod3$, when $\nu_3=1$). Use the square
$$
 W(k)=\left(\frac1G\sum_{j\le R}
     \prod_{p\mid j}\frac{g_p-I_p}{1-g_p}\right)^2,\qquad
 G=\sum_{j\le R}\prod_{p\mid j}\frac{g_p}{1-g_p},
$$
with squarefree indices on $p\le Z$. Its constant term in the indicators is one. **Define $w_d$** by expanding $W$ on genuine pairs: there $I_p=0$ for $p\mid 2n(n+1)$ and otherwise $I_p=1_{p\mid n-k}$. Thus
$$
 W(k)=1+\sum_{\substack{1<d\le D_0\\ (d,2n(n+1))=1}}
                  w_d 1_{d\mid n-k}\quad\text{on such pairs}.
$$
Combine repeated indicators idempotently. Before squaring, the absolute coefficient on any indicator product indexed by $j$ is at most $\prod_{p\mid j}(1-g_p)^{-1}\le5^{\omega(j)}$ as in A119. Thus after squaring, each prime can be in just one of the two factors or both, giving $\le(5+5+25)^{\omega(d)}\le\tau(d)^6$. The same bound holds before restricting to pairs.

Under independent uniform residues, orthogonality of the centered products gives $\mathbb E W=1/G$. The unrestricted product for $G$ has normalized mean log index $\sum_{p\le Z}g_p\log p\le(4+o(1))\log Z<(\log R)/2$, so $1/G\le2\prod_{p\le Z}(1-g_p)$. Transferring the unrestricted-in-$k$ square by CRT costs $O(D_0 n^{o(1)})$, since each modulus has at most $4^{\omega(d)}$ relevant classes. Therefore
$$
 \sum_{k\in I} W(k)
 \le 2h\prod_{p\le Z}(1-g_p)+O(D_0 n^{o(1)})
 \ll U\,\frac{1}{\log Z}\prod_{p\mid 2n(n+1)}(1-1/p)^{-1}
 \ll U\log L/L .
$$
For the middle bound each new root multiplies survival by at most $1-1/p$; for the last use Mertens through $L$ and the $O(L/\log L)$ prime divisors above $L$.

Now $N(I)-T$ is the number of trimmed pairs plus the sum of $W$ **on pairs in $I^\circ$**, up to (4). Nonnegativity and the last upper prove (3). Every untrimmed pair missed by all the prime moduli in (2) has $W=1$, so the same bound plus $O(D_0)$ trimmed positions proves the lower in (2). Unlike A119's sampled reflection, (2)-(3) have no exceptional starts; the longer length and the analytic linear margin are essential to this argument. The hard part remains separating the composite count from that margin, not recovering the margin.

**Mutual checks.** A2 checked the tile normalization, vector-sieve levels and signs, conditional local factors, rational replay and all Jensen thresholds. A1 checked the reflected identity, short-progression range and uniformity, restricted-square coefficients, CRT price, multiplicity and one-sided errors.

**Milestone 50/100 (+0).** The square test is an aggregate sufficient condition. The all-start comparison is a uniform reduction, not a lower bound for the observable. Neither forces simultaneous primes. Stop at 120 for council.

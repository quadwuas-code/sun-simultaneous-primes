# From a prime-pair average to a lower density of good rows

*Supporting note from the earlier Sun investigation. References to separate earlier work outside this selection are given as text.*

**Conditional on the aggregate input (A) below**, in every fixed macroscopic interval $aX<n\le bX$ with $1\le a<b\le2$, at least **10.4%** of the rows for all sufficiently large $X$ have the following properties together.

* Both $n$ and $n+1$ are composite.
* There are at least $0.0265 M_n$ offsets $1\le k<n$ with $n+k$ and $n+k^2$ prime.
* For some fixed $\eta_0>0$ independent of the row, the true signed discrepancy is below $0.085$ simultaneously for all $0<\eta\le\eta_0$.

This uses the earlier moment estimate for fixed divisor coefficients, not the zero-free input Z. The [aggregate derivation](moments.md) is a separate research argument relying on a recent preprint. We isolate it to make the dependence testable. These are density statements. They cannot exclude a single exceptional integer.

## 1. The input

Write $\mathbb E$ for the uniform average over the indicated integers. Let $P_n$ count the prime pairs with $1\le k<n$. The input needed here is just
$$
 \mathbb E\,\frac{P_n}{n}\ \ge\
 (1-o(1))\frac{\mathcal C}{2(\log X)^2},\qquad
 \mathcal C=\prod_\ell\left(1+\frac1{(\ell-1)^2}\right),       \tag{A}
$$
where $\ell$ runs over rational primes, including 2. A main term on fixed boxes in $(n/X,k/X)$ inside $a<n/X<b,\ 0<k<n$ with this density implies (A) by lower Riemann sums for $1/(n/X)$ and positivity. No individual-row distribution assumption about the prime pairs enters.

## 2. Averaging the local normalization

Set $z=n^{1/8}$, $W(z)=\prod_{\ell<z}(1-1/\ell)$. As in the [cutoff profile](../round3/profile.md), write $V_n(z)$ for the product of survival probabilities on reduced linear residues, $M_n=nV_n(z)/\log n$, and
$$
 C_n=\frac{V_n(z)}{W(z)}=\prod_{\ell<z}c_\ell(n),\qquad
 c_\ell(n)=\frac{1-\nu_n(\ell)/\ell}{(1-1/\ell)^2},\qquad
 Y_n=\frac{C_n}{\mathcal C}.
$$
Here $\nu_n(\ell)$ counts the roots of $(n+k)(n+k^2)$ modulo $\ell$. We have $c_2=2$. For odd $\ell$ the counts of $n\bmod\ell$ giving $\nu=1,2,3$ are $(\ell+1)/2,1,(\ell-3)/2$, respectively. Indeed $n=0$ has one root, $n=-1$ has two, and elsewhere the quadratic contributes either two or zero extra roots. For the uniform single-prime mean $\mathbb E_\ell$, put
$$
 b_\ell=\mathbb E_\ell c_\ell=1+(\ell-1)^{-2},\qquad
 R_\ell=\mathbb E_\ell(c_\ell/b_\ell)^2
 =1+\frac{\ell^2-\ell-4}{((\ell-1)^2+1)^2}\quad(\ell>2).
$$
Take $R_2=1$. For any fixed finite initial segment of primes through $w$ condition on a single residue class modulo their product. Put $y=\prod_{\ell\le w}c_\ell/b_\ell$ in that class. Then
$$
 \mathbb E[Y_n\mid\mathrm{class}]=y+o(1),\qquad
 \mathbb E[Y_n^2\mid\mathrm{class}]=y^2\prod_{\ell>w}R_\ell+o(1).        \tag{1}
$$
In particular $\mathbb E C_n=\mathcal C+o(1)$ without conditioning. A fixed continuous weight on $n/X$ multiplies the limiting moment by its interval average.

**Proof of (1).** First use the fixed cutoff $X^{1/8}$. The change to $n^{1/8}$ causes relative error $o(1)$ uniformly, by the reciprocal-prime sum on $[X^{1/8},(2X)^{1/8}]$. For either exponent $j=1,2$, write $c_\ell^j=1+d_\ell$ with $|d_\ell|\le C/\ell$. Truncate the expansion of the product to sets of at most $m=\lfloor(\log\log X)^2\rfloor$ primes. The absolute tail is uniformly $o(1)$ by bounding degree $r$ by $(C\sum_{\ell\le X^{1/8}}1/\ell)^r/r!$.

To justify averaging by complete periods, first do this expansion **only up to** $Z=(\log X)^{20}$. All periods of the truncated terms are at most $Z^m=X^{o(1)}$ apart from the fixed conditioning modulus. The total of their sup norms is at most a power of $\log Z$, so incomplete periods cost $o(1)$. Complete periods give exactly the product of the local moments by the Chinese remainder theorem.

For $Z<\ell<X^{1/8}$, expand $\log c_\ell$ to first order. Its mean is $O(\ell^{-2})$ and each centered term is $O(1/\ell)$. The sum of the centered terms has mean square $O_w(Z^{-1}+X^{1/4}/X)$ by pairwise independence on complete periods and a cost $O_w(1/X)$ per distinct pair for the incomplete period. The chance of an absolute logarithmic tail above $(\log X)^{-2}$ is thus $O_w((\log X)^{-16})$. Since $\nu\ge1$, both full and partial products of the $c_\ell$ are $O(\log X)$ by Mertens. The exceptional rows contribute $o(1)$ to either moment. On the other rows the tail changes the moments by a relative $o(1)$. This proves (1). Continuous weights follow by step approximation since the moments are bounded.

## 3. Converting the mass to a count of rows

Write $T_n=P_n/M_n$. Mertens' theorem gives $M_n=(8e^{-\gamma}+o(1))nC_n/(\log X)^2$ uniformly. Thus (A) yields
$$
 \mathbb E[Y_n T_n]\ge e^\gamma/16-o(1)>0.11131
$$
for large $X$. The **upper-sieve argument** in the earlier moment note, §§1–2 gives $T_n\le0.4454$ outside $o(X/(\log X)^A)$ rows for each fixed $A$. Here we give the needed variant, without invoking the lower sieve or the full parameter range of (7) there. Take $\theta=0.9999$, $a_0=\theta/2$, $D_0=X^\theta\exp(-\sqrt{\log X})$ and the full offset interval. Apply the upper linear sieve alone to level $D_0$ with sifting threshold $y=\sqrt{D_0}$. Every prime output survives. As in §2, presieve below the indicated preliminary cutoff using adjacent Bonferroni truncations selected by the coefficient sign. The combined moduli are below $X^\theta$ and their coefficients are independent of the row for each of the two possible cutoffs. Thus (3) of that note bounds the total signed remainder outside the stated exceptions. The product estimate gives $V_n(y)/V_n(z)=(1+o(1))/(8a_0)$. The parameter of the upper sieve is exactly 2. The normalized upper bound is
$$
 \frac{F(2)}{8a_0}+o(1)=\frac{e^\gamma}{4\theta}+o(1)<0.4454.
$$
The additional $O_\epsilon(X^{2\theta-1+\epsilon})$ exceptions are acceptable by taking $\epsilon<0.0002$. We also use that note's $S_n/M_n<1.00012$ outside its exceptional set, where $S_n$ counts the survivors at $z$.

All such exceptions cost $o(1)$ in the weighted average, since even the trivial $P_n\le n$ gives $Y_nT_n=O((\log X)^2)$. Rows with $n$ or $n+1$ prime can now be discarded by Cauchy–Schwarz using (1), the prime number theorem and the bound on $T_n$ on the remaining rows.

Let $G$ consist of the rows left with $T_n\ge0.0265$. By positivity and (1),
$$
 \mathbb E[Y_n\mathbf1_G]\ge
 \frac{0.11131-0.0265}{0.4454-0.0265}-o(1)>0.20245-o(1).                 \tag{2}
$$
To control concentration take $w=29$ and $\lambda=5/3$. Condition on the classes used in (1) and put $v=\prod_{\ell>29}R_\ell-1$. Using $2x_+=x+|x|$ and Cauchy–Schwarz,
$$
 \mathbb E[(Y_n-\lambda)_+\mid\mathrm{class}]
 \le \tfrac12\left(y-\lambda+\sqrt{(y-\lambda)^2+y^2v}\right)+o(1).
$$
The [rational certificate](proportion_check.py) bounds $v<0.0078$, enumerates the 13,122 possible tuples of local root counts with their exact multiplicities, and rounds each square root upwards. The inequality $Y_n\mathbf1_G\le\lambda\mathbf1_G+(Y_n-\lambda)_+$ and (2) now give $\liminf\Pr(G)>0.1042$.

## 4. Returning to the signed middle factors

For $n\in G$ the full normalized composite excess satisfies
$$
 \frac{S_n-P_n}{M_n}-B_0
 \le 1.00012-0.0265-0.88868297=0.08493703,
$$
using the certified lower bound for $B_0$. For $0<\eta\le\eta_0$ fixed or varying, the smaller divisors at which the cutoff can differ from the full complementary pairing are all at least $n^{1-\eta_0}$ for sufficiently large $n$. Indeed $m=n+k^2\ge n^2/(\log n)^{10}$ on the support. If the larger divisor is also selected, the smaller is at least $m/n\ge n/(\log n)^{10}$. Omitted pairs obey the bound by definition. Thus the [dyadic divisor estimate](../round2/parity.md) gives $O(\eta_0+1/\log n)$ total normalized cost. The reference error has the same order up to $o(1)$ by the earlier comparison. All other errors tend to zero uniformly. Fix a sufficiently small positive $\eta_0$, then let $X$ increase. This proves the assertion for every row in $G$.

## 5. Uniform version

Assume (A) uniformly on $J\subset[X,2X]$ with $|J|\ge X/(\log X)^B$ for any fixed $B>0$, as derived in [the interval extension, §6.1](moments.md) subject to the stated preprint inputs. The same 10.4% conclusion holds for every such $J$. In the local product proof, incomplete periods now cost $X^{o(1)}/|J|$ for the first part and $O_w(X^{1/4}/|J|)$ in the tail mean square. Both still save powers. The global sieve exceptions are $o(|J|/(\log X)^2)$ on choosing a large enough log-saving exponent, and the ordinary prime number theorem with arbitrary fixed log saving gives $O_B(|J|/\log X)$ prime rows or successors. The conditional moments, bound on concentration and choice of $\eta_0$ are therefore uniform.

This argument uses no independence of the prime tests. It cannot turn the resulting fraction into a statement about an arbitrary prescribed $n$. In particular, even proving (A) as an equality in every fixed interval would not show the necessary lower bound on every single row.

# C025: When congruence checks and exact neighboring cofactors rule out relabelings

**55/100 (+0); jointly checked.** C1 gives a single common modulus test outside a small set of kernels. C2 gives a local, row-dependent test on every sufficiently large input. These detect artificial erasure of existing prime labels, **not** genuine semiprime rows. Neither yields a simultaneous-prime lower bound.

Keep [C024](pass-024.md) notation: $p=n+k$ prime, $Q=k^2+n$, $n/2<k\le n$, $X'$ the eligible $p$ count, $z=(X')^{1/28}$, $W=X'V(z)\gg n/\log^3 n$. On any subset of the rows having genuine prime $Q$, replace $Q$ by a positive squarefree $z$-rough composite $Q^*\le C n^2$ for fixed $C$. Use its smallest prime $d$, $m_k=Q^*/d$, and define
$$N_k=Q^*-k^2,\qquad \Delta_k=N_k-n=Q^*-Q\ne0.$$
Untouched rows keep their old labels. For the **bounded-defect** tests impose these two further hypotheses, with fixed $K$:

1. For each $d$ there are at most $K$ distinct values of $N_k$ on its changed rows.
2. The count of changes in each dyadic bin of $d$ is $\le K W/\log n$ (the type of cap in [C017](pass-017.md)).

Each pair $(d,N_k)$ occupies at most two classes modulo $d$, since $d\mid k^2+N_k$. In particular boundedly many classes per $d$ with [C022](pass-022.md)'s exact cofactor shift within each give the first condition. We have $z\le d\le\sqrt C n$, and $N_k\notin\{0,n,-n^2\}$ by squarefreeness, compositeness of the new label and positivity, respectively.

## C1: One common modulus, chosen before any changes

Fix $\epsilon,\tau>0$. For $Y\le n\le2Y$ outside $O_{\epsilon,\tau,C,K}(Y^\tau)$ squarefree kernels, one can prescribe **one** prime $b\le(\log Y)^B$, depending on $n$ but not on the changes, such that under the bounded-defect hypotheses
$$
 Q^*(k)\equiv Q(k)\pmod b\quad\text{on all changed rows}
 \quad\Longrightarrow\quad \#\{\text{changes}\}\le\epsilon W .
$$
Here $B$ is fixed depending on the displayed parameters, including $\epsilon$. This also holds on every fixed input kernel for all sufficiently large $n$ on it, including squares. It is not a claim that the same exponent works down to arbitrarily small $\epsilon$.

First discard $d>Y^{1-\alpha}$ by hypothesis 2 at cost $O_{C,K}((\alpha+1/\log Y)W)$, choosing $\alpha>0$ small enough for a cost below $\epsilon W/3$. For the other $d$, take $y=Y^\gamma$, $0<\gamma\le .0002$ with $8\gamma<\alpha/2$. Use [C024](pass-024.md) with $L=2\log Y$. Its progression argument applies to $p,Q,k^2+N_k$ in each class for a fixed $N_k$: the last factor need only avoid primes below $y<z$, not be a semiprime. There are at most $2K$ classes with their indicated values per $d$, so total remainder is $O_K(Y^{1-\alpha+8\gamma+o(1)})=o(W)$. For a signed squarefree kernel $s$ write $\chi_s$ for the primitive quadratic character attached to $-s$, and put
$$
 S_s=\sum_{\substack{L<\ell<y\\\chi_s(\ell)=1}}\frac1\ell
$$
over primes. Since $\sum_{z\le d\le\sqrt C n,\ d\ {\rm prime}}1/d\ll_C1$, the classes with $N_k=s t^2$ and $S_s>D$ cost $\ll_{C,K,\gamma} e^{-2D}W+o(W)$. Fix $D$ sufficiently large for this to be below $\epsilon W/3$.

By C024's character argument the common list $\mathcal E$ of **all** signed kernels $|s|\le4(C+1)Y^2$ with $S_s\le D$ has bounded size, independent of $Y$. Replacing its lower cutoff by $2\log Y$ changes none of that proof: the rough harmonic mass is still $O(\log Y/\log\log Y)$ and the inclusion-exclusion count is $Y^{o(1)}$. Crucially $\mathcal E$ depends on the scale and parameters, **not on the individual $n$**.

Choose $A>\max(2,8/\tau)$ and then $B>A$ with $\log(B/A)>2(D|\mathcal E|+6)$ using a uniform bound for the list size. Let $G$ consist of primes in $((\log Y)^A,(\log Y)^B]$ with $\chi_s(b)=-1$ for every $s\in\mathcal E$. The whole interval has reciprocal mass $\log(B/A)+o(1)$ by Mertens; deleting split primes costs at most $D|\mathcal E|$, and ramified ones $o(1)$ by the conductor bounds. In particular $\sum_{b\in G}1/b>4$ eventually.

Write $n=m v^2$ with $m$ positive squarefree. Seek $b\in G$ with $b\nmid n$ and $\chi_m(b)=1$. For such a $b$, $-n$ is a nonzero square modulo $b$, while $-N_k$ for a listed $s$ is either zero or a nonsquare. Thus congruence eliminates the entire list. For a fixed $m$ the needed prime exists by the fixed-progression prime number theorem ([Siegel–Walfisz, Thm. 5.4](https://arxiv.org/pdf/1403.4085#page=12)) and partial summation: the split part before deletions has half the mass up to $o(1)$, and primes dividing $n$ in the interval cost $o(1)$ uniformly.

For growing kernels, absence of the required prime gives $\sum_{b\in G}-\chi_m(b)/b\ge3$, since primes dividing $n$ again cost $o(1)$. Use [B017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/60e44503a5ad2762b14db6ac9a78f60fc8a6b90c/research/pointwise-sieve/pass-017.md)'s multiplicative large sieve, now with a growing moment
$$ j=\left\lceil\frac{4\log Y}{A\log\log Y}\right\rceil .$$
The $j$th power expands, up to sign, with coefficients $0\le c_r\le j!/r$, total mass $(\sum_G1/b)^j=Y^{o(1)}$, on $Y^4\le r\le Y^{O_{A,B}(1)}$. On a dyadic interval $[R,2R)$ the sum of squares of the character sums over all primitive characters of conductor $\le8Y$ is
$$
 \ll(R+Y^2)\sum_{R\le r<2R} c_r^2
 \ll j!\sum_{R\le r<2R}c_r .
$$
Cauchy over $O_{A,B}(\log Y)$ intervals bounds the full moment by $Y^{4/A+o(1)}$ since $\log(j!)\le j\log j$. Distinct $m$ give distinct primitive characters. Thresholding proves the stated exceptional-kernel bound.

## C2: Row-specific moduli and a purely local test

For **every** sufficiently large $n$, set $M=\lceil\log^6 n\rceil$, choose $M$ distinct primes $b_0,\ldots,b_{M-1}$ in $[M^2,2M^2]$ (available by the prime number theorem), and prescribe
$$Q^*(k)\equiv Q(k)\pmod {b_{k\bmod M}}.$$
For any changed row, count neighbors $k'=k+rd$ with $0<|r|\le\log^4 n$, $d\mid Q^*(k')$ and exact cofactor shift
$$ Q^*(k')/d=m_k+2rk+r^2d.$$
There are at most $O_C(\log n/\log\log n)$ such neighbors. Indeed they must all have the same nonzero $\Delta_{k'}=\Delta_k$, so no unchanged neighbor can qualify. The indices $k'\bmod M$ are distinct since $d$ is a prime larger than $M$ and $2\log^4 n<M$. Each corresponding distinct prime divides the fixed $|\Delta_k|\ll_C n^2$, proving the bound.

In contrast [C022](pass-022.md)'s true selected incidences have at least $L_0=\lfloor\log n/\sqrt{\log\log n}\rfloor$ neighbors on either side outside $o(W)$ exceptions, because $L_0=o(\log n)$. Thus **even requiring just this local count** of exact neighbors on changed rows outside $o(W)$ exceptions allows only $o(W)$ changes. This implication needs neither boundedly many global defects nor a central cap, once the local demand is imposed.

Under hypotheses 1 and 2 that demand follows automatically. Group by $(d,N_k,k\bmod d)$, at most $2K$ groups per $d$. With $d\le n/\log^5n$ partition each group into intervals of length $d\log^4 n$ as in C022. The first and last $L_0$ rows per interval together cost $O_K(L_0(n/\log^5 n+n/\log^4 n))=o(W)$ summed over $d$. Larger $d$ use $O_C(\log\log n)$ bins and cost $o(W)$ by hypothesis 2. Within each group the shift identity is exact. Consequently the row-specific congruence test alone under hypotheses 1 and 2 permits just $o(W)$ changes on **all** inputs.

**What this buys.** The modulus tests are compatible with individual labels in [C023](pass-023.md)'s construction on large squares, but matching genuinely coupled rows as well is much stricter. On actual composites the defect is zero, every modulus test is automatic, and the extra quadratic in C024 coincides with the original one. No bound below the actual composite burden on either selected pool has been obtained. Stop here for Council 025.
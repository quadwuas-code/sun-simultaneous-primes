# C023: The true neighbor scale and a clustered prime-free stress test

**55/100 (+0), jointly checked.** C1 bounds arbitrary fixed tuples of equal-modulus shifts across all smaller-side scales. C2 constructs artificial square-input labels which pass these bounds and the neighbor-count test, while missing the exact cofactor law. No strict composite saving follows.

Use [C022](pass-022.md) notation: $p=n+k$ prime, $n/2<k\le n$, $Q=k^2+n$, $z=(X')^{1/28}$, $\mathcal S$ squarefree $z$-rough, $W=X'V(z)\gg n/\log^3 n$, and put $\eta=V(z)/\log n\asymp W/n$.

## C1: Shifted upper sieve with the determinant retained

Fix $h\ge1$, $H=h+1$, distinct integer shifts $r_0=0,r_1,\ldots,r_h$ with $|r_i|\le n$, and set
$$\Delta=\prod_{i<j}|r_i-r_j|,\qquad J(a)=\prod_{\ell\mid a,\ \ell\ {\rm prime}}(1+C_h/\ell)$$
for a sufficiently large fixed $C_h$. For $2\le U\le n$, the number of incidences
$$
 d\in[U,2U),\quad d\le\sqrt Q,\quad d\ {\rm prime},\quad d\mid Q,\quad
 k+r_i d\in\mathcal S\ (0\le i\le h)
$$
is $\ll_h J(\Delta)n\eta^H/\log n$. There is **no** restriction to short shifts or prime cofactors. In particular, summing all boxes costs $\ll_h J(\Delta)W^H/n^{H-1}$.

Write $a_\ell=1+(\frac{-n}{\ell})$ and $v_\ell=a_\ell+1-\mathbf1_{\ell\mid n(n+1)}$, the latter counting forbidden $k$ for $pQ$ at odd primes. Sieve with [C016](pass-016.md)'s upper block weight through $u=n^{.001}$, dropping primes $\le 12H+10$ and primes dividing $\Delta$. As in [C017](pass-017.md), the product of $1-v_\ell/\ell$ before dropping the $\Delta$ primes is $\ll_h\eta$. Dropping these primes in all factors below costs at most $J(\Delta)$ on enlarging $C_h$.

### Direct boxes and a polynomial-weight average

For each $s=|r_i-r_j|$ include the three factors
$$((sd)^2+4n)((n+sd)^2+n)((n-sd)^2+n)$$
in a product $G(d)$. For a sieved $\ell$ and prime $d\ge z$, the $H$ shifted forbidden sets have total union size $Hv_\ell$ except for possible coincident roots. Such collisions imply $\ell\mid G(d)$: two translated quadratic roots differ by $sd$ up to sign, and linear-quadratic collisions require one of $-n\pm sd$ to be a root. Two linear roots cannot collide. Thus survival is bounded above by $(1-v_\ell/\ell)^H$ off these exceptions, and incurs at most $1+C_h/\ell$ relatively on an exception. Let $J_*(G(d))$ retain only sieved primes.

Uniformly when $2U>z$,
$$\sum_{\substack{U\le d<2U\\ d\ {\rm prime},\,d\ge z}}J_*(G(d))\ll_h U/\log n.$$
Indeed expand over squarefree $t\mid G(d)$ with coefficient $C_h^{\omega(t)}/t$. Terms $t>\sqrt U$ cost $U^{-1/2}n^{o(1)}$ per $d$ by $0<G(d)\le n^{O_h(1)}$ and the divisor bound. For $t\le\sqrt U$, each prime dividing $t$ avoids $\Delta$, so each quadratic has unit leading coefficient; there are at most $(6\binom H2)^{\omega(t)}$ root classes modulo $t$. A class not coprime to $t$ has no eligible prime. In each remaining class the same one-dimensional block sieve at $u$ omitting primes dividing $t$ gives
$$\ll \frac{U}{t\log n}\prod_{\ell\mid t}(1+2/\ell)+O(n^{.008}).$$
The summed main term is bounded by a convergent product with factors $1+O_h(\ell^{-2})$. The summed error is $n^{.008+o(1)}$ by the harmonic bound for fixed powers of $\omega$ in the coefficients ($\sum_{t\le n}C^{\omega(t)}/t\ll_C(\log n)^{O_C(1)}$). This proves the average.

For $U\le n^{.75}$ use at most two root classes $k\bmod d$. The simultaneous upper sieve on each progression gives
$$\ll_h(n/d)\eta^H J(\Delta)J_*(G(d)) + O_h(n^{.008+o(1)})$$
since $d$ is a unit at every sieve prime and each modulus $b\le n^{.008}$ has at most $(3H)^{\omega(b)}$ excluded combinations in the expansion. Summing proves the claim. We also record a variant valid at **any** $z\le d\le n$ prime: if we drop $d\mid Q$ and count all $k$ with the indicated shifted membership, the same bound holds with $n$ in place of $n/d$ by sieving the whole interval.

### Larger boxes

Use exactly the C017 reduced forms, rectangles and notation $d=F(x,y)$, $q=|y|$, coefficient $A$. Off primes dividing $Aq$, as $x\bmod\ell$ varies, $a_\ell$ classes have $d=0$ and are excluded. For each other class $k$ is uniform in the second rectangle coordinate modulo $\ell$. Except for $O_h(1)$ values of $x$, all $Hv_\ell$ exclusions in $k$ are distinct: $G$ has bounded degree and nonzero leading coefficient modulo $\ell$, and each value of $d$ has at most two preimages. The exceptional $x$ change the averaged survival by $O_h(\ell^{-2})$. Hence local survival is at most
$$
 (1-a_\ell/\ell)(1-v_\ell/\ell)^H(1+O_h(\ell^{-2})).
$$
As in C017 the omitted primes dividing $Aq$ are absorbed by $J(A)J(q)$ with enlarged fixed constant: the averages over $q$ and over primitive forms in C017 allow any such constant. The form and rectangle sum is therefore bounded by the same main-term estimate with an extra factor $\ll_h\eta^{H-1}J(\Delta)$. The error bound is unchanged since C017 already summed every residue class at each modulus; its power saving absorbs any fixed log loss. This completes the proof.

### Consequence for actual semiprimes

For **any** chosen subset of the original incidences $(k,d)$, take fixed $L$ and any arbitrarily slowly diverging $f\le\log n$. Except for $o(W)$ incidences, there are at least $L$ earlier and $L$ later selected neighbors with the same $d$ in the same residue class, and the nearest on either side has spacing $|r|$ in
$$ [\,n/(fW),\,fn/W\,]. $$
For the upper end repeat C022's partition at width $dfn/W$ with $d\le n/\log^5n$; its cost is $O_L(W/f+n/\log^5 n)$ plus $o(W)$ at the center. For the lower end sum the two-point estimate over $1\le |r|\le n/(fW)$, using $\sum_{r\le R}J(r)\ll_h R$ by divisor expansion. This costs $O(W/f)$. The exception is absolute, not relative to a tiny subset. For semiprime selections both neighboring cofactors must also be prime, but the upper bound has not used that extra condition.

## C2: Matching these counts without the true cofactor identity

On sufficiently large squares keep all original composite labels. Use the same candidate primes $d\equiv1\bmod4$ in the full dyadic bins of $(n^{.99},n^{.995})$ as in [C021](pass-021.md). For each changed prime-label row $k$ omit $d\mid kn$. Over its remaining candidates $\sum_d1/d$ is bounded above and below by positive constants uniformly, by the fixed-progression prime number theorem ([Siegel–Walfisz, Theorem 5.4](https://arxiv.org/pdf/1403.4085#page=12)) and partial summation. Removing boundedly many candidates does not matter.

In each of $C\log n$ rounds independently choose one uniform residue class for each $d$, independently across $d$. Assign $k$ to the first candidate in fixed round and prime order whose sampled class contains it. A row survives $j$ rounds with probability at most $e^{-cj}$ for some $c>0$, so all are assigned with high probability for large $C$. Each row chooses a specified $d$ with probability $O(1/d)$ by the geometric sum. Choose the larger prime $m$ and label $Q^*=dm$ as in C022. This still keeps all the low divisor bits, indicated pool memberships, short weights, C018 window, and polylogarithmic modulus agreement. The following properties can hold simultaneously for every tuple up to any **fixed** maximum $h$, and any prescribed $f$ as above.

* **Fixed-shift caps.** On a bin $[U,2U)$ the expected count of new smaller-side incidences satisfying all shifted $\mathcal S$ memberships is bounded by summing the whole-interval variant above with factor $O(1/d)$ and the polynomial-weight average. It is $\ll_h J(\Delta)n\eta^H/\log n$. The memberships are fixed by the original table; no shifted assignment is needed in this upper bound.
* **Phase caps and concentration.** Each of the $M=\lceil n^{.03}\rceil$ equal phase cells of C022 has expected new count $O(W/(M\log n))$ per bin: there are $O(U/(M\log n))$ candidate primes in its pullback per row by C022, and $P\ll W$ by [B017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/60e44503a5ad2762b14db6ac9a78f60fc8a6b90c/research/pointwise-sieve/pass-017.md). Changing one sampled class affects only $O(n^{.01})$ rows, those in the two classes, in either type of count. There are $O(n\log n)$ independent samples. Revealing them one at a time gives centered martingale differences bounded by $O(n^{.01})$. For $\theta=n^{-.2}$ use $e^x\le1+x+2x^2$ for $|x|\le1$ conditionally and iterate; an upward deviation $n^{.9}$ has probability at most $\exp(-n^{.7}+O(n^{.62}\log n))$. Thus all caps persist by a polynomial union bound. Sum cells as in C022 for the phase bound. The old rows are bounded separately by C1 and C021; any dyadic bin cuts only constantly many assigned bins.
* **Individual new multiplicity.** For a sampled class of $d$, at most $B_d\ll W/d$ original prime-label rows occur there: sieve $p,Q$ along that progression at $n^{.0002}$ as in C017, with error $n^{.0016+o(1)}$ absorbed since $d\le n^{.995}$. Conditional on this sampled class in round $j$, any subset of $b$ such rows survives the preceding rounds with probability at most $e^{-c(j-1)b}$, even ignoring earlier samples of $d$. For each other candidate $e$, eligible rows in that subset have distinct classes modulo $e$ since $de>n$; avoiding their classes costs at most $\exp(-\#\text{eligible}/e)$ per round. Multiply and use the uniform reciprocal lower bound. The binomial union bound $\binom{B_d}{b}\le(eB_d/b)^b$ now gives at most $O(B_de^{-c(j-1)}+\log^2 n)$ survivors simultaneously for every sampled class with high probability. Sum over rounds, using $W/d\gg n^{.005}/\log^3n$, to get $O(W/d)$ new assignments.
* **Actual same-class neighbors in the artificial table.** Up to round $t=\lfloor\sqrt f\rfloor$, the total of $n/d$ over sampled classes is $O(tn)$ and their number is $O(t n^{.995})$. Only $o(W)$ late winners remain with high probability by expectation and Markov. Thus for any subset of new assignments the C022 partition at width $dfn/W$ costs $O_L(tW/f+t n^{.995})+o(W)=o(W)$. The lower-spacing bound follows from the matched shift cap. The original C022 width $\log^4n$ in shift units even allows $L=o(\log n)$ by using all $C\log n$ rounds: the cost is $O(Ln/\log^3 n+Ln^{.995}\log n)=o(W)$ since on squares $W\gg n/\log^2 n$ (only primes $1\bmod4$ can have nonzero $f_\ell$ at odd primes, and $f_\ell\le2/(\ell-1)$; apply the same progression estimate). Untouched incidences satisfy the real bounds separately, and no changed row shares its assigned class with a true incidence by C022.

**Critical distinction.** With one common prescribed polylogarithmic modulus, $m'=m+2rk+r^2d$ even holds *modulo that modulus* for changed neighbors. Exact equality has not been imposed. Neither is the artificial construction limited to two classes per $d$ over all rounds. It still violates $Q=n+k^2$ at every changed row and is not a counterexample. Marginal spacing and shifted upper bounds do not supply the missing prime lower bound.
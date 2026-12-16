# C190: Robust least-factor alternatives and a separated signed cycle

**R36 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 shows that, on many starts in every assigned sector, a shortage of true pairs forces semiprimes with a broad set of least factors. C2 eliminates adjustable masks and short label resonances from a sufficient criterion for the smooth triple, not the criterion itself.

## C1. The semiprimes cannot hide in a narrow set of least factors

Keep **all** [C189 (241)](pass-189.md) quantifiers, including the intersections of phase tests. There are absolute $\delta,\varepsilon,c>0$ such that on a fixed positive fraction of the starts $n\in E$ the following holds **simultaneously for every** set of primes $\mathcal A_n$ with $\sum_{p\in\mathcal A_n}1/p\le\varepsilon$. Among the same $H_{2,.501}(n)$ offsets at least
$$
 \boxed{\displaystyle c S(n)M/L^2\quad\text{have either prime }Q
 \quad\text{or}\quad Q=pq,\quad M^{.501}\le p\le M^{1-\delta},
 \quad p<q,\quad p\notin\mathcal A_n.}                              \tag{243}
$$
Here $p,q$ are primes. In particular on **each** of those starts either there are this many genuine pairs, or the distinct least primes of the indicated semiprimes have reciprocal sum $>\varepsilon$. The deletion can even be chosen after inspecting that start. This still does not force a prime pair.

### A short upper sieve with row-independent coefficients

For fixed small $b>0$, put $z=M^b$. On the events $\ell\mid PQ$ for primes $z^{2^{-i-1}}\le\ell<z^{2^{-i}}$, $i\ge0$, take the even Bonferroni upper through order $20+2i$ separately and multiply. This gives a nonnegative upper for survival below $z$ of the form
$$
 W_b(n,k)=\sum_{d\le z^{44}}\lambda_d1_{d\mid PQ},\qquad
 |\lambda_d|\le1
$$
on squarefree $d$, since $\sum_{i\ge0}(20+2i)2^{-i}=44$. Its complete mean in $k$ at fixed $n$ is $\ll S_z(n)/(\log z)^2$. Indeed each block has bounded sum of local rates $\le3/\ell$ by Mertens, and survival bounded below absolutely by [C170](pass-170.md)'s small-prime check and the same sum. Its relative excess is $\ll C^{21+2i}/(21+2i)!$ by the first omitted symmetric mean, summable over $i$. Multiply by CRT, using local survival $(1-1/\ell)^2s_\ell(n)$. In $V$ the total rounding error is $O(M^{44b+o(1)})$ by the $3^{\omega(d)}$ root bound.

### Pay the near-square tail on the sector

Take $b=.0001$ and $0<\delta<.001$. Uniformly for primes $M^{1-\delta}<p\le\sqrt6 M$,
$$
 \sum_{n\in E}S(n)^{-1}\sum_{k\in V} W_b(n,k)1_{p\mid Q}
                    \ll \frac{|E|M}{pL^2}.
$$
For the $1/p$ center use the preceding mean and [C183](pass-183.md)'s comparison to $S_Z$ outside $O((N/r)e^{-.7K})$ rows: $S_z\asymp_b S_Z$ by Mertens since both cutoffs are fixed powers. On exceptions even $S_z/S\ll L^2$ suffices.

For the discrepancy work on one [C181](pass-181.md) piece of $M^{.98045}\le J\le M$ progression rows. Expand the phase tests and $1/S$ at cost $M^{o(1)}$ by C185. At each $d$ split into $\le d3^{\omega(d)}$ residue pairs for $n,k$ modulo $d$, since for each $n$ there are at most $3^{\omega(d)}$ choices for $k$. The surviving $n$ form a progression of step $[r,d]$. Expand $1_{p\mid Q}-1/p$ in nonzero frequencies $h\bmod p$. The $k$-sum for each is $\ll(1+M/p)\sqrt p\log p$ by quadratic completion on its progression: the leading coefficient $hd^2$ is a unit, and the complete Gauss bound follows by squaring and orthogonality. The sum of absolute $n$-sums over $h$, divided by $p$, is $\ll J/p+\log p$ by geometric summation even with the linear twist, since $p\nmid [r,d]$. Thus total discrepancy per piece and prime is
$$
 \ll M^{88b+o(1)}(1+M/p)\sqrt p(1+J/p)\ll M^{.52},
$$
negligible after pooling even at minimum occupancy. No actual prime mask was inserted in these incomplete sums.

Every near-square semiprime hit survives this small sieve. By Mertens the reciprocal sum over the tail is $\le-\log(1-\delta)+o(1)$. Thus its normalized debit over $E$ is $\ll (\delta+o(1))|E|M/L^2$, with constant independent of $\delta$. Choose $\delta$ sufficiently small and apply Markov to (241): a fixed positive fraction of starts retain at least half the original lower threshold after deleting this whole tail and discarding the comparison exceptions.

### Now allow arbitrary deletions separately on each row

Take $b=\delta/1000$. At every remaining start and each $M^{.501}\le p\le M^{1-\delta}$, CRT with the at most two roots of $p\mid Q$ gives
$$
 \sum_{k\in V}W_b(n,k)1_{p\mid Q}
 \ll_\delta \frac{M S(n)}{pL^2}+M^{44b+o(1)}
 \ll_\delta \frac{M S(n)}{pL^2}.
$$
Indeed $M/p\ge M^\delta$ and $S\gg1/L$. This pointwise bound pays **every** $\mathcal A_n$ of the stated mass by choosing $\varepsilon$ small after fixing $\delta$. Prime $Q$ was never debited as a semiprime. This proves (243).

## C2. Eliminate adjustable masks and all short label resonances from a sufficient test

Use [C189](pass-189.md)'s remaining determinant dyads in the original smooth box through $X^{.027}$, with $K$ as there (not the logarithm parameter from C1), $\gamma=.00262$, and $S_0=X^g$ as in [C188](pass-188.md). Keep only edges satisfying the complement of (240), zeroing all others. All scalar masks were pulled out before defining $K$, while the actual root factors, continuous bin kernel and internal frequencies were kept. For four vertices $v_i=(f_i,c_i)$ use the mean over four copies of the full dyad and define
$$
 \mathcal R_*=\mathbb E^* K(v_1,v_2)\overline{K(v_3,v_2)}
               K(v_3,v_4)\overline{K(v_1,v_4)}.
$$
The star **deletes**, without renormalizing, configurations failing any of the following tests:

1. For all $i\ne j$, $|f_i-f_j|\ge D X^{-.0106}$ and $(f_i,f_j)\le X^{.0106}$.
2. For distinct $i,j,k$, no nonzero triple of integers with $|a|,|b|\le X^{.0065}$, $|u|\le X^{.001}$ satisfies
$$
                     a f_k+b f_j+u f_j f_k\equiv0\pmod {f_i}.
$$
3. Put $x_i=(D/f_i)(C/c_i)^{1/3}$, the multiplier of $(j/J)^{1/3}$ in [C180 (224b)](pass-180.md). For every nonzero integer vector $\mathbf m$ with $\max |m_i|\le X^{.0043}$ require
$$
                \left\|\sum_{i=1}^4 m_i x_i\right\|\ge X^{-.039}.
$$

Then a sufficient classical test for the assigned sharp bound at every start with both masks arbitrary is
$$
                  \boxed{|\mathcal R_*|\ll X^{-.01048+o(1)}}.       \tag{244}
$$
It suffices to test each remaining dyad and each of the smooth amplitude choices of C189, with uniform subpower losses after the summable Fourier envelopes. This leaves a **signed** correlation, not an estimate of (244).

### Why all the deleted configurations are affordable

For any fixed four moduli, the mean absolute product over the four cofactors costs $X^{o(1)}$. Indeed [C189 (242)](pass-189.md) gives a bounded-up-to-subpowers second moment at each fixed modulus pair even with one cofactor fixed. Apply Cauchy to the two disjoint matchings of the cycle; each matching square factors over the cofactors. Thus it suffices for the first two deletions to have small relative size in the **modulus** dyads alone.

For the first, spacing and counting common divisors give $O(X^{-.0106})$ since $D\ge X^{.0249}$ up to constants. For a fixed nonzero coefficient triple in the second, first fix $f_j,f_k$. If the displayed integer is nonzero it has $X^{o(1)}$ possible divisors $f_i$. Otherwise $(a+u f_j)f_k=-b f_j$ determines $f_k$ for each $f_j$, except possibly one $f_j$ when $a+u f_j=0$. If $a=u=0$ and $b\ne0$ the equality is impossible. Hence the total proportion is
$$
        \ll X^{2(.0065)+.001+o(1)}/D\ll X^{-.0109+o(1)} .
$$
In particular, at a vertex $i$ the two incident reduced labels $t_{ij},t_{ik}$ satisfy **no** nontrivial affine relation $A t_{ij}+B t_{ik}+u\equiv0\bmod f_i$ with $|A|,|B|\le X^{.0022}$, $|u|\le X^{.001}$. Indeed $t_{ij}f_j\equiv h_{ij}\bmod f_i$ with the oriented nonzero determinant $|h_{ij}|\ll X^{.0042+o(1)}$; multiply the relation by $f_j f_k$. This implication needs no inverse of a neighboring modulus.

For the third, fix the moduli, the vector and three cofactors, leaving one $c_i$ with $m_i\ne0$. Monotonicity and derivative size $\asymp |m_i|/C$ give exceptional proportion $O(X^{-.039}+|m_i|/C)$. Sum over the vectors. On the retained edges $|K|\ll X^{\gamma+o(1)}$ by C188. Thus the absolute loss is
$$
 \ll X^{4\gamma+.0172+o(1)}(X^{-.039}+X^{.0043}/C)
       \ll X^{-.0113+o(1)}
$$
since $C\gg X^{.097}$. This deletion too is independent of the internal frequencies.

### Restore the actual masks

For the full four-cycle $\mathcal R$ without the star, Cauchy twice gives
$$
 \sup_{|a|,|b|\le1}\left|\mathbb E_{v,w}a(v)K(v,w)b(w)\right|^4
       \le \mathcal R \le |\mathcal R_*|+X^{-.0106+o(1)} .
$$
The first bound follows by squaring first over $v$ and then over the two $w$ variables; $\mathcal R$ is nonnegative. Thus (244) would save $X^{-\gamma+o(1)}$ against even arbitrary joint bounded vertex masks. After restoring C189's $X^\rho/S_0$ the normalized squared price would be $\ll X^{-.000205+o(1)}$ by the choice of $g$. Restore the paid dyads and (240), take square roots and include C186's boundary errors. This would prove the target with sharp $V$ and no divisor filter, but would not itself be a prime comparator or a proof of Sun's conjecture.

**Mutual checks.** C2 checked the Bonferroni degree and product, normalized progression discrepancy, harmonic tail and order of the rowwise deletions. C1 checked the fixed-modulus matchings, oriented determinant congruences including exact equality, derivative deletion and four-cycle normalization. Internal only. Signed: sun_r36_c1 and sun_r36_c2.

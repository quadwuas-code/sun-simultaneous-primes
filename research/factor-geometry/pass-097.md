# C097: Flattened residual quadratics and simultaneous sparse signed samples

**55/100 (+0).** C1 removes every frequency with a sufficiently large short quadratic sum from the outstanding integral at neighborhood width $X^{.24}$. Separately C2 preserves the one-start signed test on disjoint lists of polylogarithmic size with only a bounded number of candidate repairs. Neither gives the needed cancellation.

## C1. Flatten every remaining short quadratic sum by pricing the moving resonances

Keep [C096 (55)](pass-096.md), in particular $h\asymp X^{.24}$ and the **original** bracket $E_j$. Put $t=X^{-.012}$,
$$
 \mathfrak W=\bigcup_{q\le ht}\bigcup_{b\bmod q}^*
 \{\xi:\|\xi-b/q\|\le t/(hq)\}.
$$
For the actual log-prime output and signed prime inputs we have
$$
 \int_{\mathfrak D\cup\mathfrak W}
 |B(\xi)|\,\left|\sum_j A_j(\xi)E_j(\xi)\right|\,d\xi
 \ll X^{1.238}L^{O_J(1)}.                                               \tag{57}
$$
Thus the $X^{1.239}$ handoff problem reduces to the complement, where $E_j=K_j$ and, simultaneously for every interval $I$ of at most $h$ consecutive integers and every linear phase $\lambda$,
$$
 \left|\sum_{k\in I}e(\xi k^2+\lambda k)\right|
 \ll L\sqrt h\,X^{.006}.                                                  \tag{57a}
$$
Indeed the C096 quadratic estimate with length $h$ is unchanged by a linear phase, and the corresponding $V=q\max(1,h^2|\xi-b/q|)$ exceeds $ht$ there. This is a restriction on the outstanding frequencies, not enough by itself to give the signed bound.

Work outside $\mathfrak D$, so the original assignment is off center. The fractions defining $\mathfrak W$ are auxiliary and need not be the assigned ones. In a dyadic denominator group $D\le q<2D$, $1/t\le q\le ht$, use [C095 (53c)](pass-095.md) with interval length $U=Dh/(10t)\le h^2/10=o(H)$. Every moving interval meets at most one root tile for that block. Thus the integrated energy of each $A_j$ on these arcs costs at most
$$
 O((h+D^2)/U)\sum_p |a_p|^2\ll t^2\sum_p |a_p|^2,
$$
since $D\ge1/(2t)$. Summing over blocks and groups, Cauchy with (53b) and $\|B\|_2\ll HL$ proves (57) for this part.

### A comb at the block-dependent slope

For $q<1/t$, write $\xi=b/q+\beta$, $|\beta|\le\delta_q=t/(hq)$. Denote twice the midpoint of the $j$th block by the integer $m_j\asymp H$. Call the block resonant if $\|m_j q\beta\|\le4t$. Otherwise the rational quadratic expansion of C095 gives $|K_j|\ll\sqrt q(L+1/t)$: the scaled slope varies by at most $2t$ over the block, so even the nearest mode stays at distance $\gg t/q$ from integers, and the other modes sum harmonically. For each frequency choose one eligible fraction. The nonresonant blocks together have squared sum $\ll(H/h)t^{-3}L^2=o(Ht^2)$. Their contribution fits (57) by unrestricted Cauchy.

The resonant blocks require only the following estimate for each $j$:
$$
 \sum_{q<1/t}\sum_{b\bmod q}
 \int_{\substack{|\beta|\le\delta_q\\\|m_j q\beta\|\le4t}}
 |A_j(b/q+\beta)|^2\,d\beta\ll Hh\,t^2 L.                                \tag{57b}
$$
Here we summed **all** numerators before estimating, including nonunits. Majorize the second cutoff by
$C t^2|\sum_{0\le r\le1/(20t)} e(rx)|^2$ at $x=m_j q\beta$; this works by the phase spread on $\|x\|\le4t$, and its frequencies $|\ell|\le1/t$ have coefficients $O(t)$. Majorize the first by a constant times $(\sin(\pi y/2)/(\pi y/2))^2$ at $y=\beta/\delta_q$, whose Fourier transform is bounded and supported on $[-1,1]$ by the interval convolution formula. Integrate on the line. For each $q$ the result is at most a constant times $q\delta_q t$ times the number of triples $(p,p',\ell)$ with
$$
 q\mid p-p',\quad |\ell|\le1/t,\qquad |p-p'+m_j q\ell|\le1/\delta_q.
$$
The inputs have $p=s^2+u_j+v$ and $p'=s'^2+u_j+v'$, $h<v,v'\le2h$. For $s=s'$ only $\ell=0$ is possible; there are $O(Hh^2/q)$ triples by divisibility since $q<h$. This costs $O(Hh t^2/q)$.

For distinct roots drop divisibility. With $y=s-s'\ne0$ we must have $|y|\ll q/t$ since $1/\delta_q\ll X^{.264}=o(H)$. At fixed $y,v,v',\ell$ the difference is linear in $s'$ with slope $2y$, so there are $O(1+1/(\delta_q |y|))$ choices. Summing in $y$ costs $O(L/\delta_q)$ because $q/t\le1/\delta_q$. Multiplying by $O(h^2/t)$ for $v,v',\ell$ and the prefactor gives $O(qh^2L)$ per denominator. Its sum is negligible since $h/(Ht^4)=o(1)$. This proves (57b). Sum over $O(H/h)$ blocks and use (53b) and Cauchy again, now only on resonant blocks. The resulting cost is $O(X\sqrt H\,t L^{O(1)})$, proving (57) with C096. No lower bound at the individual squares or their $.24$ neighborhoods is inferred.

## C2. Disjoint short lists that preserve the actual signed loss simultaneously on every start

Use exactly [C096](pass-096.md)'s longer window, $N=\#\{2M<k\le2.1M\}$, $m=\lceil L^{10}\rceil$, $y_k=1_{k\in\mathcal C_z^*}(\Pi_D g)(Q)$, and $x_k,S_n,B_n$ there. There is **one partition of the entire offset window**, fixed independently of which start is queried, into ordered lists $I$ with $m\le |I|<2m$, satisfying all of the following for every $X<n\le2X$ and **every** list. The order is a permutation, not consecutive intervals.

In each list restrict to its actual $\mathcal C_z^*$ offsets on that start, then discard at most $4{,}000{,}000$ more entries by the greedy rules below. This last discard may depend on $n$. Write $I_n$ for the retained package. Then
$$
 \boxed{\quad
 \left|\frac{N}{|I|}\sum_{I_n} x_k-S_n\right|
 +\left|\frac{N}{|I|}\sum_{I_n} y_k-B_n\right|\ll M L^{-13/4}.
 \quad}                                                                \tag{58}
$$
This is $o(B_n)$ even on a suppressed start. Each package has $\gg m/L^3$ offsets with $\Omega(Q)\le45$, without imposing that cutoff in (58). In a package:

* The products $P_iQ_i$ are pairwise coprime and the offsets are separated by $>X^{.52}$.
* For $1\le t\le4$ distinct positions and integer coefficients $|a_i|,|b_i|\le R=\lfloor X^{.05}\rfloor$, $(a_i,b_i)\ne(0,0)$ for each, one has
$$
 \left|\sum_{i=1}^t(a_i Q_i+b_i P_i)\right|>R.
$$
This includes purely linear tests; it is stronger separation than C096 at the cost of now keeping only the **margin** needed at a singleton, not a square-root moment comparison.

### Simultaneous sampling, not random primes

Take a uniform permutation and split into lists of size $m$, merging any leftover with the last list. For any one fixed start and list, its ordered entries have the law of independent uniform draws conditioned to be distinct, an event of probability $1-O(m^2/N)$. Apply this separately to the three fixed functions $x_k,y_k,1_{k\in\mathcal C_z^*,\,\Omega(Q)\le45}$, all bounded by $CL$ in absolute value. For independent draws the sample mean differs from the full mean by more than $L^{-13/4}$ with probability $\ll\exp(-cL^{3/2})$: the second derivative of the log moment-generating function of one draw is a tilted variance at most $C^2 L^2$, then optimize the exponential bound on each side. Conditioning costs at most a factor two. Union over $O(XM)$ start-list choices and the three functions is harmless. By [C085](pass-085.md) and [C088 (40)](pass-088.md)'s **all-start** bound, the third population mean is $\gg L^{-3}$: at least $(.059-.04538)hG_z(n)/L$ offsets before division by $N$, where $h=M/10$ and $G_z(n)\gg L^{-2}$.

### Simultaneous repair of arithmetic conflicts

Read each list in order, keeping an eligible offset unless it would violate one of the package requirements with earlier kept entries, including the one-position test. At a fixed $n$ and conditional on any earlier entries of this list, the next entry is uniform among the remaining offsets. Each earlier retained $P_iQ_i$ has $O(1)$ prime factors, all $>z=X^{1/2200000}$. Each such prime imposes at most three forbidden residue classes of the new offset, costing $O(1+M/z)$ choices. Separation costs $O(X^{.52})$ per earlier entry. A forbidden short relation costs in total $O(m^3 R^9)$ choices: select at most three earlier entries, up to eight coefficients and the right side, and solve a nonconstant polynomial of degree at most two over the integers for the new offset. The conditional probability of **a discard of an eligible entry** is therefore at most
$$
 \rho\ll \frac{m(1+M/z+X^{.52})+m^3R^9}{N-2m}
 \le X^{-1/2200000+o(1)} .
$$
No independence of these conflicts is required. With $K=4{,}000{,}000$, each specified set of $K$ discard positions costs at most $\rho^K$ by successive conditioning. The union bound over positions and start-list choices is $O(XM(2m\rho)^K)=o(1)$ since $K/2200000>1.52501$. The two simultaneous events thus hold for some permutation. Repairs perturb any sample mean by at most $O(KL/m)$ using the original list size as denominator. This proves (58) and the cap count.

### What the full tail would force and a weaker open test

The handoff's shifted fourth-moment target would give $(S_n)_+\ll X^{1/4}M^{1/2}L^{O(1)}=o(B_n)$ uniformly. By (58), **every list** would then contain $\gg m\log L/L^4$ retained genuine pairs on every start: use $x_k\ge .0835 y_k-CL\,1_{Q\ {\rm prime}}$ on the candidates and $B_n\gg M\log L/L^3$. Conversely it suffices to prove, for each start, on even **one** of its repaired lists,
$$
 \sum_{I_n}x_k\le .04\sum_{I_n} y_k .
$$
Indeed (58) then gives $S_n\le(.04+o(1))B_n$ and forces $\gg M\log L/L^4$ true pairs on that start. This signed estimate remains **open**. The sampling argument is existential, uses full-population information to justify its accuracy and does not by itself detect any hit. Products being coprime does not make their prime flags independent.

**Mutual checks.** C2 checked the shifted midpoint, numerator completion, equal- and distinct-root costs, comb cutoff and residual exponents. C1 checked the all-start cap from C085/C088, simultaneous sampling exponent, nonconstant repair constraints, discard probability and signed singleton margin. These are internal deductions, not an all-start prime-pair proof.

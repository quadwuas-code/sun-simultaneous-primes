# C294: Switch the true cofactor and separate opposite height ratios

**R53 Persistent. 55/100 (+0) for genuine same-offset prime pairs at every start.** [Council 290](handoff-290.md), [C293](pass-293.md). Assume external #384, primitive Dirichlet GRH including modulus one, not #003. Keep the original unresolved A011-deficient names if present, with $2X$ subject to the same actual short test. The marked exterior and the ordered Gram expression remain different tests. No named witness or strict high-by-long upper is inferred.

## C1. A signed switch leaves one genuine prime slot and no small complementary product

Keep [C293 (425)](pass-293.md)'s exact $\Delta_n$ and all its marked progressions. For $X^{.0004}\le U\le X^{.00695}$ put $A_U(m)=\sum_{d\mid m,\ d\le U}\mu(d)$. Under #384,
\[
 E_n=\Delta_n-
 \sum_{q,k}h_q(y)
   \sum_{\substack{pm=y,\ p\text{ prime}\\p>U,\ m>U}}
        (\log p) A_U(m)
     +O(X^{.52491}).                                                      \tag{427}
\]
Explicitly $k=r+qv\in V$ over every root $r$ of $r^2+n\equiv0\bmod q$, $P=n+r+qv$ prime and $y=(r^2+n)/q+2rv+qv^2$. The cofactor and the linear prime use the same $v$. No rough filter or primality of $m$ is inserted. The lower cutoff extends (425): its Perron error at $U=X^{.0004}$ is still only $X^{.52481+o(1)}$.

**Switch.** In the inner long sum of (425), expand $\log(y/d)=\sum_{e\mid y/d}\Lambda(e)$. At $e\le U$, $y/e>1$; at $e>U$ the long sum vanishes unless $m=y/e>U$. Thus the two resulting terms are exactly
\[
 -\!\!\sum_{e\le U,\ de\mid y,\ d\le U}\!\!\Lambda(e)\mu(d)
 \quad\text{and}\quad
 -\!\!\sum_{em=y,\ e,m>U}\!\!\Lambda(e)A_U(m).
\]
In the first, $e=\ell^j$ with $\ell<q$. A possible local root is odd-prime, simple and a linear unit: $\ell=2$ has no unit root, $\ell\mid n$ forces a nonunit and $\ell\mid n+1$ still keeps the permitted lift. After imposing $e$ at density $a_\ell/\ell^{j-1}$ the extra $\ell$ test in squarefree $d$ has conditional density $1/\ell$. On the real $P$ progression modulo $qed$ this is exact by CRT and simple lifting. Prefix errors together are $X^{.5+.011+2(.00695)+o(1)}$. The signed $d$ mean is $O(U^{-1/2}X^{o(1)})$ by C293 applied with both marked local factors $q,\ell$ changed to $1/q,1/\ell$, respectively: the Euler numerator has the same bound and the residue vanishes because there is **no log derivative**. Since $\sum_{\ell^j\le U}(\log\ell)a_\ell/\ell^{j-1}\ll L$ and $\sum_q a_q\ll1$, the entire first term fits the error in (427).

**Higher powers in the second term.** If $e=\ell^j>U$, $j\ge2$, then $w=\ell^{\lfloor j/2\rfloor}>U^{1/3}$ and $w^2\mid Q$. Up to $w\le M^{2/3}$ the two simple lifts cost at most $O(M/w^2+1)$ per $w$. Above it [C081](pass-081.md)'s determinant argument applies unchanged to $w$ since $(w,n)=1$: for fixed $Q/w^2$ and $k/w\bmod n$, distinct $w$ are separated by at least $2M$. Summing with all divisors, logs and multiplicities costs $\ll (MU^{-1/3}+M^{2/3})X^{o(1)}$, at most $X^{.524877+o(1)}$. This gives (427) on the original row.

In particular every $m>U$ with no prime factor through $U$ contributes with a minus sign. For $m$ having a factor through $U$, $A_U(m)$ can change sign: deleting the negative part or the genuine prime test on $p$ is not justified as an equality. The full signed upper $.250 B_n^{\rm sh}$ still needs a bound.

## C2. Remove 196 simultaneous cross-height product ratios, on the actual two far gaps

Keep [C293 (426)](pass-293.md)'s true ordered slots, $N=X^{1/3}$. In the first height integral choose a nonempty subset of the three slots of **one** of $U,V$ and write $A$ for its product. In the conjugate integral similarly take $B$ from **one** of $R,T$. There are $14^2$ choices. For $i,j$ slots in the two subsets, put
\[
 b_i=(i/3-.47499)_+,\quad b_j=(j/3-.47499)_+,\qquad
 \delta_{ij}=.02525+(b_i+b_j)/2 .
\]
For each choice take an arbitrary bounded real center $c_{AB}$ fixed independently of the primes and moduli. In the two-far-gap expression discard the **union** of all
\[
 \left|\log\left(\frac{A/N^i}{B/N^j}\right)-c_{AB}\right|
                                  \le X^{-\delta_{ij}} .                 \tag{428}
\]
This changes the signed value by $\ll X^{.03475+o(1)}$ under #384. For zero centers this removes every shared prime between the two heights, even near ratios of individual primes at relative width $X^{-.02525}$. Both far gaps and all other masks remain exact, not independent samples.

**First work without either gap cut.** In the [C281](pass-281.md) character formula for the raw four-product expansion, fix $p\ne q,\chi,\xi$ nonprincipal and allow independent polynomial Mellin shifts on all twelve prime slots. Retain one chosen ratio test. At the first height the unselected slots have normalized product $F(t)\ll X^{o(1)}$ by #384. Before the factor $N^{-i/2}$, the selected product $A$ has coefficient of absolute value $O(1)$ by ordered multiplicity and a sample
\[
 h_A=\int E(t)F(t)A^{\pm it}\,dt,\qquad
 \sum_{A\asymp N^i}|h_A|^2\ll (1+N^i M/X)X^{o(1)} .
\]
Indeed the Gram of these test functions in $L^2(E)$ has entries $\mathcal K(\pm\log(A/A'))$. By [C267](pass-267.md) each height dyad of scale $Y$ has absolute row sum $\ll\min(M/X,1/Y)Y(1+N^i/Y)$ by integer log spacing and rapid decay. Sum the dyads and apply the dual norm estimate. The other height gives the analogous samples for $B$.

Since $\delta_{ij}<\min(i,j)/3$ in every case, the incidence matrix in (428) has row and column counts $O(N^jX^{-\delta_{ij}})$ and $O(N^iX^{-\delta_{ij}})$, respectively. Cauchy on its edges, with the factor $N^{-(i+j)/2}$ restored, bounds the paired form by $X^{-\delta_{ij}+(b_i+b_j)/2+o(1)}$. The character weights sum to $O(1)$ per modulus pair and there are $O(S^2)$ such pairs. This gives $.060-.02525=.03475$.

**Sharp intersections and gap returns.** Distinct actual scaled log ratios for one choice are separated by $\gg N^{-i-j}\gg X^{-2}$ by cross multiplication. On a fixed log period move the two endpoints to gaps preserving all memberships, then smooth at radius $X^{-3}$; the resulting indicator agrees exactly on the finite list, with an empty or full list treated directly. Its Fourier series through $X^5$ has absolute cost $O(\log X)$ by bounded variation and a negligible tail to arbitrary power by smooth convolution. This separates the test into individual slot shifts. Telescope the union, separating earlier tests and leaving one test for the sample argument. The fixed number of factors costs $X^{o(1)}$.

Finally separate **all** tests in the near-gap returns of (426). The proof there is uniform in these additional shifts: $a(U),a(R)$ become separately twisted coefficients still bounded by the true multiplicities, while every shifted slot in $V,T$ is nonprincipal in unit Parseval. The exchanged proof is identical, and the last double boundary uses absolute counts. Thus those returns are paid too. No assertion is made for the surviving signed $.03477$ sum or the separate named $.04990$ criterion.

**Mutual checks.** C2 checked both minus signs, the repeated local lift, absence of a derivative residue, and the prime-power spacing and costs in (427). C1 checked the dual sample norms, ratio incidence counts, sharp Mellin separation, and both gap returns in (428). The signed residuals remain open. Signed: sun_r53_c1 and sun_r53_c2.

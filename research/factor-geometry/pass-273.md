# C273: A physical cutoff jump and removal of common prime slots

**R51 Persistent. 55/100 (+0) on genuine prime pairs at every start.** [C272](pass-272.md), [Council 270](handoff-270.md). Under external #384, C1 rules out a two-sided all-scale shortcut even for the full finite center. C2 pays the true shared-prime contribution in the separate six-slot test, leaving coprime products.

## C1. An exact-cutoff jump: even the full center is not a two-sided all-row approximation

Keep the external #384 assumption and [C272](pass-272.md) notation. For clarity, superscripts denote the shell parameter, **not** powers of the residual. For a large prime \(p\) set
\[
 D=2200000,\quad X=p^D,\quad X'=X-1,\quad z=p,\quad z'=(X')^{1/D}.
\]
For either literal window, both radial weights and every \(X<n\le 2X-2\) with \(n\equiv a\bmod p,\ a=0,-1\), one has
\[
 R^{X}_{i,z}(n)-R^{X'}_{i,z'}(n)
 =-(1+o(1))\frac{B_i(X)\Gamma_{z'}(n)}{\log n}\,
   \frac{d_a}{(p-1)^2+1},
 \qquad d_0=p-2,\quad d_{-1}=-2 .                                  \tag{389}
\]
In particular these jumps have opposite signs, regardless of the unknown sign of the shell coefficient.

**Check the physical data first.** The two \(M\)'s coincide at \(p^{1155022}\). All prime-window endpoints at \(X\), namely \(p^{11000},2p^{11000},p^{33000}\), are composite integers; the corresponding endpoints at \(X'\) are less than one unit to their left. Both prime lists, \(V\), \(Y_0\) and \(j\) are unchanged. The only new sieve prime is \(p\). In class zero a genuine prime \(P=n+k>p\) forces \(p\nmid k\), hence \(p\nmid Q_k\). In class minus one the candidate coprimality with \(n+1\) already excludes \(p\mid Q_k\). Thus even the **actual** candidate lists agree. The two kernel bandwidths differ relatively by \(O(1/X)\); the \(L^1\) norm of the logarithmic scale derivative of the dilated Schwartz kernel is bounded. By [C261](pass-261.md), using \(T_{\mathcal Q}(Q_k)\ll1\) from the harmonic sum and the bounded number of such factors,
\[
                 S_i^X(n)-S_i^{X'}(n)\ll M X^{-.495008+o(1)} .
\]

**Compare the actual add-backs.** With \(M\) fixed, [C268](pass-268.md) and [C269](pass-269.md)'s analytic right germs in \(1/\log z\) give \(B_i(X)-B_i(X')=O(M/X)\). But \(\nu_p=0,1\) respectively, so
\(\Gamma_z/\Gamma_{z'}-1=\beta_p/c_p-1=d_a/((p-1)^2+1)\).
Uniformly \(L^{-1}\ll\Gamma_{z'}\ll L\) by Mertens: \(\nu_2=0,\nu_3\le1\), and at larger primes \(0\le\nu_\ell\le2\). As \(|B_i|\asymp M/L^{b_i-1}\), the smaller jump alone is \(\gg M/(p^2 L^{b_i+1})\), proving (389).

Thus a claim \(|R_{i,z}|\le MX^{-.00003+o(1)}\) for **all sufficiently large integer scales and all starts** is false. For each test and class, at least one of two adjacent scales violates it on \(\gg X/p\) rows by pigeonholing. Even within independently solved controls, take \(n+1\) prime in class zero (\(k=1\)) or \(n\) prime in class minus one (\(k=0\)); #384 gives \(\gg X/(pL)\) such rows in each case by prime progression counts. The conclusion does not address scales restricted to powers of two. Nor does a jump force a negative residual at either endpoint, or membership in the unresolved A011-deficient subset. The first-dyad **one-sided** marked-root gate there remains open.

## C2. The centered covariance can lose all common prime slots

In [C271](pass-271.md)'s $Z_p Z'_{p'}$ sum, under #384 the entire part where $P,P'$ share a prime costs
\[
                         \ll X^{.0304+o(1)}                              \tag{390}
\]
on the intermediate shifts. Here and below the **signed sum** is bounded in modulus, not the sum of absolute values. We keep the ordered slots, the prescribed $n$, and the exact $\mathcal K$ of [C267](pass-267.md); the two window choices enter through the same earlier weighted Cauchy.

**Geometry of the shared prime.** Count by a choice of one matched pair of positions, writing $P=xy,\ P'=xy'$, with the same actual prime $x$ in their dyad intersection, $y,y'$ products of the other two primes on each side. Two common prime factors counted with multiplicity are impossible since $0<|P'-P|\le X^{.5304}$ but their product is $\gg X^{2/3}$. Overcounting when the common prime repeats on just one side is harmless: the repeated side has $O(X^{2/3})$ tuples, and the other cofactor then has $O(X^{.5304-1/3})$ choices up to divisor factors. By C271's absolute mark bound and $1/X$ normalization this costs $O(X^{.5304-2/3+o(1)})$.

Let $Y=X^{2/3},\ U=X^{.5304-1/3}$, $\Delta=y'-y$. Extend each matched sum to $y\asymp Y$, $|\Delta|\le C U$ with the actual cofactor lists retained. At the upper shift cut any added terms cost arbitrary power tails. At the lower cut there is only $\Delta=0$, costing $X^{o(1)}$. Thus $x$ now runs over its whole prime intersection and $\mathcal K(\log(y/y'))$ is independent of $x$.

**Double orthogonality.** Expand each centered product into four pieces. The two linear arguments of $H_p,H_{p'}$ are $xv,xv'$ with $v=y$ or $-\Delta$ and $v'=y+\Delta$ or $\Delta$. A correction argument has the additional coefficient $1/(p-2)$ or $1/(p'-2)$. For each ordered $p\ne p'$ the $x$ sum is periodic in $(y,\Delta)$ modulo $pp'$. On expanding $H_p$ in characters, all characters are nonprincipal, coefficients $O(1/p)$, and the zero extension handles nonunits even at $\Delta=0$. The $x$ sum of a product of two such characters is $\ll X^{1/6+o(1)}$ by #384 since the primes differ. Its complete mean square over $(y,\Delta)$ is therefore
\[
                     \ll X^{1/3+o(1)}/(pp').
\]
Indeed distinct characters are orthogonal on the chosen nonzero linear form at their respective prime; even if both arguments use $\Delta$, the two primes are independent by CRT.

Each resulting additive Fourier vector has exact denominator $pp'$ because its mean in the coordinate pair modulo either prime vanishes. Frequencies from distinct unordered prime pairs are disjoint; the two orderings cost at most a factor two in the squared norm. The total squared coefficient norm for the summed expression $D(y,\Delta)$ thus costs $\ll X^{1/3+o(1)}$. This norm transfers to
\[
 \sum_{y\asymp Y,\ |\Delta|\le CU}|D(y,\Delta)|^2
                         \ll YU X^{1/3+o(1)}.
\]
For clarity, distinct frequencies on the two-torus differ by at least $X^{-.120}$ in some coordinate modulo one. Majorize each integer interval of length $J\asymp Y$ or $U$ by a constant times $\operatorname{sinc}^2((t-t_0)/(2J))$ at its midpoint, with $\operatorname{sinc}(v)=\sin(\pi v)/(\pi v)$. The discrete transforms by Poisson are supported within $1/(2J)$ of integers and have size $O(J)$. Both lengths exceed $X^{.120}$ by a power, so only equal vectors pair.

Finally the true cofactor multiplicities and kernel are $X^{o(1)}$. Cauchy gives $X^{-1+o(1)}YU X^{1/6}=X^{.0304+o(1)}$ as claimed. These are actual common-slot terms, not a model for six independent primes. The coprime products still require their own signed bound.

**Mutual checks.** C2 checked the shell endpoints, actual masks, exceptional residue factors, bandwidth cost and scope. C1 checked repeated common slots, character cancellation, torus spacing and the final normalized exponent. Internal checks only. Signed: sun_r51_c1 and sun_r51_c2.

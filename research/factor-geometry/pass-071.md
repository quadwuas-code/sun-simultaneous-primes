# C071: What exact short-pair failures force outside the rational arcs

**55/100 (+0).** We keep the actual no-short-pair set and do not discard any row using the nonlinear inverse theorem. The modeled quadratic contribution and small-frequency budget below are controlled on this set after lesser exclusions. This is not a bound excluding the adverse correlation.

## C1. Common floor and price of the projected pairing

Use [C065](pass-065.md)'s notation with [C068](pass-068.md)'s Siegel-free inputs: $L=\log X$, $H=\lfloor\sqrt X\rfloor$, $V=(H/2,H]$, $\sigma=10^{-15}$, $U=X^\sigma$, $R=U^{100}$, $D=U^{300}$, and $a=\sigma/10>4e$ for [C070](handoff-070.md)'s $e$. Set $P(k)=n+k,\ Q(k)=n+k^2$; use the original smooth $W(k)=w(k^2/X)$ of mass $I\asymp H$. Write
$$
 M(n)=\sum_{k\in V}W(k)\Theta(P(k)) V_R(Q(k))B_*(Q(k)),
 \qquad h=1_{(X,4X]}(\Theta-V_R B_*).
$$
On $X<n\le2X$ discard only the following:

1. The linear AP exceptions of [C067](pass-067.md) (3), $O(X^{1-9\cdot10^{-6}})$, using also C068 (A).
2. The common CRT exceptions of [C066](pass-066.md) (5), $O(XU^{-60})$.
3. If the exceptional quadratic wave has conductor $w_*>X^a$, the rows with constant $+1$ quadratic sign on legal offsets. By C068 these require $w_* /(w_*,24)\mid n$, at most $24X^{1-a}+1$ rows.

On every remaining row
$$
 M(n)\gg H X^{-a/2} L^{-C}.                                      \tag{12}
$$
In fact, starting with $M$ rather than the true prime count, C067's reconstruction of (6) uses (3) and (5) only: its errors are $O(HX^{-10^{-7}}U^{202}+HL^8U^{-1/2})$. C068's replacement for (7) and C067's reverse AP with the unchanged nonnegative selector use no nonlinear transfer either. They yield the lower floor $\gg H L^{-C'}$ unless fully suppressed, when it is multiplied by $\eta\gg X^{-a/2}/L$ by the conductor bound just imposed. Both errors are smaller than the latter floor. This is why $a>4e$ is permitted for **this model**; no stronger genuine prime bound has been inferred.

Let $F_s$ be exactly the starts in the shell with no witness at $1\le k\le H$. Take $E$ the surviving part of $F_s$ or any subset thereof, $N=|E|$,
$$
 R_E(x)=\sum_{k\in V} W(k)1_E(x-k^2)\Theta(x-k(k-1)),\qquad M_E=\sum_{n\in E} M(n).
$$
The functions are real (zeros occur in conjugate pairs), so $\langle R_E,h\rangle=-M_E$ exactly. Use $\widehat f(\alpha)=\sum_x f(x)e(-\alpha x)$ and normalized Lebesgue measure on the circle. For $0<b\le3/20$ write $\Pi_b$ for restriction in frequency to the arcs $\mathfrak M_b$ of radius $U^b/X$ about reduced fractions of denominator $\le U^b$. Their measure is $\ll U^{3b}/X$. The AP discrepancy of $h$ in C067 is in fact $O(XL^2/U)$ uniformly on subintervals and classes modulo $\ell\le U$: retain the exact formula remainder there, since $\sqrt X L^2+X^{1-.00004} U L+U^{203}L^{O(1)}=o(X/U)$. Splitting into classes at the central denominator and using partial summation therefore gives
$$
 \sup_{\mathfrak M_b} |\widehat h|\ll XL^2 U^{-1+2b},\qquad
 |\langle\Pi_b R_E,h\rangle|\ll NHL^3 U^{-1+5b}=o(M_E).           \tag{13}
$$
Here $|\widehat R_E|\ll NHL$ is enough. This pays the original $b=1/20$ and also the enlarged $3/20$ projector, uniformly down to singletons.

**Concentration on the same mask.** Suppose $N\ge X^{1-a}$. In the complement of $\mathfrak M_{3/20}$ define
$$
 \mathcal B=\{\alpha:-\Re(\widehat R_E\,\overline{\widehat h})
                  \ge U^{-1/16}|\widehat R_E\widehat h|\}.
$$
Then
$$
 -\Re\int_{\mathcal B}\widehat R_E\,\overline{\widehat h}\ge (1-o(1))M_E,\quad
 \int_{\mathcal B}|\widehat R_E|^2\ge N^2 U^{-1/10-o(1)},\qquad
 \int_{\mathcal B}|\widehat h|^2\ge X U^{-1/10-o(1)}.                \tag{14}
$$
Indeed $\|h\|_2\le X^{1/2+o(1)}$, and $\|R_E\|_2^2\ll NHL^2+N^2 X^{o(1)}$ by the difference of squares bound below. Thus the adverse part off $\mathcal B$ and off those arcs is $\ll NH U^{-1/16+o(1)}=o(M_E)$. Use (13), the exact pairing and Cauchy twice. This is a **necessary** joint energy and phase condition, not an exclusion. The powers in (14) allow losses of $X^{o(1)}=U^{o(1)}$ at fixed $\sigma$.

## C2. The signed collision test and a genuine-weight obstruction to a cardinality-only estimate

Take $z_{nk}=W(k)\Theta(n+k)$, $Q_{nk}=n+k^2$, and $K_b(t)=\int_{\mathfrak M_b}e(\alpha t)\,d\alpha$. For the **same** surviving $E$, Parseval gives
$$
 \|(1-\Pi_b)R_E\|_2^2=\mathcal D_E+
 \sum_{\substack{n,n'\in E\\ n\ne n'}}\sum_{k,k'\in V}z_{nk}z_{n'k'}
 \left(1_{n-n'=(k'-k)(k'+k)}-K_b(Q_{nk}-Q_{n'k'})\right).       \tag{15}
$$
Here $0\le\mathcal D_E=\sum_{n\in E}\|(1-\Pi_b)R_{\{n\}}\|_2^2\ll NH L^2$ by projection contraction and injectivity on a row. At a collision $d=k'-k$, $j=k'+k$ have the same parity, $n-n'=dj$ and $P-P'=d(j-1)$. Thus the physical off-diagonal **without** its centering is at most $N^2X^{o(1)}$ by counting divisors of $|n-n'|$. The diagonal is negligible against $N^2 X^{-a-\epsilon}$ for $N\ge X^{1-a}$ and sufficiently small fixed $\epsilon>0$. An upper bound of this order on the **signed** off-diagonal would contradict (14) at $b=3/20$; the unsigned divisor count does not suffice.

**Why the mask matters.** Even retaining the actual $\Theta(n+k)$ and using only rows surviving the three lesser exclusions, there are sets $E'$ of size $X^{1-a}\le N'\ll X^{1-a}$ for which
$$
 \|(1-\Pi_{3/20})R_{E'}\|_2^2\gg (N')^2 U^{-.08}.               \tag{16}
$$
These are not asserted to lie in $F_s$. Fix a prime $q\asymp U^{.18}$ by Bertrand's postulate. At least $q/2$ start classes $i\bmod q$ have at least $X/(2q)$ surviving rows each since the total discarded count is $o(X)$. Use all such classes, in number $m$. Let $G_i$ be the output sum $R$ on just the surviving rows of class $i$. Its total weight is $\gg XH/q$: linear AP (3) at modulus one and partial summation give $(1+o(1))I$ per surviving row since the conductor-one wave mass is $o(1)$ by [C066](pass-066.md) (1), or the linear-outlier argument in [C068](pass-068.md).

Each $G_i$ is supported on at most $(q+1)/2$ output residues, namely $i$ plus squares. Uniformly for $|v|\le 1/(100X)$, nonnegativity and support in $(X,4X]$ give $|\widehat G_i(v)|\gg XH/q$. By finite Parseval on the modulated residue masses and Cauchy on their support,
$$
 \sum_{j=1}^{q-1} |\widehat G_i(j/q+v)|^2
 \ge \left(\frac{2q}{q+1}-1\right)|\widehat G_i(v)|^2.
$$
The $q-1$ arcs here are disjoint and outside $\mathfrak M_{3/20}$ since $q>U^{3/20}$ and distinct rational centers are separated by at least $1/(qU^{3/20})$. Thus each $G_i$ has integrated energy $\gg (XH/q)^2/X$ there.

Select uniformly $t=\lceil 3q U^{-.1}\rceil$ of the $m$ classes without replacement. For any complex $v_i$ the expected squared modulus of their selected sum is
$$
 \frac{t(m-t)}{m(m-1)}\sum_i|v_i|^2
 +\frac{t(t-1)}{m(m-1)}\left|\sum_i v_i\right|^2 .
$$
Use this with the Fourier coefficients and integrate over those arcs. Since $t=o(m)$ some union $E'$ has energy there $\gg t XH^2/q^2\asymp(N')^2/t$, where $N'\asymp tX/q$ and $N'\ge X^{1-a}$. This proves (16), a power larger than the proposed target. The same example obstructs any smaller projector. It does **not** show that the high-energy band can correlate adversely with $h$, or that actual short failures concentrate in these classes. Both a wider paid projection and information special to $F_s$ remain possible.

**Mutual checks.** C2 checked the exact common exceptions, strengthened AP remainder, projection price and joint phase condition. C1 checked the collision kernel, single-row diagonal, prime-class sampling, arc separation and exponents. Both approve. Neither an obstruction on an artificial mask nor a budget inequality proves that even one genuine failure exists.

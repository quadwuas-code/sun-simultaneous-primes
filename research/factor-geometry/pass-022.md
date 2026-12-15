# C022: Real neighboring rows and a phase-matched artificial test

**55/100 (+0).** C1 finds a necessary coupling across actual rows, including the full range of smaller semiprime sides. C2 constructs an artificial table retaining even [C021](pass-021.md)'s phase caps but missing those couplings. Jointly checked. Neither assertion gives a strict saving against the composite count.

Use [C017](pass-017.md): $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'=\#\{p\}$, $z=(X')^{1/28}$, $W=X'V(z)\gg n/\log^3 n$, $\mathcal S$ the squarefree $z$-rough rows. Write $D=z^{1.3}$. The unmarked $\mathcal U_7$ has all factors $>D$ and $\Omega(Q)\le7$; $\mathcal T_4$ instead has least factor $\ge n^{.08}$ and $\Omega(Q)\le4$. The [B020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bfc6b2372196e9915d49161776695ce829f98a79/research/pointwise-sieve/pass-020.md) and [B019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/49ba62368c91726aff42377c56e60ff9c092dc60/research/pointwise-sieve/pass-019.md) lower bounds have different scopes; do not transfer them.

## C1: A necessary cluster law at every large input

Choose **any** subcollection of incidences $(k,d)$ with $k\in\mathcal S$, $d\le \sqrt Q$ a prime divisor of $Q$, and write $m=Q/d$. In particular one may select just the semiprimes on either pool above. For every fixed positive integer $L$, all but $o(W)$ selected incidences have at least $L$ preceding and $L$ succeeding selected incidences of the form
$$
 (k+rd,d),\quad 0<|r|\le R=(\log n)^4,\qquad r\ \text{even}.
$$
One may even let $L=o(\log n)$ grow. The $o(W)$ is absolute on this scale; the claim can be vacuous on a small subcollection.

Indeed $d\le n$ and for each $d$ there are at most two residue classes since $k^2\equiv-n\bmod d$. With $d\le n/\log^5n$, partition the $k$ interval into pieces of length $Rd$. In each class and piece discard the first and last $L$ incidences, at most $O(L(1+n/(Rd)))$ per prime in total. Summing uses $\sum_{z\le d\le n,\ d\ {\rm prime}}1/d=O(1)$ by Mertens, so costs $O(Ln/\log^4 n)=o(W)$. The remaining $d>n/\log^5n$ lie in $O(\log\log n)$ dyadic boxes and cost $o(W)$ by C017. Differences of the odd primes $p$ force even $r$ since $d$ is odd.

Every such neighbor simultaneously requires
$$
 p'=p+rd\quad\text{prime},\qquad
 m'=m+2rk+r^2d,\qquad dm'=(k+rd)^2+n.
$$
In a semiprime selection $m'$ is prime as well; in a general selection this last primality need not hold. This is a necessary multirow target, not a lower bound for any of these configurations.

## C2: Preserving the marginal phase cap without preserving neighbors

Work **only on sufficiently large squares**. Strengthen C021's surrogate, leaving $k,p$ and all original composite labels unchanged. For fixed $A,B>0$ one may specify an arbitrary modulus $b_k\le\log^B n$ for each replaced prime $Q$. The new label $Q^*=dm$ satisfies
$$
 1<Q^*/Q\le1+\log^{-A}n,\quad Q^*\equiv Q\bmod b_k,\quad
 n^{.99}<d<n^{.995},\quad d,m\text{ primes }1\bmod4.
$$
In addition to C021's preserved low divisor bits, memberships, short weights and [C018](pass-018.md) window, one can keep the C021 upper bound for any phase set $I\subset\mathbb R/\mathbb Z$ with $J\le n^{.005}$ interval components:
$$
 \#\{(k,d):d\mid Q^*,\ U\le d<2U,\ \{k/d\}\in I,\ k\in\mathcal S\}
 \ll |I|W/\log n+n^{.994},\qquad n^{.75}<U\le2n.
$$
Yet **not one** added smaller-side incidence has a second row in its class modulo $d$, even allowing the opposite class.

To prove this, keep the C021 cyclic box assignment: on each full dyadic box $[U,2U)\subset(n^{.99},n^{.995})$ the assigned count $N_U$ is $O(W/\log n)$. There are $\gg U/\log n$ candidate primes $d\equiv1\bmod4$; reserve half. Split the phase circle into $M=\lceil n^{.03}\rceil$ equal cells. For a fixed $k$, a given cell pulls back under $d\mapsto\{k/d\}$ into $O(T)$ intervals of length $O(U/(TM))$, $T=n/U$, by the derivative bound $k/d^2\asymp T/U$. Each fits in an interval of that order, at least a constant times $n^{.95}$. The ordinary one-dimensional upper sieve as in C017 (sieve at $n^{.001}$ with remainder $O(n^{.008})$ per interval) gives $\ll U/(M\log n)$ choices in the cell after summing.

Process the assigned rows greedily in this box. On the nonreserved half, veto primes dividing $kn$ and stop using each of the following once its count reaches the indicated ceiling, for a sufficiently large constant $K$:
* individual prime $d$: $\lceil KW/U\rceil$;
* individual phase cell in this box: $\lceil KW/(M\log n)\rceil$.

At most $O(U/(K\log n))$ primes and $O(M/K)$ cells have filled, so these restrictions together still leave $\gg U/\log n$ choices by the preceding cell estimate. Also veto $d$ if an earlier assignment to $d$ used $k'\equiv\pm k\bmod d$. If blocked, defer the row. Every deferred row thus accounts for $\gg U/\log n$ distinct conflicts. Each already assigned $(k',d)$ can cause conflicts for $O(n/U)$ possible integers $k$ in the whole interval. Therefore there are
$$
 O(N_U n\log n/U^2)=O(n^{.02}\log n)
$$
deferred rows at most, using $N_U\le n$. Give each a **different** reserved prime avoiding $kn$. Even if all land in one phase cell, these extra rows are negligible against $W/(M\log n)$. No untouched row with $d\mid Q(k')$ can satisfy $k'\equiv\pm k\bmod d$ for a changed row: that would force $d$ to divide its original prime $Q(k)>d$.

Finally choose $m$ in the stated size window in the unit class $Qd^{-1}\bmod \operatorname{lcm}(4,b_k)$, which is $1\bmod4$ since the original prime $Q$ is an odd sum of two squares. [Siegel–Walfisz, Theorem 5.4](https://arxiv.org/pdf/1403.4085#page=12) at the two endpoints, subtracting prime powers and dividing by a log, gives $\gg_{A,B} n^{1.005}/\log^{A+B+1}n\gg n$ choices. As in C021 avoid previously used large primes and factors of original labels. No new larger side lies below $4n$.

The phase set meets $\le M|I|+O(J)$ cells per box. This gives $O((|I|+J/M)W/\log n)$ new incidences, with $J/M\le n^{-.025}$; arbitrary dyadic intervals meet only constantly many assigned boxes. Add C021's genuine bound on the unchanged rows. Individual new $d$ also have multiplicity $O(W/d)$.

**Limit.** If the changed mass were $\gg W$, its isolation would violate C1's law despite the retained marginal cap. We have not proved the original prime mass has that size, nor that every artificial model lacks neighbors. The changed entries violate $Q=n+k^2$ and are not Sun counterexamples. The real challenge is to save against the total across clusters, not to count the isolated exceptions again.

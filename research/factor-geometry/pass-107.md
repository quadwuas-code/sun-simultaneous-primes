# C107: A rotated determinant count and a disjoint fourth sample

**55/100 (+0).** For the near-square estimate, adapting the integer basis to the input frequency gives a sharper tail bound and a smaller shared-frequency kernel ceiling. On the separate longer window, three samples select positive records and a disjoint fourth sample tests the exterior, keeping every start. Neither remaining upper is established.

## C1. Rotate the inverse matrix into a short modular hyperbola

Keep the **exact** [C105 handoff](handoff-105.md) kernel and [C106](pass-106.md) orientation. For $\xi,\eta\in\mathfrak M_*$ with $\|\xi-\eta\|\le1/(4h)$ outside (65), we improve the row and column bound on the block product to
$$
 \boxed{\displaystyle
 \operatorname{meas}\{|Q|\ge H/\sqrt P\}
 \ll X^{o(1)}(X^{-.748}P^2+X^{-.845}P^3),
 \qquad 1\le P\le X^{.172}.}                                             \tag{77}
$$
In particular we improve the coefficient of $P^3$ by a factor $X^{.065}$ over (75b). We do not assume a new pruning of either original frequency.

The [C104 (71a)](pass-104.md) and [C105](pass-105.md) small-box argument still gives the two rank alternatives with $P'=PX^{o(1)}$, $N=H/h$. Indeed $N/P'\to\infty$, both projections are injective by $\mathfrak D$, and $P'/H=o(X^{-.012}/h)$. Below suppress harmless $X^{o(1)}$ losses by writing $P$ for $P'$.

### Full rank: a basis adapted to the input frequency

Take a lift $|\eta-\xi|\le1/(4h)$ and $0\le\xi<1$. For a matrix in (71a) write
$$
 AD-BC=q^2,\quad 1\le q\ll P,\quad |B|\ll Ph^2,\quad
 e=A+B\xi-q\ll P/N,\quad E=C+D\xi-\eta(A+B\xi)\ll P/H^2 .
$$
Thus $D-\eta B=(q^2+BE)/(q+e)\ll q$ since $P/N=o(1)$. By Dirichlet at length $hX^{-.012}$ choose coprime integers $r,p$ with
$$
 1\le r\le hX^{-.012},\qquad \beta=p-r\xi,\qquad
 X^{-.012}\le\lambda=h|\beta|\ll X^{.012}.
$$
The lower bound is exactly the exclusion $\mathfrak W$ of [C097](pass-097.md). Choose $rp'-pr'=1$ with $r',p'=O(h)$ and write $\beta'=p'-r'\xi$. Change basis:
$$
 \begin{pmatrix}m&b\\t&c\end{pmatrix}
 =\begin{pmatrix}A&B\\C&D\end{pmatrix}
  \begin{pmatrix}r&r'\\p&p'\end{pmatrix}.
$$
For fixed $q$ the new entries satisfy
$$
 m=(q+e)r+B\beta\ll Ph\lambda,\qquad
 b=\frac{\beta'm-q-e}{\beta},\qquad
 t-\eta m=rE+\beta(D-\eta B)=o(1),\qquad mc-bt=q^2.
$$
In particular $m=0$ would give $t=0$, impossible. For each $m\ne0$ the two integers $b,t$ occupy intervals of lengths
$$
 \ll U=1+Ph/(N\lambda),\qquad \ll V=1+|m|/h
$$
respectively. They obey $bt\equiv-q^2\bmod |m|$ and determine $c$, hence the entire original matrix. This uses the narrow output interval for $t$, and the small input error $e$ for $b$.

### Count the rectangle including the degenerate lines

At $1\le |m|\le h$ fix $t$ first. The count is $\ll1+U(q^2,m)/|m|$ per $m$ since any solution has $(t,m)\mid q^2$. Summing over $|m|\ll\min(h,Ph\lambda)$ costs $\ll X^{o(1)}Ph\lambda$ by $U\ll Ph\lambda$ and
$$
 \sum_{1\le j\le Y}(q^2,j)/j\le \tau(q^2)(1+\log Y).
$$
For $|m|\asymp M\ge h$ use $V=1+M/h$ and $D_0=\max(1,(U^2V^2/M)^{1/3})$. We claim a total $\ll X^{o(1)}MD_0$ in each group. If either length is $\le D_0$, fix that coordinate first and use the preceding gcd bound for the other; both lengths are $\ll M$.

Otherwise let $m_0=|m|$, $b=b_0+x$, $t=t_0+y$ with integer interval origins. As in [C103](pass-103.md), pigeonhole multiples of $(t_0/m_0,b_0/m_0)$ in $\lceil U/D_0\rceil$ by $\lceil V/D_0\rceil$ bins. This gives $1\le d\ll UV/D_0^2$ and residues $a\equiv dt_0$, $a'\equiv db_0$ modulo $m_0$ with $|a|\ll m_0D_0/U$, $|a'|\ll m_0D_0/V$. Taking a least absolute residue $c_0$ of $d(b_0t_0+q^2)$ gives
$$
 dxy+ax+a'y+c_0=jm_0,\quad |j|\ll D_0,\qquad
 (dx+a')(dy+a)=aa'+d(jm_0-c_0).
$$
The bound on $j$ follows from $dUV/M\ll D_0$. Nonzero products give $X^{o(1)}$ choices each by divisors. Unlike the bounded determinant in C103, a **zero** product is allowed here. For at most one $j$ this happens and fixes $x$ or $y$. Returning to the original congruence bounds these lines by $O(1+(U+V)(q^2,m)/|m|)$ solutions. Summing proves the claim.

Since $M\ll Ph\lambda$, the total number per $q$, up to $X^{o(1)}$, is
$$
 \ll Ph\lambda+
 (Ph\lambda)^{2/3}\big[(1+Ph/(N\lambda))P\lambda\big]^{2/3}
 \ll P X^{.252}+P^2X^{.155}.
$$
For the second term use $h^{4/3}N^{-2/3}\lambda^{2/3}\ll X^{.154667}$; the part from the $1$ in $U$ is $\ll Ph\lambda$ since $P\lambda\ll h$. Each matrix admits length $O(P/(qH^2))$ in $\eta$ by (71a). Summing in $q$ proves (77) at full rank.

### Rank one: weight each primitive direction separately

For a first primitive direction $(u,a_*)$ in C105 the count of those with $u\asymp U_0$ is $\ll1+U_0P/H$ by C106's area argument. Here $hX^{-.012}\le u\ll hP$. For the two-dimensional $(m,j)$ case of C105, **before** paying for the smallest $u$, the measure per direction is $\ll X^{o(1)}P^2h^2/(uH^2)$. Summing in dyadic groups gives
$$
 \ll X^{o(1)}\frac{P^2h^2}{H^2}\left(\frac{X^{.012}}h+\frac P H\right)
 \ll X^{o(1)}(X^{-.748}P^2+X^{-1.020}P^3).
$$
For the collinear $(m,j)$ case, even the crude sum of C105's per-direction bound is
$$
 \ll X^{-.976+o(1)}P^2(1+Ph^2/H)(1+P^2h/H).
$$
This fits (77) through $P=X^{.172}$. Symmetry gives the columns.

### Gram consequence

Now $\int|Q|^4$ on the retained row is $\ll X^{1.328+o(1)}$: (77) costs $X^{o(1)}(X^{1.252}+X^{1.155}P)$ per dyadic amplitude group, and the lower range $|Q|\le X^{.414}$ costs $X^{.828}\int |Q|^2\ll X^{1.328+o(1)}$ by [C101](pass-101.md). Thus C106's same-$\eta$ Gram argument gives
$$
 |G(\xi,\zeta)|\ll X^{1.524+o(1)},\qquad
 1.524=.480+(.760+1.328)/2 .
$$
In (75a) one may now use $X^{-.570}$ and $Z=X^{.335}$ at cost $X^{1.954+o(1)}$ since $2(.335)-1-.240=-.570$. The one-sided upper on the remaining outer pairs is still open; this is neither a near-square prime-pair theorem at width $X^{.24}$ nor a hit at a square.

## C2. Test the exterior on a held-out fourth sample, without selecting the starts by its flags

Keep all [C106 (76)](pass-106.md) candidates, the actual shift, suppression and $T=D^{2500}$. There is a family of 16 fixed splits of the **integer offsets**, common to all starts, each with four disjoint samples. Every offset occurs in each role exactly once across the family. Distinct samples in a split are separated by more than $B=\lceil X^{.02485}\rceil$. Each split individually gives the following equivalent test. This is a deterministic existence statement, not an independence assertion about primes.

On a start set $S_j=16\sum_{k\in j} x_k$, where $j=1,2,3,4$ labels a sample, with the original zeros off $\mathcal C_z^*$. In samples 1,2,3 separately take C106's cyclic records $r_{jk}$ of the **scaled** entries $16x_k$ on that sample's candidates, in increasing circular order. Write $A_j=(S_j)_+=\sum r_{jk}$. In sample 4 keep the unchanged exterior and charge, scaled to $16y_k,16c_k$, and set $C_4=16\sum_{k\in4}c_k$.

Take ordered tuples with one eligible entry from each respective sample. Require that no prime $p>X^{.5002}$ divides two of their $P_iQ_i$ products. Also, with $R=\lfloor X^{.03435}\rfloor$, require
$$
 \left|\sum_{i=1}^4(a_iQ_i+b_iP_i)\right|>R
$$
for every integer choice $|a_i|,|b_i|\le R$ with **only** $(a_4,b_4)\ne(0,0)$ required nonzero. In particular this excludes the original four-slot resonances and even purely linear relations involving slot four. Call the tuples $\mathcal J_n$. Put
$$
 \mathcal V=\sum_{X<n\le2X}
 \left(\sum_{\mathcal J_n}r_{1 k_1}r_{2 k_2}r_{3 k_3}\,16 y_{k_4}
                    -A_1 A_2 A_3 C_4\right).
$$
There is **no $S_n>0$ filter**. At fixed split the three training weights and their sums do not consult the fourth sample's hit flags. For every fixed $\epsilon>0$,
$$
 \boxed{\displaystyle
 |\mathcal V-\mathcal H|
 \le\epsilon\mathcal H+O_\epsilon(X^{1.0497+o(1)}M^2),\qquad
 \mathcal H=\sum_n (S_n)_+^4 .}                                           \tag{78}
$$
Thus $\mathcal V\ll X^{1.0498}M^2$ is equivalent to the [C105 handoff](handoff-105.md)'s corrected mixed upper by C106. This is not a proof of the upper.

### Split by adjacent block labels

Partition offsets into consecutive blocks of length $B$ (possibly shorter last block). Give block $b$ and one extra block past the end independent uniform labels $d_b$ modulo four. For each $(t,u)\bmod4$ form labels $e_b=d_b+tb+u$. Put all offsets of block $b$ in role $e_b+1$ if $e_b=e_{b+1}$, and leave the block unused in this split otherwise. Adjacent retained blocks have the same role, giving the stated separation. There is exactly one $t$ for which a given block is retained and then exactly one $u$ per role.

For any fixed split and role each block is assigned with probability $1/16$, independently within each parity of block index. For every start, simultaneously on all 16 splits and all four roles, we may require
$$
 |S_j-S_n|\le E,\qquad E=L^2\sqrt{MB}.
$$
Indeed the independent centered block contributions in each parity have ranges $O(BL)$, with $O(M/B)$ blocks. The log moment generating function has second derivative bounded by the squared range for each term (tilted variance); exponentiating and optimizing the resulting quadratic gives tail $\ll\exp(-cL^2)$ at $E/2$ on either parity. Sum over all starts and roles. The same proof balances the candidate counts to within $E$ after scaling, so each sample has $\gg M/L^3$ genuine candidates by [C085](pass-085.md). One may fix the labels before any individual query; the existence proof uses the whole array.

### Why the signed fourth sample is not an independent prediction

Before exclusions the summand is exactly $A_1A_2A_3 S_4$. If $S_n<-E$ all three records vanish. Otherwise it differs from $(S_n)_+^4$ by $O(E((S_n)_++E)^3)$ by telescoping, hence by at most $\epsilon(S_n)_+^4+O_\epsilon(E^4)$.

Each offset forbids $O(1+MX^{-.5002})=O(B)$ partners via the large primes, by [C096](pass-096.md)'s root count. Given the three anchors there are only $O(R^8)$ forbidden last offsets via the displayed relations. For fixed coefficients with $a_4\ne0$ the last polynomial has successive differences of magnitude $\gg M$ and constant sign. With $a_4=0$ there are $O(1+R/|b_4|)$ choices, summing to $O(R\log R)$ over $b_4\ne0$ per choice of the first six coefficients.

Writing $U=(S_n)_++E$, the removed terms cost
$$
 \ll U^2 BML^2+U^3(B+R^8)L
 \le\epsilon(S_n)_+^4+
 O_\epsilon(E^4+L^4(B^2 M^2+R^{32}))
$$
as in C106, using positive record mass and leaving the exact $C_4$ debit intact. Now $E^4=L^8 M^2 B^2$, $B^2=X^{.0497+o(1)}$ and $R^{32}\le X^{1.0992}$. Summation with divided $\epsilon$ proves (78). The samples share the same start and arithmetic, so disjointness alone gives no estimate of the remaining exterior. No start, including a possible singleton failure, has been discarded.

**Mutual checks.** C2 checked the basis change, denominator range, degenerate lines, rank-one counts and Gram exponents. C1 checked the common label family, parity concentration, distances, resonance and total fourth-moment budget. These are internally checked deductions, not external verification.

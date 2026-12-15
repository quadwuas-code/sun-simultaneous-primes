# A036: Removing the switched prime cutoff and isolating a signed least-factor test

Use [A031](pass-031.md)–[A033](pass-033.md) on the same rectangle and prescribed legal residue pair $c=(a,b)\bmod W$, with **fixed** squarefree $m>0$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$. Work in units
\[
  U=.08e^\gamma T_c V_c(X^{.08})\sim F_m I_X/(L N_{PQ}(W)).
\]
All results are proposed internal deductions. We keep $\Theta(Q)$ on genuine primes, not prime powers.

## A1: No smoothness restriction on the switched modulus

For A032's rectangular prime-slot masks with least exponent $z=.0808$ or higher, let the two Mellin groups have sizes $Y_1 Y_2\asymp X$, $\max Y_i\le X^{\kappa+o(1)}$. A032's divisor-weighted distribution estimate with main term $g_*(d)M_c$ extends to **all** squarefree $d\le D=X^\delta$, $(d,W)=1$, provided
\[
  0<\delta<\min(47/300,\ .49-\kappa/2).
\]
In particular the shifted lattice is not being evaluated with the assumption that $P$ is a unit at every sieving prime. The proof handles nonunits separately, as follows.

### Terms touching a prime slot

For $p\mid(d,P)$ we have $p\ge X^z$, so $p\nmid 2m$ for large $X$. Then
\[
 Q\equiv mr^2(1+mr^2)\pmod p.
\]
The rows are $r=0$ or $r=\pm s$ if $s^2=-1/m\bmod p$ is soluble, and the offsets $k$ are respectively $0$ or $1$ modulo $p$. The local exponential sum $R_p(P,h')$ at a CRT-adjusted frequency is $1$ at an inert prime and $1+2\cos(2\pi h's/p)$ at a split prime.

Do not take absolute values frequency by frequency here. First bound the entire physical contribution where $(d,P)>1$, in the weighted sum of absolute errors over $d$. For fixed $(r,k)$ the divisor charges are bounded by $(1+B)^{\omega(Q)}=X^{o(1)}$, with the mask multiplicity bounded. Ignoring $W$ for this upper bound, the number of candidate pairs summed over possible offending primes is at most
\[
 3\sum_{X^z\le p\le D}(R/p+1)(H/p+1)
 \ll RH X^{-z}+(R+H)L+D .
\]
This saves a power relative to $I_X$; in particular the final summand is $D$, not $X$.

The zero mode of this same contribution is negligible separately. The number of roots at any $p\mid d$ is at most four, and $N(P)\ll X^{-.01}L^{O(1)}$ as in A032. Its total is bounded by
\[
 \ll X^{-.01}L^{O(1)}
 \sum_{X^z\le p\le D}(X/p+1)
 \sum_{\substack{d\le D\\p\mid d}}(4B)^{\omega(d)}/d
 \ll X^{.99-z+o(1)} ,
\]
since the squarefree inner sum is $\ll_B L^{O_B(1)}/p$. Subtracting this zero mode from the physical count bounds the **combined** nonzero modes of the nonunit part in the required weighted absolute norm over $d$.

### Returning to the unit expansion

For nonzero frequencies the characters mod $d$ in A032 vanish on the removed nonunits automatically. At frequency zero use the same local expansion, replacing each principal component by the constant $p g_*(p)$ also at nonunits, leaving the other characters zero there. On units the recombined factor is the root count; on nonunits it is the constant. Thus the product is bounded by $4^{\omega(d)}$, and this modification costs at most the preceding zero-mode bound. This justifies the grouping by nonprincipal support $q$ and leaves exactly the A032 main term, including its $W$ normalization. The small-$q$ cancellation and character orthogonality apply unchanged since $Wq\ll\min Y_i$.

For the other frequencies the two exponents in A032 are $.755+1.5\delta$ and $(1+\kappa)/2+\delta$, both strictly below $.99$. This gives the asserted estimate with arbitrary fixed logarithmic saving. Consequently the A032 Selberg price in units $U$ is still $2/\delta$ per unit unordered shape volume, now even if the Selberg radius passes $X^z$. Fixed boxes and upper approximations to piecewise smooth shapes suffice; the strict exponent slack absorbs fixed small partition losses. Examples:

| group cap $\kappa$ | available $\delta$ | price rounded up |
|---|---:|---:|
| $.620$ | $.1566$ | $12.772$ |
| $.668$ | $.1559$ | $12.829$ |
| $.710$ | $.1349$ | $14.826$ |
| $.700$ (entire retained triple interval, largest vs rest) | $.1399$ | $14.296$ |

This removes a technical obstruction but does not undercut [A035](pass-035.md)'s $5.49$ countermodel.

## A2: Same-offset signed quotient, with every tagged modulus inside the actual prime level

Keep A032's successful set: $Q$ prime, $P$ squarefree with at most three factors, least $\ge X^z$, at most one $\le X^y$, $y=.210$, and for triples $X^{.347}<P^+(P)<X^{.700}$. Weight by $1-\ell/2$, $\ell$ the number of factors through $X^y$, in addition to $W_X\Theta(Q)$. A032 gives the lower mass in units $U$ at least
\[
 1.487-2(.104177+.003802)/.15-2(.001782)/.13
 =.019864615\ldots
\]
in the liminf. We deliberately use the older prices here.

Set $\beta=.322$. Remove just those remaining triples whose least factor exceeds $X^\beta$. If their sorted exponents are $a_1\le a_2\le a_3$, then $a_1+a_2<.653+O(1/L)$, $a_3\le .356+O(1/L)$. The two smaller slots are in $(.322,.347]$, the third above $.347$; they cost a symmetry factor $1/2$ for the first two. The resulting simplex area after symmetry is at most $(.009)^2/4+o(1)$. A032's $.15$ switch applies to these boxes, with largest versus rest of size at most $X^{.653+o(1)}$. Their debit in units $U$ is at most
\[
 \frac{2}{.15}\frac{(.009)^2}{4(.322)^2(.347)}+o(1)<.00751+o(1).
\]
Thus the residual mass $M$ has $\liminf M/U>.01235$.

For the same pairs in the cell define
\[
 J=-\sum_{\substack{P=pu,\ p\ {\rm prime}\\ X^z\le p\le X^\beta}}
 W_X\Theta(Q)\, w(p)\,\mu(u)\,\mathbf1_{\mathcal E(p,u)},\qquad
 w(p)=1-\tfrac12 1_{p\le X^y}.
\]
Here $\mathcal E$ requires $u$ squarefree with $P^-(u)>\max(p,X^y)$ and either $\Omega(u)=1$ or $\Omega(u)=2$ with $X^{.347}<P^+(u)<X^{.700}$. Thus $p$ is unique. All tagged primes fit inside A031's level with exponent slack $.0012$. The **sign on their quotient** is not contained in that estimate.

Write $G_0$ for the untagged good mass (primes and semiprimes with least factor above $X^\beta$), $G_1$ for the tagged semiprime mass, $B$ for the remaining triple mass. Exactly
\[
 M=G_0+G_1+B,\quad J=G_1-B,\quad
 G_0+G_1\ge(M+J)/2 .
\]
Consequently the one-sided gate
\[
 \boxed{\liminf J/U\ \ge -.010}
\]
would give $\liminf(G_0+G_1)/U>.00117$ and the A033 row conclusion with **two** factors instead of three. The A035 shadow respects the old prices including the small added debit, but it has $G_0=G_1=0$, hence $J/U\le-.01235$ in that model. The gate rules it out. This is an explicit target for a new correlation, **not** an estimate of the signed sum.

**Mutual checks.** A2 checked A1's local roots, the cutoff in the geometric count, zero-mode extension and group exponents. A1 checked A2's symmetry factor, numerical margins, uniqueness and signed identity. Both sign.

**Milestone 50/100 (+0).** The nonunit extension is a distribution result; the two-factor conclusion still requires an unproved comparison. Neither settles both primes or all inputs.

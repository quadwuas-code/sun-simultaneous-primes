# B295: Trim dual gcds and prescribed residue lists; remove simultaneous physical resonances

**R53 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 290](handoff-290.md). Distinct classical scopes; no cross-credit.

## B1. Two fixed-root deletions inside the surviving central band

Keep [B294 (215)](pass-294.md) and its actual smooth $\widetilde W_R$, on [B292](pass-292.md)'s support. Assume the basic row estimate is unpaid, so $z<.3596+o(1)$, since otherwise $(z-\pi/2)/2\ge.0683$. Put $B_0=f\,{\rm lcm}(v,v')=R/P$. In the **linear** sum at the actual character $\Psi$ one may remove the union of
\[
 \gcd(h,R)\ge X^{.0010},\qquad
 h\bmod b_0\in\mathcal T_{ii'},                                    \tag{218}
\]
where $b_0$ is the part of the first $c$ supported away from $R$, and $\mathcal T_{ii'}$ may be any prescribed list of at most $X^{.022}$ residues for the pair. For example one can remove centered residues with absolute value below $X^{.022}/3$. The total price is $\ll X^{-.03855+o(1)}$ in $\mathcal F$ units. The second cut is optional; it is not a simultaneous claim for the union over all possible lists. For conjugate symmetry order the two labels once, use that first $c$ in both orientations and negate the list on transposition; do not take both different moduli together.

**Common primes.** Work first with complete transforms as in (216). The terms with a prime of $P$ dividing $h$ and the exceptional-prime subtractions are negligible by [B283](pass-283.md)'s absolute estimates. On $b\mid h$ for $b\mid B_0$, write $h=bk$. CRT in $\widehat F(h)/R$ leaves the smaller normalized transform at $k$ modulo $R/b$ times $\prod_{p\mid b}T_{p;i,i'}(0)/p$. The latter is at most $\gcd(b,D_{ij})/b$ in absolute value by [B281 (195)](pass-281.md); a prime present in only one label gives zero. Here $D_{ij}$ is the product of coincident common slopes. On each central dyad $|h|\asymp H$, the length $O(H/b)$ and modulus $R/b$ have the same quotient as before up to constants. Thus the B294 argument costs
\[
            \ll X^{-.06735+o(1)}\gcd(b,D_{ij})/(db)
\]
in Gram units before $a_i\overline{a_j}/N_d^2$: use the spatial sum below $H_0$ and the geometric denominator above it. The surviving small period is no larger. The weights $1_{\gcd(h,B_0)\ge X^{.0010}}$ expand into $1_{b\mid h}$ by divisor inversion with $b\ge X^{.0010}$ and subpower coefficients. For fixed first label and second $v'$, the row argument in (213) gives
\[
 \sum_{c'}\gcd(b,D_{ij})/b
 \ll X^{o(1)} \sum_{r\mid b} (r/b)(C_0/r+1)
 \ll X^{o(1)}(C_0/b+1).
\]
Hence after summing the actual labels the first deletion saves $.06835$ before rescaling by $X^{.0298}$. Merely using a complete-transform gcd loss without the row constraint would not give this price.

**Coprime residue cut, including overlaps.** Since $c$ is cubefree and prime to its own conductor, the part supported on $R$ divides $(v')^2$. Thus $X^{.0465-o(1)}\ll b_0\ll X^{.0615}$, and $bb_0\ll X^{.2717+o(1)}$ is shorter than every central dyad ($H\gg X^{.2866-o(1)}$). Apply the same divisor expansion to the complement of the first deletion, including $b=1$. In each chosen class write $k=b_0l+t$ (using $b^{-1}$ modulo $b_0$ to find $t$); the reduced transform at this index is exactly the transform at $l$ of the reduced spatial function under $x\mapsto\bar b_0 x$ multiplied by $e_{R/b}(-t\bar b_0x)$. The inverse is modulo $R/b$. The slope distinctness at $P$ is unchanged and this linear twist is harmless in (216). The new $Y$ in (216) increases by $b_0$; the geometric prefactor above $H_0$ is unchanged, with the numerator phases still linear. Consequently the Gram cost per class before the label normalization is
\[
 \ll X^{o(1)}(X^{-.06735}b_0^{-1/2}+P^{-1/4})/d .
\]
All selected classes together cost $\ll X^{-.06860+o(1)}/d$. Use the B283 absolute omissions only on the union as needed, not once per possible residue. The bound (214) survives per pair as the first cut costs at worst $X^{-.06735+o(1)}/d$ there. Proceed to the eight-label square cut and then (204) as in B294.

The remaining fixed character is unchanged; in particular $|L_{ii'}(h)|\ll X^{.0005+o(1)}$ by (195), instead of $X^{.0386+o(1)}$. This does not price the simultaneous central remainder. No midpoint council or change of target.

## B2. A uniform nonresonance deletion on the physical strip and its signed discrepancy

Keep [B294 (217)](pass-294.md)'s exact $E_S$ and both mark types. At absolute cost $X^{-.002+o(1)}$ in those normalized units (also for $C_S$), one may require $(e,n(n+1))=1$ and the following simultaneous property. For **every** divisor $d>1$ of the actual $e$, every $k_0^2=-n\bmod d$, $P_0=n+k_0$, and every nonzero integer vector of height $\max(|a|,|b|,|c|,|t|)\le X^{.0095}$,
\[
 \left\|\frac{a k_0+bP_0+c\overline{k_0}+t\overline{P_0}}{d}\right\|_{\mathbb R/\mathbb Z}
       > X^{-.040}.
\]
Bars denote inverses modulo $d$. This simultaneously treats direct and reciprocal phases up to the physical progression length in exponent. Unlike [B269](pass-269.md), this is an **additive** statement, not a lower bound for multiplicative character order.

Indeed the deleted exceptional divisors of $n(n+1)$ in $e$ cost $\ll X^{-.0464+o(1)}$ in reciprocal mass, since all mark primes exceed $X^{.0464}$. This accounts also for the legal root at a prime of $n+1$; we are pricing that root, not calling it illegal. For the rest, if the displayed bound fails, write $u$ for the least absolute representative of the numerator. Put
\[
 N=n(n+1),\qquad A=N(a+b)-c(n+1)-t,\qquad B=Nbn+tn.
\]
Using $N\overline{k_0}\equiv-(n+1)k_0$ and $N\overline{P_0}\equiv n-k_0$ gives
$d\mid (Nu-B)^2+nA^2$. This integer is polynomially bounded and nonzero. Indeed $A=0$ first forces $a+b=0$ by the height, then $c=t=0$; $u=bn$ is impossible since $b\ne0$, $|u|\le d X^{-.040}<n$.

On $D'\le d<2D'$ there are therefore at most $X^{.038+o(1)}(1+D'X^{-.040})$ possible bad divisors by counting the vector and $u$, then divisors. Since $d>X^{.0464}$, summing reciprocal masses and then all multiples $e$ loses only logarithms and gives $O(X^{-.002+o(1)})$. Delete the **whole** such label for every root. Each label costs $\ll X^{o(1)}/e$ absolutely: count its boundedly many roots on $|I|\ge X^{.90}$, with $e\le X^{.8907}$ and all taper, prime-log and normalization losses subpower. For $U_e$ expand all $d'\mid e$; the same bound follows from $f_{e/d'}\ll 1/(e/d')$ and the unrestricted root count for $d'$. Thus the deletion applies before attempting cancellation, even on the centered terms without a full physical divisibility condition.

This prices a thin set only. It gives no bound on the two prime weights along the surviving $j$ intervals or the joint $E_S$ at $.00000596$. No endpoint of the strip is enlarged.

**Mutual checks.** B2 checked the CRT reduction, row cost, class dilation, physical coefficient normalization and cut order. B1 checked the additive inverse identities, nonzero integer, dyadic counting and centered strip price. Internal checks only. Signed: sun_r53_b1 and sun_r53_b2.

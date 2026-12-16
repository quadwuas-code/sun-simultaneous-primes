# A282: A signed short cancellation and a positive native progression center

**R52 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A281](pass-281.md), [Council 280](handoff-280.md). The two windows, selectors and symbols remain separate. Both tests are classical; no new designated start has been solved.

## A1. A signed high-arity sublist is negligible, including every crossing on it

Keep [A281](pass-281.md)'s original guarded short rows, $a_k,x,\mathcal R,b=-A_Z$ and small-$J_n$ test. Put $\ell=\log L$, $t=\exp(\ell^{5/2})$ and $j(x)=\#\{q\mid x:q\text{ prime},\ w<q\le t\}$. Split the actual $B_n$ at $j=0,1,\ge2$. Then
$$
 B_{n,\ge2}=o(M_n),\qquad
 B_{n,1}=-\!\!\!\sum_{\substack{k\in\mathcal R,\ \Omega(x)=4,\ j(x)=1\\p\le Z}}
 a_k\,\#\{f\mid x/q:f\text{ prime},\ f>Z/q\}+o(M_n),                    \tag{282.1}
$$
where $q$ in the latter sum is the unique small prime. In particular the first cancellation concerns the joint signed total, not absolute values or each arity in isolation.

**The signed low-divisor cancellation survives these masks.** For each of the three $j$ bins, summing $a_k A_Z(x)$ over its entire $\mathcal R$ costs $O_D(H_s L^{-D})$ for each fixed $D$. The unpartitioned sum is [A280](pass-280.md)'s replay of [A279](pass-279.md); for $j=0$ repeat it with $t$ in place of $w$. For $j=1$ use
$$
 \sum_{\substack{w<q\le t\\q\ {\rm prime}}}1_{q\mid x}
             \prod_{\substack{r\le t\\r\ {\rm prime},\ r\ne q}}(1-1_{r\mid x}).
$$
Truncate the product as in A279 at even order $h=2\lceil C_D\ell\rceil$. A retained or first omitted squarefree label $e$ now includes the marked prime. The modulus is $[e,d]\le Zt^{h+2}<R$ for each $d\le Z$, because $\ell^{7/2}=o(U)$. Grouping errors costs only a further divisor power, paid by A280's extension of (277.1). In the unsigned first omitted complete main the free marked choice costs at most $\omega(e)=h+2$, absorbed by the same factorial bound with order $h+2$ and $\sum_{r\le t,\ r\ {\rm prime}}g_r\le 2\ell+O(1)$. In the retained signed main the A279 harmonic bound still applies ($e=X^{o(1)}$, $Z/e$ above a fixed power); the possible marks cost at most $\omega(e)$ times the old absolute product bound. Restore squarefreeness after this estimate using the **unexpanded** indicator, bounded by one on $w$-rough sites, and A280's bad-offset and mean-square estimates. Subtraction gives the third bin.

**Return all small arities.** If $p\le Z$ and two distinct primes are at most $t$, then $\Omega(x)\le4$ is impossible since $t^2 Z^2<X$. Even one such prime precludes $\Omega(x)\le3$. In the one-mark four-factor case every pair avoiding $q$ exceeds $Z$ since its complementary product is at most $tZ$; all triples exceed $Z$. Thus $3-\#\{\text{pairs}\le Z\}$ is exactly the count in (282.1). For $p>Z$ a composite with $m\le Z$ has zero coefficient; the remaining low arities have total absolute cost $O(E_n)=o(M_n)$ by (280.1). Primes have neither mark. This proves (282.1), with **both** signs from the $Z$-to-center crossings already included.

The one-mark cost is a true four-factor count with a large prime in $(Z/q,Z]$, not the priced $p>Z$ edge. It and the zero-mark signed five-factor and higher sum remain to be compared at scale $M_n$. This does not treat the separate dominant-composite branch or alter the original projection gates.

## A2. A fee-accurate simplification of the center, and its adverse triple sign

Keep all [A281](pass-281.md) native selectors, flags, actual weights and **the original discrepancy** $\mathcal D$. At $q>z$ prime let $e_q=\#\{k^2,k,l,1\bmod q\}$ count distinct residues. Put
$$
 F=(n+1)\Delta(l^2-k)(l^2-l)(l^2-1),\qquad
 J^*=\sum_{\substack{s\le Y,\ P^-(s)>z\\(s,F)=1}}^{\rm sf}
       \mu(s)\prod_{q\mid s}(q-e_q)^{-1}.
$$
Include $s=1$. Uniformly on every contributing edge,
$$
 J(u)=J^*+O(X^{-.00198}),\qquad J^*=\rho(228800)+o(1),\qquad
 \rho(228800)>0.                                                    \tag{282.A2}
$$
Only the **first** replacement has the stated power precision.

Indeed modulo $q\nmid r$ one can count roots in $n$ rather than $u$. The four forbidden classes in A281 are the negatives of the four residues above. The linear primes exceed $Y$; thus $J(u)$ equals $J^*$ with the extra restriction $(s,x)=1$. The absolute Euler majorant is bounded by $\prod_{z<q\le Y}(1+1/(q-4))=O(1)$ by Mertens. All prime factors of $x$ exceed or equal $p\gg X^{.00198}$ by A281, hence deleting their restrictions costs $O(X^{-.00198})$. The resulting error in $\mathcal P$ on a single actual row is $O(HM X^{-.00198+o(1)})$, counting at most $\tau(x)$ choices at an edge. Even on summing the rows this is $o(1)$ times the sum of their A271 floors, not necessarily an absolute singleton error. Keep the exact flagged return from A281 outside this block.

For the second assertion removing $F$ costs $O(1/z)$ since it is nonzero of polynomial size; replacing the remaining denominators by $q$ costs $O(\sum_{q>z}q^{-2})=O(1/z)$. Both allowances exceed the precision $\lambda^2=z^{-88}$. With $a=\log Y/\log z=228800$, the limiting signed sum is
$$
 \rho(a)=1+\sum_{j=1}^{\lfloor a\rfloor}\frac{(-1)^j}{j!}
       \int_{t_i\ge1,\ \sum t_i\le a}\prod_i\frac{dt_i}{t_i}.
$$
In fact the reciprocal prime masses at $t=\log q/\log z$ converge on each subinterval of $[1,a]$ to $dt/t$ by Mertens. Take products and bracket the simplex by finite boxes; ties have negligible mass by the squared reciprocal tail. All orders are fixed. Differentiating the integrals at noninteger $a>1$ and writing $a=\sum t_i$ on the moving face gives $a\rho'(a)=-\rho(a-1)$. With $\rho=1$ on $[0,1]$, this yields $a\rho(a)=\int_{a-1}^a\rho(t)\,dt$ by continuity for $a\ge1$. A first zero is impossible.

Hence the center is not asymptotically neutral: on any actual triple $x=pdu$ in this band ($d,u$ prime), $W=-4(1-|h|/H)\log x$ and its **positive** principal contribution is eventually at least $2\rho(a)(1-|h|/H)L^2$. No density of such triples is assumed. Even arities cancel in $W$; higher odd ones can have the other sign. A fixed tiny constant is not a power saving. Neither this sign nor the fee-accurate cofactor deletion inside the center bounds the weighted $\mathcal D$ or the net $\mathcal P-\mathcal D$ on the selected rows.

**Mutual checks.** A2 checked A1’s three real masks, marked truncation, squarefree restoration and low-arity signs. A1 checked A2’s four residues, cofactor deletion budget, limiting simplex integral and triple sign. Internal checks only. Signed: sun_r52_a1 and sun_r52_a2.

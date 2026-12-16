# A371: Local negative supply and genuine block rematching

**R61 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [A370](pass-370.md). Separate classical comparisons; no new prescribed start.

## A1. A cap on matched weight, not a count of possible edges

Use [A361](pass-361.md)'s guarded square rows, each tested parameter separately, [A363](pass-363.md)'s surviving list and [A369](pass-369.md)'s genuine signs. At each actual prime $p$ retain middle positive demand $.0001<A<.02$ and both negative lobes at all $A'$, counting overlap twice. Each copy has capacity $a_k=W(k)\Theta(n+k)$ on its own site, with every true mark and prime required.

First restore the original $s$ intervals. By [A361](pass-361.md) and [A353](pass-353.md), changed copies on either side have total weight $o(M_n)$. The sum of positive parts by $p$ changes by at most this cost. In **any** feasible flow the weight incident to those copies is likewise negligible, even if one changed source can see many large sinks. Do not delete every sink reachable from it.

For a remaining source $4s/U<A<.02$. A matched sink at this same $p$ with $f'\ge f e^{-.01U}$ has $4s'/U<.06$, forcing the first negative lobe and $B'\le4s'/U$ since $C'>T'/3>8/27$ by [A342](pass-342.md). With $f'=f$ replace $.06$ by $.02$.

For $\rho\le.06$ bound all such first-lobe copies with $B'<\rho$ once. Drop primes from the required list only inside [A365](pass-365.md)'s mixed upper: its marked support and [A368](pass-368.md)'s grouped error still fit since $pf'\le Z$. For fixed $f',a',b',c'$ the negative $p$ interval has the identical log width $\log a'$ and [A278](pass-278.md)'s same upper. The $A',v_*'<\eta$ strips (either cut) cost $O(\eta)$ in the limsup by the same five-mark estimate, independently of the interval center. Now $C'\ge1-9\rho/4$ and the three retained companion product in scaled logs is at least $1-\rho$. The factor $A'$ cancels $1/A'$ and its integration costs at most $B'$. With A365's $d^{-1}$ simplex and four choices the limsup in $M_n$ units is at most
$$
 \frac{8600}{4\cdot4\cdot3!\cdot18(1-9\rho/4)(1-\rho)}
 \int_0^\rho B'^3\,dB'
 =\frac{8600\rho^4}{6912(1-9\rho/4)(1-\rho)}.
$$
This gives $<.00001984$ and $<.00000022$, respectively. These caps provide **no** lower bound on genuine negative capacity. Remote $f'$ and the signed gate remain unpaid.

## A2. A second injection on the literal signed residue

Keep [A370](pass-370.md)'s $L_B^-,R_B^+$, not [A368](pass-368.md)'s optional certificate. For each actual $(n,h)$, both orientations separately, use all tags and off-profile cells. [A361](pass-361.md) restored the short or sparse, large-common-prime and duplicate-start cuts at their separate absolute prices; [A340](pass-340.md)'s mixed cut rejects no genuine pair. Thus summing over **all** original anchors gives exactly $\sum_l A_l T(l,u)=R^{-1}\sum_{I\ni u\ {\rm active}} A(I)/A(I)=F(u)$. Keep the active windows and [A364](pass-364.md)'s injection fixed. Every remaining prime, root, layer, endpoint, internal gcd and mark flag belongs to the individual unit. Even [A366](pass-366.md)'s neighbor-dependent deletion already marked vertices on the old lists; no pair flag remains to test between two survivors.

Tile the integers from zero in blocks of $H_*=\lfloor R X^{-.000041}\rfloor$ sites, clipping to the physical offset interval. At the first coordinate $c_J$ of each nonempty clipped block freeze
$$
 W_J=w_h F(c_J)\log(n+(c_J-h)^2)\log(n+c_J^2).
$$
Count the genuine unused adverse and favorable copies as $A_J,P_J$. Pair the first $\min(A_J,P_J)$ in physical and then tag order on each side, across tags but never across blocks. All other copies retain their signs. Then
$$
 A_*-P^{\rm rem}=\sum_{J:F(c_J)>X^{-.000041}} W_J(A_J-P_J)+o(D). \tag{371.A2}
$$
Indeed $|\Delta F|\le H_*/R$, the log product changes by $O(LH_*/M)$, and freezing all units and dropping low activation together cost $O(\#E\,HM L^2 X^{-.000041})=o(D)$ by [A271](pass-271.md): $.52501-.000041=.524969<.52497$. This includes shortened ends and uses bounded layer multiplicity, not any supply estimate.

**Mutual checks.** A2 checked A1's strip repair, first-lobe restriction and fourfold capacity integral. A1 checked A2's anchor contraction, unary eligibility, endpoint and low-activation costs. Internal checks only. Signed: sun_r61_a1 and sun_r61_a2.

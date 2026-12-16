# A356: A shorter mixed-height test and true anchor contacts

**R59 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [A355](pass-355.md). Separate classical tests; no new prescribed start.

## A1. A sharper arithmetic cutoff inside the retained height range

On [A355 (355.1)](pass-355.md)'s actual middle set $J_1=\log J$ and
$$
 T'_n=\max(4/U,J J_1^2\Xi_n).
$$
Then the integral in (355.1) on $T'_n< t\le T_n$ is $O(M_n/J_1)$ in absolute value, even for **any** one subinterval of this range. The same holds on any chosen sublist of actual sites using a common such interval. In particular $T'_n\ll J_1^2/(J\ell^3)$ on the tested $(5,2)$ profile.

**Short-distance and long-distance arithmetic bounds.** If the range is nonempty put $T=T'_n=J J_1^2\Xi_n$. For an actual endpoint distance $d=|s-\beta|$, the integral of $\sin(t(s-\beta))/t$ over an interval above $T$, with the original bump factor, is $O(\min(1,1/(Td)))$. Indeed up to $1/d$ use $|\sin(td)|\le td$, and above it use partial integration with the decreasing positive $1/t$ times the bump (its argument is $o(1)$ up to $T_n$); $d=0$ gives zero.

For $d\ge1/\Xi_n$, [A353](pass-353.md)'s true total mass costs $O(J M_n\Xi_n/T)$. Below that split at $1/T$ and then into dyadic annuli. Each costs at most
$$
 O(M_n(J\Xi_n/T+L^{-10}))
$$
by the actual translated endpoint bound (353.1), using radius capped at $U$ since $d\le U/4$. There are $O(1+\log(T/\Xi_n))=O(J_1)$ such annuli, not $O(\log(TU))$. Summing proves the claim on all six endpoints without a new smooth transition. The test below $T'_n$ remains signed and open.

## A2. Pay all rational contacts with the actual anchor in the large prefixes

Use [A355](pass-355.md)'s remaining jumps with their **original** test $|d_v|>b_{nh}$. For any fixed prime $P\le X^2$ call a second prime $q$ a contact if $q=P$ or, with $a=\min(P,q)$, $b=\max(P,q)$,
$$
 \min_{1\le t<a}t\|tb/a\|_{\mathbb R/\mathbb Z}\le\eta .
$$
For either $\eta=X^{-.000050}$ or $\eta=X^{-.00010}$ and $q\asymp Q\ge X^{.089}$, there are $\ll Q\eta X^{o(1)}$ possible $q$, uniformly in $P$.

Indeed if $P<q$, use integers $t\le P\eta$ and $0<|e|\le P\eta/t$ with $tq\equiv e\bmod P$. Since $t<P$, each pair gives $O(Q/P)$ choices. If $P>q$, use $t\ll Q\eta$ and $0<|e|\ll Q\eta/t$ with $q\mid tP-e$. The integer is nonzero since $|e|\le q\eta<P$, so it has $X^{o(1)}$ divisors. Summing the harmonic series gives the bound including equality.

At a true high unit mark all nine primes of $x'$ and the genuine terminal $t'$ of [A303](pass-303.md). By [A352](pass-352.md) and one eligible edge,
$$
 X^{.090}\le q\ll X^{.268392}\quad
 \big(P_*\le X^{.540}/(p'a_i a_j)\big)
$$
for each such mark. For fixed anchor and side each possible $q$ allows $O(1+R/q)=O(R/q)$ offsets since $q\mid x'y'$. Thus for any one fixed $P$ the number of true high units with a contact is $\ll R\eta X^{o(1)}$ on that entire side, including all allowed long shifts.

Take $\eta=X^{-.000050}$, and remove the union over **all** prime divisors of the actual anchor $P_kxP_ly$. This is after [A353](pass-353.md) and the older graph deletions. The prefix count changes by $\ll R\eta X^{o(1)}$ uniformly since there are $O(L)$ such primes. Keep the old large-jump indicators; by A355's diagonal identity the absolute cost is $\ll\#E\,H M\eta X^{o(1)}=o(D)$. The signed test on the remaining true units is not proved.

**Mutual checks.** A2 checked A1's band limits, sine-integral endpoints, annular count and profile. A1 checked A2's two orientations, ten large tags, original jump mask and absolute price. Internal checks only. Signed: sun_r59_a1 and sun_r59_a2.

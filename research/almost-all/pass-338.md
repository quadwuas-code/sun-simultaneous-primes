# A338: Moving lag packets and the full short linear rejection

**R57 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [A337](pass-337.md). Separate classical comparisons; no new prescribed start.

## A1. Even moving remote lag packets cannot supply a substantial equal-mark debit

Use [A337](pass-337.md)'s true opposite pairs, $w=mf$, $G=G(z)$, $J=\log\ell$. For each $m,f$ one may now select **any** union of at most $D/\ell^{42}$ lag intervals, total length at most $2wD$, where
$$
 D=L/(GJ^3).
$$
The full sum of $a_k+a_{k'}$ over pairs with selected $s=k'-k$ is $o(M_n)$, even selecting the intervals after seeing the sites. They need not be close to zero. This limits possible compensation by such actual pairs; it does not control the signed mass on the entire lag range.

**Average the arithmetic loss.** Restrict to $0<|s|\le H_s$. For fixed $m,f$ and one ordered pair of roots, the allowed $s$ occupy a single progression modulo $w$. In A337's $\mathfrak S(s)$ omit $v\mid w$ and primes above $L^2$ at bounded loss as there. Primes below seven cost $O(1)$, and for the others $(1-\beta_v)^{-1}\le1+6/v$. Expand over squarefree $d$ supported on the remaining primes. The polynomial $B_s$ of A337 is degree seven with leading coefficient two, giving at most $7^{\omega(d)}$ roots modulo $d$ in the progression index. For an interval of length $wR$ this yields
$$
 \sum_s\mathfrak S(s)\ll\sum_d\frac{42^{\omega(d)}}d(1+R/d)
 \ll\ell^{42}+R
$$
by Mertens and the convergent square sum. Thus the entire selected set costs $O(D)$ per root pair.

**Mark mass.** In fact $\sum_{m,f}1/(mf)\ll J^2$. Count each $m$ by any eligible triple and $u$, allowing all choices for an upper. As in [A336](pass-336.md), the smallest scaled log $r$ in $u$ restricts the $c$ mass to $O(r)$, the other three logs exceed $.5$, and summing $r$ against reciprocal primes costs $O(1)$. Only $a,b$ cost $O(J)$ each; the $f$ band costs $O(1)$. Thus (337.2) gives a normalized bill $O(DGJ^2/L)=O(1/J)$, plus negligible rounding since $D\le L^4$ and each root pair permits only $O(D)$ selected shifts. This replaces, not supplements, (337.1).

## A2. Charge the remaining linear failures through $X^{1/600}$

Work only on the narrower survivors after [A337](pass-337.md), with all prior rejections removed in order. Put $s=P^-(P_{k'}P_{l'})$. Charge exactly the surviving labels with $s\le X^{1/600}$ as $B^P_\pm$. Thus $s>z$ and $s$ is outside A332's band; these are genuine linear failures, not new labels. Both linear values on the remainder have at most $600$ prime factors with multiplicity, since each is $O(X)$. On profiled cells
$$
 B^P_+\ge .340(2.9999)B^P_- -o(D).                           \tag{338.A2}
$$

**Fill the gap and pass the whole old band.** Set $d=\log_U X^{1/600}=5\xi/3$. Force $s$ and forbid the union of linear roots at every smaller prime. Keep the original band even when above $s$, and keep all exclusions on $x'$ and $v'$ through their A336–337 cutoffs. A positive cap prevents any linear failure at $q',r'$ since the root fixes those residues and its witness has both linear primes. The other tags exceed $X^{1/600}$. Thus each local selection is independent of $t'$ in the complete calculation. Count a failure once even if a second marked divisor exists.

In A336's notation use
$$
 c=5.44+17\xi/12,\qquad
 a\ge1.50-23\xi/12-o(1),\qquad
 \sigma^2\le1.12^2+.85^2+25\xi^2/9+o(1).
$$
Indeed the two linear forms now cost at most $2d,d^2$ in normalized mean and variance. Since $\xi<.207$, $a\ge1.10325-o(1)$ and $\sigma^2\le2.095925+o(1)$, hence $a>.76\sigma$. A336's clipped-tail ratio is at least
$$
 1-\frac1{1+.76^2-(\sqrt{1+.76^2}-.76)^2/4}>.340 .
$$
The product $U^{d+2c+1.12}=U^{12}X^{.00450}$ covers the forced factor, both square factors and the correction prime. The same pooled rounding on the frozen weights and profiled terminal ratio prove (338.A2).

The two real primes are not secured by a factor cap. Retain the exact off-profile difference and signed complement on $p'>X^{.150}$. The residual genuine-failure comparison is open.

**Mutual checks.** A2 checked A1's degree-seven loss average, true shift supports, harmonic mark bound, normalization and moving interval scope. A1 checked A2's first-failure partition, support, clipped-tail constants, true linear cap and remaining signed gap. Internal checks only. Signed: sun_r57_a1 and sun_r57_a2.

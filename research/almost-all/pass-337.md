# A337: A physical limit on nearby compensation and a stronger fourth-cofactor payment

**R57 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [A336](pass-336.md). Separate classical comparisons; no new prescribed start.

## A1. Nearby actual negatives at the same $m,f$ can cover only negligible mass

Use [A335 (335.1)](pass-335.md) on the original guards. For each residual positive site $k$ mark every negative site $k'=k+s$ at the **same** $m,f$, retaining genuine $p,Q$ at each end (they may differ). Write $w=mf$, $J=\log\ell$, $L=\log X$, $G=G(z)$ from [A331](pass-331.md). Then
$$
 \sum_{\substack{\rm such\ pairs\\0<|s|\le w L/(G\ell^4)}}(a_k+a_{k'})=o(M_n).
 \tag{337.1}
$$
This includes the bounded sign multiplicities. The zero shift is impossible by A335. No assumption about how to assign the negatives among positives is needed.

**Integer upper on true pairs.** Let $1\le D\le L^4$ be the allowed distance in units $w$. For fixed $m,f$ the two offsets are roots of $n+k^2$ modulo $w$, with at most $4^8$ ordered pairs of roots since $w$ has eight distinct primes. Fix their residues; there are $O(D)$ possible $s$ in their difference class. For each $s\ne0$ use the progression of $k$ modulo $w$ on the original interval. At primes $v\le X^{.01}$ outside $w$, forbid roots of
$$
 (n+k)(n+k^2)(n+k+s)(n+(k+s)^2).
$$
Every true pair survives since the remaining quadratic factors exceed $X^{.48990}$. The one-site forbidden fraction $\beta_v$ satisfies $1-\beta_v=(1-1/v)(1-g_v)$ by [A271](pass-271.md). Outside primes dividing
$$
 B_s=2s(4n+s^2)(n+(n+s)^2)(n+(n-s)^2)
$$
the two sites have disjoint forbidden residues by substitution, so the survival fraction $1-2\beta_v$ is at most $(1-\beta_v)^2$. At exceptional primes it is at most $1-\beta_v$. Thus relative to the squared one-site product the loss is
$$
 \ll \mathfrak S(s):=\prod_{v\mid B_s,\ v\ {\rm prime}}(1-\beta_v)^{-1}\ll\ell^3.
$$
The omitted primes of $w$ cost $1+o(1)$ since all exceed $t$. For the last bound use $\beta_v\le3/v$, the nonzero small local factors and Mertens through $L^2$; larger divisors contribute $1+o(1)$ as $0<|B_s|\le X^{O(1)}$.

As in A271, an integer upper square of radius $X^{.10}$ works: the mean log divisor is at most $.06L+O(1)$, so a fixed fraction of the normalizer survives. Complete obstructions give zero. CRT rounding is $X^{.20+o(1)}$ by divisor-power coefficients and at most six roots per prime. Mertens gives $G(X^{.01})\ll G$. Including $a_k+a_{k'}\ll L$ the cost per shift and root pair is therefore
$$
 \ll \frac{H_s G^2}{w L}\mathfrak S(s)+X^{.20+o(1)}.
 \tag{337.2}
$$

There are at most $X^{.010+o(1)}$ choices of $m,f$; $\sum 1/(mf)\ll J^7$ by Mertens from $t$ to $D_0$ and the fixed prime band for $f$. Thus rounding is negligible and the main divided by $M_n\asymp H_s G$ is $O(DG\ell^3J^7/L)$. Set $D=L/(G\ell^4)$, permitted by $G\gg L^{-2}$. This proves (337.1). Distant negative sites can still occur; the full signed test is open.

## A2. Extend the actual fourth-cofactor payment after the enlarged least-factor deletion

Stay on [A336](pass-336.md)'s narrower $p'\le X^{.150}$ labels, with the entire signed complement separate. After charging $B^x$ there, remove the actual weighted failures $B^v_\pm$ whose first prime $s=P^-(v')$, $v'=y'/(q'r't')$, satisfies
$$
 U^{.72}<s\le U^{.85}.
$$
These lie strictly beyond [A334](pass-334.md)'s deletion; earlier $x'$ failures still have priority. Each such cofactor is genuinely composite since $v'\gg X^{.94602-4/2200000}$. On profiled cells
$$
 B^v_+\ge .367(2.9999) B^v_- -o(D).                         \tag{337.A2}
$$
The residual labels satisfy $\Omega(v')\le229$ instead of $270$ from the preceding cutoff alone: $U\ge X^{.00485}$ and $v'\ll X^{.94602}$, so $.94602/(.85\cdot .00485)<229.48$. This is **not** a genuine fourth-prime guarantee.

**Joint first-prime test.** Force $s$ as above, excluding all smaller prime divisors of $v'$, enforcing A336's entire $x'$ test through $U^{1.12}$ below $p'$ and retaining the two linear screens. In the root index use A334's lifted classes at $q',r'$, with $p'$ inert for the fourth cofactor. The upper and lower of A336 with cutoff $(c-T)_+$ have
$$
 c=5.015+2.25\xi,\qquad a\ge1.075+(1.25-2/2200)\xi-o(1),\qquad
 \sigma^2\le1.12^2+.85^2+(1.25+2200^{-2})\xi^2+o(1).
$$
Indeed two quadratic residues up to the respective cutoffs cost at most $2(1.12+.85)$ in normalized mean, and the full linear screens cost $(1+2/2200)\xi$, up to $o(1)$. For $.057<\xi<.207$ these bounds give $a>.80\sigma$, so A336's clipped-tail ratio exceeds $.367$ by $1-[1+.8^2-(\sqrt{1+.8^2}-.8)^2/4]^{-1}>.367$. Here $U^{.85+2c+1.12}=U^{12}X^{.00450}$ covers the forced prime, square and correction term on the original frozen weights. The same pooled rounding and profiled terminal ratio prove (337.A2).

Keep off-profile differences exact and subtract the displayed sublist only from both sides together. The signed residual, including later composite failures, is unpaid.

**Mutual checks.** A2 checked A1's true same-mark progression, cross-site resultants, integer upper and local range. A1 checked A2's fourth-cofactor priority, complete moments, clipped ratio, support and factor cap. Internal checks only. Signed: sun_r57_a1 and sun_r57_a2.

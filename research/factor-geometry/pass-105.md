# C105: Sharper spectral tails and simultaneous character packing

**55/100 (+0).** Near squares the strongest remaining block products occupy too little space to obstruct the variance bound. Separately, a small family of residue classes covers the rows with large character imbalance, even when a different character is chosen at each start. Neither result rules out an isolated failure.

## C1. A level-set bound for matched blocks, including the collinear case

Keep the original middle spectrum $\mathfrak M_*$ and [C101 (65)](pass-101.md)'s kernel $P_h S Q$; $Q(\xi,\eta)$ in this section is the **block product**. We no longer need the extra individual deletion $\mathfrak Z$ of [C104 (71)](pass-104.md). On $|\xi-\eta|\le1/(4h)$ outside (65), for every $1\le P\le X^{.110}$ the pairs with $|Q|\ge H/\sqrt P$ have measure on **each row and each column**
$$
 \boxed{\displaystyle
 \ll X^{o(1)}\big(X^{-.780}P^3+X^{-.748}P^2\big).}                          \tag{73}
$$
Consequently the following region costs $\ll X^{1.476+o(1)}$ in absolute integral for any two inputs on $\mathfrak M_*$ of norms $O(\sqrt X L)$:
$$
 |Q|\ge X^{.445},\qquad |Q|^5\ge X^{1.984}|S(\delta)| .                    \tag{73a}
$$
This pays **every** $|Q|\ge X^{.460}$ up to logarithmic slack, and reaches $X^{.4468}$ where $|S|\le X^{.250}$. The first threshold $X^{.460}$ can also be paid exactly, as checked below. These are deletions from a sufficient positive-majorant test, not an estimate of the remaining signed sum.

### Full rank: use the narrow output interval when counting the matrices

Put $N=H/h$. The differencing and small-box proof of C104 gives $K\ge N/P'$ matches with $P'=PX^{o(1)}$, in its notation
$$
 |r|\le cH,\quad |r-t|\le ch,\quad
 |e|=|\xi r-a|\le c/h,\quad |e-f|\le c/H,\quad f=\eta t-b.
$$
They include zero. Both projections are injective even without $\mathfrak Z$: if two $(r,a)$ agree, their difference gives $|t|\le2ch$, $|\eta t-b|\le2c/H$, impossible for nonzero $t$ by $\eta\notin\mathfrak D$ for small fixed $c$. Interchange the projections for the reverse assertion. Equality of integer determinants is unchanged, so the two ranks agree.

At full rank (71a) holds with $P'$. For each admissible $q\ll P'$, $B\ne0$, $A$ is fixed. Now lift $\eta$ within $1/(4h)$ of $\xi$. By C104's formula for $\eta$, the allowable $D$ range has length $O(|B|/h)$, and $AD\equiv q^2\bmod |B|$ imposes a single class modulo $|B|/\gcd(A,B)$. Since $\gcd(A,B)\le q^2\ll (P')^2=o(h)$, this leaves **only $O(1)$ choices**, not $O(q^2)$. The $B=0$ case is still in (65). Using C104's count of $B$ and summing $P'/(qH^2)$ over $q\ll P'$ gives measure
$$
 \ll X^{o(1)}(Ph^2+H)(Ph/H)P/H^2
 \ll X^{o(1)}(X^{-.780}P^3+X^{-.760}P^2).
$$

### Rank one in each projection need not mean rank one jointly

Write the matches as
$$
 (r,a)=m(u,a_*),\qquad (t,b)=j(v,b_*),\qquad
 \epsilon=\xi u-a_*,\quad \phi=\eta v-b_*,
$$
using primitive directions with $u,v>0$. There are $K$ distinct integers in each projection. Thus
$$
 u,v\ll hP',\qquad |\epsilon|,|\phi|\ll P'/H,\qquad
 u,v\ge hX^{-.012}.
$$
The last bounds use [C097](pass-097.md)'s $\mathfrak W$ exclusion since $P'/H=o(X^{-.012}/h)$. For fixed $\xi$ the first direction is unique: any two such primitive directions have determinant $O(h(P')^2/H)=o(1)$, hence zero.

If the integer points $(m,j)$ span the plane, their convex hull has area $\gg K$ by triangulation. Under the map $(m,j)\mapsto(mu-jv,m\epsilon-j\phi)$ it lies in a rectangle of area $O(h/H)$. Therefore
$$
 |u\phi-v\epsilon|\ll P'h^2/H^2 .
$$
For each $v$ the lift permits $O(1+v/h)$ values of $b_*$, and for each such value the display gives length $O(P'h^2/(uvH^2))$ in $\eta$. Summing over $v\ll hP'$ costs
$$
 \ll X^{o(1)} P^2h^2/(uH^2)\ll X^{-.748+o(1)} P^2 .
$$

Otherwise all $(m,j)$ are multiples of one primitive pair $(m_0,j_0)$. Some multiplier has size $\gg K$. Set $t_0=j_0v$, $b_0=j_0b_*$. Then
$$
 0<|m_0|\ll hP'/u,\qquad
 |m_0u-t_0|\ll P'h^2/H,\qquad
 |m_0\epsilon-\eta t_0+b_0|\ll P'h/H^2 .
$$
There are $O(P' X^{.012})$ possible $m_0$ and $O(1+P'h^2/H)$ choices of $t_0$ per $m_0$. For each, $|t_0|\ge hX^{-.012}$, so the $O(1+|t_0|/h)$ choices of $b_0$ cost total length $O(P' X^{.012}/H^2)$. Their combined measure is
$$
 \ll X^{-.976+o(1)}P^2(1+Ph^2/H)\ll X^{-.748+o(1)}P^2 .
$$
This proves (73), including columns by symmetry.

### Trade large square sums against large block products

Group $|Q|$ dyadically at $H/\sqrt P$ through $P\ll X^{.110}$ (top values above $H$ cost only logarithmic factors since $|Q|\ll HL^2$). Constant factors at the endpoint do not affect (73). The contribution of the second term of (73) to any absolute kernel row is $\ll X^{.308+o(1)}P^{3/2}\ll X^{.473+o(1)}$, by $|S|\ll X^{.316}L$ and $|P_h|\ll h$. The first term costs
$$
 \ll X^{-.040+o(1)} P^{5/2}\sup |S|\ll X^{.476+o(1)}
$$
on (73a), since there $P^{5/2}|S|\ll X^{.516+o(1)}$. The same last bound holds whenever $P\ll X^{.080}$, which includes $|Q|\ge X^{.460}$. Apply the same column bounds and Cauchy to obtain the asserted integral estimates.

In particular [C102 (67)](pass-102.md)'s upper cutoff can now be lowered from $X^{.290}\sqrt{E_I}$ to $X^{.270}\sqrt{E_I}$: off these deletions the kernel is $\ll X^{.24+.316+.460+o(1)}$, so measure $X^{-.540}$ per $1/h$ packet suffices by exactly the same neighboring-packet argument. The lower cutoff and positive **unsmoothed** test remain unchanged. This permits a global upper $X^{.770+o(1)}$ on the reduced spectrum. It still does not bound the integral over the remaining frequency pairs or force any success in the first untranslated window.

## C2. Pack the exceptional starts simultaneously for all large active quadratic characters

Use [C104 (72)](pass-104.md)'s $T=D^{2500}$ and the **same** genuine $\mathcal C(n)$, $M$, $L$, $G_n$. For a primitive real nonprincipal character $\psi$ of conductor $w\le T$ put
$$
 v(n,\psi)=\prod_{\ell\mid w,\ \ell\ {\rm odd\ prime},\ \ell\nmid n}\ell .
$$
Fix $1\le V_0\le T$. In any interval of $1\le H\le M$ consecutive starts call $n$ exceptional if **there exists any** such $\psi$ with $v(n,\psi)\ge V_0$ and
$$
  \left|\sum_{k\in\mathcal C(n)}\psi(n+k^2)\right|>.01\#\mathcal C(n).
$$
The character may be different for every row. For any fixed $\epsilon>0$,
$$
 \boxed{\displaystyle
   \#\{\text{exceptional starts}\}\ll_\epsilon L^{2+\epsilon}(1+H/V_0).}     \tag{74}
$$
In particular the interval length can reach $V_0$ itself. On a subset with $G_n\ge g>0$ replace $L^2$ by $1/g$ before the $L^\epsilon$ loss. There is **no union factor counting conductors**. For an individual character, (72) is still useful near the inactive classes $\ell\mid n$.

### A cross-character Gram estimate

Choose one witness per exceptional row. At odd $\ell\mid(w,n)$ the local character at $q_n(p)=(p-n)^2+n$ is $+1$ for every genuine $p=P$, since $q_n(p)\equiv p^2\bmod\ell$. Discard those components, keeping the 2-part. Denote the reduced character by $\psi_n$, its conductor by $w_n$ and its odd part by $v_n=v(n,\psi)$. For two chosen rows let $d(n,m)$ be the product of the odd primes in just one of $v_n,v_m$ and the odd primes in both with $n\not\equiv m\bmod\ell$. Thus $v_n/(v_n,d)=v_m/(v_m,d)$ divides $n-m$.

Keep $I_n,U_n$ of C104. Use **one common** integer upper $V$ on $p$, with exact units only at primes through seven, and insert $1_{(p,w_n)=1}$ in the individual row vector
$$
 R_n(p)=1_{p\in I_n}1_{(p,w_n)=1} U_n(p)\psi_n(q_n(p))/G_n .
$$
On primes the extra unit condition costs nothing. C104's actual approximation gives $|\sum_{p\ {\rm prime}}R_n(p)|\gg M/L$. Put $K_{nm}=\sum_{p\in\mathbb Z} V(p) R_n(p)R_m(p)$. Then
$$
 K_{nn}\ll (M/L)/G_n,\qquad
 |K_{nm}|\ll (M/L)(\log L)^{20}d(n,m)^{-2/5}\quad(n\ne m).               \tag{74a}
$$

Indeed the diagonal is C104's one-survival estimate: the row unit condition forces the $V$ events at its conductor primes to be false. Rounding still costs $\ll X^{.001}$ before normalization since the extra period is at most $210T^2$. In the complete mean, first fix residues at the conductor primes of either row; enforce $p$ a unit there. Elsewhere the same conditional estimate for $V$ and the same two-survival comparison apply, with this modification. At an odd prime in just one conductor the **other** row may have a true event. If $a$ such events have been fixed in one of its blocks, the excess in that block is bounded by $4^a 4^r/3^{m_i}$ for $r$ remaining events. Hence the previous product upper costs at most an additional factor $4^a$ per such block per row: factor it out of the survival plus excess before applying the mixed and squared moment bounds of C104. The even component costs only a constant. The common-root factor away from the two conductors costs $\ll(\log L)^8$; restoring missing single survivals at their prime divisors costs $\ll(\log L)^{12}$ by $f_{n,\ell}\le2/(\ell-1)$ for $\ell\ge5$ and Mertens through $L^2$, with the larger divisors negligible by size.

For clarity, average the **signed** conductor residues grouped by their fixed event patterns before taking absolute values. With patterns fixed the polynomial on all other primes is identical within each group. At odd primes shared by the conductors both events vanish on nonzero terms, so the unit mean costs at most one for equal residues of $n,m$ and $O(\ell^{-1/2})$ otherwise by the same nonsquare check and Weil bound as in C104. At a prime in $v_n$ only, the full quadratic sign sum over $p\bmod\ell$ is $-1$ since $\ell\nmid n$ (count $(y-p+n)(y+p-n)=n$). Restricting to units removes one term; the true event of the other row removes at most two more. Each of the two pattern sums is therefore $O(1)$ **before** division by $\ell-1$, even allowing the factor four on the true event. The reverse case is identical. Multiplying the resulting costs gives $\ll C^{\omega(d)}/\sqrt d\ll d^{-2/5}$ with an absolute constant. This proves (74a).

### Only a few residue templates can carry a large discrepancy

Put $D_*=(\log L)^{80}$. Greedily choose a maximal subset $\mathcal R$ of exceptional starts (or just of the tested subset) having $d(n,m)>D_*$ between distinct members. Its off-diagonal estimate in (74a) is $o(M/L)$ uniformly. Write $B=\sum_{\mathcal R}G_n$ and combine the $R_n$ with coefficients $G_n$ times the sign of their prime sum. Cauchy on the $O(M/L)$ primes and the common $V$ on the square give
$$
   (M/L)^2 B^2\ll (M/L)^2\big(O(B)+o(B^2)\big).
$$
Indeed each diagonal contributes $O((M/L)G_n)$ before the prime count. Hence $B\ll1$, so there are $O(L^2)$ representatives by $G_n\gg L^{-2}$, or $O(1/g)$ on the stated subset.

Every other exceptional start is congruent to some representative $m$ modulo $v_m/(v_m,d)$ for some integer $d\le D_*$. Each such modulus is at least $V_0/D_*$. Thus each representative covers at most $D_*(1+HD_*/V_0)$ starts, proving (74).

In particular if the actual outlier of [C103 (70)](pass-103.md) has active part at least $V_0$, the improved $.883$ charge from C104 holds outside this small cover even when testing only the rows selected by $S_n>0$. The lower $.799$ charge still applies elsewhere. The cover can contain a singleton. It bounds sign bias among the arithmetic candidates, not cancellation of the exterior in (70a) or a prime-pair deficit.

**Mutual checks.** C2 checked the full-rank count, two collinear cases, matched-block exponents and refined local cutoff. C1 checked the reduced characters, common prime upper, conditioned block errors, unmatched character sums, weighted Gram packing and cover. Both distinguish their reductions from the required signed bounds. Council and handoff follow separately.

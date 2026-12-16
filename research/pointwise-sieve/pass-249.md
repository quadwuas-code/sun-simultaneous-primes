# B249: Weighted graph mass and reachable destination classes

**R48 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B248](pass-248.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Charge the graph against the true multiplier before testing the complement

After **any** [Council 245](handoff-245.md) common ratio mask, on each block and $s\mid v<Q$ take [B248](pass-248.md)'s weighted graph with $t=v/s$, $b=d/v$, and set $A=E_0^{-1}\sum_{\mathcal E}|H_z H_w|$ as in B247, now also on composite moduli. Omit $E_0=0$. Then
$$
 \boxed{\displaystyle
 \min\left(A,\ \frac{\sum_{e\mid b}\sqrt e\,G_e}{\sqrt b\,E_0^2}\right)
    \le tY X^{-.0407}R^8
 \quad\Longrightarrow\quad
 \sum_{r,d,s,v,\rho}|D^E(\rho) M_s(\rho)|
               \ll\mathcal W X^{-.00009}.}                               \tag{139}
$$
Here $\rho$ runs over surviving ratios of this exact defect on that slice. This is **not** a fourth-norm bound. Subtract these edges in [B241 (131)](pass-241.md) first. The remaining $P_s-P^E_{sv}$ can then be tested with the same projected multiplicative convolution and counting norm as in B246, by the fourth-norm identity and Hölder on that remainder alone. No mixed term was removed from an energy estimate.

For instance, $A\le t Y X^{-.0407}R^8$ suffices on **every** modulus, without any degree hypothesis, including when heavily weighted edges cluster on a few rows or columns. For prime $p$ the second test permits $A\le X^{.31693}R^{15/4}$ since $G_p\le E_0^2$, $G_1=A^2 E_0^2$ and $.680375/4+.33438/2-.02035=.31693375$. These thresholds need not cover the dense graph. Condition (139) does not spend a new common list.

### Orient by the larger endpoint

We claim $\|D^E\|_2\ll X^{o(1)} E_0\sqrt A$. Use the last contraction argument of [B246](pass-246.md), on the edges with $|H_z|\ge|H_w|$ first. After enlarging the square to all characters, their second norm costs at most
$$
 X^{o(1)}\sum_z |H_z|\left(\sum_{w:(z,w)\text{ kept}}|H_w|^2\right)^{1/2}
 \le X^{o(1)}\sqrt{E_0}
                \left(\sum_{\mathcal E}|H_z H_w|\right)^{1/2}.
$$
Here Cauchy precedes $|H_w|^2\le|H_zH_w|$. Transpose and conjugate for the other part, using the full character set again. This proves the claim. The alternative second norm comes directly from B248 before sorting.

### Recover the loss at principal coordinates

On this exact defect the second norm of $M_s$ is $\ll X^{o(1)}/\sqrt{tY}$. Indeed open the triangular kernel as in [B242](pass-242.md). For the primitive component $\lambda$ at $b$, up to a unit phase the multiplier is
$$
 b^{-1/2}\sum_{0<|h|<Y} a_h \lambda(h)c_t(h)/t,
$$
where $c_t$ is the Ramanujan sum and $a_h=(Y-|h|)_+/Y^2$. Shift zero vanishes. Enlarge the square of the inner sum to all characters at $b$; the representatives are distinct modulo $b$ since $b>2Y$. Orthogonality costs at most
$$
 \frac{1}{Y^2}\sum_{0<|h|<Y}\frac{(h,t)^2}{t^2}
       \ll \frac{\tau(t)}{tY}
$$
including the normalization, by counting multiples of each divisor. Cauchy on these two norms now costs $E_0 X^{-.02035+o(1)}R^4$ under (139). Sum the histogram bound of B246. This argument works on the signed inverse expansion, not an absolute sum over its edges.

## B2. One linear prime for all smooth destination classes; exact obstructions at a quadratic prime

Use #003 and both profiles [B246](pass-246.md), [B248](pass-248.md) on their common retained sample. Take fixed $\delta>0$ sufficiently small compared to $\rho$ and every exceptional exponent. At each retained $n,H$ put $y=c_0\log X$ with $c_0>0$ small enough that $W=\prod_{p\le y}p\le X^\delta$. There are $H X^{-o(1)}$ central hits from below with this property: **for the same linear prime $P=n+k$**, for every $m\le X^\rho$ supported on primes $\le y$, every destination $b\bmod m$, and every B248 interval $J$, the number of partners at starts $n-d\equiv b\bmod m$, $0\ne d\in J$, equals
$$
 \boxed{\displaystyle
       \frac{|J|\mathcal S_L(P)}{m\log n}+O(DX^{-3\rho}),\quad
       \mathcal S_L(P)=\prod_p(1-\chi_{1-4P}(p)/(p-1))
                       \asymp\log\log X.}                               \tag{B}
$$
These are distinct starts. No particular integer in a class is forced.

Indeed require $\chi_{1-4P}(p)=-1$ through $y$, in addition to central legality. At odd $p\ge7$ this allows at least $(p-1)/2-2$ choices of $P$: zero is automatically absent and $Q=n+(P-n)^2$ excludes at most two more. At three take $P=2$, at five either $1,2$, and at two take the odd class; these work for all $n$. Thus allowed residues form at least a fixed positive fraction at each prime. Apply [B218](pass-218.md) on the CRT classes modulo $W$; their combined relative mass among hits is $\ge\exp(-O(\pi(y)))=X^{-o(1)}$, and summing even $W$ absolute errors and deleting the power exceptions is harmless. The partner quadratic has **no roots** at those primes so B248 gives (B) on $d\equiv n-b\bmod m$. The product through $y$ is of order $\log y$ by Mertens; up to $(\log X)^{100}$ the remaining reciprocal sum is bounded, and beyond use B248. For a single arbitrary $m\le X^\delta$ one may instead impose the same prescriptions on its prime support to get all destination classes, without claiming the high product order.

### Keeping $Q$ instead

For $m\le X^\delta$, some retained hit has a $Q$-sharing partner at a start $b\bmod m$ on either requested side **if and only if** none of these exclusions applies:
* $4\mid m$ and $n+1_{2\mid n}\not\equiv b+1_{2\mid b}\pmod4$;
* $8\mid m$, both starts even and $n\not\equiv b\pmod8$;
* $16\mid m$, both odd and $b-n\equiv8\pmod{16}$;
* $3\mid m$ and the two residues modulo three are $0,2$ in either order; or $9\mid m$, both are $2\bmod3$ but differ modulo nine;
* $5\mid m$ and the residues modulo five are $1,4$ in either order.

The exact local problem is $k^2-s^2=b-n$ modulo $m$ with $(n+k)(n+k^2)(b+s)$ a unit. At odd $p\ge11$ there are at least $p-1$ solutions before imposing units by factoring the difference, and the three exclusions cost at most $2+4+2$ solutions. For equal starts choose a nonzero legal $k=s$, so in all cases a solution with nonzero gradient exists. For $p=3,5,7$ one may enumerate: for each $u=0,\ldots,p-1$ list $u+j^2\bmod p$ for $0\le j<p$ with $(u+j)(u+j^2)\ne0\bmod p$. The only disjoint pairs of lists are the two unordered exclusions above; the only intersection requiring $k=s=0$ is $p=3$, both $2\bmod3$. All regular solutions lift by adjusting a unit derivative one digit at a time. In the singular case divisibility by nine is necessary and sufficient when lifting: divide the equation by nine after writing $k=3k',s=3s'$, then any residue is a difference of squares at odd modulus.

At two, $k,s$ have parity opposite to their starts. This gives the first exclusion. For both even starts, odd squares are precisely $1\bmod8$ at powers of two from eight on; for opposite parities the even square can be $0$ or $4\bmod8$, so the first condition suffices. The odd-square assertion follows by flipping the next digit with a shift of half the current modulus. For both odd starts divide by four after extracting two from both offsets; an integer is a difference of squares precisely when not $2\bmod4$, by factoring or using consecutive squares for odd differences. Reduce these conditions at smaller powers.

Finally fix one legal solution by CRT. B218 gives $\gg H X^{-o(1)}/m$ retained central hits in its $k$ class. For each, B246 gives $\gg D X^{-o(1)}/m$ partners on either requested side with $d\equiv s-k\bmod m$. All three units are necessary since the primes exceed $m$. The obstructions concern a shared label, not Sun's assertion at the destination.

As a finite check only, intersecting the above unit-filtered lists directly modulo $2,3,4,5,7,8,9,11,13,16,25,27,32,49,64,81,125,128,169,243,256,360$ gave exactly these exclusions in all 330,985 ordered row-class comparisons.

**Mutual checks.** B2 checked edge orientation, restricted multiplier norms and graph mass thresholds. B1 checked inert-class availability, all local lifting cases and the CRT-to-hit transfer, and independently reproduced the 330,985 comparisons. Internal review only. Signed: sun_r48_b1 and sun_r48_b2.

# A299: Necessary opposite short masses and the occupied native adverse share

**R53 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [A298](pass-298.md), [Council 290](handoff-290.md). Classical on separate populations. These are internal tests, not a witness at a named unresolved start.

## A1. A substantial net short charge would require growing masses of both signs

On the exact short rows and $s,T_D,h$ of [A297](pass-297.md), take $i=2$ or $3$ separately. Define the **signed bin totals**
$$
 W_s=\sum_{k\in\mathcal I_n,\ s(x)=s}a_k A_Z(x),\qquad s\ge i.
$$
For $i=3$ one can alternatively use [A298](pass-298.md)'s $B(x)$ in place of $A_Z(x)$ throughout; its net agrees to $o(M_n)$ by A296. Put
$$
 N=\lceil13T_D\rceil,\quad d=\lfloor h/(2i)\rfloor,\quad
 \eta_i=\sqrt{\frac{N}{2d+1}}\exp\left(-\frac{d(d+1)}{2N}\right).
$$
All nonempty bins here have $s\le N$: $T_n(x)\le T_D+O(1)$ by Mertens on $(t,D]$, and A290 gives $\Omega(x)<\max(80,12.5T_n(x))$. Then
$$
 \boxed{\ \left|\sum_{s=i}^N W_s\right|
       \le 7\eta_i\sum_{s=i}^N |W_s|+o(M_n).\ }                         \tag{299.1}
$$
In particular if the absolute net is at least $\epsilon M_n$ for fixed $\epsilon>0$, the positive and the negative bin masses must **each** be at least $\epsilon M_n/(28\eta_i)$ eventually. Indeed their smaller mass is half the difference of the absolute-bin sum and absolute net.

Here $\eta_i=o(\ell^{-.002})$ uniformly. If $h=\lfloor T_D\rfloor$, the exponential has exponent $-(1+o(1))T_D/(104i^2)$, with $T_D\ge2\log\ell-o(1)$ and bounded prefactor. Otherwise $T_D\le(1.5+o(1))\ell$, so the exponent is at most $-c_0\ell/(\log\ell)^2$ for an absolute $c_0>0$ and the prefactor is $O(\sqrt{\log\ell})$.

**Discrete polynomial proof.** With generalized binomials and forward difference $\Delta$ put
$$
 F(v)=\binom vd\binom{v-N}d,\qquad Q_d(v)=\Delta^d F(v).
$$
Then $Q_d(-1)=(-1)^d\binom{N+d}d$ and
$$
 \sum_{v=0}^{N-1}Q_d(v)^2=\binom{2d}d\binom{N+d}{2d+1}.
$$
Indeed in the squared sum transfer the differences from $F$ to $Q_d$. The endpoint values of $F$ vanish on $0,\ldots,d-1$ and $N,\ldots,N+d-1$; the $d$th backward difference of $Q_d$ is $\binom{2d}d$ by its leading term. Sum $(-1)^d F(v)=\binom vd\binom{N+d-1-v}d$ on $d\le v<N$ by Vandermonde. Thus on the integer grid $0\le v<N$,
$$
 \left|\frac{Q_d(v)}{Q_d(-1)}\right|^2
 \le \frac{N}{2d+1}\prod_{j=1}^d\frac{N-j}{N+j}\le\eta_i^2 .
$$
Now take $P(s)=\prod_{j=0}^{i-1}(1-Q_d(s-j-1)/Q_d(-1))$. This polynomial vanishes on $0,\ldots,i-1$, and $|1-P(s)|\le7\eta_i$ on integers $i\le s\le N$ eventually. Its degree is at most $h/2$; the coefficient of $\binom sj$ is $\Delta^jP(0)$, zero for $j<i$ and bounded by $8\cdot2^j$ by the very same grid estimates. A298's uniform moment identity prices $\sum_s P(s)W_s$ at $o(M_n)$, proving (299.1).

This is a gain on the **signed joint** total relative to actual bin mass. No adequate upper on that mass has been proved; there is no transfer to the isolated five-factor term, to fewer than $i$ marks, to $F_\delta$ or to the separate high-$J_n$ branch.

## A2. An adverse-window discrepancy scaled by actual occupied mass

On [A298](pass-298.md)'s $T$ fix $n\in E$, $z^{3/2}<q<r\le z^2$. On each of the at most four $l$ progressions with $qr\mid y=Q_l$ let $W_{qr}(l)$ sum the **original** $W$ over first neighbors, requiring $j=2,\Omega(y)=4$, but before asking for a terminal prime. Keep all actual prime, cofactor, gcd and flag tests. Put
$$
 I_-=(Y/z^2,Y/r],\qquad I_+=(Y/q,Y],\qquad
 Z_\pm(l)=\sum_{t\in I_\pm,\ t\ {\rm prime}}1_{t\mid y},\quad
 g_\pm=\sum_{t\in I_\pm,\ t\ {\rm prime}}\gamma_t .
$$
On $W_{qr}>0$ at most one terminal prime occurs, and any such prime forces the actual fourth prime by A298. Set $\eta=g_-/(g_-+g_+)$ (zero if both vanish, when no terminal hit in either interval is possible). Define $M_{nqr}=\sum_l W_{qr}(l)(Z_-+Z_+)$ over all roots, and $B=Z_--\eta(Z_-+Z_+)$. Then
$$
 T=\sum_{n,q,r}(1-2\eta)M_{nqr}-2\mathcal D_T,\qquad
 \mathcal D_T=\sum_{n,q,r,l} W_{qr}(l)B(l).                         \tag{299.A2}
$$
No predicted count replaces $M_{nqr}$.

For $A=228800$ the [A296](pass-296.md) mesh argument with the same $\gamma$ gives, outside possibly $O(1)$ kernels per shell,
$$
 g_+\ge1.5/A-10^{-12},\qquad
 g_-\le .5/(A-2)+10^{-12},\qquad \eta<.25001 .
$$
Indeed $I_+$ contains $(Y/z^{1.5},Y]$, and $I_-$ lies in $(Y/z^2,Y/z^{1.5}]$. Integrate $du/u$ in $\log_z t$ on those fixed intervals. The bound concerns **bare roots**, not the adverse share of true occupied mass.

For every kernel, $B$ has zero complete mean on a $qr$ root. Subtract from $W_{qr}$ its actual mean on each of up to $X^{.42089}$ interval-progressions per root with $z$-smooth index step. The cost in $\mathcal D_T$ is $O(\#E\,H X^{.524892+o(1)})$ by [A297](pass-297.md)'s rounding with $t\le Y$. The unaltered target is
$$
 \mathcal D_T\le\sum_{n,q,r}(.5-\eta)M_{nqr}+.0000125D .
$$
Thus an upper $.24999 M_{nqr}$ per profiled term suffices there, retaining the exact other terms and shared fee once. No such weighted bound, even on the profiled starts, is established. The remaining $S_1-T$ comparison and A291's other terms stay separate.

**Mutual checks.** A2 checked A1's forward-difference norm, integer-grid normalization, exponent and opposite masses. A1 checked A2's real terminal bands, sign orientation, bare share, progression exponents and remaining fee. Both approve these reductions only. Internal checks. Signed: sun_r53_a1 and sun_r53_a2.

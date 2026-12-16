# B336: A selective sieve reserve and the surviving incoming pair

**R57 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 330](handoff-330.md). Separate classical comparisons; no cross-credit.

## B1. A certified reserve for changing only the costly marks

Keep [B331](pass-331.md)'s physical sign, profile, tiny split, $\eta$ and variable level for now. The old estimate overpaid the whole continuous mark density at large $x$. A sharper canonical majorant raises its pre-tiny, pre-limit normalized lower to
\[
                        .025298806174225288                        \tag{298}
\]
in $V(z_h)$ units. This is a **model** reserve, not a physical surplus. We isolate exactly what would have to be charged for a selective cap reduction.

**Buchstab certificate.** Use $\omega(x)=(1+\log(x-1))/x$ on $[2,3]$ and $(x\omega(x))'=\omega(x-1)$ above two. Set $N=10000$, $D=10^{24}$ locally and use [B334](pass-334.md)'s outward integer $L_+$. For cells $[j/N,(j+1)/N]$ take upper integers $W_j$ for $D\omega$:
\[
 W_j=\left\lceil N(D+L_+((j+1-N)/N))/j\right\rceil,\quad 2N\le j<3N.
\]
Initialize $A=N(D+L_+(2))$. For $j=3N,\dots,5N-1$ first add $W_{j-N}$ to $A$, then put $W_j=\lceil A/j\rceil$. This integrates to the right endpoint and divides by the left. For $4N\le j<5N$ the maximum is $561542025792801598515334$ at $42173$. Hence $\omega\le.5616$ throughout $[4,5]$, then for all $x\ge4$ by the delay equation in successive unit intervals. Replace $.284$ in [B264](pass-264.md)'s $N_+$ by $.2808$ only when the **left** endpoint is at least four. The B331 outward integers at $10^{18}$ are now $41319199999966548$ for the main, $7326932192,279540251063,28669510045670649$ for the three costs. Twice the difference gives (298), with the previous uniformity by the same positive envelopes.

**Which marks could matter?** Put $v_0=.44648,\ v_1=.486,\ b=.2216$. In [B335](pass-335.md)'s remaining range $\rho\ge.6411$, every contributing $d_0$ equals $P$: an omitted rough prime would give $q\le X^{.64804-.0464}$. For $v_0<\pi\le v_1$ any prime exceeding $X^{2y}$ in B335 must be alone in $P$, since $2y+.0464\ge.4896$. Likewise if two exceed $X^y$, no third fits. Thus it suffices to **test** a non-tiny level change only when $v_0<v=\log_X d_0\le v_1$ and $d_0$ is prime or has exactly two primes both above $X^b$.

There replace $.648$ by $.648-(v-v_0)/8$. In level units set $a=(.648-v)/.0464$ and $s=a-(v-v_0)/(8\cdot.0464)>3$. For the actual $h\le1$ limits the extra upper on the loss relative to the **canonical envelope** used in (298) is at most
\[
 \int_{v_0}^{v_1}\frac{2-v}{v}
 \left[F(s)-F(a)+\log((v-b)/b)\,\{f(a)-f(s)\}\right]\,dv .
\]
Indeed compare the positive stopped lists directly to the canonical upper excess and lower shortage at their **new** levels. Split these numerical bounds into their old canonical values plus the indicated nonnegative differences. This does not subtract bounds on actual signed sieves. The prime mark uses the upper and has canonical measure $dv/v$; the two-prime mark uses the lower and integrating its smaller log from $b$ to $v/2$ gives the stated logarithm, without doubling. The old canonical sums still fit (298) by separate parity domination. No alternative physical payment is claimed until the integral and every changed predicate are checked.

## B2. The incoming pair survives, but there is no separate model term

Keep [B335](pass-335.md)'s $R_1$ and all its original predicates. In [B331 (289)](pass-331.md) take the disjoint transition
\[
 \mathcal T:\quad .504<w\le.513,\qquad
 .540<y\le1.109-w,\qquad x_2+y>.8905 .
\]
Here $x_1<.2185$, $x_2>.2855$, and $x_1+y<.8235$. All singles, $p_1p_2$ and $p_1s$ satisfy the precise [B265](pass-265.md) upgraded prefix test; **neither** $p_2s$ nor $d$ is charged to that test. With $F_*$ from (289), $F$ from [B332](pass-332.md), the signed contribution is
\[
 \begin{split}
 \sum_{\mathcal T} F_*(d)T_d
 &=\sum_{\mathcal T}F(d)I_d+
     \sum_{p_2,s} I_{p_2s}\!
      \sum_{p_1:\,d\in\mathcal T} f_{p_1}[-F_*(d)] +o(1),\\
 F(d)&<-.00003994,\qquad
 -F_*(d)\le S+C(w)+o(1).                                      \tag{299}
 \end{split}
\]
The first sum is genuine triple mass with its signed coefficient. The second uses the genuine **unsifted** pair on the same sites, not $f_{p_2}f_s T_1$.

Indeed insert $T_d=\sum_{r\mid d}\mu(d/r)f_{d/r}I_r$ with the retained coefficient. B332's bounded grouping applies on precisely the stated proper products. Their model weights sum to $(-2+3-1)f_dT_1=0$. The unpaid pair retains coefficient $-f_{p_1}F_*(d)$.

Here $H_s=0$. **Only on $I_d$**, B295 coefficient corrections cost $o(1)$: sum out the bounded number of physical $s$ and dominate the error by a constant times
\[
 \sum_{p_1,p_2}(\Delta_{p_1}+\Delta_{p_2}+\Delta_{p_1p_2})I_{p_1p_2}.
\]
The good pair test at $w\le.513$ and B332's weighted $\Delta$ bounds pay this. The limiting $U(y)$ is zero, so the restored coefficient is at most
$-.00000399-l+u(.210688458+.108376631)+o(1)$
by [B333](pass-333.md), proving the first sign.

On the incoming pair **do not restore any deleted coefficient**. Drop only nonnegative retained singleton increments in the adverse upper. The retained double increment is bounded above by its full positive majorant $C(w)+o(1)$, not replaced by it in an equality. Uniform errors are summable since $\sum f_{p_1}I_{p_2s}\ll1$ by bounded physical divisor counts and the fixed harmonic band. Each $(p_2,s)$ is within [B309](pass-309.md)'s original list: $x_2\le.3505$, $y\le.605$, $.8905<x_2+y<.9555$. The pointwise comparison to that exact debit, not the use of another model price, is next.

**Mutual checks.** B2 verified B1’s Buchstab and model integers, mark exclusions, multiplicity and proposed loss signs. B1 checked B2’s true projection signs, coefficient-only restoration and incoming-pair guard. Internal checks only. Signed: sun_r57_b1 and sun_r57_b2.

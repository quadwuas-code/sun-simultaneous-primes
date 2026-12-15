# B026: What can survive on six factors and outside a forbidden pair?

**35/100 (+0).** B1 audited the all-input bound and found two necessary product restrictions when five-factor rows are scarce. B2 extended the separated four-factor lower bound to a small-power kernel range and counted a discarded set without pair multiplicity on ordinary inputs. Both checked the proofs and computations. The two scopes are different.

Throughout $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $n=mr_0^2$ with $m$ squarefree. Keep [B025](pass-025.md)'s $X',z,D,\mathcal U,\mathcal U_j,W_D$, and [B021](pass-021.md)'s $A=n^{.08},W_A=X'V(A),\mathcal T_j,E_b$. All sums over factors below refer to prime factors.

## B1: Uniform six-factor audit and a necessary four- and five-marker geometry

Write $C_6$ for the exactly-six-factor rows of $\mathcal U_6$ on which **every** choice of four factors has product $>n^{.403}$ and every choice of five has product $>n^{.935}$. For every sufficiently large $n$,
$$
 3.25|\mathcal U_5|+|C_6|>.0127W_D.
$$
In particular if $|\mathcal U_5|\le .001 W_D$, then $|C_6|>.00945 W_D$. No claim that small $\mathcal U_5$ occurs.

Audit: in [B023](pass-023.md)'s Burgess step, after division by interval length the $n$-exponent is at most $1/(4j^2)-\epsilon/(2j)+\tau+o(1)$ at full conductor, negative by choosing $j$ then $\tau$; the 2-part is bounded. Its quotient has inward log derivative $-B-2\Re(F'/F)(\epsilon+iy)\le0$; B025's parabolic autocorrelation uses the nonnegative Fourier density and $\int g^2=8T/15$. In [B024](pass-024.md)'s recursion deleted-prime tails are dominated by the full product and the coefficients increase with cell index, justifying highest-cell filling. Rerunning B025 gives rough lower $.99717250379444$ and worst debit minus baseline $-.04538048888002$.

For the new claim use B025's same integer check with parameter vectors $[b,c,T,J]$ in code units `[7448n,5740n,11760n,42n]` for $j<16$ and `[7448n,5320n,11760n,47n]` otherwise, replacing the final `-45n*S/1000n` by `-127n*S/10000n`. The common $b=.532$, $c=.41$ or $.38$ still give $D<R<\ell$ on the integer range, and BV uses its unchanged $.499$ exponent. The two largest debit-minus-baseline bounds are $-.03374053477212$ ($j=0$) and $-.01282797786057$ ($j=20$). Thus $\sum_{\mathcal U}w>.0127W_D$ eventually. Positive weights are at most $7-2/.532+o(1)<3.25$ and occur only in $\mathcal U_6$. At exactly six factors $w=1-\sum_{\ell\mid Q}(\log_n\ell/.532-1)_+\le1$. Hence on a positive such row every omitted pair of factors has log sum below $3(.532)$ and every omitted singleton below $2(.532)$. Subtract from $\log_nQ=2+o(1)$ for both product conditions. The still-unpaid part includes $C_6$; this is not a five-factor theorem.

## B2: Count the removed least pair once

Put $\mathcal R=\mathcal T_4\setminus E_{.21}$. Then $|\mathcal R|>.0026W_A$ also for every sufficiently large $n$ with $m\le n^\delta$ for some absolute $\delta>0$. Indeed, on any contrary subpower-kernel sequence B023 gives $h\le1$, the [B019](pass-019.md) lower weight $.0184375$ in units of $W_A$, and the same Selberg normalizer lower at fixed positive powers. B021's pair cost with $h_{\rm wt}(t)=(t-.08)/.64$ uses only an **upper** on the prime product measure and this normalizer lower. Thus its $.0135$ upper survives, giving $(.0184375-.0135)/1.88>.0026$. No estimate of $V(R)/V(A)$ at $R>A$ was used in this transfer.

Now impose **B019 inputs** instead: all sufficiently large squares, and all $n\in[Y,2Y]$ outside $O(\log Y)$ squarefree kernels for sufficiently large $Y$. On these inputs
$$
 \#\{\text{squarefree } A\text{-rough rows in } E_{.21}\}>.035W_A,\qquad
 |\mathcal R|<.976W_A .
$$
Here $A$-rough means $P^-(Q)\ge A$. Work along [B017](pass-017.md)'s convergent test sequences and transfer strict inequalities with slack. For primes $q<r$, $u=\log_nq,\ v=\log_nr$, restrict to $.08\le u<v$ and $u+v\le.21$. Mark $qr\mid Q$ and sift the remaining factors **up to $r$** (strictly below it and omitting the marks). After squarefree deletion this counts only the unique two least factors.

Start at $n^{.018}$ as in [B022](pass-022.md) with $.21+.018(13.845)<.499$. For each removed least additional prime $s$ between there and $r$, use radius $(n^{.499}/(qrs))^{1/2}$ sifting strictly below $s$, still omitting the marks. Label choices for $q,r,s$ on any grouped modulus $d$ are bounded by $4^{\omega(d)}$, harmless by [B013](pass-013.md); the omitted probabilities are $o(1)$ uniformly. Squarefree deletion costs $o(W_A)$ by [B007](pass-007.md) on the $A$-rough survivors with bounded mark multiplicity. With $x=(.499-u-v)/(2v)$ the resulting lower against $f_qf_r$ in units of $W_A$, up to summed $o(1)$, is
$$
 \frac{.08}v\left[1-.00027\frac v{.018}
 -\int_1^{v/.018}\left(\frac1{F(\min(3.5,xy-.5))}-1\right)dy\right].
$$
Indeed $y=v/\log_n s$, $V(s)/V(r)\sim y$ and $V(r)/V(A)\sim .08/v$. This is B022's least-prime subtraction with moving endpoint; all exponents are on compact positive ranges, so subsequential squeezing gives uniformity. $F$ is B019's lower bound on the normalizer. One may keep just the pairs on which a fixed cell lower is positive.

**Check.** Divide $.08\le v\le.13$ into 1000 equal cells $[l,r']$. Use $v=r'$ and $x=(.499-\min(.21,r'+\min(r',.21-l)))/(2r')$ for the bracket, summing the integral on 1000 equal left-endpoint cells with this upper endpoint $r'/.018$. Larger length and smaller $x$ can only increase the bounded excess, by monotonicity of the underlying probability. Multiply the positive part of this bracket by
$$
 (.08/r')((r'-l)/r')\log(\min(l,.21-r')/.08),
$$
using a rectangle inside the $du\,dv/(uv)$ region; use B019's log brackets. The lower sum is $.03506605\ldots$. The full $A$-rough upper from the unmarked Selberg square divided by $W_A$ is at most $1/F(.499/.16)+o(1)<1.010$, giving the claimed upper after subtraction.

**Limit.** These discarded rows are not necessarily four-factor rows. Within $\mathcal R$ let $M=\sum_{\mathcal R}\mu(Q)$ and let $T_3$ count exactly three factors. The prime-pair count is $(|\mathcal R|-M-2T_3)/2$ exactly. The removal estimates here do not separate $M+2T_3$ from $|\mathcal R|$.

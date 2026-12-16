# A355: Arithmetic midpoint gates and the remaining signed tests

**R59 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [A354](pass-354.md). Separate classical tests; no new prescribed start.

## A1. Partial arithmetic gate met: the unpriced signed band and its forced excess

Use only [A351](pass-351.md)'s true list. Define the genuine sine sum
$$
 B_m(t;s)=\sum_{\beta=0,b_*,c_*}\sigma_\beta
    [\sin(t(s-\beta))-\sin(t(s-\beta-a_*))],\qquad
 B(t)=\sum_{\rm actual}a_k B_m(t;s),
$$
where $\sigma_0=1,\sigma_{b_*}=\sigma_{c_*}=-1$. Retain every sign. With [A354](pass-354.md)'s $T_n=\max(4/U,J^3\Xi_n)$,
$$
 \sum_{\rm actual} a_k K_m(s)=
 \mathcal J(|t|\le4/U)+
 \frac1\pi\int_{4/U}^{T_n}
       \operatorname{sinc}^2(\epsilon t/2)\, B(t)\,\frac{dt}t
 +o(M_n).                                                    \tag{355.1}
$$
This follows by [A352](pass-352.md)'s inversion and the **arithmetic** estimate (354.1), whose $T_n<|t|\le L^6$ is a nonempty height range for all large $X$. No occupancy is inferred. The retained upper limit is $O(J^3L^{.90})$ on all guarded rows and $O(J/\ell^3)$ on the tested $(5,2)$ profile. This does not reprice the separate exterior or any overlap.

If the completed $.0099M_n$ bound fails at large $X$, the displayed middle term **including** $1/\pi$ exceeds $.00985M_n+.86H$ by A352. In particular $D_*=\log(T_nU/4)>0$. On the actual heights where
$$
 B(t)>\frac{\pi(.0049 M_n+.43H)}{D_*}
$$
the integral of $dt/t$ must be $\gg1/J$: the complement costs at most $.0049 M_n+.43H$ after normalization, and $|B(t)|\le6\sum a_k\ll J M_n$ by [A353](pass-353.md). Here $D_*=O(\ell)$ generally and $O(J)$ on the profile.

**Gate.** The arithmetic upper-middle piece is paid. The exact remaining integral in (355.1) still needs an upper $.0098M_n+.86H$; the excess condition is necessary, not an exclusion. For 356–359 work only on this retained true mixed sum. Keep [A344](pass-344.md)'s completion loss, the separate $.0100M_n$ remainder, $.02916M_n$ exterior and $.8848M_n$ composite comparison including $F_\delta$ open.

## A2. Method checkpoint: physical subpieces paid; large signed prefixes open

Keep [A354 (354.A2)](pass-354.md)'s **actual** list. For each $(n,h)$ write $W_{nh}$ for the number of [A328](pass-328.md) active windows at [A329](pass-329.md)'s full $R$; omit rows and lags with $W_{nh}=0$ only in this jump identity. Define the integer
$$
 b_{nh}=\left\lfloor\frac{R\lambda^2 C_n^2}{N W_{nh}L^3}\right\rfloor .
$$
Unlike a cut on shifts this permits cancellation among many real units. Also $W_{nh}\le N+R$ implies $b_{nh}\gg RX^{-.00004}/L^9$ by [A271](pass-271.md), unbounded when present.

**Charge actual small net jumps.** With $\delta_v=T_v-T_{v+1}$ nonnegative,
$$
 \sum_l A_l\sum_{v=1}^{R-1}\delta_v\le\sum_l A_lT(l,l)= W_{nh}/R
$$
on either side: sum the original normalized mass of each active window exactly once on the diagonal. Do not apply the short-edge deletion to this auxiliary diagonal. Thus the signed contribution at $|d_v|\le b_{nh}$ is at most in absolute value
$$
 \ll \sum_{n,h}L^2 b_{nh}W_{nh}/R
 \ll H\lambda^2\sum_E C_n^2/(NL)=o(D).
$$
Here the absolute value comes **after** counting the opposite true units. This and [A353](pass-353.md)'s all-denominator deletion give a partial gate, not a bound on every high layer. The first unpaid signed test is exactly
$$
 \sum_{n,h,l,\varepsilon} A_l w_h L_l
 \sum_{v:\ |N^-_{l,\varepsilon}(\le v)-N^+_{l,\varepsilon}(\le v)|>b_{nh}}
      \delta_v \big(N^-_{l,\varepsilon}(\le v)-N^+_{l,\varepsilon}(\le v)\big)
 \ \stackrel{?}{\le}\ .00000009D .
$$
Its left side is $\mathscr U+o(D)$, without assuming either sublist occupied. Keep both signs, off-profile labels and all original tests. Through 359 work only on these same-anchor counts or verify the partial price. The other narrow $.00000040D$ and wider $.0000242D$ tests are independent and open; no parity credit or new score.

**Mutual checks.** A2 checked A1's sine signs, height cut, threshold and excess measure. A1 checked A2's active-window diagonal, integer floor and actual jump mass. Internal checks only. Signed: sun_r59_a1 and sun_r59_a2.

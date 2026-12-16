# A321: Center removal on the actual input and a packet defect

**R56 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [A320](pass-320.md). Separate classical comparisons; no new prescribed start.

## A1. Remove the center in the high-prime input norm

Keep [A310](pass-310.md)'s full short guards, original strip, taper, both A277 and both A280 tests, $J_n\le M_n/4$ and the original restrictions on $\delta$. Use [A319](pass-319.md)'s exact signed $B'_r$ and [A320](pass-320.md)'s $\mathcal S$. Write $r=vp$ for $p=P^+(r)\ge X^{.49}$. The label forces $p\mid d$, hence $p\le Z$ and $e^U=R/Z<v\le D_\diamond/X^{.49}\le X^{.011}$. This $p$ is unique. For $a_k=W(k)\Theta(n+k)$, $x=n+k^2$, write $K_p=p1_{p\mid x}-\rho_p$ with the unrestricted root count $\rho_p$; extend both $K,\rho$ multiplicatively on squarefree moduli. Put $T_v=\sum_k a_k K_v$ and $T_{v,p}=\sum_{p\mid x}a_kK_v$. Exactly
$$
 U_{vp} f(n)=pT_{v,p}-\rho_p T_v,\qquad
 \sum_{vp\in\mathcal S,\ p\ge X^{.49}}\rho_p^2 |T_v|^2/(vp)\ll_A H_s^2 L^{-A}
 \tag{321.1}
$$
for every fixed $A$.

Indeed put $\Delta_p=p g_p-\rho_p$, extended multiplicatively. Expanding $K_v$ gives
$$
 T_v-I\Delta_v=\sum_{d b=v}d\mu(b)\rho_b(A_d-Ig_d).
$$
Thus $\sum_{v\le R}^{\rm sf}\tau(v)^C|T_v-I\Delta_v|/v\ll_{A,C}H_s L^{-A}$ by [A280](pass-280.md)'s extension of [A277](pass-277.md), since $\sum_{b\le R}^{\rm sf}\tau(b)^C\rho_b/b\ll L^{O_C(1)}$. For $v>e^U$ the analogous $\tau(v)^C|\Delta_v|/v$ sum is $\ll\exp(-\ell^3+O_C(\log\ell))$: tilt by $v^{1/\ell}$. Off $2n(n+1)$ the Euler sum converges uniformly by $|\Delta_p|\le 2/(p-1)$. Bad primes contribute $O_C(\log\ell)$ to the log below $L^2$ by Mertens and $O_C(L\cdot L^{-2+2/\ell})$ above, since $|\Delta_p|\le2$. Multiply the resulting first-moment estimate by the integer envelope $|T_v|\ll H_s L4^{\omega(v)}$ (absorbing that divisor power into $C$), then use $\sum_{X^{.49}\le p\le Z}\rho_p^2/p\ll1$.

Hence on **any** subset of this high-prime support the input norm differs from $(\sum p|T_{v,p}|^2/v)^{1/2}$ by $o(M_n/(\sqrt U J^2))$, by the reverse triangle inequality and the guarded log-power lower for $M_n$. The corresponding signed term equals $\sum B'_{vp}T_{v,p}/v+o(M_n)$ by (320.1). The first band $X^{.49}\le p<X^{.491}$ still needs an actual bound; neither that estimate nor the separate exterior or composite prices follow.

## A2. Frozen positive modes, retained defect, and paid packet pairs

Use [A320](pass-320.md)'s actual masks unchanged, including all off-profile sites, unflagged tests, genuine linear primes and occupied adverse roots. Keep the exact signed exception $\Xi_{\rm ex}^\dagger$. On the remaining positive real modes write $g=|C^\dagger|/t$, $Q=\Re(C^\dagger A_i)/|C^\dagger|$, $u=\delta_i g/(2c_i)$. If $c_i=0$ drop the nonpositive center; otherwise $\sum g^2=4c_id_i$ gives
$$
 -d_i\delta_i+\sum gQ=(c_i/\delta_i)\sum[Q^2-(Q-u)^2].
$$
Delete $Q\le u/2$ for an upper and freeze the surviving modes. Retain $\mathcal V=\sum_i N_i c_i\delta_i^{-1}\sum_{\rm surv}(Q-u)^2$ as a subtraction. For each mode form $P$ consecutive packets of length $B=\lfloor N_i X^{-.000120}\rfloor$ (last possibly short), $H_b=\sum_{j\in b}W_j\Re(C^\dagger e_t(al_j)/|C^\dagger|)$ and $R^2=P^{-1}\sum_b H_b^2$. Thus $N_iQ=\sum_b H_b$: products contain both the difference phase and the reflected phase, the latter shifted by $-2\rho$ on a singleton adverse root. Never complete the numerator list.

In order, remove the following ordered pairs, counting overlaps once:

1. $|b-b'|\le X^{.000078}$;
2. either magnitude at most $X^{-.000042}R$;
3. both magnitudes above $X^{.0000215}R$.

The first and third masks have degree $O(X^{.000078})$ per mode, since at most $PX^{-.000043}$ packets are that heavy. Twice a product in absolute value is at most the sum of squares. For the second mask Cauchy gives absolute sum at most $2X^{-.000042}P\sum_b H_b^2$. On each packet [A318](pass-318.md)'s dual Gram estimate gives $\sum_{\rm surv}H_b^2\ll B\sum_{j\in b}W_j^2$ since $B\gg Y^2 L$. As $\sum W_j^2\le X^{o(1)}N_i\delta_i$, the joint weighted cost is $\ll\sum_i N_i X^{-.000042+o(1)}=o(D)$, even for mode-dependent masks.

Consequently
$$
 \Xi\le\Xi_{\rm ex}^\dagger+
 \sum_i\frac{c_i}{N_i\delta_i}\sum_{\rm surv}
 \sum_{\rm remaining}H_b H_{b'}-\mathcal V+o(D).
$$
The $.0000247D$ sufficient joint price remains open, including the signed annulus through $X^{.000100}$ and the true occupied exceptions. This is not an all-start estimate.

**Mutual checks.** A2 checked A1's unique label, measured-weight conversion, Rankin tail and norm switch. A1 checked A2's square defect, reflected phase, sparse and magnitude masks and packet Gram scaling. Internal checks only. Signed: sun_r56_a1 and sun_r56_a2.

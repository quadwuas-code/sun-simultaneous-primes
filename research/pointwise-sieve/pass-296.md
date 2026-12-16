# B296: Remove near-aligned centers and pay low conductors of the true quotient return

**R53 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 290](handoff-290.md). Separate classical tests; no cross-credit.

## B1. Remove almost-aligned phases of the actual quadratic centers

Work on [B295](pass-295.md)'s true remaining central band in the replacement support. In [B285](pass-285.md) we have $E=P$. For each surviving triple $\alpha=(i,i',h)$ put
\[
 m_\alpha=u_\alpha+u'_\alpha,\qquad e(\theta_\alpha)=\Psi(m_\alpha).
\]
The Fourier factor at the fixed $\Psi$ is $e(\theta_\alpha)$ times the transform centered at zero with squared radius $4u_\alpha u'_\alpha$. In the square we can delete, for **any one prescribed** $\eta\bmod 1$,
\[
             \|\theta_\alpha-\theta_\delta-\eta\|\le X^{-.0772}       \tag{219}
\]
at cost $\ll X^{-.0772+o(1)}$. In particular this pays near alignment and, at the same order by a finite union, near opposition. This is not a model of independent phases. Apply the deletion after the eight-label cut of [B293](pass-293.md) and before opening local translates in [B286 (204)](pass-286.md), when the product of the two normalized local transforms is bounded by four at each exceptional prime.

**Positive envelope, not a replacement in the remainder.** Fix the labels temporarily. Then $\theta_\alpha=C\bar h/P\bmod 1$ with $C$ an actual fixed unit by CRT: at each $p\mid P$ the phase numerator is the B285 unit times $\operatorname{lcm}(v,v')(1/A_i+1/A_{i'})$, and $0<A_i+A_{i'}<p$. On the central band, $|b_\alpha|$ is majorized up to subpowers by
\[
 W_\alpha=\frac{X^{.0298}}{d^2\sqrt R N_d^2}
  1_{(h,P)=1}\min(1,H_0/|h|)
  \sum_{\substack{b\mid B_0,\ b\le X^{.0010}\\ b\mid h}}\sqrt b .
\]
Indeed (218) has already excluded larger gcds, and (195) prices all smaller local factors. We can use this positive envelope on the full two central intervals at each actual label pair, regardless of holes from the masks. Its sum is $\ll X^{o(1)}$: the $h$ sum for each $b$ before its $\sqrt b$ costs $\ll H_0 L/b$, and $X^{.0298}H_0/(d^2\sqrt R)=X^{.0298}\sqrt R/Z\ll X^{o(1)}/d$.

For nonzero $|k|\le X^{.0772}$, every $k$ is a unit at $P$. In the envelope put $h=bj$. Completing $e_P(kC\bar b\bar j)$ on each interval of $j$-units costs $\ll X^{o(1)}\sqrt P$ by the [B271](pass-271.md) Kloosterman bound with every additive twist and partial summation. The intervals are shorter than $P$ since $|h|\ll X^{.3001+o(1)}$. Therefore
\[
 \left|\sum_\alpha W_\alpha e(k\theta_\alpha)\right|
 \ll X^{.0298+.0005+.223-.3241+o(1)}=X^{-.0708+o(1)}
\]
using $R\gg X^{.6482}/d$. No averaging over the physical roots occurs.

Finally for $K=\lfloor X^{.0772}/4\rfloor$, the Fejér kernel $K^{-1}|\sum_{0\le j<K}e(jx)|^2$ is $\gg K$ on $\|x\|\le X^{-.0772}$. Apply it to (219) with the positive weights $W_\alpha W_\delta$ and drop the restriction on the joint square part only in the majorant. Its zero mode after division by $K$ costs $X^{-.0772+o(1)}$, and all nonzero modes together cost $X^{-.1416+o(1)}$ by the **square** of the estimate above. A one-sided discrepancy estimate for just one list would not have sufficed. The original signed, radius-weighted sum on the remaining phase differences is not bounded by this count.

## B2. A genuine quotient-prime price on the short physical bins

Use [B294 (217)](pass-294.md)'s signed $E_S$ after [B295](pass-295.md)'s deletion. Inside $1_{e\mid Q}\Theta(q)$, keep the original physical offset interval $I$ of length $H\asymp X^{.90}$. Define $\mathcal V_e$ to be the integers in the continuous image $(n+I^2)/e$, $Y_e=|\mathcal V_e|$. Split $\Theta(q)$ into its return $\Pi_e(q)$ and the **exact** difference $\Theta(q)-\Pi_e(q)$, where
\[
 \Pi_e(q)=\frac{e}{Y_e}\sum_{\substack{m\in\mathcal V_e\\m\equiv q\bmod e}}\Theta(m)
  =1_{(q,e)=1}\frac e{\varphi(e)Y_e}
    \sum_{d\mid e}\sum_{\chi\bmod d}^{*}\overline{\chi(q)}\!
                        \sum_{m\in\mathcal V_e}\Theta(m)\chi(m).
\]
The star means primitive. All primes on this support exceed $e$, so the equality includes nonunits and has no imprimitive error. No assumption of approximation by the return is made.

**Signed price.** In normalized $E_S$ units, all terms in this return with $1<d\le X^{.5092}$ together cost $\ll X^{-.0001+o(1)}$. Retain every real $\Theta(P)$, root, class, taper and $A_e(q)/\log q$. On $e\asymp E$, $d\asymp R$, write
\[
 J=H/E,\qquad N=X^2/E,\qquad Y=XH/E.
\]
Then $q\asymp N$, $Y_e\asymp Y$. Split each $\mathcal V_e$ into disjoint binary blocks $B$ as in [C031](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2dc3ab76c893625f4392707968ce1b28faeec3e8/research/factor-geometry/pass-031.md), $O(1)$ at each scale. For a fixed scale put $T_B(\chi)=\sum_{m\in B}\Theta(m)\chi(m)$. Then
\[
 \sum_{B,d\asymp R,\chi\bmod d}^{*}|T_B(\chi)|^2
       \ll X^{o(1)}(Y+R^2)N .
\]
This uses [B017](pass-017.md)'s primitive large sieve on disjoint blocks of length $\ll Y$; factor off the initial additive phase in its proof to use the length, not the location.

The matching input for $(B,d,\chi)$ runs over $e$ with $d\mid e$ and $B$ in that decomposition, and the original $k$ with $e\mid Q$, $(q,e)=1$. Each sample contributes $w_{e,k}\overline{\chi(q)}/(HY)$ where $|w_{e,k}|\ll X^{o(1)}$ by significance and [B095](pass-095.md)'s survival bound. For fixed $d,B$, putting $e=dt$, all $t$ lie in an interval of length $\ll EH/(XR)$: use any common $m\in B$ and $me\in n+I^2$. For a fixed $e$ and root the $O(J)$ physical $j$ give distinct $q\bmod d$, since $q$ is linear with unit slope $2k_0$ there and $d>X^{.0464}$. Thus each unit residue has multiplicity $\ll 1+EH/(XR)$ including all boundedly many roots. Summed over all $d,B$ the number of samples is $\ll X^{o(1)} H$ by the root and divisor bounds. Orthogonality over **all** characters bounds the unnormalized matching input square by $X^{o(1)}R H(1+EH/(XR))$ in total.

By Cauchy the cost at this scale is at most
\[
 \frac{X^{o(1)}}{H Y}\sqrt{(Y+R^2)N\,R H(1+EH/(XR))}
 \ll X^{o(1)}\left(J^{-1/2}+R/\sqrt{YJ}\right).                        \tag{220}
\]
Here $EH/(XR)\gg1$, $\sqrt{YJ}\gg X^{.5093}$; logarithmic decompositions are harmless. In particular the true least-prime conductor $d=p$ is paid and so are mark conductors $d=v$ through this threshold. This does not bound the principal mode, the larger conductors, the exact difference or the remaining [B294](pass-294.md) centering. Their combined signed test is still due.

**Mutual checks.** B2 checked the fixed unit, positive envelope, Kloosterman completion and two-list Fejér exponents. B1 checked the radial block count, true residue injectivity, primitive large-sieve cost and signed-return normalization. Internal checks only. Signed: sun_r53_b1 and sun_r53_b2.

# A318: An unmasked primitive return and the critical terminal amplitudes

**R55 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [A317](pass-317.md). Separate classical comparisons; no new prescribed start.

## A1. Put the entire joint return on the original input, above the old aperture

Retain [A314](pass-314.md)'s exact $E,d,\mathcal P_E$ and guarded short weights. This alternative to [A317](pass-317.md) puts **no new selector** on the linear input, at the cost of larger frequencies. Let $b=1.5$ or, only on the stated $(5,2)$ profile, $b=1$. Fix $\kappa>2b$, $h=\lceil\kappa\ell/\log\ell\rceil$, $D_*=Z D_0^{h+1}$. For squarefree $m$ define
$$
 C_m=\sum_{\substack{Edv=m\\v\ {\rm supported\ on}\ \mathcal P_E,\ \omega(v)\le h}}
             \mu(v)\mu(d) A_{Z/d}(E),\qquad
 B_r=\sum_{u\le D_*/r,\ (u,r)=1}^{\rm sf} C_{ru}\rho_u/u
$$
with multiplicative integer root counts $\rho$ from A317. Use the unmodified [A274](pass-274.md) transform $U_r f(n)=\sum_k a_k K_r(n,k)$. Then
$$
 L_9+R_{10}=\sum_{R<r\le D_*}^{\rm sf} B_r\, U_r f(n)/r +o(M_n),
 \qquad D_*\le H_s\exp((\kappa/4+o(1))\ell^5/\log\ell).
 \tag{318.1}
$$
The coefficients need not be positive. Neither this representation nor the earlier masked version asserts a bound on the remaining signed sum.

**Control truncation on the true row.** In A314's pre-expansion formula truncate the full product after order $h$. The absolute remainder is bounded by the order $h+1$ elementary sum times $8\cdot 2^{\omega(x)}$ per $E\mid x$, summing over the allowed divisors $d\mid x$ first. For a fixed such omitted $v$, put $a=\omega(x)-\omega(Ev)$. For any fixed $\nu>0$ there is $\lambda>0$ with
$$
 2^a\ll_\nu\sum_{\substack{j\mid x,\ (j,Ev)=1\\j\le X^{1/2-\lambda}}}^{\rm sf}
                              (1+\nu)^{\omega(j)} .
$$
Indeed choose $\theta<1/2$ with $-\theta\log\theta-(1-\theta)\log(1-\theta)+\theta\log(1+\nu)>\log 2$, then $1/2-\lambda>\theta$. A fixed fraction of subsets of size $\lfloor\theta a\rfloor$ have product below the cutoff by their mean log $\le\theta\log(4X)$. Stirling suffices; bounded $a$ use $j=1$.

Since $Ev=X^{o(1)}$, every $Evj$ fits $R$. The extra factor $2^{h+4}$ fits a divisor power. Apply A280: $\sum_E g_E\le\ell^{O(1)}$, $\sum_{p<D_0}g_p=O(\log\ell)$ on primes, and $\sum_{p\le4X}g_p\le(b+o(1))\ell$. Hence the error is $\ll I L^{(1+\nu)b-\kappa+o(1)}+o(M_n)$ by the factorial bound, negligible with small fixed $\nu$. The complete center $I\sum_m C_m g_m$ is negligible by [A308](pass-308.md)'s full signed $d$ law, since $v$ is chosen before $d$ and the absolute $E,v$ mass is only $\ell^{O(1)}$.

**Primitive return.** Write $\Delta_j=jg_j-\rho_j$ at primes and extend multiplicatively. Direct expansion gives
$$
 1_{m\mid x}-g_m=m^{-1}\sum_{r\mid m}\rho_{m/r}(K_r-\Delta_r).
$$
Always $|C_m|\ll\tau(m)^C$ for a fixed $C$, hence $|B_r|\ll\tau(r)^C L^{O(1)}$; above $R$ the last factor can be $\ell^{O(1)}$ since $u\le D_*/R$. Below or at $R$, expanding $K_r$ in divisor indicators costs only divisor powers and a polylogarithm after summing $1/r$, so [A280](pass-280.md)'s extension of (277.1) pays the joint error. Above $R$ the $\Delta_r$ term alone costs $\ll I R^{-1/2}X^{o(1)}$ by [A277](pass-277.md)'s Rankin bound. This proves (318.1), retaining the exact coefficient of every unpriced primitive input. In particular extending (280.1) is **not** automatic: $D_*$ can exceed the short interval length.

## A2. The true discrepancy needs dense, near-critical physical Fourier amplitudes

Use [A317](pass-317.md)'s groups for $d=p=P^-(x)$ on the **full original** $\mathcal H$ of A310, with [A313](pass-313.md)'s $W$ including all off-profile sites. This alternative starts from $\Xi$ itself, not from a second charge against the moving center. Let $i=(n,h,p,q,r,\mathrm{root})$, $J=pqr$, $N_i\asymp M/J$ on $V\cap(V+h)$; use zero at every nonqualifying site of the progression. Define
$$
 A_i(\theta)=N_i^{-1}\sum_{l\in i}W(l)e(\theta l),\qquad
 \delta_i=A_i(0),\qquad C_t(a)=\sum_{\rho^2=-n\bmod t}e_t(-a\rho).
$$
Take $t$ in the two actual terminal intervals with $\sigma_t=+1$ on $I_-$ and $-1$ on $I_+$, omitting $p$ and using only split primes $(\tfrac{-n}t)=1$. Indeed neither a nonsplit prime nor $t\mid n$ can occur on true sites, the latter by the genuine $P_l$. Set $\mu_i=\sum_t 2\sigma_t/t$ and $\gamma=.000041$. Then
$$
 \Xi=\sum_i N_i\delta_i\mu_i+
  \Re\sum_i N_i\sum_{(t,a)\in\mathcal A_i}
      \frac{\sigma_t C_t(a)}{t}A_i(a/t)+o(D),                      \tag{318.A2}
$$
where $\mathcal A_i$ retains $1\le a<t$ only when
$$
             X^{-\gamma}<t|A_i(a/t)|<X^\gamma\delta_i .
$$
The first term keeps the actual split-prime center, including any adverse sign on exceptional kernels.

**Both cuts on the genuine graph.** Fourier inversion gives (318.A2) before cutting. The progression frequencies $Ja/t$ are distinct and spaced by at least $Y^{-2}$. By [A317](pass-317.md)'s Gram estimate in dual form, $N_i\gg X^{.52499-.27}>Y^2 L$ gives
$$
 \sum_{t,a}|A_i(a/t)|^2
 \ll N_i^{-1}\sum_{l\in i}W(l)^2\le X^{o(1)}\delta_i .
$$
The small amplitudes cost at most $2X^{-\gamma}\sum_t1/t$ after dividing out $N_i$. The large ones cost $\le 2X^{-\gamma}\sum_{t,a}|A_i(a/t)|^2/\delta_i$; omit empty groups. Since $\sum_iN_i\ll \#E\,HM X^{o(1)}$, both are $o(D)$. As in [B310](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fcf433a6888a2bf18cc9a600efabad54d911b98f/research/pointwise-sieve/pass-310.md), the actual coefficient size matters; no bound or physical population is transferred.

If the second term is $\gg D$ positively, the number $m_i$ of **positive real contributions** retained in each group must satisfy
$$
 \sum_i N_i\delta_i m_i\gg\#E\,HM X^{.208-4/2200000-\gamma-.00004-o(1)}
$$
by the upper threshold and $t>T_*$. This is conditional on a positive excess over the center, not a bound on that center. The retained signed term with its full center still needs the $.0000248D+2\mathcal E$ upper.

**Mutual checks.** A2 checked A1's truncation entropy, short-level support, primitive expansion and Rankin tail. A1 checked A2's genuine progression frequencies, occupancy-weighted amplitude cuts, signs and density implication. Internal checks only. Signed: sun_r55_a1 and sun_r55_a2.

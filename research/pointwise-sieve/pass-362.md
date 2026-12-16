# B362: Four-label collisions and physical mark restoration

**R60 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 360](handoff-360.md). Separate classical comparisons; no cross-credit.

## B1. Count true slope coincidences before completion

Expand [B361 (348)](pass-361.md)'s $C(h)$ into labels $a_1,a_2$ at $w+hP_0$ and $a_3,a_4$ at $w$, with $A_1\ne A_2$, $A_3\ne A_4$. At $p\mid D=fQ_1$, write the actual slope as $\lambda_{j,p}=\kappa_{j,p}/c_j$ in $\mathbb F_p^\times$. Indeed [B276 (185)](pass-276.md)'s multiplier is the root times $(\ell d)^2/(\alpha\beta(H_j/p)^2)$ before dividing by $c_j$, with $H_j$ the actual Poisson modulus of that label. On $Q_1$ this is $\kappa_{j,p}=\gamma_p/v_j^2$; on $f$ retain the actual numerator, including all CRT units. Freeze $v_j$ and enumerate its true possible root choices before applying coefficient masks; the enclosing list has subpower size. No independence between labels or between roots and surviving $c_j$ is needed.

For $i<j$ put $K_{ij}=\prod_{p\mid D:\lambda_{i,p}=\lambda_{j,p}}p$ and $g_{ij}=(v_i,v_j)$. For each of the six pairs separately and any $Y\ge1$,
\[
 \#\{K_{ij}\ge Y\}\ll X^{o(1)}N_T^4(Y^{-1}+T^2/C_0),\qquad
 \#\{g_{ij}\ge Y\}\ll X^{o(1)}N_T^4/Y.                            \tag{350}
\]
Indeed freeze the other three labels. For each $K\mid D$ with $K\ge Y$, fixed $v_j$, roots and $s_j\asymp T$, equality on $K$ fixes one class of $w_{0,j}$ in $c_j=s_j^2w_{0,j}$ by unit CRT. Summing $s_j$ gives $O(C_0/(TK)+T)$, including the endpoint loss even for $K>C_0$. Sum over $O(V)$ choices of $v_j$ and subpower divisors. For $g\mid v_i$ there are $O(V/g)$ choices divisible by $g$ (zero above the dyad), each with $O(X^{o(1)}C_0/T)$ possible companions. These are enclosing counts only.

As $T^2/C_0\le X^{-.06146+o(1)}$, the union of the twelve events at $Y=X^{.0016}$ costs $O(Z_dN_T^4X^{-.0016+o(1)})$ in each $C(h)$ by the trace bound. This includes even equal labels across the two ends; exact $A_i=A_j$ forces $Q_1\mid K_{ij}$. Off this union, the product of primes with any common slope collision or repeated variable factor divides $\prod_{i<j}K_{ij}g_{ij}< X^{.0192}$. Common arguments at isolated $w$ are not identical affine maps. The nonexceptional shifted sum remains to be bounded.

## B2. Restore the original mark before any site restriction

Take precisely [B361 (349)](pass-361.md). Write $v(u)=\prod_{p\mid u}(1-f_p)$, $U_u[Q]=\prod_{p\mid u}(1_{p\mid Q}-f_p)$ and $b_e=c_eJ_e$. Then
\[
 F_2=\sum_{e\in\mathcal E_2} b_e\,\mathcal L_I^0
 \left[1_{e\mid Q}\,K_2(Q)\right]+o(1),\qquad
 K_2(Q)=\sum_{t\in\mathcal T}\frac{\mu(t)U_t[Q]}{v(t)}.            \tag{351}
\]
This is a **signed aggregate** equality on the eligible small kernels, not a pointwise approximation.

First $q_e/t\gg X^{1.0893}$, so [B306 (239)](pass-306.md) replaces $W_t(q_e/t)$ by $J_e/v(t)$ here. Its log error sums to $o(1)$: the absolute $U_{et}$ expansion is bounded by [B305](pass-305.md)'s $L^{O(1)}3^{\omega(Q)}$, and B306's divisor moment and the original prime/taper weights cost only logarithmic powers. This gives (351) with $U_e[Q]$ instead of the indicator.

Now $1_{e\mid Q}=\sum_{r\mid e} f_{e/r} U_r[Q]$. Every added $r<e$ gives $T_{rt}$ with
$1<rt<X^{.8443+.020}$, since $e/r>X^{.0464}$ and $t\nmid M_w$. For fixed $rt$ the rough and small parts recover $r,t$; the sum $\sum_{e:r\mid e}|b_e|f_{e/r}$ is bounded by [B294](pass-294.md)'s fixed bands and $1/v(t)\ll L^{O(1)}$. Expand $U_d[Q]$ for these $d=rt$ into $1_{a\mid Q}\mu(d/a)f_{d/a}$ over $a\mid d$. The main terms cancel since $d>1$; at fixed $a$ the remaining grouped coefficient costs at most logarithmic powers by $\sum_{j\le X} f_j\ll L^{O(1)}$ on squarefree $j$. Thus [B261 (159)](pass-261.md) at the stipulated $.8905$ depth pays the corrections with the original taper. There is **no** principal return as in the self packet with $t=1$.

Only the restored sum can now be split on actual rows. No estimate on a prefix conditioned on $(Q,M_z)=1$ or on the full product $et$ was used.

**Mutual checks.** B2 checked B1’s CRT units, square-part endpoint and twelve collision counts. B1 checked B2’s absolute moment, proper depth, grouped prefix and absent principal. Internal checks only. Signed: sun_r60_b1 and sun_r60_b2.

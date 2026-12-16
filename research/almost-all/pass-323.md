# A323: Heavy physical hits and short-divisor packet means

**R56 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 320](handoff-320.md), [A322](pass-322.md). Separate classical comparisons; no new prescribed start.

## A1. Actual overlength hits cannot be cancelled by missing factors on a rough sublist

In [A322](pass-322.md)'s full first band and guards write $m_{vp}=\sum_{vp\mid x(k)}a_k$. For fixed $C>0$ take the part $\mathcal T$ with
$$
 vp\ge H e^{\ell^2},\qquad P^-(v)>w=e^{\ell^2},\qquad \omega(v)\le C\ell .
$$
Keep the actual support $B'_{vp}\ne0$. On it
$$
 T_{v,p}/v=m_{vp}+O_C(\exp(-\ell^2+O_C(\ell))).
 \tag{323.1}
$$
Indeed the full divisor is exactly $m_{vp}$ when expanding $K_v/v$. For each omission $b\mid v$, $b>1$, put $d=v/b$. The coefficient has magnitude $\rho_b/b$ and the remaining mass on $pd\mid x$ is $\ll L\rho_d(H/(pd)+1)$ by the integer root count. Thus the sum of all missing terms costs
$$
 \ll L\rho_v\left(\tau(v)H/(pv)+\sum_{1<b\mid v}1/b\right).
$$
The first ratio is at most $e^{-\ell^2}$, and the reciprocal sum is $\le\tau(v)/w$. All divisor powers here are $e^{O_C(\ell)}$. No absolute sum of the pointwise error over the long support is asserted.

In particular for every fixed $A>0$,
$$
 \mathscr Q\ \ge\ (1-o(1))\!
       \sum_{(v,p)\in\mathcal T:\ m_{vp}\ge L^{-A}}vp\,m_{vp}^2 .
$$
This uses the original squares **before** any pair cuts. The proposed little-oh energy test therefore requires
$$
 \sum_{\mathcal T:\ m_{vp}\ge L^{-A}} m_{vp}
    =o\left(\frac{L^A M_n^2}{H e^{\ell^2}U J^4}\right).
$$
This is a stringent sparsity condition on genuine prime-weighted incidences, not a proved lower bound on their number. Even its failure along an unbounded family would obstruct only this stronger test, not the signed $B'_{vp}$ return.

## A2. Pay actual short-divisor layer means inside both signed packet products

Freeze [A321](pass-321.md)'s mode choices, pair masks and original defect. On each packet distribute each genuine $W_j$ in nonnegative layers over arbitrary squarefree divisors
$$
 d\mid x,\qquad d\le U_i=B X^{-.104083},\quad (d,J)=1,\quad
 t\nmid d\text{ for every listed terminal prime}.
$$
Here $J=pqr$, $x=n+(l_j-h)^2$ and $B$ is the full packet length, so $U_i>X^{.1507}$ eventually. One can assign the largest eligible divisor, including $1$. No change is made to the ordered prime and cofactor tests. For each $d$ and each root of $d\mid x$ in the packet index put its actual layer mean on the **whole** class in this packet, counting all zeros. Denote the sum of these functions by $G_b$.

In both [A322 (322.A2)](pass-322.md)'s small-modulation sum and the remaining more distant products one may replace $H_b(W)$ by $H_b(W-G_b)$ at joint absolute cost $o(D)$ **after summing each class phase**. This pays both cross terms too. Do not replace the original $\mathcal V$, $c_i$, $\delta_i$ or the signed exceptions.

Indeed for any retained $(t,a)$ the progression phase on a class steps by $aJd/t$, not zero modulo one. The means are $\le X^{o(1)}$ and there are at most $2^{\omega(d)}$ classes by squarefreeness. Summing the geometric bound in blocks of $t$ consecutive divisors (including omitted residues for the upper except zero) gives
$$
 |H_b(G_b)|\ll X^{o(1)}(U_i+t)\ll X^{o(1)} U_i.
$$
A surviving mode requires $\delta_i>X^{-.000082}$ by [A318](pass-318.md)'s two amplitude cuts. Therefore, summing squares over modes and packets,
$$
 \|H(G)\|^2\ll P Y^2 U_i^2 X^{o(1)}
 \ll PB^2\delta_i X^{-.000084+o(1)},\qquad
 \|H(W)\|^2\ll PB^2\delta_i X^{o(1)}
$$
by the packet Gram bound. Either signed quadratic operator has norm $O(P)$: use the cyclic multipliers in (322.A2), or the row and column sizes on the distant masks. Cauchy with $c_i/(N_i\delta_i)$ bounds the replacement error by $O(N_i X^{-.000042+o(1)})$. Sum as in A321.

This prices actual arithmetic averages, not the within-class fluctuations. The latter and the occupied exceptions remain in the $.0000247D$ test; no every-start conclusion.

**Mutual checks.** A2 checked A1's full-divisor expansion, missing-factor error and weighted lower. A1 checked A2's class nonresonance, geometric sum, density cutoff and signed operator bounds. Internal checks only. Signed: sun_r56_a1 and sun_r56_a2.

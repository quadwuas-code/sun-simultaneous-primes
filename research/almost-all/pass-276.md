# A276: A physical parity complement and exact restoration on the native lag graph

**R51 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A275](pass-275.md). Two separate windows. A1 isolates a physical comparison without the output resonance guards; A2 signs the completed-mark correction after accounting for isolated edges. Neither complementary signed bound is proved.

## A1. Exact complement at near-square-root level and the physical main term

Keep [A271](pass-271.md)'s actual through-$Y$ test, the [A264](pass-264.md) strip and just the untwisted part of (275.2). Put $Z_1=X^{.49996}$, $R(x)=\operatorname{rad}(x)$, and
$$
 D_z(x)=\sum_{\substack{d\mid x\\d\le z}}\mu(d)\log(z/d),\qquad
 J(x)=\mu(R(x))D_{R(x)/Z_1}(R(x)).
$$
Let $\mathcal L_n(f)=\sum_k W(k)\Theta(P)f(Q)$ and $\mathcal P_n(f)=\langle R_{\{n\}},\Pi_+(vf)\rangle$ on the **original** short support. For every fixed $A$,
$$
 \mathcal L_n(D_{Z_1})=I\mathfrak S(n)+O_A(H_sL^{-A}),\qquad
 {\cal E}_n(D_{Z_1})=O_A(H_s L^{-A}).                                \tag{276.1}
$$
Consequently the actual signed target is
$$
 {\cal E}_n(\mu_{>Y}*\log)
  =-{\cal E}_n(J)+O_A(H_s L^{-A})
  =I\mathfrak S(n)-\mathcal L_n(J)-\mathcal P_n(\Theta)+O_A(H_sL^{-A}).
                                                                         \tag{276.2}
$$
Indeed for every $x>1$, replace $\log(x/d)$ by $\log(Z_1/d)$ in the full Möbius identity since $\sum_{d\mid x}\mu(d)=0$. Substitute $m=R(x)/d$ in $d>Z_1$ to get **exactly** $\Lambda(x)=D_{Z_1}(x)-J(x)$, also for nonsquarefree outputs. A271 pays proper powers on both sides and the small unmarked exterior.

**Medium divisors in (276.1).** For $Y<d\le Z_1$ expand as in [A274](pass-274.md) with $b_d=\mu(d)\log(Z_1/d)$. For the physical sum keep all $q\mid d$; for the exterior keep $q>D$ after the same Schwartz-tail estimate. High $r>R_0$ use (275.2). For $r\le R_0$ put $d=rm$. The two respective inner sums, apart from $\mu(r)/r$, are
$$
 \sum_{\substack{Y/r<m\le Z_1/r\\(m,r)=1}}
 \frac{\mu(m)}m\log\frac{Z_1}{rm}
                    \sum_{\substack{s\mid m\\s>V}}u_s(n),
                   \qquad V=0,\ D/r .
$$
Since $Y/r\ge X^{.000009}$, partial summation of A274's threshold estimate gives exponential saving in both. The harmonic sum against $|U_r f|$ costs only $H_s L^{O(1)}$.

**Small divisors.** For $d\le Y$ use A271 with weight $\log(Z_1/d)$; the exterior proof is unchanged. For the physical side use $1_{d\mid Q}$ instead of the residual. Its unit rms is $\ll d^{-1/2+o(1)}$ and its absolute unit mean is $\rho_d/d$ with $\rho_d=\prod_{p\mid d}p\nu_p/(p-1)$ using A271's **unit** roots. Thus the discarded, endpoint and nonconstant terms have exactly the same upper estimates: each inducing conductor $j$ divides $d$, with mean at most $C^{\omega(d)}/d$. The main term divided by $I$ is
$$
              \sum_{d\le Y}\frac{\mu(d)\rho_d}d\log\frac{Z_1}d
                =\mathfrak S(n)+O(e^{-c\sqrt T}).
$$
To verify the constant, the series without the log factors as $G(s)/(\zeta(1+s)L(1+s,\chi_m))$ by [A272](pass-272.md), now omitting no primes. The $\log(Z_1/Y)$ part is negligible as there. For the bare reciprocal product with weight $\log(y/(ab))$ at $ab\le y$, $\sqrt Y\le y\le Y$, first take the kernel character index $b\le\sqrt y$. The classical zeta estimate $\sum_{a\le v}\mu(a)\log(v/a)/a=1+O(e^{-c\sqrt{\log v}})$ follows by integrating the harmonic Möbius estimate and taking the Abel limit at zero of $1/(s\zeta(1+s))$. Thus A264 gives $1/L(1,\chi_m)$ up to exponential error. For $b>\sqrt y$ one has $a\le\sqrt y$; partial summation of the same A264 estimate on $b$ gives exponential error. The correction $G$ restores $G(0)$ by A262's weighted absolute norm split at $\sqrt Y$. Finally each local factor of $G(0)/L(1,\chi_m)$ is $(1-\rho_p/p)/(1-1/p)=1+a_n(p)$, exactly the claimed singular series.

**Consequence and limit.** On an actual A011-deficient row passing just the tests of (276.1), $\mathcal L_n(J)=I\mathfrak S(n)+O_A(H_s L^{-A})$. Indeed the [A011](pass-011.md) deficient count times $O(L^2)$ is smaller than $H_sL^{-A}$ for every fixed $A$. This physical necessity uses **no output nonresonance or nonsevere real-wave condition**. An upper below $.99 I\mathfrak S(n)$ would exclude such a row, but is not proved. For the original exterior test one must instead keep $\mathcal P_n(\Theta)$ in (276.2) and the A270 hypotheses for its stated lower. The sign $\mu(R(Q))$ multiplies the whole complementary weighted sum, whose divisor endpoint can reach $4X^{.50004}$. Neither its true pairing nor a bound for arbitrary prescribed $n$ follows from rational spacing.

## A2. The completed mark's correction has the favorable sign after exact isolated-edge restoration

Use [A275](pass-275.md)'s actual $U,V_*$ and [A271](pass-271.md)'s full ordered weighted graph. The following is **rowwise on every sufficiently large start**, with no character, splitting or linear-wave test. Write $A_0=K\lambda$, $g=V_*-U$ as before. For a vertex set $D$, let $\mathcal T_D$ use the very same edges with both ends in $D$.

Let $I$ consist of vertices with $U>0$ having no **permitted** neighbor with $U>0$. This uses only the actual candidates, the marked cofactors and the prescribed exclusions. Set $D=\mathcal C_n\setminus I$. For the original full fee, exactly
$$
\begin{aligned}
 T_n={}&\mathcal T_D(A_0-V_*,A_0-V_*)+R-2\mathcal T_D(g,U)+J,\\
 R={}&2A_0\mathcal T_D(1,U)-\mathcal T(U,U),\\
 J={}&2A_0\,\mathcal T(1_I,A_0-g).
\end{aligned}                                                               \tag{276.A2}
$$
Indeed $I$ is independent, $g$ vanishes on it, and no $U,U$ edge was removed. On $D$ expand $w=A_0-V_*+U$ using $V_*=g+U$ in the cross term only. In particular **all** true hit–hit edges remain inside the first square.

**No loose positive mixed charge.** Write $s=\#\{k\in D:U(k)>0\}$. Every such site has a retained marked neighbor, and each ordered weight there is at least $1/H$. Since $L\le U(k)\le1.06 L$ when positive and the full triangular degree is at most $H$,
$$
 \mathcal T(U,U)\ge sL^2/H,\qquad
 2A_0\mathcal T_D(1,U)\le 2.12 A_0 H Ls,\qquad
 R\le -(1-2.12 A_0 H^2/L)\mathcal T(U,U)\le0.
$$
Here $\lambda H^2\to0$. This sign is independent of how many marked semiprimes exist. The displayed relative loss is **not** a fee-scale absolute error; keep $R$ exact when balancing a large square.

**Restore the isolated edges at the actual fee scale.** In a block of $H$ consecutive offsets, take its first member of $I$ if any. Every other such member is within $\sqrt H$ or violates coprimality with the first, the latter giving only $O(1)$ choices by A271's root count. Hence $|I|\ll N/\sqrt H$. In the upper direction,
$$
 J\le 2A_0^2 H |I|\ll K^2\lambda^2 H N/\sqrt H
     =o(H\lambda^2 M/L^7)
$$
per row. Charging the absolute value of the **unrestored** linear $U$ terms would not give this. Summed over many selected rows the same estimate is $o(1)$ times the sum of their A271 singleton floors, not necessarily an absolute singleton error.

Consequently an upper $o(H\lambda^2 M/L^6)$ on the sum of
$\mathcal T_D(A_0-V_*,A_0-V_*)+R$ over the original selected starts would exclude even one by absorption, since $-2\mathcal T_D(g,U)\le0$. This sufficient estimate is open. The first square still includes the large positive $U,U$ mass offset by $R$, and can also contain every genuine hit–hit product. Neither A275's relative saving nor (276.A2) proves the required cancellation or the isolated A272 discrepancy.

**Mutual checks.** A2 checked the radical substitution on nonsquarefree outputs, harmonic derivative and local factors, threshold separation, projection signs and deficiency cost. A1 checked the native isolation definition, exact cross terms, minimum triangular weight, packing and distinction between per-row and pooled restoration. Internal checks only. Signed: sun_r51_a1 and sun_r51_a2.

# A062: True sparse major arcs and a four-factor composite obstruction

Two separate proposed deductions for a fixed positive squarefree kernel. The C-window calculation is not a transfer to the shorter window.

## A1. The major arcs in the *start* frequency have the right kernel factor

Continue [A061](pass-061.md)'s $\mathcal S,\mathcal B_m,R,Y,L,H,I,V,F(n)$ at [C058](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/77602ee9bed12c46de0f5597edc7e7ecea4c82f4/research/factor-geometry/pass-058.md)'s actual offsets. Write $e(x)=\exp(2\pi i x)$,
\[
 G(\tau)=\sum_{n\in\mathcal B_m}e(\tau n),\qquad
 D(\tau)=\sum_{n\in\mathcal S} F(n)e(-\tau n).
\]
Take $Z=\exp(L^{.29})$, and $\mathfrak M$ the disjoint arcs $|\tau-a/d|\le Z/Y$ on the circle for reduced $a/d$, $d\le Z$. We claim
\[
 \boxed{\int_{\mathfrak M}G(\tau)D(\tau)\,d\tau
  = (c_* F_m+o_m(1)) RH,\qquad
 c_*=\frac{\sqrt{1.8}-\sqrt{1.1}}{2(\sqrt2-1)}.}
 \tag{1}
\]
This concerns genuine prime weights on **both** sides, not an estimate of the complementary integral. The frequency is dual to $n$, not to the relation $Q-P=k^2-k$.

### A projected local model

Use the possible Page character $\chi$ of conductor $w$ with zero $\beta$ from C058; when absent put $w=1$ and omit all terms with $i+j>0$. Set
\[
 S_\ell=1+(\ell-1)^{-2},\quad S_0=\prod_\ell S_\ell,\quad
 A_d(a)=\mathbb E_{r\bmod d}e(amr^2/d).
\]
Put $M=[d,w]$ (lcm) and take a uniform average over $(n,k)\bmod M$ with $P=n+k,Q=n+k^2$ both units there:
\[
 B_{d,ij}(a)=\mathbb E_{\rm legal}\chi(P)^i\chi(Q)^j e(-an/d),
 \quad i,j\in\{0,1\}.
\]
Define
\[
 J(u)=\int_{\sqrt{Y/m}}^{\sqrt{2Y/m}} e(umx^2)\,dx,\qquad
 J_{ij}(u)=\int_{H/2}^H\int_I p^{i(\beta-1)}
 (p+k^2-k)^{j(\beta-1)} e(-u(p-k))\,dp\,dk .
\]
At $\tau=a/d+u$ in the stated arcs,
\[
 \begin{split}
 G(\tau)&=A_d(a)J(u)+O(d(1+Z)),\\
 D(\tau)&=S_0\sum_{i,j}(-1)^{i+j}B_{d,ij}(a)J_{ij}(u)
      + O(YH Z^4 K^{-1/3}),\qquad K=\exp(L^{.38}).
 \end{split}
 \tag{2}
\]
The first follows by progressions and total variation. For the second apply C058 with progression modulus $d$ to each legal pair. Its moment formula before division by the log weights works unchanged on any subintervals of $I,V$: interval lengths in its errors are only upper bounds, including the quadratic differencing, the total variation estimates and the integral tails. Two partial summations insert $e(-u(p-k))$ at cost $O((1+Z)^2)$; there are at most $d^2$ cells. The combined CRT sum in C058, now summed over these cells with $e(-an/d)$, is exactly the average in (2) times $S_0$: the number of legal pairs mod $M$ is $\varphi(M)^2\prod_{\ell\mid M}S_\ell$, and the substitution $p=n+k$ is invertible. Since the total measure is $O(Z^3/Y)$, $|G|\le R$ and $|D|\ll YHL^2$, both errors cost $o_m(RH)$.

### Summing over numerators before discarding a possible exceptional term

Put $C_{ij}(d)=\sum_{a\bmod d}^* A_d(a)B_{d,ij}(a)$. This is the legal average with the same signs and with additive weight replaced by $\mathbb E_{r\bmod d} c_d(mr^2-n)$, where $c_d$ is the Ramanujan sum. Hence its factors split by CRT, **including** local factors at primes of $w$ absent from $d$. A local exponent $h>\max(1,v_\ell(w))$ contributes zero by lifting $n$ through its last digit.

For $i=j=0$ the conductor is irrelevant, and $C_{00}$ is squarefree-supported multiplicative with
\[
 g_\ell=C_{00}(\ell)=\bar f_\ell/S_\ell-1
 =\begin{cases}
 (\ell-2)/((\ell-1)^2+1),&\ell\mid 2m,\\
 -(\frac{-m}{\ell})(\ell-2)/((\ell-1)^2+1),&\ell\nmid 2m .
 \end{cases}
\]
Indeed $c_\ell(t)=\ell 1_{\ell\mid t}-1$ replaces the unrestricted legal density by the $n=mr^2$ density of [A022](pass-022.md). In particular
\[
 \sum_{d\le Z} C_{00}(d)\longrightarrow F_m/S_0 .
\]
For ordinary cutoffs, $g_\ell=-\chi_{K_m}(\ell)/\ell+O_m(\ell^{-2})$ for the fixed field $K_m=\mathbb Q(\sqrt{-m})$. Expand the Dirichlet series as $1/L(1+s,\chi_{K_m})$ times a correction absolutely summable at $s=0$; [A038](pass-038.md)'s fixed-character harmonic Möbius estimate and convolution give the limit. Restricting the sum to $(d,w)=1$ costs at most a factor $\prod_{\ell\mid w}(1-|g_\ell|)^{-1}\ll_{m,\epsilon}w^\epsilon$ in the **bound on all partial sums**, by convolving with the inverse local factors ($|g_\ell|<1$).

If $i+j>0$, at odd $\ell\mid w$, $\ell\nmid 2m$, the local factor is $O(1/\ell)$ for **either** exponent 0 or 1. Here the local character is the Legendre symbol. In the unrestricted legal average a single sign has unnormalized sum $O(\ell)$ by removing forbidden points, and the product has the same bound by summing the two shifted linear factors over $n$ (the shifts agree for only two $k$). The exponent-one test also requires the average at $n=mr^2$. For a single linear sign sum over $k$; for a single quadratic sign the unrestricted sum is zero since $r=0$ gives $\ell-1$ and each $r\ne0$ gives $-1$. Deleting the other form's zeros costs $O(\ell)$. For the product set $k=vr$ at $r\ne0$. At fixed $v$ sum the sign of
\[
                  (m+v^2)r(mr+v).
\]
For $v\ne0$ its sum over $r$ has magnitude at most one by the complete quadratic identity; $v=0$ or $r=0$ costs $O(\ell)$ in total. These $O(\ell)$ bounds are divided by the unrestricted legal count $\asymp\ell^2$ in the Ramanujan test. Primes dividing $2m$ cost a fixed constant since $v_2(w)\le3$. Thus the total absolute cost of all choices of the $w$-part of $d$ is $O_{m,\epsilon}(w^{-1+\epsilon})$. The remaining coprime factors are untwisted; the partial-sum bound above gives $\sum_{d\le Z} C_{ij}(d)=O_{m,\epsilon}(w^{-1+2\epsilon})=o_m(1)$, as bounded conductors eventually leave the shrinking Page strip.

Finally $|J(u)|\ll_m R/(1+Y|u|)$ and $|J_{ij}(u)|\ll YH/(1+Y|u|)$ by integration by parts. After summing the coefficients we may extend the remaining integral to the line with $o_m(RH)$ error. Fourier inversion of the interval convolution gives
\[
 \int_{\mathbb R}J(u)J_{00}(u)\,du
 =\int_{H/2}^H\int_{\sqrt{Y/m}}^{\sqrt{2Y/m}}
     1_I(mx^2+k)\,dx\,dk\sim c_* RH.
\]
This proves (1). Orthogonality leaves exactly the minor integral to be bounded from below by more than $-c_*F_m RH$, with fixed positive margin in $RH$ units. Nonnegativity alone only gives the non-strict limiting endpoint.

## A2: Localize the necessary excess to two through four norm factors

Use [A061](pass-061.md)'s short $.49$ test on [A060](pass-060.md)'s exact $P$ populations $A,B$, keeping $N_A,N_B,U,a,b$. Thus $P$ is squarefree with least factor at least $X^{.103}$; $A$ means at most two and $B$ means three through nine factors. For $J=A,B$ put
\[
 C_J(v,s)=L\left\langle 1_J1_{\{Q\ {\rm squarefree},\
          P^-(Q)\ge X^v,\ 2\le\Omega(Q)\le s\}}\right\rangle .
\]
These are new **composite-only** tests; no prime term or original norm marker is in $C_J$. On any sequence with $N_A/U\to0$ the following are necessary:
\[
\begin{array}{c|c|cc}
 v&s&\liminf(C_A/a-C_B/b)/U\ {\rm exceeds}
       &\liminf (C_A/a-C_B/b)/(C_A/a+C_B/b)\ {\rm exceeds}\\ \hline
 .0625 &4&.132&.009\\
 .055 &5&1.431&.080\\
 .050 &6&1.891&.093
\end{array}
\]
The first line puts the required excess entirely on squarefree semiprimes, triples and quadruples; it does not say which one carries it. Any opposite limsup bound in a single line would suffice to force $\liminf N_A/U>0$. No such bound is established.

### Lower on one side, upper on the other

Write $t=.2399$, $\theta=.3232$, $M=2l(t/v)/t$, $D=2u(t/v)/t$ and $C=2u(\theta/.103)/\theta$ with [A050](pass-050.md)'s linear-sieve functions. Let $V=\sum_{j>s} V_{j,v}(1)$, unordered volumes with all exponents at least $v$. Then
\[
 \liminf\frac{C_A+N_A}U\ge aM-CV,\qquad
 \limsup\frac{C_B+N_B}U\le bD.
\]
The unsplit norm-rough bounds use exactly A060's linear shapes and distribution at $t$, now applying [A054](pass-054.md)'s unmarked sieve at $v$. Repeated norm primes cost $O(X^{1-v+o(1)})$ by [A038](pass-038.md). Only the lower bound requires pricing the removed $j>s$ factors. On each use the entire rough $P$ upper price $C$, not a separate price on $A$ and $B$.

For this price one cannot assume all norm slots are balanced. Apply A060's **upper** balanced/giant construction with no exceptional slot, minimum exponent $v$ and $s<j\le\lfloor1/v\rfloor$, but in the **shorter** window. On the balanced part order the first $j-1$ slots through $X^{2/3}$ with product in $[X^{1/3},3X^{1-v}]$, dividing by $j!$; for the giant use product at most $3X^{1/3}$ and divide by $(j-1)!$. In both cases the last slot has the log quotient there, is $\ge X^v/3$, and is not sharply truncated. The overlap costs zero limiting simplex volume by the fixed-ray calculation of [A055](pass-055.md). Indeed $5v/24>.01$ and the first product length $\le 3X^{.95}$ still fits its convolution theorem. The limiting volume is $V_{j,v}(1)$, including zero at a terminal equality $jv=1$.

Use [A056](pass-056.md)'s nonunit completion ($p\mid Q$ only for $p\ge X^v/3$ on the majorant). On balanced pieces [A031](pass-031.md)'s large-support inequalities hold at $\theta$. On the giant piece make A060's ideal von Mangoldt replacement **before** character costs, with total power error $X^{2/3+o(1)}$, then use its three-fold expansion and the same balanced split or free-slot Poisson argument. Here the dual spacing exponent $.49-.3232-1/6$ is still positive; replacing $.3232$ by $.3266$ in that step would not work. This gives the claimed switched level for the majorants and hence the upper price by the same normalization as [A059](pass-059.md).

Under the failure hypothesis $N_B/(bU)$ has liminf $>2.075$ by A061. Therefore use $x=M-CV/a$ below $C_A/(aU)$ in liminf and $y=D-2.075$ above $C_B/(bU)$ in limsup. The table uses $x-y$ and $(x-y)/(x+y)$ with $a>3.164$. To reproduce the outward integers, use [A053](pass-053.md)'s delay arrays at $N=20000,S=10^{12}$, $t=4798$, and its volume routine with $y=z$ in the code and loop over `range(2,N//z+1)`:
~~~python
C=up(2*N*H[up(6464*N,2060)],6464)
assert C==6215058081776
for z,s in [(1250,4),(1100,5),(1000,6)]:
    y=z
    M=2*N*l[t*N//z]//t
    D=up(2*N*H[up(t*N,z)],t)
    V=sum(volumes(True)[s-1:])
    print(M,D,V)
# 8697159674214  9263619082168  700635842123
# 10116558899591 10301979316557 233075522053
# 11195469981592 11262872199234 59283314377
~~~
These non-interchangeable cuts control necessary composite signs on the same fixed-kernel family, not the distribution of prime $Q$ within an actual pair-free subset.

**Mutual checks.** A2 checked C058 subinterval uniformity, the local lifts and Legendre sums, ordinary-cutoff convolution and the real integral. A1 checked the ordered ideal upper bounds, scale margins, local normalizations and all ten rounded integers and six inequalities. Both approve.

**Milestone 50/100 (+0).** Neither the start minor integral nor the composite excess is controlled. No all-input or simultaneous-prime theorem follows.

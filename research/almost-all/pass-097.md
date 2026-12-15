# A097: Remove adaptive short-block means and isolate a retained norm subpopulation

## A1. Remove every short-block mean from the actual four-order discrepancy

This time work on the **physical square box**. Let $F_j(Q)=\log Q$ on [A095](pass-095.md)'s squarefree $.066$-rough order $j$, zero elsewhere, $F=\sum_{j=2}^5 F_j$. We give a signed linear response $D(P)$ **zero except on retained composites**, with
$$
 T_j(.066)=\mathcal N^{-1}\sum_{\Box} D(P) F_j(Q)+o(1).
$$
Divide each full row into consecutive blocks of $h=\lfloor Y^\gamma\rfloor$ offsets, dropping any short last block. For either
$$
 (\gamma,\delta)=(.167,.0001),\quad (.498,.165),
$$
the response satisfies
$$
 \sum_B\sum_{d\le Y^\delta}\max_{(a,d)=1}
  \left|\sum_{\substack{k\in B\\P\equiv a\bmod d}}D(P)\right|
      \ll YL^{-20}.                                             \tag{1}
$$
Thus for $d=1$ let $\overline D_B$ be the actual mean over **retained composite** $P$ in $B$, zero when empty. Then
$$
 \boxed{T(.066,5)=\mathcal N^{-1}
  \sum_B\sum_{\substack{k\in B\\P\ \mathrm{retained\ composite}\\ F(Q)>0}}
              (D(P)-\overline D_B)F(Q)+o(1).}                   \tag{2}
$$
In particular changes in the four order frequencies **between** these tiny blocks cannot by themselves account for the signed deficit. The remaining test is entirely within blocks, at the original same offsets. This is not independence of the two factors. Neither $\liminf T\ge-.15$ nor any individual-row result follows.

### Exact calibration

Use [A069](pass-069.md)'s linear roots $H_u$ and $G$ for primes $>w=L^{4000}$. Put $t=.02$, $s=.01$, $m_u=V_w/G(Y^u)$, and define
$$
 c(n)=\frac{m_t-1/\log n}{m_s-m_t},\qquad
 D(n)=1_{\rm ret}(n)\log n\big((1+c(n))H_t(n)^2-c(n)H_s(n)^2\big)-\Theta(n).
$$
Here retention includes squarefreeness. Both roots equal one at primes, $c(n)=1-t+o(1)$ uniformly, and the independent **one-integer** model before squarefree deletion gives
$\log n\,((1+c(n))m_t-c(n)m_s)=1$ exactly, treating $\log n$ as a scalar. The correction is for the block means, not a fit to the paired observations.

For either $u$, against $F_j$ the normalized integral of $1_{\rm ret}(P)\log P\,H_u^2$ is $v_j(.066)/u+o(1)$ by [A095 (1)](pass-095.md)'s switched calculation **before subtracting primes**: the level is $2u\le.04$, the test is positive, the independent moment after $LV_w$ multiplication tends to $1/u$, and no clipping or long square is needed. Hence the linear combination has mass $v_j+o(1)$ since $(2-t)/t-(1-t)/s=1$. Removing the actual prime column gives the claimed $T_j$ by A095, with exactly its original clipping already accounted for. We do not assert pointwise equality of the roots. The partial rows and dropped blocks contain $O(Y^{1/2+\gamma}+\sqrt Y)$ points, harmless for the actual sum by the divisor bound.

### Uniform proof of (1)

The linear argument $P$ runs through disjoint intervals of length $h$ within $(1.1Y,1.8Y]$. For the prime term apply [Koukoulopoulos, Theorem 1.2](https://arxiv.org/pdf/1405.6592#page=3) as in [A071 (3)](pass-071.md). We have $\gamma>1/6$ and $2\delta<\gamma-1/6$, strictly. Thicken each left endpoint to its right by $hL^{-J}$, still disjoint; the displacement costs $O(L(1+hL^{-J}/d))$ per block and modulus, summed with sufficiently large $J$. The integral estimate with larger saving therefore replaces $\Theta$ on every reduced class by total $h/\varphi(d)$ with summed maximal error $O(YL^{-30})$.

For the two squares, first omit squarefree deletion. Freeze the scalar coefficients at the block start. They are $O(L)$ and vary by $O(h/Y)$ because $\log n\,c(n)$ is affine in $\log n$ with bounded slope. The error after summation is negligible even using $H_u\ll Y^{o(1)}$ and at most $h/d+1$ points per class. Apply A069's two adjacent Bonferroni cuts near $\log L$ to the small-prime condition. The total rounding error on both expansions is
$$
           \ll Y^{1-\gamma+\delta+2t+o(1)}.
$$
Indeed their divisor kernels have level $2t+o(1)$ and divisor-bounded coefficients up to log powers. In the complete calculation conditional on $P\equiv a\bmod d$, the primes dividing $d$ cannot hit and other hits retain independent probabilities $1/p$. The small-prime approximation error beats any inverse log by the factorial tail, independently of the roots. Its probability is $V_w\prod_{p\le w,\ p\mid d}(1-1/p)^{-1}$.

Omitting the factors of $d$ above $w$ from the hit variables changes either root-square mean by $O(L^{-100})$: couple the two models with disagreement $O(L/w)$, and use Cauchy with fourth root moments at most $\prod_{w<p\le Y}(1+15/p)\ll L^{15}$. The missing survival factors above $w$ likewise cost $O(L/w)$ relatively. Thus the combined calibrated main term per class is $h/\varphi(d)$ up to an error $O((h/d)L^{-50})$, using $d/\varphi(d)\ll L$. This proves the comparison before squarefree deletion.

Finally choose one maximizing reduced residue for each $(B,d)$, independently. The total number of incidences there with $p^2\mid P$ for some $p>w$ is
$$
 \ll Y L/w +Y^{1-\gamma/2+\delta}.
$$
For $p\le Y^{\gamma/2}$ use CRT, at most $h/(dp^2)+1$ incidences since $p\nmid d$. Above this split count all multiples up to $2Y$ and multiply by $Y^\delta$, using disjointness. The fourth moments of either root on these chosen classes sum to $\ll Y L^{16}+Y^{1-\gamma+\delta+4t+o(1)}$: expand $H_u^4$ as before, using the same independent upper moment and rounding at level $4t$. Thus Cauchy absorbs the square deletion even after the log scalar. This proves (1), and (2) costs only $O(L)$ times (1) before division by $\mathcal N$.

In fact one may subtract from $F$ in the **unrestricted block sum** against $D$ any predictor
$\sum_{d\le Y^\delta} w_{B,d}(P\bmod d)$
supported on reduced residues with $\sum_a|w_{B,d}(a)|\le L^{10}$ for each $(B,d)$, even selected after seeing the data. This follows directly from (1). For example at the larger scale every individual prime tag or two-prime product through $Y^{.165}$ on $Q$ uses at most four roots on reduced $P$ classes (for distinct odd primes), allowing arbitrary bounded block coefficients. Only the **linear combination of tags**, not the four-order selection itself or an arbitrary function of all the tags, is thereby paid.

For that example one can allow the **unrestricted** tag $1_{d\mid Q}$ too. If a prime $p\mid d$ divides both $P,Q$ then $p>w$ on the response support and $k\equiv-r^2,\ r^2(1+r^2)\equiv0\bmod p$. These are at most three residue pairs. Summing over $w<p\le Y^{.165}$ costs $O(Y/w)$ points since $p<\sqrt Y$. For each point the possible tag sum is bounded by $L^{10}\tau(Q)$; use Cauchy and [A069](pass-069.md)'s divisor moments for $L^{11}\tau(P)^2\tau(Q)$ to see that the nonunit cost is $o(Y)$.

## A2. A strict subset of the positive test must already show the deficit

Keep [A095 A2](pass-095.md)'s exact $F,v,Y$, $.499$ cell and ordinary $J_r$ normalization. Within $Y$, discard offsets having any norm factor below $X^{.049}$, leaving $Y_*$. **No other condition or price changes.** Write $b$ for the unconditioned norm volume of orders two through eight with the new floor. Then
$$
 10.457476140023\le b\le10.457708859832,\qquad
 \liminf Y_*/v>10.03125,
$$
$$
 \boxed{\liminf Y_*/v\ge10.4573
 \ \Longrightarrow\ \limsup E<-.00467,\quad\liminf x>.05456.}
$$
This is a separate sufficient test **for the original genuine column**, not a proof of [A095](pass-095.md)'s $12.3642$ target. If $x\to0$ along a sequence, the retained subpopulation must itself lose at least $.00589$ from $b$ in normalized units, even though it then carries over $81.1\%$ of actual $Y$. Thus the failure cannot all be blamed on offsets with a norm factor between the old and new floors.

### Center on the linear side before pricing the norm floor

Put $U_0=1_{\{P\ {\rm squarefree},\ P^-(P)\ge X^{.055}\}}$. Pointwise
$$
             F-.98U_0=C-.98\,1_{P\ {\rm prime}}=:D.
$$
The volume of $C$ is $c<.920930$ by [A091](pass-091.md), so $v=.98V_{.055}+c-.98$. The genuine prime-$Q$ charge of $D$ is exactly $E$. On **all** squarefree $.049$-rough $Q$ the signed charge is at most $cu-.98l+o(1)$ by the separate direct norm sieves on $C$ and on prime $P$, with
$$
       (l,u)=(11.442050877436,11.474477293428).
$$
On orders two through eight this charge is at least $Y_*-.98u_Pb-o(1)$; on orders nine and up it is at least $-.98(6.026)t_9-o(1)$. Here $u_P=10.209355759103$ is [A095](pass-095.md)'s rough upper at $.055$, $6.026>2/.3319$ is the prime upper, and $t_9=.000765130381$ bounds the high-order norm volume. These lower bounds apply to the **same offsets** used in the gross charge.

For the reverse upper on $U_0$ at each order two to eight, use [A060](pass-060.md)'s outer balanced and giant cuts with all slots large at the common floor $.049$ and no marker. For $j$ slots the two divisors are $j!$ and $(j-1)!$ respectively. The other slots before the last have total product at most $3X^{.951}$ in the balanced case and $3X^{1/3}$ in the giant case. The last slot is at least $X^{.049}/3$, the fixed-ray mesh exponent $.001<5(.049)/24$, and [A056](pass-056.md)'s nonunit and repeat savings still apply. The number of slots is bounded, so their divisor-moment costs are logarithmic. The giant expansion and [A057](pass-057.md)'s balanced levels are unchanged. For orders nine and up all blocks are already balanced as in A095. Apply [A095](pass-095.md)'s physical individual cap and ordinary extraction to the resulting bounded counts. No replacement by independent pattern frequencies was used.

Combining, with all errors $o(1)$,
$$
 \begin{aligned}
 E-v(b-Y_*/v)&\le
   (c-.98)(u-b)+.98(u-l)+.98(u_P-V_{.055})b+.98(6.026)t_9\\
 &<-.008744.
 \end{aligned}
$$
Use $V_{.055}\ge10.207890248143$ and $v<9.94459$. This proves the implication by $x\ge.02G-E$ and [A090](pass-090.md)'s gross lower. Conversely if $x\to0$, then $E\ge.02(2.494819696238)-o(1)$, proving the necessary loss. Charging $u$ on the entire positive $F$ instead of centering would unnecessarily pay for its large added shell.

For actual retention use [A095 (A2.1)](pass-095.md) at the new floor, its high-order majorant and [A096](pass-096.md)'s $E$ cap:
$$
 \liminf Y_*/v\ge
 l-\frac{3.99431+.98u_P+t_9(.98u_P+4.02\cdot6.090693)}{9.94178}>10.03125.
$$
Along $x\to0$ we have $\limsup Y/v\le13.369871872801-.98(10.207365596950)/9.94459<12.364$ by the original identity, yielding the stated share.

### Integer replay

In [A095 A2](pass-095.md)'s replay at $N=200000$ check $\texttt{sieve(49780,9800)}=(11442050877436,11474477293428)$ and $\texttt{tail(9800)}=765130381$. For $b$ use the same upper and lower unmarked recursions of [A053](pass-053.md), truncating at eight.

~~~python
N,S,z=1000000,10**12,49000
def mass(hi):
 q=(lambda a,b:-(-a//b)) if hi else (lambda a,b:a//b)
 A=[0]*(N+1)
 for j in range(z,N+1): A[j]=q(N*S,j+1-hi)
 m=0
 for i in range(2,9):
  B=[0]*(N+1);r=0
  for j in range(i*z,N+1):
   if hi:r+=A[j-z]
   B[j]=q(r,j+1-hi)
   if not hi:r+=A[j-z]
  m+=B[N];A=B
 return m
assert (mass(False),mass(True))==(10457476140023,10457708859832)
~~~

**Mutual checks.** A2 checked A1’s block lengths, source hypotheses, exact calibration, square removal, reduced classes and nonunit tag bound. A1 checked A2’s signed centering, giant and balanced slot counts, sieve levels and all numerical inequalities. Both approve.

**Milestone 50/100 (+0).** The within-block signed correlation and the positive retention gate both remain open. Neither result is rowwise or an all-start theorem.

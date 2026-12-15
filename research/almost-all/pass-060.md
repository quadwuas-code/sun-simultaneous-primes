# A060: Composite norm parity and a prime-rate separation test

Fix positive squarefree $m$, $X<mr^2\le2X$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$, and the smooth windows and legal cells of [A031](pass-031.md) and [A057](pass-057.md). These proposed internal deductions concern different offset ranges: A1 uses $k\le X^{.499}$ and A2 uses $k\le X^{.49}$.

## A1: A forward parity test on the actual marked semiprimes and triples

Use the **wider** window, $w_Q$, $\eta=.001$, $\theta=.3319$, $z=.048$, $y=.153$, $U_\eta$ of [A057](pass-057.md) only. Keep $Q$ squarefree on this mask. On the linear side put $G_v=1_{P\ {\rm squarefree},\ P^-(P)\ge X^v}$ or $G_{\rm pr}=1_{P\ {\rm prime}}$. Write
\[
 N_i[G]=L\langle G\,w_Q1_{\Omega(Q)=i}\rangle_\eta,\qquad
 R_Q[G]=\frac{N_2[G]-N_3[G]}{N_2[G]+N_3[G]}
\]
when defined. These are composite-only signs of the **norm**, not [A059](pass-059.md)'s signs of the linear value.
\[
\begin{array}{c|cc}
v&\liminf N_2[G_v]/U_\eta\ {\rm exceeds}&\liminf R_Q[G_v]\ {\rm exceeds}\\ \hline
.075&17.448&.111\\
.1001&11.884&.021
\end{array}
\]
In the second row $P$ already has **at most nine** factors. On any sequence with $(N_1[G_{\rm pr}]+N_2[G_{\rm pr}])/U_\eta\to0$, A057 gives $\liminf N_3[G_{\rm pr}]/U_\eta>.0846$ and $R_Q[G_{\rm pr}]\to-1$. Thus such failure requires a drop exceeding $1.111$ or $1.021$ respectively when imposing prime $P$. Neither drop is excluded. The scale is $[-1,1]$ and this is not a probability estimate.

### Why a switched lower sieve works even on highly unbalanced slots

Use $j=2,3$ and $\ell=0,1$ with $\ell$ slots in $[X^z,X^y)$ and $j-\ell$ large slots starting at $X^y$. Endpoints cost $O(X^{1-z+o(1)})$ by the representation bound. We need lower mass for $j=2$ and upper for $j=3$. For either sign use ordered prime-ideal slots of rational prime norm, with a designated large last slot as in A057 and product of the first $j-1$ denoted by $\mathfrak a$. Use the weight
\[
 \frac{1-\ell/2}{D}\,\frac{\log N\mathfrak p_{\rm last}}{\log(CX/N\mathfrak a)}
\]
with $C=3$ for the lower approximation and $1$ for the upper. The log quotient is respectively at most or at least one. Split at a largest slot of size $X^{2/3}$ as follows:

* **Balanced:** require each first slot $\le X^{2/3}$, $D=(j-\ell)!$. For the lower take $3X^{1/3}\le N\mathfrak a\le X^{1-y}$, for the upper $X^{1/3}\le N\mathfrak a\le3X^{1-y}$. This forces the last slot into $[X^y,X^{2/3}]$ in the lower and covers every permissible order of a balanced target in the upper.
* **Giant:** $D=(j-1-\ell)!$. For the lower take $N\mathfrak a\le X^{1/3}$, for the upper $N\mathfrak a\le3X^{1/3}$. This forces the last slot above $X^{2/3}$ in the lower and covers every target with a slot above that threshold in the upper. Such a slot is unique. **No sharp test on the last slot is imposed** beyond these tests on the other slots.

The lower shapes are disjoint. On squarefree $Q$ the order counts are thus sufficient for pointwise comparison. Repeated rational primes on either bounded construction cost $O(X^{1-z+o(1)})$, since the small slots are $\ge X^z$ and the last is $\ge X^y/3$. By the small-modulus proof and fixed-ray evaluation of [A055](pass-055.md) as adapted in A057, both approximations have full masses
\[
           (\mathcal W_j+o(1))T_{c,\eta}/L,\qquad
 \mathcal W_j=V_j(1)+\frac12\int_z^y V_{j-1}(1-a)\frac{da}{a},
\]
where $T_{c,\eta}$ is the A031 cell prime-norm log mass in the wider window, and the all-large $V_i$ use minimum $y$. Indeed the relaxed and strict product cuts have the same limiting simplex boundaries of measure zero, and the exceptional slot, when present, fixes the last position exactly once. The first-product length is still $\le3X^{1-y}$.

Both constructions have [A056](pass-056.md)'s divisor-weighted $P$ distribution through $X^\theta$ in this window. Complete the nonunits by $H_e$ there. For balanced pieces apply A057 verbatim: every slot has size $\ll X^{2/3}$ so a split into two groups $\gg X^{1/3}$ is available. For the giant piece use the following additional argument.

### Expand only the giant, before paying absolute character costs

After dualizing the absolute remainder with phases on $e$, split the completed product by nonprincipal support $q$ as in A056. Keep the small $q\le L^D$ case (here $D$ denotes a sufficiently large log cutoff exponent) on the actual construction. For the remaining supports replace the giant log weight by ideal von Mangoldt **before** expanding each unit kernel into multiplicative characters. To justify this, for fixed $\alpha$ the combined absolute kernel cost is bounded by
\[
 \sum_{qt\le X^\theta}^{\rm sf}
    B^{\omega(qt)} b(t)\,|C_q(\alpha)|
 \le\prod_{p\le X^\theta,\ p\nmid 2mW}
       (1+B(2b(p)+1_{p\mid P}))\ll X^{o(1)}
\]
with the sum restricted to primes outside $2mW$, $C_q=\prod_{p\mid q}C_p$ as in A056. This uses $|C_p|\le b(p)+1_{p\mid P}$. On norm scale $M\gg X^{2/3}$ higher rational powers in the last slot have $O(M^{1/2+o(1)})$ ideals with $O(X^{1+o(1)}/M)$ complementary tuples per ideal. The replacement therefore costs only $O(X^{2/3+o(1)})$ in total. Charging this error per character would not justify the assertion.

Now expand the kernels as in A031, and the giant $\Lambda_K$ by [A024](pass-024.md)'s threefold convolution. The first-product cutoff and reciprocal log affect **only the other slots**, of combined norm $O(X^{1/3})$. Group them as a single bounded coefficient. Every truncated Möbius slot has norm $O(X^{1/3})$. Smooth dyadic free slots have weights $1$ or $\log N$ times their smooth cut. If no slot exceeds scale $X^{2/3}$ the A057 balanced estimate applies, including the divisor-bounded squared masses from A024. Otherwise the long slot is free; fix all complementary factors of product $\mathfrak b$ with $N\mathfrak b\ll X^{1/3}$. In A024's long-slot Poisson argument the auxiliary modulus costs log powers, and the dual spacing ratio is at least
\[
               X^{.499-\theta-1/6}L^{-O(1)}\gg X^{.0004}.
\]
The zero frequency vanishes by nonprincipality (if $\mathfrak b$ shares a modulus prime the twist vanishes throughout). Thus sufficiently many derivatives give arbitrary power savings, with **no sharp cutoff on the long smooth variable**. This proves the claimed level.

### Arithmetic and extraction

Apply A031's linear lower sieve on the inner semiprime mask and upper sieve on the outer triple mask. Repeated factors $\ge X^v$ of $P$ cost $O(X^{1-v+o(1)})$ by row uniqueness. Thus the lower and upper prices in units $U_\eta$ are $2\mathcal W_2 l(\theta/v)/\theta$ and $2\mathcal W_3 u(\theta/v)/\theta$. Replay [A053](pass-053.md)'s delay arrays and volume routine with A057's thresholds:
~~~python
N,S,t,z,y=20000,10**12,4978,960,3060
# recompute arrays; volumes uses range(2,8) as in A057
T=6638
for a in [1500,2002]:
    A=2*N*l[T*N//a]//T
    B=up(2*N*H[up(T*N,a)],T)
    E=volumes(False)[0]*A//S
    O=up(volumes(True)[1]*B,S)
    print(E,O)
# 17448756774029 13960484648527
# 11884905960193 11379070837846
~~~
The ratios $(E-O)/(E+O)$ exceed the displayed bounds. Both populations with exactly two norm factors admit [A033](pass-033.md)'s positive-fraction extraction since both sides have fixed-power roughness. This does not transfer to every row or give a prime-$P$ parity bound.

## A2: A two-population test on the actual prime rate

Use the original $k\le X^{.49}$ window. Combine [A052](pass-052.md)'s rough $P$ population with [A059](pass-059.md)'s three-or-fewer norm method. On squarefree $P$ with $P^-(P)\ge X^{.103}$ split
\[
 A=\{\Omega(P)\le2\},\qquad B=\{3\le\Omega(P)\le9\}.
\]
Here and below the split includes **only** this rough squarefree support. Set $G=G_{.080,.127,3}$ from A059. Thus the squarefree norm has at most three prime factors, least $\ge X^{.080}$, and gets weight $1,1/2,0$ according as zero, one or more factors are $\le X^{.127}$. For $J=A,B$ write
\[
 T_J=L\langle 1_J G(Q)\rangle,\quad
 N_J=L\langle 1_J 1_{Q\ {\rm prime}}\rangle,\quad
 f_J=N_J/T_J ,
\]
setting the fraction to zero on an empty sample. Since $G=1$ on norm primes, $f_J$ is a genuine weighted fraction between zero and one. In this notation $B$ labels a factor-count group, not a conjecture counterexample.

We obtain
\[
 \liminf T_A/U>3.834,\qquad \limsup T_B/U<19.073,\qquad
 \liminf (N_A+N_B)/U>4.747194.
\]
Even the exactly-semiprime part of $T_A$ has liminf above $1.439U$ in normalized terms. Hence a **sufficient** comparison for positive mass with prime $Q$ and squarefree $P$ of at most two factors is
\[
                  \boxed{\limsup(f_B-f_A)\le .248}.
\]
Indeed $N_A+N_B=N_A(1+T_B/T_A)+(f_B-f_A)T_B$ for all large $X$. Under the boxed hypothesis,
\[
      \liminf N_A/U\ge
      \frac{4.747194-.248(19.073)}{1+19.073/3.834}>.0028 .
\]
This would give [A033](pass-033.md)'s row conclusion. Conversely, on any sequence with $N_A/U\to0$, $f_A\to0$ but
\[
 \liminf(f_B-f_A)>.2488,\qquad
 \liminf (T_A N_B-T_B N_A)/U^2>18.20 .
\]
In particular the rate gap would exceed **24.88 percentage points**, not a relative percentage. Such a separation has not been excluded. Failure on the larger [A053](pass-053.md) support with $(M_1+M_2)/U\to0$ implies this failure too, since each member of $A$ has weight at least $1/2$ there. This is a new pooled test, not an estimate for the Möbius mean itself.

### Bounds in the same cell

For $N_A+N_B$ use A052 directly: replacing $\log Q$ by $L$ on primes costs relative $O(1/L)$ and ten factors on $P$ are impossible. To price $T_B$ use A052's three-through-nine-factor distribution at level $t=.2399$ and A059's upper price $D$ for the marked norm. This costs at most $2.287789D$ per unit $U$ asymptotically.

For $T_A$ apply [A047](pass-047.md)'s prime indicator distribution (insert smooth $1/\log P$ in its prime-weight argument) and [A054](pass-054.md)'s semiprime distribution with the smaller prime exponent now in $[.103,.5+o(1)]$ and no half-charge. At the same $t$ the starting lower multiplier is A059's $M$; the linear shape volume is $1+V_{2,.103}(1)$ with the notation of [A058](pass-058.md). For the removed norms of four or more factors, charge the **whole** $P$-rough upper price $C=2u(.3266/.103)/.3266$ on the A059 majorants. These meet the balanced condition $.080+2(.127)=.334>1/3$; the last limiting exponent is at least $.127$, and $.080+8(.127)>1$ excludes nine or more factors on the positive support. Thus with $V$ the marked four-and-higher volume we obtain the lower price $(1+V_{2,.103}(1))M-CV$; for exactly two factors drop the $1$ and keep the same upper debit.

Use A059's delay arrays and volume routine through eleven factors (unused terms vanish), with this outward replay:
~~~python
t,z,y=4798,1600,2540
M=2*N*l[t*N//z]//t
M-=sum(up(N*H[up(N*(t-j),z)],j*(t-j-1)) for j in range(z,y))
V=sum(volumes(True)[2:])
D=up(N*(H[up(N*t,z)]+H[up(N*t,y)]),t)
C=up(2*N*H[up(6532*N,2060)],6532)
z=y=2060
T=volumes(False)[0]
G=((S+T)*M-C*V)//S
E=(T*M-C*V)//S
B=up(2287788806104*D,S)
assert (M,V,D,C,T)==(2394592184473,607124551756,8336807002918,
                     6163821516302,2164003845248)
assert (G,E,B)==(3834291504284,1439699319811,19072853739926)
~~~
Here $G,E,B$ in the code give the total good lower, semiprime lower and other upper bounds at scale $10^{12}$. The two groups use identical norms, weights and windows, but not necessarily identical rows.

**Mutual checks.** A2 checked A1's inner and outer factorial weights, giant-slot power replacement before character costs, long-slot Poisson margin, all four integers and both sign ratios. A1 checked A2's partition, rate identity, direct and switched levels and link to A053, independently reproducing all eight integers and threshold margins. Both approve.

**Milestone 50/100 (+0).** No claimed sign or rate comparison on conditioning all the way to primes. These fixed-kernel results do not force a simultaneous-prime witness or identify the [A011](pass-011.md) deficient set with actual pair-free inputs. Stop at 060 for council.

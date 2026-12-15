# A071: A selected genuine-prime margin and row-local debits

## A1. A selected-row transfer and a sharp two-radius envelope

Keep [A070](pass-070.md)'s square-root box at $m=1$, $\ell_r,\sigma_w(r),\omega_r,L,\mathcal N$, and [A069](pass-069.md)'s **untagged** weights. Write $H_v$ for the norm-side divisor polynomial with cutoff $Y^v$, $U_{Q,v}=1_{\rm ret}(Q)\log Q\,H_v(Q)^2$ with the same squarefree and $w$-rough retention. Let
$$
 M_v(E)=\mathcal N^{-1}\sum_{r\in E,k\in\Box_r}\Theta(P)U_{Q,v},\qquad
 \omega(E)=\sum_{r\in E}\omega_r.
$$
The set $E$ may be selected **after** all primality tests, e.g. the rows with no pair. We obtain
$$
 \sum_r\left|M_t(\{r\})-\omega_r/t\right|=o(1)
                  \qquad(0<t<1/12).                         \tag{1}
$$
This uses a power-sized square against a genuine prime, not just A070's two-sieve product. For $t<v<1/8$ put $\alpha=t/v$. With $h$ equal to $\omega(E)$ clipped to $[0,1]$ and $b=vM_v(E)$ likewise clipped,
$$
 \sqrt\alpha\le\sqrt{hb}+\sqrt{(1-h)(1-b)}+o(1),
 \qquad
 b\ge\left(\sqrt{\alpha h}-\sqrt{(1-\alpha)(1-h)}\right)_+^2-o(1). \tag{2}
$$
In particular at the original $v=.1249$ this gives a positive margin on any selection with $\liminf\omega(E)>1-(12v)^{-1}$, by taking $t$ sufficiently close to $1/12$. For $\omega(E)=o(1)$ it need not say anything positive. It does not pay the missing two-prime correlation.

### Proof of (1)

For full rows, $y_r=r^2+\lfloor H/2\rfloor$, $h_0=H-\lfloor H/2\rfloor$, let $E(y,h_0;d)$ denote the maximum over reduced classes of the absolute log-prime count error from $h_0/\varphi(d)$ on $(y,y+h_0]$. For every $\delta<1/6$ and fixed $A,C>0$,
$$
 \sum_{r}\sum_{d\le Y^\delta}\tau(d)^C E(y_r,h_0;d)
                       \ll_{A,C,\delta} Y L^{-A}.             \tag{3}
$$
Indeed [Koukoulopoulos, Theorem 1.2](https://arxiv.org/pdf/1405.6592#page=3) with $x=Y$, $h_0=Y^{1/2+o(1)}\le\sqrt Y$ uses the loss $1/6$ and allows $Y^{2\delta}\le h_0/Y^{1/6+\epsilon}$ for a sufficiently small fixed $\epsilon>0$. It gives the integral over $[Y,2Y]$ of the unweighted modulus sum $\ll_B Y h_0 L^{-B}$ for any $B$. Cauchy and $E\ll h_0 L/d$, $\sum_{d\le Y^\delta}\tau(d)^{2C}/d\ll L^{O_C(1)}$ permit the divisor weights for any desired logarithmic saving. Thicken each endpoint to $[y_r,y_r+h_0 L^{-J}]$: these intervals are disjoint and contained in $[Y,2Y]$ on full rows. For each $d$ the displacement costs $\ll L(1+h_0 L^{-J}/d)$ there. Sum, taking $J$ sufficiently large, then $B$ sufficiently large to pay for thickening. This proves (3). The $O(1)$ partial rows cost $O(Y^{1/2+o(1)})$ for the physical weights by the divisor bound, and $o(1)$ of the local normalized mass.

Consequently against $\Theta(P)$ one may simultaneously on these rows, with total absolute error $O_A(YL^{-A})$, replace any array of squarefree norm divisor tests of level $Y^\delta$ and divisor/log-power coefficients by the formal $P$-unit expectation times $h_0$. Indeed $Q\equiv0\bmod d$ selects at most $2^{\omega(d)}$ residues in $k$; nonunits of $P$ cannot be prime and the others give distinct reduced classes. This even permits coefficients chosen separately for each row.

Use $2t<\delta<1/6$, and temporarily replace $\log Q$ by $L$. The $w$-rough restriction uses the even Bonferroni bracket near $\log L$ and its adjacent odd companion, both of level $Y^{o(1)}$; multiplying by $H_t^2$ is permitted by (3), since its divisor coefficients are divisor bounded. The bracket error in the row model beats every inverse log power by the factorial bound in A070, here with bad probabilities $\le 2/(p-1)$ for $p>2$. The exact small-prime survival probability conditional on $P$ a unit is $V_w\sigma_w(r)$. Above $w$, the conditional probability of $p\mid Q$ differs from A069's unconditioned mean by $O(1/p^2)$ except at $p\mid r(1+r^2)$ where $O(1/p)$ suffices. As in A070 the $O(L/w)$ coupling cost absorbs the polynomial by Cauchy and the fourth-moment bound from $|H_t|\le2^{\#\text{successful indicators}}$. Thus the large-prime mean square is $1/G_Q(Y^t)+o(L^{-2})\sim1/(tLV_w)$ uniformly. Remove repeated factors $>w$ at total cost $o(Y)$ by A069's physical divisor moments. Restoring $\log Q$ costs a relative $O(1/L)$ by positivity. This proves (1); the absolute error statement on one margin does not give a relative asymptotic on a very small chosen set.

### Proof of (2) and the selected deficit

On the true $\Theta(P)1_{\rm ret}(Q)\log Q/\mathcal N$ measure the two vectors $\sqrt t H_t,\sqrt v H_v$ have squared norms $1+o(1)$ and inner product $\sqrt{t/v}+o(1)$. The cross calculation is the same as A069's full margin with $H_t H_v$ replacing the square: the product level has exponent $t+v<1/4$, and orthogonality gives exactly $1/G_Q(Y^v)$ before normalization. The omitted support and model replacements follow also by Cauchy from the two square estimates. Apply Cauchy separately on $E$ and its complement, using (1). This gives the first inequality of (2); the second follows by writing the two pairs of square roots as unit vectors in the first quadrant and taking their angle. This envelope is sharp **for the resulting two-vector constraint**, not a claim about sharpness for actual primes.

For $u=.1665$, let $C_{u,v}(E)$ be the selected version of A069's two-composite sum and $N_u(E)$ the selected $U_{P,u}\Theta(Q)$ margin, normalized as above. The actual selected prime-pair mass satisfies
$$
 x(E)=C_{u,t}(E)+N_u(E)-(1/u-1)\omega(E)/t+o(1).
$$
Indeed A070 (3a) still applies with the smaller norm radius; use (1) and exact inclusion-exclusion. At $v=.1249$ the same identity holds with $(1/u-1)\omega(E)/t$ replaced by $\omega(E)/(uv)-M_v(E)$, using (2) as a lower envelope for the last term's positive contribution to $x(E)$. Neither $C_{u,v}(E)$ nor $N_u(E)$ has been priced on the true deficient rows. An alternating prime-label example is not a genuine divisor identity.

## A2. Six factors on **both** sides of every marked fixed-kernel row

Use [A070](pass-070.md)'s original $.499$ box, legal cell and notation, including the *unchanged* $.103,.050,.110$ half-marker. For each fixed squarefree $m>0$, uniformly on every sufficiently large eligible row $n=mr^2$ with $I_r\gg H L^{-O(1)}$, put $J_r=\mathfrak S_{r,W}I_r/(W L^2)$. We obtain
\[
 \sum_{k\equiv b\bmod W}\psi(r,k)\Big(\sum_{i=1}^6 I_i(P)\Big)
                   g(Q)1_{\Omega(Q)\le6}>1.93 J_r.                 \tag{A}
\]
With no six-factor restriction the same proof gives $>16.31 J_r$ instead of $5.78 J_r$. Thus arbitrary row selection is allowed, including an individual hypothetical failure in this family. This pays a **union** of the two seven-or-more events, not the needed three-or-more events. It is not a prime result.

### Debit the actual bad offsets

Let $z=.103,w=.050$, and first keep all squarefree $P,Q$ with respective floors $X^z,X^w$. In these units their joint mass exceeds $47.3131$ by the vector lower in A070 **without** any norm charge, now with levels $.3169,.1820$ (sum $.4989$). A070's per-row square removal applies. Write $a=\log p/L$. Charge each such prime factor on its respective side by
\[
 c_P(a)=\frac{(.188-a)_+}{7(.188)-1-.00005},\qquad
 c_Q(a)=\max\left\{\tfrac12 1_{a\le.110},\
                  \frac{(.181-a)_+}{7(.181)-1-.00005}\right\}.
\]
Since $P,Q\le3X$, reaching seven factors on either side costs at least one. Otherwise one minus the charges is at most the exact half-marker. Thus subtracting **both** bills from the gross mass is a valid lower for (A), even on overlaps. For the unrestricted marker use just the half-charge.

### A coupled upper square after each tag

After a tag of exponent in $[a,a']$ use the single upper square at radius $X^{t}$, $t=(.4989-a')/2$, rather than two separate linear upper sieves. The square sieves both variables at $z,w$, omitting the tagged prime entirely. Use the pre-sieve at $w_0=L^{4000+A_0}$ of A070, $W\le L^{A_0}$. In the independent model above $w_0$ take **labelled** primes $(i,p)$ on side $i=P,Q$ below its own floor, of probabilities $g_{P,p}=1/p$, $g_{Q,p}=(1+\chi_{-m}(p))/p$ (the quadratic residue symbol at odd primes). For a subset $D$ let $d(D)$ multiply the primes with labels counted separately. Use
\[
 G_t=\sum_{d(D)\le X^t}\prod_{j\in D}\frac{g_j}{1-g_j},\qquad
 F=G_t^{-1}\sum_{d(D)\le X^t}\prod_{j\in D}\frac{g_j-1_{j\mid(P,Q)}}{1-g_j}.
\]
The indicator tests divisibility on the indicated side. The square $F^2$ equals one on the rough support and has independent mean $1/G_t$ by orthogonality. Each divisor coefficient of $F$ has size at most one by the subset argument of [A069](pass-069.md); this works even for labels sharing a rational prime. The tagged square has total divisor-product budget $X^{a'+2t}=X^{.4989}$. With A070's Bonferroni pre-sieve and CRT rounding, the error per row is $O(X^{.4989+o(1)})$: the number of index tuples below this product is bounded by a divisor sum, and the conditional root counts are subpower. The true row model above $w_0$ differs from the independent one by $O_m(L/w_0)$ in total variation as in A070. This is negligible even on summing the tags as a **single** observable: with $N_*$ the total successful indicators through $X$, the absolute value is $\ll(1+N_*)4^{N_*}$; its second moment costs $O(L^{200})$ by the marginal root bounds and Cauchy (or the joint Euler product with the $O_m(L)$ exceptional primes treated separately). The pre-sieve contributes $\mathfrak S_{r,W}V_{w_0}^2(1+o(1))$ where $V_{w_0}=\prod_{p\le w_0}(1-1/p)$; the independent tag has probability $g_{i,p}$.

Write $G_t/(LV_{w_0})^2\to B(t)$. Here $B$ is increasing in the weak sense, $B(t)=t^2/2$ for $0\le t\le w$, and with $B=0$ on negative arguments
\[
 tB'(t)=2B(t)-B(t-z)-B(t-w).
\]
Indeed the unrestricted single-side sums through $X^t$ are $(t+o(1))LV_{w_0}$ uniformly by A069's convolution proof with the fixed nonprincipal character for $-m$ (absorbing its finite ramified primes); excluding the tag costs $o(1)$ relatively on fixed positive lengths. These unrestricted measures give the initial simplex volume and dominate the restricted measures, so every subsequential limit has continuous cumulative function. Weight each subset by $\log d(D)/L$ and sum first over one distinguished label of log-size $v$. Allowing it again in the remaining subset costs $o(1)$ by $\sum_{p>w_0} O(1/p^2)$. The measures of the distinguished label on the two sides converge to $dv$ up to $z,w$ respectively by fixed-field prime harmonic summation with the log weight. Thus $\int_0^t s\,dB(s)=\int_0^z B(t-v)\,dv+\int_0^w B(t-v)\,dv$, yielding the equation and uniqueness by successive intervals. In particular $B(t)/t^2$ decreases weakly, and the limit is the same uniformly in omitted tags (alternatively compare before and after by a factor $1+O(1/p)$).

The limiting debit in $J_r$ units is consequently bounded above by
\[
 \sum_{i=P,Q}\int_{z_i}^{y_i}
         \frac{c_i(a)}{B((.4989-a)/2)}\,\frac{da}{a},
 \quad (z_P,z_Q)=(z,w),\quad (y_P,y_Q)=(.188,.181).
\]
Use fixed bins and sum the corresponding upper bounds; isolated endpoints cost $o(1)$. The following integer replay uses [A053](pass-053.md)'s delay arrays, $N=20000$, $S=10^{12}$. The arrays `lo,hi` bound $S B(t)/t^2$ at $t=j/N$: integrate the negative derivative by bounding its shifted numerators and denominators at opposite endpoints. Each tag uses the lower value of $B$ at the rounded-down radius for the right bin endpoint and the upper charge and harmonic density at the left.

~~~python
z,w,T=2060,1000,9978
s=6338;t=T-s
B=2*N*l[s*N//z]//s
C=up(2*N*H[up(s*N,z)],s)
M=2*N*l[t*N//w]//t
D=up(2*N*H[up(t*N,w)],t)
base=(B*D+C*M-C*D)//S
assert base==47313194856395
lo=[S//2]*(T//2+1);hi=lo.copy()
for j in range(w+1,T//2+1):
 lo[j]=lo[j-1]-sum(up((j-a)**2*hi[j-1-a],(j-1)**3) for a in (z,w) if a<=j-1)
 hi[j]=hi[j-1]-sum((j-1-a)**2*lo[j-a]//j**3 for a in (z,w) if a<=j-1)
def tags(y,f,j0,b):
 d=f*y-N-1
 a=0
 for j in range(j0,max(y,2200)):
  t=(T-j-1)//2
  num=max(2*(y-j),b*d*(j<2200))
  if num>0:a+=up(num*N*N*S*S,2*d*j*t*t*lo[t])
 return a
p=tags(3760,7,z,0);q=tags(3620,7,w,1)
assert (p,q,base-p-q)==(7938097754438,37440182218266,1934914883691)
assert tags(1,30000,w,1)==30995755292791
~~~

Thus the seven-factor union and the marker loss cost less than $45.379$ on this same mask. Neither a lower for a genuine prime margin nor payment of the full three-factor union follows.

**Mutual checks.** A2 checked the short-interval AP range, thickening, local root conditioning, product levels, two-radius angle and inclusion-exclusion. A1 checked A2's charge union, labelled square and tag omission, fixed-field delay, per-row errors and rounded numerical replay. Both approve.

**Milestone 50/100 (+0).** One genuine mixed margin now transfers at smaller radius, and the separate marked mask gives two six-almost-primes per successful offset on every eligible row. Neither gives prime pairs on every start.

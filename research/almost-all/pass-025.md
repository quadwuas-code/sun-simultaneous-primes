# A025: Prime quadratic values with squarefree four-factor linear partners

**Result.** For every fixed positive squarefree $m$, take $X<mr^2\le2X$ with $r>0$, $R_m$ rows, $H=\lfloor X^{.49}\rfloor$, $1\le k\le H$, $P=mr^2+k$, $Q=mr^2+k^2$. For all sufficiently large $X$, a fraction $\gg_m1$ of the rows have $\gg_m H/(\log X)^2$ offsets **on which both conditions hold at once**:
* $Q$ is prime;
* $P$ is squarefree, $P^-(P)\ge X^{.08}$, $\Omega(P)\le4$.

This is a proposed deduction, not a novelty claim. The prime is on the **quadratic** side. In particular this is not the same statement as [B019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bfc6b2372196e9915d49161776695ce829f98a79/research/pointwise-sieve/pass-019.md), where the linear value is prime at much larger offsets. We adapt its least-factor subtraction and weighted sieve to [A024](pass-024.md)'s norm-prime sequence; here no switch to a second incidence sieve is needed.

Use any fixed nonnegative nonzero compact smooth weight from A024, $a_{r,k}=W_X(\alpha)\Theta(Q)$, $T=\sum a_{r,k}\asymp_{m,W}R_m H$, $L=\log X$. Write
\[
 D=X^{.32},\quad Z=X^{.08},\quad z_0=Z^{1/4},\quad y=X^{.319},\qquad
 V(C)=\prod_{p<C}(1-b(p)).
\]
Here $b(p)$ is [A023 (3)](pass-023.md)'s proportion of residues with $p\mid P$ conditional on $p\nmid Q$, so $0\le b(p)<1$, $b(p)=1/p+O_m(p^{-2})$. We show that the indicated sample has weight **greater than $.078\, T V(Z)$**. A subfamily of weight $>.009\, T V(Z)$ satisfies a further balanced-factor condition when $\Omega(P)=4$.

## A1. A one-dimensional normalizer for the reversed sieve

Let $h$ be supported on squarefree integers, multiplicative with $h(p)=b(p)/(1-b(p))$, and put
\[
 G_C(R)=\sum_{d\le R:\,p\mid d\Rightarrow p<C}h(d),\qquad
 K=\prod_p (1-1/p)/(1-b(p)).
\]
Then $\sum_{d\le R}h(d)=K\log R+O_m(1)$ for $R\ge1$. Indeed $h$ is the Dirichlet convolution of $1/n$ with the multiplicative function having values $h(p)-1/p$, $-h(p)/p$, $0$ at $p,p^2,p^j$ ($j\ge3$), respectively. The latter is absolutely summable even with weight $\log(2n)$, with total unweighted signed sum $K$. Also $V(C)\sim e^{-\gamma}/(K\log C)$.

For $x=\log_C R$ in any fixed positive compact range, we have the uniform lower bound
\[
 V(C)G_C(R)\ge
 e^{-\gamma}\begin{cases}
 x,& x\le1,\\
 2x-1-x\log x,&1\le x\le2.6
 \end{cases}
 -o(1) .\tag{1}
\]
Use the value at $2.6$ for larger $x$ by monotonicity. To see the second line, subtract at most
$\sum_{C\le p\le R}h(p)\sum_{j\le R/p}h(j)$
from the unrestricted sum. Dividing this debit by $K\log C$, its limit at fixed $x$ is
$\int_1^x (x-t)\,dt/t=x\log x-x+1$ by Mertens; the same holds along converging $x$ by squeezing. Endpoint primes cost $o(1)$ after normalization. This proves (1).

For prime $q\ge C$ let $S_q(C)$ denote the total weight with $q\mid P$ and $P^-(P)\ge C$. The Selberg square of [A022 (2)](pass-022.md) with densities $b(p)$ at $p<C$ and $R=(D/q)^{1/2}$ gives
\[
 S_q(C)\le \frac{T b(q)}{G_C(R)}+\text{remainder}.
 \tag{2}
\]
The summed absolute remainder is $o(T V(Z))$ in each application below. Indeed the coefficients in the square are $\ll_m c^{\omega(d)}$ for some fixed $c$ by the inversion in A022; omit primes with $b(p)=0$ as they cannot divide $P$ on this sequence for large $X$. For the latter assertion use the definition of $b(p)$ and $Q>X$. The grouped modulus is the squarefree $q[d,e]\le D$ and the largest prime is the unique marker $q$. Each other prime has at most three allocations to $d,e$. Thus [A024 (1)](pass-024.md) with a fixed sufficiently large divisor weight pays for all remainders. No distribution at higher moduli is used.

## A2. From small roughness to $Z$ and removal of squares

Let $S(C)$ be the weight with $P^-(P)\ge C$. First $S(z_0)>.999\,T V(z_0)$ for large $X$. Use the prime groups of A023 up to but excluding $z_0$, with upper depths $h_j=6+2\max(j-1,0)$, and the lower correction one step deeper in just one group. The support is at most $z_0^{15}=X^{.30}$ since $\sum h_j2^{-j}=14$. The A024 remainder again suffices. For fixed $j$ the sum of $b(p)$ in that group tends to $\log2$ and the independent survival tends to $1/2$. The limsup of the sum of the relative upper-minus-lower errors is at most
\[
 \sum_{j\ge0}\frac{2(\log 2)^{h_j+1}}{(h_j+1)!}<.00007 .
\]
The exchange follows from the uniform bounded sums, uniformly positive survivals and factorial majorant of A023. The product lower there is at least the product of independent survivals times one minus this error sum before the distribution remainders.

Next $S(Z)=S(z_0)-\sum_{z_0\le q< Z} S_q(q)$. In (2) put $t=\log_q Z\in[1,4]$, $x=\log_q R=2t-1/2$. Then $V(q)/V(Z)=t+o(1)$ uniformly and $b(q)$ has limiting measure $|dt|/t$ by Mertens. Since $e^{-\gamma}>.561$, (1) gives strict lower constants $.78,.85,.90,.96$ starting at $x=1.5,1.75,2,2.6$, respectively, and retained until the next threshold. Hence
\[
 \liminf\frac{S(Z)}{TV(Z)}
 \ge 4\cdot.999-
 \left(\frac{.125}{.78}+\frac{.125}{.85}
       +\frac{.30}{.90}+\frac{2.45}{.96}\right)>.803 .
\]
The four intervals start at $t=1,1.125,1.25,1.55$. On this rough sample discard every nonsquarefree $P$. The intervals $(mr^2,mr^2+H]$ are disjoint by spacing, so each integer $P\le3X$ determines at most one point. The discarded weight is $\ll_W LX\sum_{j\ge Z}j^{-2}=O_W(LX^{.92})=o(TV(Z))$. Denote the remaining points by $\mathcal U$; their weight exceeds $.80\,TV(Z)$ for large $X$.

## A1. Paying for extra factors

On $\mathcal U$ set
\[
 w(P)=5-\frac{\log P}{\log y}-
 \sum_{\substack{Z\le q\le y\\ q\mid P}}
         \left(1-\frac{\log q}{\log y}\right)
 \qquad(q\text{ prime}).
\]
By squarefreeness this is $\le5-\Omega(P)$; also $w(P)<1.87$ and the first two terms alone equal $5-1/.319+o(1)$ uniformly. Bound the marker debit from above on the full rough sample via (2) with $C=Z$. Put $u=\log_X q$ and $x=(.32-u)/.16$, so $1/160\le x\le1.5$. In this range (1) gives $V(Z)G_Z(R)\ge .561\cdot.92\,x$ for all large $X$: the ratio $(2x-1-x\log x)/x$ decreases on $[1,1.5]$ to a value above $.92$. By Mertens, the limsup of the debit divided by $TV(Z)$ is at most
\[
 \int_{.08}^{.319}\frac{.16(1-u/.319)}{.561\cdot.92\,u(.32-u)}\,du
 \le \frac{\log4}{2\cdot.561\cdot.92}<1.344.
\]
Here $1-u/.319\le1-u/.32$. Consequently the weighted total divided by $TV(Z)$ has liminf at least $.80(5-1/.319)-1.344>.148$. Only $\Omega(P)\le4$ contributes positively. Division by $1.87$ proves the stated $.078$ bound.

## A2. An additional constraint on the four-factor case

Let $J(P)$ be the nonnegative marker sum subtracted in $w(P)$. Restrict $\mathcal U$ to $J(P)<1.70$. The surviving weight divided by $TV(Z)$ has liminf at least $.80-1.344/1.70>.009$. The identity
\[
 J(P)=\Omega(P)-\log_y P+\sum_{\substack{q\mid P\\q\ge y}}(\log_y q-1)
\]
shows that $\Omega(P)\le4$. If $\Omega(P)=4$, each prime factor is at most $X^{1-(3-1.70)\cdot .319+o(1)}<X^{.586}$. Consequently $P=ab$ with both factors in $[X^{1/3},3X^{2/3}]$: take a prime of size at least $X^{1/3}$ if present, otherwise accumulate primes until first reaching that threshold. The complementary factor is in range by $X<P\le3X$. This is a restriction on the composite partners, not elimination of those partners.

## A2. Returning to actual rows

Let $U_r$ count the qualifying offsets of the theorem, without weights. Since $V(Z)\asymp_m1/L$ and $a_{r,k}\ll_W L$, the weight lower bound gives $\mathbb E_r U_r\gg_{m,W} H/L^2$. For an upper bound, $P^-(P)\ge Z>H^{.005}$ forces $\Psi_{H^{.005}}(P)\gg L$ by Mertens, and prime $Q$ has $\Theta(Q)\gg L$. Thus $U_r L^2/H\ll_m B_r$ by [A022 (2)](pass-022.md). Its bounded second moment and Cauchy give the positive fraction of rows. The same argument applies to the additional subfamily. Fixing one admissible weight removes dependence on any varying choice.

**Mutual checks.** A2 checked the normalizer and marker calculation; A1 checked the group-level support, least-factor subtraction, square deletion and row cap. The elementary numerical bounds can be verified with $\log v=2\sum_{j=0}^{23}h^{2j+1}/(2j+1)+E$ for $h=(v-1)/(v+1)$, $1\le v\le4$, $0\le E\le 2h^{49}/(49(1-h^2))$.

**Milestone 50/100 (+0).** Genuine prime norms now have four-factor linear partners on many of these sparse rows. The linear value may still be composite. This neither proves the strict gap in [A023](pass-023.md) nor covers every row.

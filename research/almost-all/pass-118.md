# A118: Unweighted double-composite differences and fixed centers for the short blocks

## A1. A four-corner identity using only unweighted double-composite counts

In [A117](pass-117.md)'s full square rows write $H_0=\lfloor\sqrt Y\rfloor$, $P(k)=r^2+k$, $Q(k)=r^2+k^2$, $L=\log Y$ and
$$
 C(k)=1_{\{P(k),Q(k)\ {\rm both\ composite}\}}.
$$
No squarefree condition or divisor weight is used. For example, on $r\equiv1\bmod30$, the number of actual prime pairs at $k\in I$, $k\equiv0\bmod30$, equals
$$
 \sum_{\substack{k\in I\\ k\equiv0\bmod30}}
  \big[C(k)-C(k+12)-C(k+20)+C(k+32)\big]+O_A(H_0 L^{-A}).               \tag{1}
$$
Here and below, for any fixed $A>0$ exclude $O_A(H_0 L^{-A})$ rows; $I$ is **any** interval in $(H_0/2,H_0]$. The error is absolute: useful on intervals of length $H_0/L^B$ for fixed $B$ by choosing a larger saving, not the power-short windows of A117. Shifted arguments just beyond the box are allowed; one can instead delete the last 32 offsets at bounded cost.

### Every row and class, up to the stated exceptions

For fixed $D>0$ allow $m\le L^D$ and any imposed class $k\equiv b\bmod m$. Choose odd primes $p\equiv3\bmod4$, $q\equiv1\bmod4$ not dividing $mr(r^2+1)$, both $O_D(L)$: the fixed-modulus prime number theorem gives a product exceeding $mr(r^2+1)$ separately in each progression up to a sufficiently large constant times $L$. Put $M=mpq$. For any lift $a\bmod M$ with $\gcd(P(a)Q(a),M)=1$ choose $0\le u,v<M$ by
$$
 u\equiv0\bmod mp,\quad a+u\equiv j\bmod q,\quad j^2\equiv-r^2\bmod q;
 \qquad v\equiv0\bmod mq,\quad a+v\equiv-r^2\bmod p .
$$
The $q$-root is not the linear root since $q\nmid r(r^2+1)$. There is no norm root at $p$. Thus $a+u$ forces $Q$ composite but leaves $P$ a unit, $a+v$ forces $P$ composite but leaves $Q$ a unit, and $a+u+v$ forces both composite. Write
$$
 F_a(I)=\sum_{\substack{k\in I\\k\equiv a\bmod M}}
       [C(k)-C(k+u)-C(k+v)+C(k+u+v)] .
$$
If $N_b(I;m)$ counts actual pairs in the imposed class, then
$$
 \boxed{N_b(I;m)=\sum_{a\ {\rm legal\ lift}} |F_a(I)|+
             O_{A,D}(H_0 L^{-A}).}                                    \tag{2}
$$
The absolute value can be omitted. All choices may depend on the row and observations, with one exception set of size $O_{A,D}(H_0 L^{-A})$. Each individual rectangle has unit prices; corners can be reused across lifts, so (2) does **not** give unit aggregate multiplicities.

Indeed expand $C=(1-1_{P\ {\rm prime}})(1-1_{Q\ {\rm prime}})$. Constants cancel, the two surviving linear margins are on classes $a,a+u$, the two surviving norm margins on $a,a+v$. Translating the intervals costs $O(M)$ points. The two margin differences below are log-small; only the unshifted corner can have a prime pair. Hence $F_a(I)=N_a(I;M)+O_{J,D}(H_0 L^{-J})$ for every fixed $J$, also with $|F_a|$ since $N_a\ge0$. Sum with spare log powers; illegal lifts have no pairs. Equation (1) uses $m=2,p=3,q=5,a=0$, not the sum over all lifts.

### The two actual margin differences

For every $J,E>0$, off $O_{J,E}(H_0 L^{-J})$ full rows, for every $M\le L^E$, interval $I$ and **two** classes giving units of the polynomial under test, their prime counts for that polynomial differ by $O_{J,E}(H_0 L^{-J})$.

* For $P$ apply [A071 (3)](pass-071.md) to equal pieces of the offset window of length $\asymp H_0 L^{-K}$, $K>J+3$. Its thickening and modulus budgets are unchanged with arbitrary log losses as in [A073](pass-073.md). Take differences of reduced classes; the main terms cancel.
* For $Q$ use the class-**difference** proof of [C086 (36)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0c5bb55f949b2b422b79dce1f980ddc4fe605501/research/factor-geometry/pass-086.md), including its [Fouvry-Iwaniec (9.28) input](https://matwbn.icm.edu.pl/ksiazki/aa/aa79/aa7935.pdf#page=36), not a progression claim from their Theorem 1. The authors state the required special case of (9.28) following (9.30), omitting its proof. Here $Q\asymp Y$ and $k\asymp\sqrt Y$ in place of C086's medium support; the fixed radial endpoints are unused in the difference proof. Smooth the indicator of each piece inside endpoint strips of width $H_0 L^{-2K}$; a fixed smooth step at this scale costs $O_j(L^{2Kj})$ in scaled derivatives of order $j$. In C086's first two Vaughan sums finitely many integrations by parts still truncate Poisson at $T M Y^{.005}/U$ and separate the row amplitudes with only log losses, absorbed by its power slack. In the last sum $A_0B_0\asymp\sqrt Y$, $B_0/A_0\ll Y^{-.02}L^{O(1)}$ still hold. The Fourier majorant of the scaled smooth factor in four variables can be taken $O_K(L^{24K}(1+|\xi|)^{-12})$ by twelve derivatives, integrable even with the cubic modulation loss. Choose C086's Proposition 11 saving after these fixed losses. This proves the arbitrary-log difference for the smooth pieces in summed absolute row error. No norm-prime main term or sector constant is needed.

Use arbitrary spare log powers in both estimates for Markov, all moduli, classes and pieces. Removing smoothing costs $O((1+H_0 L^{-2K})L)$ per piece for log-prime counts. Partial pieces at the endpoints cost $O((1+H_0L^{-K})L)$. Thus every interval has the stated difference estimate first for log-prime counts; partial summation against $1/\log P$ or $1/\log Q$ gives the unweighted result.

In particular on the long windows the **sum of magnitudes of the aggregate corner differences**, not of individual four-site increments, recovers the true signal to arbitrary log precision. No lower of the required order $H_0/L^2$ for this sum on a positive fraction of square starts is proved.

## A2. An unweighted comparison and a fixed center for the signed staircase

Use [A117 A2](pass-117.md)'s unchanged $.499$ blocks, floors and units. Use only **squarefree two-composite** offsets. In each block keep the positive count $A$ of $u\ge p,v\ge q$ and negative count $B$ of $z\le u<b,v\ge q$ (here both counts are unsigned). At $y\le v<q$ let $J$ count $z\le u<b$ and $K$ count $b\le u<p$. Divide all four by $U$ as before. Form the two tests
$$
 \begin{aligned}
 C_1&=A-B-J-K,& T_1&=\mathbb E(-226.17652-C_1)_+,\\
 C_2&=A-B-2J-K,& T_2&=\mathbb E(-432.511-C_2)_+ .
 \end{aligned}
$$
$C_1$ now uses **unit counts** throughout; $C_2$ is A117's same observation, but $T_2$ uses a different center. No finite sieve prices are needed to run either test. We obtain
$$
 \boxed{\begin{array}{c|cc}
  i & |V_1-T_i|\text{ at most, up to }o(1)
       & \text{sufficient }\limsup T_i\text{ for }\limsup V_1<.24218\\\hline
  1 &.14943&\le.0927\\
  2 &.07794&\le.1642
 \end{array}}                                                      \tag{A2.1}
$$
The second approximation error is down from $.14761$ in A117. In each line [A115](pass-115.md)'s implication would then give $\liminf x>.5709$. We have **not** proved either upper in the last column. The large constants compensate the many extra two-composite terms; they do not signify a large surplus in the actual votes.

### The cost of a centered one-sided error

Add [A110](pass-110.md)'s prime-bearing votes $Z$ back to the two observations. The gross variables $G_i=C_i+Z$ now satisfy
$$
 \begin{aligned}
 G_1&=R(p,y)-R(z,y)+R(b,q),\\
 G_2&=R(p,y)+R(b,y)-2R(z,y)+R(z,q)
 \end{aligned}
$$
identically by A117's rectangle convention. Write $\mu_i$ for their ordinary full means with block weights normalized to sum to one (the change is $o(1)$ on these uniformly bounded counts). The block path argument of A117 supplies constants $D_i$ such that off negligible blocks
$$
       |G_1-D_1|\le.28240+o(1),\qquad |G_2-D_2|\le.13980+o(1).
$$
The same inequalities hold in RMS, since the observations have A117's uniform cap. The mean minimizes squared distance over constants. Consequently
$$
       \mathbb E(G_i-\mu_i)_+=\mathbb E(\mu_i-G_i)_+
                 =\tfrac12\mathbb E|G_i-\mu_i|
                 \le\tfrac12\|G_i-D_i\|_2 .
$$
For $s_+=\max(s,0)$ use $s_+-t_+\le(s-t)_+$ in **each direction** on the original block. This pays only one of those equal errors when comparing $W_*=\mathbb E(Z-12.50)_+$ to $\mathbb E(\mu_i-12.50-C_i)_+$. One must bound the deviation about the **actual full mean**, not assume the original path price is the mean.

### Fix the actual mean to the needed precision

In the two rectangle expressions for $G_i$ replace $R(a,c)$ by $e^{-2\gamma_{\rm E}}/(ac)$, with Euler's constant $\gamma_{\rm E}$. Call the results $g_i$. We get
$$
       |\mu_1-g_1|\le.000403+o(1),\qquad
       |\mu_2-g_2|\le.000214+o(1).
$$
For a rectangle use the **full-cell** path of [A115](pass-115.md) at $\beta=.997-1.5\alpha$ and the half-width bounds of A117. By A115's equality for the unselected mean, this pays the distance from the actual mean to the full path price. Apply the same pointwise telescoping inequality in the independent model above $w$, using those same sieve arrays. There the distance to the **same** path price is bounded by the same width bill: each product factors, and the two model rough prices converge by Mertens to $e^{-\gamma_{\rm E}}/a$ and $e^{-\gamma_{\rm E}}/c$. Thus charge **twice** the full-path error. The physical deletion and inert-prime costs are still those of A117. This argument does not apply a full-cell level on selected blocks. Finally approximate $12.50-g_i$ to within $.000010$ as in the replay, and add [A114](pass-114.md)'s $.007810$ to reach (A2.1).

Use [A100](pass-100.md)'s rational $lo,hi$ enclosing $e^{-\gamma_{\rm E}}$, then [A117](pass-117.md)'s $F,N,S,w,T0$ (in particular restore $N=100000,S=10^{23}$).

~~~python
def path(z,y,ts,full=False):
 c=0
 for i,t in enumerate(ts):
  q=99700-3*t//2 if full else min(44990-t//2,59940-t,72440-3*t//2,94990-2*t)
  assert t%2==0 and t>2*z and q>2*y
  if not full:assert t//2+q<45000 and t+q<59950 and 3*t//2+q<72450 and 2*t+q<95000
  x=w(t,z);v=w(q,y)
  c+=((x+xx) if i else F(56200,z)+3*x)*v;xx=x
 return c+x*(F(56200,y)+2*v)
k=path(8000,1200,T0)+path(4125,1200,[35500])
assert k+path(7390,4500,[30000,32000,34200,36500,39000])<F('.28240')
def full(z,y):
 ts=([35000,41000,47000,52000,54000,56000,58000,60000,61000,62000,63000,63500]
     if y==1200 else list(range(30000,58000,2000))+[57500])
 return path(z,y,ts,True)
p,b,z,bq,zq=[full(i,j) for i,j in [(8000,1200),(7390,1200),(4125,1200),(7390,4500),(4125,4500)]]
assert 2*(p+z+bq)<F('.000403') and 2*(p+b+2*z+zq)<F('.000214')
p,b,z,q,y=map(F,['.080','.0739','.04125','.045','.012'])
for r in [lo,hi]:
 assert abs(r*r*(1/(p*y)-1/(z*y)+1/(b*q))+F('213.67652'))<F('.000010')
 assert abs(r*r*(1/(p*y)+1/(b*y)-2/(z*y)+1/(z*q))+F('420.011'))<F('.000010')
for a,e,c,t in [('.28240','.000403','.14943','.0927'),('.13980','.000214','.07794','.1642')]:
 assert F(a)/2+F(e)+F('.000010')+F('.007810')<F(c)
 assert F(c)+F(t)<F('.24218')
~~~

**Mutual checks.** A2 verified the four residues, conditional units, realigned intervals, the C086 difference input and the arbitrary log-loss budget. A1 checked the unit rectangle expression, centered positive-part error, full-cell versus independent double charge, endpoints and replay.

**Milestone 50/100 (+0).** These are two distinct tests on different windows. Recovering an unknown prime-pair signal from composite counts does not bound that signal from below. No individual-start conclusion.

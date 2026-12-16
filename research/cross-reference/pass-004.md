# XR004. Anchor the prime columns at a prescribed adjacent pair

**Pinned sources.** A = [Almost-all](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/4855279aea41572cfc7bbba89dd65d31aef860c3/research/almost-all), B = [Pointwise Sieve](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/91b12bbf368d9070694ae20645ef93549ba60737/research/pointwise-sieve), C = [Factor Geometry](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry). A001 means the numbered pass-001.md at that A pin; likewise B and C. Each section keeps its own source notation.

**Ledger.** Full A/B/C reads: XR1 006; XR2 048; XR3 090; XR4 132; XR5 174; XR6 215-216. No missing files. New scheduled reads 21; cumulative 108/750. Additional handoffs consulted include A/B/C 090 and 215. This is an internal synthesis, not external verification. All asymptotics are for sufficiently large arguments; no effective threshold is claimed.

## 1. A grid attached to *every* prescribed pair, but with an almost-prime anchor

**XR1 (adjacent sieve), XR2 (transposed prime columns), XR4 (synchronized grid); challenged by XR2/4/5.** Fix $A,B>0$ and a large prescribed $n$. Put $X=\lfloor .8n\rfloor$, $L=\log X$, $H=\lfloor\sqrt X\rfloor$, $K=\lfloor X/(3L^A)\rfloor$. Let $m\le L^B$ and $b\bmod m$ be any class with
$$
 ((n+b)(n+b^2)(n+1+(b-1)^2),m)=1.
$$
For every fixed $0<\alpha<1/4$ and $d=\lfloor\alpha L/\log L\rfloor$ the following finite configuration exists, on the classical inputs of the cited passes.

* There are $d$ distinct genuine primes $P=n+k_*$, $K<k_*\le2K$, $k_*\equiv b\bmod m$. At the original pair $n,n+1$, the two corresponding values
$$
 Q_*=n+k_*^2,\qquad Q'_* = n+1+(k_*-1)^2
$$
are coprime, squarefree, free of primes below $n^{.019}$, and have **at most 18 prime factors in total**. On sequences where both rows have the B017 fixed positive-band laws, improve these figures to $.036$ and **11**. This second assertion applies, for example, under B150's external #003 assumption; the first requires no such assumption.
* For each of the four statuses $11,10,01,00$ take a list of $d$ distinct adjacent pairs $a,a+1$ with $0<a-n<X/L^A$ and $a\equiv n\bmod m$. For **every one of the same $d$ primes** in the preceding bullet, use $k=P-a\equiv b\bmod m$. Now $j=k-1$ lies in $(.51H,.56H]$. The values
$$
 Q=a+k^2=P+j^2+j,\qquad Q'=a+1+(k-1)^2=P+j^2-j
$$
have exactly the indicated statuses: 1 is prime and 0 is forced composite. The four lists are disjoint, as are all the starts in their pairs; all $8d^2$ nearby quadratic labels are distinct.

The difference from [XR003](pass-003.md) is both the prescribed anchor and the transpose: the very same primes work in **all** four lists. In contrast A006:3-17 keeps the offset fixed while the linear prime advances in steps $k(k-1)$, and its list length is fixed. Nothing here asserts that either quadratic value at the anchor is prime. Indeed the grid uses strictly different values. The unpaid step is an actual prime lower bound on that specified row, not the number of nearby reuses of $P$.

### 1a. Compatible marker primes and the actual anchor progression

Refine to $m_0=[m,2]$ so $P$ is odd. Choose two distinct primes $q,q'\in[L,2L]$ not dividing $m_0$. At each marker prescribe $P=-u(u-1)$, $u\ne0,1$ in its field (write $u'$ at the second). This gives at least $(q-1)/2$ nonzero choices at the first marker and likewise at the second. Avoid the at most four $P$ values where $n+(P-n)^2$ or $n+1+(P-n-1)^2$ vanishes. Thus one fixed legal progression for $P$ modulo $r=m_0qq'$ is available, with $P\equiv n+b\bmod m_0$.

Use $\Pi=Q_*Q'_*$, $X_0\sim K/(\varphi(r)\log n)$ the prime count on that progression in the anchor interval, and $f_p$ the fraction of unit $P\bmod p$ forbidden by $\Pi$ for $p\nmid r$, zero otherwise. Write $V(v)=\prod_{p<n^v}(1-f_p)$. For odd $p$, a common root would give $k_*=1$, hence $P=0$ modulo $p$. So the two reduced root counts add. They exclude at most four classes, and never all units: take $1-4P$ nonsquare, so neither $P+x(x-1)$ can vanish. Thus $V(v)\gg L^{-4}$ for fixed positive $v$. On actual prime rows the same root argument rules out a common factor: $P>k_*-1>0$; both outputs are odd.

Use B003:13-19, B006:5-11 and B150:36 with both sets of roots. Full Bombieri-Vinogradov on moduli $rD'$ with $D'\le n^{.4999}$ coprime to $r$ handles the endpoint differences. The polylogarithmic loss from the class and short interval is absorbed by arbitrary inverse-log precision. Grouping costs at most $C^{\omega(D')}$ with fixed $C$, paid by Cauchy with the trivial $O(n/\varphi(rD'))$ and an Euler product; no squarefree condition on $r$ is needed. The estimates are **summed** over marks, not prime estimates on each marked class. On the rough supports delete repeated prime factors by C006:3-16 for each of $n,n+1$: below $n^{2/3}$ unit lifts give $O(n^{1-z}\log n+n^{2/3}\log n)$ at cutoff $n^z$; above it split the two offset intervals into boundedly many ratio-at-most-two pieces. The short Pell quotient proof uses only this ratio, the upper size and the unit condition, not the high-half lower endpoint. The latter loss is $n^{2/3+o(1)}$.

### 1b. A reproducible two-row adaptation of B150, not its dimension-one conclusion

Use the following parameters $(\kappa,z,T,s,J)$:
$$
 (4,.019,.46,.334,19)\quad\hbox{or}\quad(2,.036,.63,.39,12).
$$
The first uses $\limsup\sum_{n^a\le p<n^b}f_p\le4\log(b/a)$ for fixed $0<a<b<1$, by the root count. The second uses the two B017:38 laws, hence equality in the limit with 2 replacing 4 (B150:20-32 under #003). Polylogarithmic $r$ does not affect those bands. Positive endpoints may move to fixed limits by squeezing. At small primes the dimension-four majorant always applies.

Here are details of the actual-prime sieve so the dimension change is checkable. As in B150:38-52 write $D$ for remaining exponent budget, $v$ for sifting exponent and $i=\lfloor ND/v\rfloor$, with $N=100,Z=6000$. $U_i,H_i$ are upper/lower errors relative to $X_0 V(v)$ times all local mark densities. Omit prescribed marks in sifting (finitely many at fixed positive powers). On $N\le i\le Z$ start at $U_i=10^6,H_i=1$. For the B004 Selberg square of radius $n^{D/2}$, force the independent divisor to contain no prime above $n^{v/16}$ through $n^v$, an event of probability at least $16^{-4}-o(1)$. The expected log to base $n$ below that threshold is $\le v/4+o(1)$, so Markov at $v/2$ gives a reciprocal probability at most $131072+o(1)$.

Simultaneously update for 80 rounds on $2N\le i\le Z$:
$$
 U'_i=\min\left(U_i,\frac{10^{-10}Z^\kappa+
 \sum_{j=i}^{Z-1}((j+1)^\kappa-j^\kappa)H_{j-N}}{i^\kappa}\right)
$$
and interchange $U,H$ for $H'_i$. Round $D$ down to $vi/N$. Start subtraction at $n^{D/60}$ with B015:31-43 dyadic exponent blocks of even orders $h_j=24+2\max(j-4,0)$, $j\ge0$. Including one next-order correction costs at most $(48.25+1)D/60$. The sum of relative correction majorants has limsup at most
$\sum_j16(\log16)^{h_j+1}/(h_j+1)!<6.11\cdot10^{-13}$ by the dimension-four prime mass and inverse survival on each fixed block; the B025 factorial tail argument uses only bounded block mass and bounded inverse survival, also valid here. Thus $10^{-10}$ suffices for both errors. Subtract by least new prime of exponent $w$, using the exact reference telescope. The error measure is bounded in the limit by $(v/w)^\kappa\kappa\,|dw|/w=d(y^\kappa)/i^\kappa$ in increasing $y=ND/w$. The residual index on $j\le y<j+1$ is at least $j-N$. The arrays are nonincreasing; fixed depth keeps all positive bands away from zero and endpoint masses vanish. This proves the recurrence as a bound, not equality for arbitrary kernels. The grouped modulus argument above applies throughout.

On the squarefree rough support put
$$
 w=J-\log_n\Pi/T-\sum_{p\mid\Pi}(1-\log_n p/T)_+ .
$$
Then $w\le J-\Omega(\Pi)$ and $w\le J-4/T+o(1)$. For each of $[z,s],[s,T]$ split into 10,000 equal cells $[l,b']$ and sum
$$
 \kappa(b'-l)(1-l/T)/l
 \quad\text{times respectively}\quad
 1+U_{\lfloor100(.4999-b')/z\rfloor},\qquad
 \frac2{.9999-b'-2\kappa z}.
$$
Call these prices $p_1,p_2$ in $X_0V(z)$ units. For the second, the integer square of B019:52-65 at a mark of exponent $x>s$ uses $R=n^{(.9999-x)/2}$, $n^z<R<n^x$. First fix the mark root and $P$ class. Sieve $P$ through $R$ and $\Pi$ below $n^z$ away from $r$. The local union density is $1/p+(1-1/p)f_p$ below $n^z$. Expanding odds as there gives
$$
 V(z)G\ge\frac{\varphi(r)}r\{\log R-(\kappa z+o(1))\log n\}.
$$
Indeed the harmonic squarefree sum of $1/\varphi(e)$ with $(e,r)=1$ is bounded below by $\varphi(r)/r$ times the full sum by splitting off the $r$-supported part, and the auxiliary-product expected log is $\le(\kappa z+o(1))\log n$ by truncation below a small fixed exponent. The $K/r$ progression length cancels the class factor; the mark contributes its reduced density up to $1+o(1)$. Bounded local root and coefficient powers give summed rounding $n^{.9999+o(1)}$.

At scale $10^{12}$ round errors and each marker summand up, the positive baseline down. The integer quadruples $(H_i,p_1,p_2,\lfloor(J-4/T)(1-H_i)\rfloor_{\rm scale}-p_1-p_2)$, all entries given in scale units, are
* $i=2631$: (183774, 9267188597890, 782194890802, **254962443723**);
* $i=1388$: (62945, 4029700031212, 1028375073811, **592718190081**).

XR1 and XR5 reproduced the arithmetic independently. Both have fixed positive slack. Thus $\gg X_0 V(z)$ actual anchor columns have the asserted joint factor cap.

### 1c. From genuine anchor columns to short paired starts

In the reflected B196:43-80 and B200:49-55 argument of XR003 put $t=P+j^2$, so the demanded primes are $t+j,t-j$ and the conditioning argument is $t-j^2=P$. Fix one interval $.51H<j\le .56H$ and one class modulo $r$. Restrict $P$ to primes in $[1.1X,1.65X]$, which contains the full anchor interval eventually. The resulting $t$ are interior to $[1.36X,1.964X]$. For either or both prime slots, replacing $\Lambda$ there by B196's $W_y$, $y=\exp(L^{.1})$, gives
$$
 \sum_P\left|\sum_j
  \left(\prod_{\rm demanded}\Lambda(t\pm j)
        -\prod_{\rm demanded}W_y(t\pm j)\right)\right|
 \ll_D XH/L^D
$$
for every fixed $D$. In detail, use as **one common** quadratic input $v(P)$ the sign of that column sum, supported on the indicated primes, not a different mask at each $t$. Reflect $t$ to $3X-t$, swap the linear slots, and reflect all functions about $3X$ as in XR003. The resulting dual has the ordinary plus-square form; an anchor $(x,x+5H]$ changes to one with lower endpoint $3X-x-5H-1$, and reflection preserves the degree-two test and Fourier norms. Use B200's endpoint tiling, the common progression restriction of B196 and companion 1 if only one slot is required. Only the two linear replacements are used, not a prime theorem in the quadratic argument. Proper powers cost $O(H\sqrt X L)$ sites by fixing $j$, absorbed even with the log weights.

For any of our legal classes with $s_0=1$ or 2 demanded slots, each unforced odd prime $p<y$ excludes
$\nu_p=s_0(1+\chi_p(1-4P))$ values of $j$, where $\chi_p$ is the Legendre symbol. The root sets cannot meet since $p\nmid P$. The product
$$
 (r/\varphi(r))^{s_0}
 \prod_{p<y,\ p\nmid r}\frac{1-\nu_p/p}{(1-1/p)^{s_0}}
$$
is the normalized wheel multiplier on our class. All local factors are positive, including at 3 (there a nonzero $P$ cannot give two roots per slot). Bonferroni truncation at successive orders near $(\log L)^2$ followed by CRT has arbitrary inverse-log accuracy: total local mass $O(\log L)$, number of products and residue costs $X^{o(1)}$. Below $L^C$ the product is $\gg(\log L)^{-s_0}$ by Mertens. Above it the log is
$-s_0\sum_{L^C<p<y}\chi_p(1-4P)/p+O(L^{-C})$, taking $C$ above the modulus exponent. The sum's second moment over **all** integer columns is $O(X L^{-C}+y^2)$ by CRT, completing periods for distinct primes. Take $C$ and the replacement precision sufficiently large. Thus off $O_D(X/L^D)$ exceptional columns for any prescribed $D$, the genuine degrees in our legal classes are at least
$$
 (H/r)L^{-s_0-o(1)}.
$$
For no demanded slot the full progression count suffices.

Use $k\equiv b\bmod m_0$ and the following pairs of residues for $k$ at $(q,q')$:
$$
 11:(1,1),\quad 10:(u+1,1),\quad 01:(u,1),\quad 00:(u,u'+1).
$$
At the first marker $k=u$ kills $Q$, $k=u+1$ kills $Q'$, and the other value is a unit since $u\ne0,1$; similarly at the second. All demanded slots are units modulo $m_0$ because $P$ and $k$ there reproduce the prescribed pair. Each killed value is larger than its proper prime divisor. The four residue classes of $a=P-k$ are distinct modulo $r$, all with the same parity.

### 1d. Synchronization, and an exact limitation

Cut the columns into blocks of width $H/20$. In a block the pool of possible starts $a$ for each status has size $O(S)$, $S=H/r$. Among the good anchor columns let $T_0$ count those in **no** complete grid of the stated type in this block. Sample $d$ distinct rows uniformly in each of the 10, 01, 00 pools, independently between pools. If $T_0>0$ each pool has enough rows. Each column survives all three samples with probability at least $z_0=L^{-(2+o(1))d}$ by the degree bounds, since $d$ is negligible relative to the degrees. Some sample retains $T'\ge T_0 z_0$ columns. Their 11 graph contains no $K_{d,d}$. Count $d$-subsets of column neighbors per row as in B250:82-90: each such subset occurs at most $d-1$ times. Convexity gives
$$
 T'S L^{-2-o(1)}\ll S^{1-1/d}T'+dS .
$$
The first term is absorbed since $S^{-1/d}=L^{-1/(2\alpha)+o(1)}$. Hence $T_0\le X^{2\alpha+o(1)}$. Even summed over $O(X/H)$ blocks this is negligible versus $X_0V(z)$, as are the discarded bad columns with sufficiently high fixed precision. This proves the existence claim. Each nearby label is start plus offset squared. The starts in the block span less than $.11H$, while different offsets have square gaps $>H$; equal offsets and equal labels would force the same start and column.

**Counter-test (XR4).** On a synthetic label table delete only positive primality flags of the two anchor outputs for $K<k_*\le2K$. They are of size $\asymp K^2\gg X$ with ratio tending to infinity, so not one short-grid label changes. Even in a pooled box with linear columns of size $O(X)$, each deleted value has only $O(1+X/K)$ representations $P+\ell(\ell-1)$ by square spacing, hence $O(X)$ affected cells in total, invisible to an $X^2/\log^C X$ aggregate of the A132:55-77 kind. This tests the short-grid and aggregate implications only, not the ordinary prime predicate, the original factorization identities, or an arbitrary modified sieve.

## 2. A composite five-factor reserve at every square (XR5/6)

This is a different window and different test. At every sufficiently large square $n=v^2$, for **either orientation separately** $P=n\pm k$, $.6n<k\le .8n$, there are more than $.00075W$ genuine prime $P$ with $Q=n+k^2$ squarefree, **composite**, $n^{.036}$-rough and $\Omega(Q)\le5$. Here $W=X'V(n^{.036})$ uses the single-output density and the prime interval of that orientation as in XR003 section 4. This strengthens that composite reserve from six factors without #003. It does not say that five factors are prime, or that the same $k$ works in the two orientations.

Use B017:5-38,40-57 for the fixed-square band law and the prime-$Q$ debit, and B150:34-75 for the one-dimensional recursion on the rebased endpoints as in XR003. Put $z=.036,T=.62,D=.4999,c=6-2/T$ and
$$
 w=6-\log_n Q/T-\sum_{p\mid Q}(1-\log_n p/T)_+ .
$$
Use **B150's own** $N=1000,Z=22000$, initialization in lines 38-42, and 32 updates in lines 44-52, not section 1's coarser table. The signed baseline in $W$ units after paying for all primes is
$$
 c(1-H_{\lfloor1000D/z\rfloor}-p_3)-p_1-p_2,\qquad
 p_3=2z/(.56145D).
$$
Indeed the prime upper uses B017's square at radius $n^{D/2}$. For $p_1,p_2$ sum $(r'-l)(1-l/T)/l$ on 50,000 equal cells $[l,r']$ in each of $[z,.47]$, $[.47,T]$, times respectively $1+U_{\lfloor1000(D-r')/z\rfloor}$ or $2/(.9999-2z-r')$. The latter has $z<(.9999-r')/2<.47$. The signed baseline alone is **negative**.

**Repair via disjoint first-two-factor events.** Take $h=.00025$. Choose two distinct grid cells $[A-h,A),[B-h,B)$ in $[z,.09]$, $A<B$. Mark the first two prime factors of $Q$ in these exponent cells and demand all others have exponent at least $B$. This is the disjoint-pattern device of B174:33-44 and C151:77-95, adapted to the actual-prime sample. On this event $-w$ is bounded below by the remaining mark sum minus $\delta+o(1)$, $\delta=c-2+(A+B)/T$. Set $J=D-A-B$. Use the B150 upper for the constant and its lower on third-mark cells $[f-h,f)$, $f=B+h,B+2h,\ldots\le J-2B$; omit the two prescribed primes in the sieve below $n^B$. Thus the extra credit from replacing $w$ by its positive part on composites is at least, per event in $W$ units up to $o(1)$,
$$
 \frac zB\frac hA\frac hB\left[
 \sum_f\frac hf(1-f/T)(1-H_{\lfloor1000(J-f)/B\rfloor})
 -\delta(1+U_{\lfloor1000J/B\rfloor})\right]_+.
$$
The local two-mark densities factor from the combined bracket **before** replacing their masses by the lower bounds $h/A,h/B$; the survival ratio is $z/B+o(1)$. Fixed depth with up to three prescribed marks stays inside the exponent budget. BV is summed as in section 1, and repeated factors cost a power saving by C006/B005 as in XR003. The two orientations have the same $Q=n+(P-n)^2$ and differ only in interval endpoints, with $O(1)$ possible $P\mid n$ discarded for the minus sign.

Integer certificate, scale $10^{10}$: round $U,H$ initialization and updates, each $p_1,p_2$ increment, $p_3$ and $\delta(1+U)$ up; round $c(1-H-p_3)$, each third-marker increment and each complete event credit down. XR5 and XR6 independently obtained
$$
 (H_{13886},p_1,p_2,p_3)=(268,19273615770,1722092438,2565300664).
$$
The scaled baseline is $-370414020$, the 6419 positive cells give $391861603$, leaving **21447583**. Divide by $c+o(1)$ to obtain the asserted count, with strict slack.

### Logarithmically sparse square erasure

The preceding supply survives an additional simultaneous exclusion. Fix a set $\mathcal U$ of square starts with $\#(\mathcal U\cap[1,x])\ll\sqrt x/\log^{3+\delta}(2x)$, $\delta>0$. Forbid every prime of the form $u^2+j^2$ with $u^2\in\mathcal U$ as $P$ or **any** prime factor of $Q$. This quantifies a limitation: deleting these labels synthetically would leave the composite reserve but kill every genuine pair at every member of $\mathcal U$. It does not change the definition of prime in the positive avoidance statement.

At a square, $W\gg n/\log^2 n$ by the odd-prime bound $f_p\le(1+\chi_{-4}(p))/(p-1)$ (the degeneracies at $n(n+1)$ only help) and fixed-character Mertens. The forbidden set through $x$ has size $\ll x/\log^{3+\delta}(2x)$. Loss of $P$ and of factors $n^z\le q\le n$ is $O(n/\log^{2+\delta}n)$ by at most two roots and a dyadic sum.

For $q=u^2+j^2>n$ dividing $Q=mq$, choose the sign of $j$ as in XR003 section 4 to make
$$
 A=(kj+uv)/q,\quad B=(vj-ku)/q
$$
integers. Then $m=A^2+B^2$, $v=uA+jB$, $k=jA-uB$. We have $B\ne0$ since $m$ cannot be square on this squarefree composite support. For fixed $u,B$ we need $uA\equiv v\bmod |B|$, hence $(u,B)\mid v$, and $A$ determines $j,k$. For $u<n^{.49}$ use $|A|,|B|\ll\sqrt n$ as in XR003, at cost $\ll\sqrt n\,n^{o(1)}$ per $u$. Otherwise $um=Av-Bk$ gives $|B|\ll n/u$, $|A|\ll\sqrt{n|B|/u}$ by completing the square, using $v^2=n$ and $u|B|\ge1$. Summing
$O(1+\sqrt{n/(u|B|)}(u,B))$
over those $B$ gives $O((n/u)\tau((u,v)))$ by expanding over common divisors of $u,v$.

For fixed large $h$, the divisor-moment device of A174:111-115 gives
$\sum_{u\le Y}\tau((u,v))^h\ll Y(\log\log n)^{O_h(1)}$:
expand the positive increments $(e+1)^h-e^h$ over prime powers dividing $v$ and bound the resulting product using $\sum_{p\mid v}1/p$ split at $\log n$. Holder on each dyadic range $n^{.49}\ll Y\ll n$ and the assumed count give total cost
$n(\log n)^{1-(3+\delta)(1-1/h)+o(1)}=o(W)$
for large enough fixed $h$. This is not a logarithmic-error extension of B173's signed identity. Nor does it control all square starts as an erasure family.

## 3. A sharp absolute-cost test on genuine quadratic-prime rows (XR3; XR2/4 checks)

This uses **only** C090:7-18's good square roots $s$, its medium window, $\langle f\rangle_s=\sum_k W_2(k)\Theta(Q)f(P)$, $D_s=T_s C_s$ and level $X^{.0902}$, not the large offsets of section 2. Retain the source's inverse-log exceptional set, with the fixed extra divisor weights below. Transfer the signed-product idea of A090:38-73 using literal short divisors:
$$
 d=.0451,\quad h=d/(2-d),\quad a=d-h,\quad
 R_t(P)=\sum_{\ell\mid P}\mu(\ell)(1-\log_X\ell/t)_+,
 \quad U=R_a,\quad V=(dR_d-aR_a)/h.
$$
Now $L=\log X$, $[f]=L\langle f\rangle_s/D_s$. For $t,u\in\{a,d\}$ one gets
$[R_tR_u]=1/\max(t,u)+o(1)$, using exactly $2d=.0902$, with no extra presieve.

To see this, write $g=b_s$ and $j(q)=\prod_{p\mid q}g(p)/(1-g(p))$ on squarefree products with no zero-density prime. By the A069:45-50 and C090:39-44 convolution,
$\sum_{q\le Z}j(q)=\log Z/C_s+O((\log L)^{O(1)})$.
Indeed the correction to the harmonic series has local factors $(1+j(p)p^{-w})(1-p^{-1-w})$, with $j(p)=0$ at omitted primes and value $1/C_s$ in product at zero. Diagonalize the lcm:
$$
 tu L^2\langle R_tR_u\rangle_s/T_s
 =\sum_{q\le X^{\min(t,u)}}\frac{g(q)^2}{j(q)}
 B_q(X^t/q)B_q(X^u/q)+o(1),
\quad B_q(y)=\sum_{(l,q)=1,\,l\le y}\mu(l)g(l)\log(y/l).
$$
In this sum $q$ runs over the indicated squarefree support. C090:44's correction argument, including the primes of $q$ among the omissions ($qn(n+1)\ll X^4$), gives $B_q(y)\ll(\log L)^{O(1)}$ by boundedness of the ordinary log-weighted Moebius sum with divisor weight $1/l$. For $y\ge\exp(\sqrt L)$ it gives $C_s\prod_{p\mid q}(1-g(p))^{-1}+O_J(L^{-J})$. The last strip costs $O(\sqrt L(\log L)^{O(1)})$; on the rest the summand's main term is $C_s^2j(q)$. This proves the claimed Gram law.

Consequently $[U^2]=1/a+o(1)$, $[V^2]=1/h+o(1)$ and $[UV]=o(1)$. Set
$$
 S=V((1-h)U+hV).
$$
Then $[S]=1+o(1)$ and by Cauchy $[|S|]\le1/h+o(1)<43.346$ eventually. $S=1$ exactly on primes. Put $x=[1_{P\ {\rm prime}}]$, which is bounded by $[R_d^2]$ and hence equals $\langle\Theta\rangle_s/D_s+o(1)$. For composite-only signed and absolute charges $C,A$ we have
$$
 C=1-x+o(1),\qquad A\le 1/h-x+o(1).
$$
Failure requires $C/A\ge h-o(1)$; an upper $C\le.023 A$ would imply $x>.003$ eventually. **That upper is not proved.**

The absolute cap is optimal only within a specific short-Gram calculation. In the independent divisor model take the A069:30-38 orthogonal coordinates
$\prod_{p\mid q}(g(p)-1_{p\mid P})/(1-g(p))$ for supported $q\le X^d$, including $q=1$. Their unscaled squared norms are $j(q)$. Whiten in $[\cdot]$ by $\sqrt{C_s/(Lj(q))}$. The vector at a prime has squared length $(C_s/L)\sum j(q)=d+o(1)$. A symmetric quadratic form of trace $1+o(1)$ taking value 1 there must have top eigenvalue $\ge1/d+o(1)$ and trace norm $\ge2/d-1+o(1)$. This is the cost of the spectral triangle bound; a decomposition into products with Cauchy costs at least this by trace-norm subadditivity. Our cap $1/h=2/d-1$ attains it. This says nothing about equality of the actual absolute sum.

**A negative contribution really occurs.** Mark two distinct divisors $p,q$ prime with exponents $x_1,x_2\in(.0219,.0220)$ and exclude all other prime factors through $X^{.02305}$. C090:59's linear lower sieve with marks omitted has level $X^{.04619}$, ratio above 2, and $.044+.04619<.0902$. The unordered pair density tends to $\tfrac12\log^2(220/219)$; omitting prime divisors of $n(n+1)$ costs $o(1)$. This forces $\gg D_s/L$ actual mass. Put $t=x_1+x_2$. Then $U=(t-a)/a$ and $V$ starts at $-(t-a)/h$. Each extra visible distinct factor of exponent $.02305<z\le d$ contributes
$$
 (-(d-z)+(d-z-x_1)_++(d-z-x_2)_+)/h\in[-.02205/h,0].
$$
No two extras fit below $d$, and at most 41 exist because $P\asymp X$. Thus $V<-.9436$ and $(1-h)U+hV\ge(t-a)/h-41\cdot.02205>.0396$, so $S<-.037$ on that mass.

**Why this still falls short.** On C094:7-12,36-44's synthetic low-hit erasure subfamily every changed $P$ is $X^{.0902}$-rough. Therefore $U=V=S=1$ at every touched point. Both total moments and the negative reserve stay fixed; $C,A$ increase by exactly the same erased normalized mass. Neither these divisibility tests nor their optimal product-Cauchy cap gives the required signed inequality. This stress test has C094's family restrictions, not a universal erasure claim.

**Decision.** The prescribed pair gained a joint factor cap and genuinely shared columns, the square reserve gained a factor and stronger avoidance, and the good-root sign test now has an explicit cost barrier. None forces one prescribed start to have both primes. Scores A50/B45/C55 unchanged (+0 to the target gauges). No original lane was resumed.

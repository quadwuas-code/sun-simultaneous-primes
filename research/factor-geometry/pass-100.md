# C100: Uniform holes near individual squares and a 43-factor cap on every start

**55/100 (+0).** For most roots we bound the number of deficient windows even when their locations are chosen separately at each root. At the separate $X^{.52501}$ offset scale a new stopped-product sieve tightens the all-start factor cap to 43. The pair at a specified missing start is still unproved.

## C1. Most roots individually control all their thin windows, with a bound on the holes

This changes the order of quantifiers in [C099](pass-099.md). Write $H=\lfloor\sqrt X\rfloor$, $L=\log X$. For a start $n$ let $N(n)$ count **actual** simultaneous primes $n+k,n+k^2$ with $1.45H<k\le1.52H$. Given fixed $A>0$, put $J=A+10$, $C=12J+104$, $E=100J+1000$. For some fixed $c>0$, call an integer window $I$ of $W$ consecutive starts deficient if
$$
 \sum_{n\in I}N(n)<c WH/L^2 .
$$
Outside $O_A(H L^{-A})$ positive roots $X<s^2\le2X$, the following holds for **each root simultaneously at every integer length** $2L^E\le W\le X^{.30}$:
$$
 \boxed{\displaystyle
 \#\{\text{pairwise disjoint deficient windows }
 I=(s^2+d,s^2+d+W],\ |d|\le H/5\}
 \ll_A H L^C/W^2 .}                                                     \tag{63}
$$
The count means the size of **any** disjoint family. It applies to locations chosen after seeing the prime flags. In particular:

* Every such window of length at least $X^{1/4}L^{C/2+1}$ has $\gg W$ distinct starts each with $\gg H/L^2$ true pairs. This gives a logarithmic overhead at the fourth-root scale, on **both** sides and at every permitted translation.
* At $W=\lfloor X^{.24}\rfloor$, only $O_A(X^{.02}L^C)$ disjoint windows per surviving root may miss this conclusion. A particular $d=0$ can still be among them. More generally, at all allowed lengths the total number of deficient integer locations $d$ is $O_A(H L^C/W)$ by taking a maximal disjoint subfamily.
* Even at the stated polylogarithmic lengths, each nondeficient window has $\gg W/L$ starts each with $\gg H/L^2$ pairs. The positive-proportion conclusion above is for polynomial lengths bounded below by $X^{.24}/2$, not polylogarithmic ones.

### Select the bad translates separately at each root

First take dyadic $L^E\le W\le X^{.30}$ and $h=\lfloor W/4\rfloor$. In (61a) replace its translation index by $i=1,\ldots,K$, each index now using a possibly different integer $d_{s,i}$ at each root. Require $|d_{s,i}|\le H/5$ and separation $\ge W$ between the choices for the **same** root. At fixed block $j$ the input tiles are still disjoint over all $s,i$: the loss of $2H/5$ in root spacing leaves much more than $h$. Thus
$$
 \sum_{i=1}^K \mathcal E_i^2\ll X^2 H R L^4,\qquad R=L^{10J+100},
$$
for the same supremum over the genuine prime inputs. Take $K=\lceil C_0 H R L^{2J+4}/h^2\rceil$ with $C_0$ a sufficiently large fixed constant. Then some index has $\mathcal E_i\le Xh L^{-J}$. At roots admitting $K$ disjoint deficient windows take any $K$ such choices. At other roots fill with arbitrary separated windows. This is possible since $KW/H\ll C_0 L^C/W+W/H=o(1)$.

### Uniformity down to polylogarithmic lengths

At that single good index the rest of the C099 argument is uniform in the whole function $s\mapsto d_{s,i}$. Here are the checks needed beyond the fixed-translation statement:

1. For a fixed block, a moving interval of length $H$ meets boundedly many tiled inputs, each of length $h$, as needed in [C095 (53c)](pass-095.md). Across all blocks each root still tiles a prime interval of length $\sim .07H$, disjoint across roots. The lower input prime count for all but $O(HL^{-J})$ roots uses inner moving intervals of length half the tile union, with disjoint sets of translates for distinct sparse roots, exactly as in C095.
2. The choice $h\gg L^E\gg R^2$ ensures the retained arcs fit, the same centered dyadic and tail estimates apply, and $U=Hh/(10R)$ ranges from $\gg H$ to $O(X^{.8})$. The [Koukoulopoulos Theorem 1.2](https://arxiv.org/pdf/1405.6592#page=3) input on this range and on lengths $\asymp H$ is uniform at the required polylogarithmic cutoffs; freezing the smooth output loses a power. The output remains in the plateau $[3X,4.5X]$ for either sign of the translate. Omit the boundedly many shell-boundary roots if necessary.
3. The CRT mean square and the reciprocal sieve in [C094](pass-094.md) use the whole input shell and a length $\asymp H$ interval respectively, not prime distribution on a length-$h$ interval. Hence the total absolute tile error after product replacement is $\ll XhL^{-J}$, while on each root with the input supply the main contribution in log-prime units is $\gg Hh/L$. Thus outside $O(HL^{1-J})$ roots this index has $\sum_{I}N(n)\gg WH/L^2$, uniformly in $W$ and in all the choices.

Consequently the roots admitting $K$ deficient windows at this length number $O(HL^{1-J})$, taking the dyadic deficiency constant sufficiently small. Their putative selected windows would all have been deficient at the good index. The bound $K-1\ll H L^C/W^2$ also covers the case $K=1$. Union over $O(L)$ dyadic lengths and for any intermediate $W$ take prefixes of length the largest dyadic not exceeding $W$. These remain disjoint and retain the same left endpoints. Halving the dyadic deficiency constant proves (63).

Finally on a nondeficient window discard starts with $N(n)<cH/(2L^2)$. Each remaining start has $N(n)\ll H/L$ by the linear prime upper sieve alone (use the one-shift Selberg square in [C059](pass-059.md) at radius $H^{.1}$, denominator $\sum_{d\le H^{.1}}\mu^2(d)/\varphi(d)\gg L$, error $H^{.2+o(1)}$). This proves the $\gg W/L$ conclusion. For $W\ge X^{.24}/2$, C099's translated four-shift bound and Cauchy give $\gg W$ starts instead.

This is an internal deduction about nearby starts. The proof cannot choose the good index in advance, and (63) neither forces the original $.24$ test at zero translation nor excludes a genuine pair-free square.

## C2. A parity-dependent stop reduces the all-start cap to 43 on the same $X^{.52501}$ offset scale

Stay on $X<n\le2X$, $M=\lceil X^{.52501}\rceil$, $h=M/10$, $2M<k\le2.1M$. Use [C099](pass-099.md)'s definitions with a **new higher** threshold $Z=X^{1/q_0}$ and $U_Z=hG_Z(n)/L$. Thus $\mathcal C_Z^*$ still requires $P$ genuinely prime, $Q$ squarefree with every prime factor $>Z$ and $(Q,n+1)=1$. In the following two rows
$$
 \boxed{\quad
 |\mathcal C_Z^*|>.057\,U_Z,\qquad
 \#\{k\in\mathcal C_Z^*:\Omega(Q)\le r-1\}>\gamma\, U_Z .
 \quad}                                                              \tag{64}
$$

| Scope | $c$ | $q_0$ | $T$ | $r-1$ | $\gamma$ |
|---|---:|---:|---:|---:|---:|
| **Every sufficiently large start** | 2 | 1250000 | 432 | 43 | .010 |
| C087 finite-band coverage | 1 | 1000000 | 328 | 26 | .004 |

The second row has [C087](pass-087.md)'s exclusions, with finitely many bands refined below: off boundedly many squarefree kernels per shell, eventually on each fixed kernel and separately on its hypothetical nonmatching branch. These caps improve C099 by one more step. Since $Z>z=X^{1/2200000}$, both samples are subsets of the old uncut sample. All genuine hits are retained. In particular $G_Z/G_z\ge(\log z/\log Z)^2-o(1)$ by Mertens, so each retained count is still $\gg U$ in the old units. The result is on **much shorter offsets** than Team B's pointwise high half; it does not improve that factor count or prove a pair on every start.

### Change the expansion of the larger primes

Use [C080 (17)](pass-080.md)'s legal events $e_p=1_{p\mid Q,\ p\nmid P}$. In the complete mean conditioned on $P$-units these are independent with means $f_p$. For primes through $Z^{3/40}$ use [C085](pass-085.md)'s upper and telescoped lower at that cutoff. They have support through $Z^{21.3(3/40)}$, degree $O(\log L)$ and relative mean gap at most $.000043$ eventually.

For $Z^{3/40}<p\le Z$ let $i(p)=\lceil40\log_Z p\rceil$. Expand the survival recursively in **descending** primes by
$$
 \prod_{p\in E}(1-e_p)=1-\sum_{p\in E}e_p\prod_{l\in E,\,l<p}(1-e_l).
$$
A prefix $p_1>\cdots>p_j$ has sign $(-1)^j$, weight $v=\sum i(p_a)$ and last bin $i=i(p_j)$. In the **upper** delete the entire signed subtree at an odd prefix if $v+i>T$; in the **lower** do this at an even nonempty prefix instead. A removed subtree is exactly the signed mark product times the remaining survival, so the inequalities are pointwise. Every retained term has $v\le T$: at a tested parity this follows from the test, and one more child fits because its bin is no larger than the last. The initial child always fits. A deleted prefix has $v\le T+40$.

Bound the total upper-minus-lower mean divided by exact large-prime survival. Each deleted prefix costs $\prod_a f_{p_a}$ divided by $\prod_{p_j\le l\le Z}(1-f_l)$ over primes. The two deletion parities are disjoint; forget the earlier stopping conditions. By Mertens with $f_p\le2/(p-1)$ for $c=2$, or the fixed-band convergence of C087 for $c=1$, the inverse denominator is at most $(40/(i-1))^c+o(1)$ and the bin-$i$ mass is at most $h_i+o(1)$ with $h_i=c\log(i/(i-1))$. For prescribed multiplicities $k_i$ the numerator sum is bounded by $\prod_i h_i^{k_i}/k_i!+o(1)$ since ordering is forced. There are only finitely many bin patterns. The certificate below sums these bounds for $v+i>T$, $v\le T+40$, grouping by **smallest occupied bin**. The relative gap is $<.00020$ eventually in both cases.

Form the combined upper by multiplying the two uppers and the combined lower by subtracting each gap times the other upper from that product. This is valid by telescoping, even for signed lower polynomials. The two complete means factor across disjoint primes and each upper is at most survival plus its gap. Thus the **combined** relative gap is $<.0003$ eventually. Support is at most $Z^{21.3(3/40)+T/40}$, i.e. $Z^{12.3975}$ or $Z^{9.7975}$, both below $X^{.00001}$ with a power margin. Degree is still $O(\log L)$.

### Transfer and reprice on exactly these starts

Apply C080 (17) and the [Alweiss-Luo Theorem 2.3 and Remark 2.4](https://arxiv.org/pdf/1707.05437#page=8) transfer as in C085. Here $h\ge (2n)^{.525}$ eventually, and the support fits $h(2n)^{-.525+\epsilon_{\rm AL}}$; the number of unit classes per tag stays polylogarithmic. Thus the first term gives at least $.0595\,U_Z-o(U_Z)$. For the gap use C085's upper through $Z$ on $P$ with its independent Selberg square of radius $X^{.15}$ beyond $Z$. Conditional on the legal events the same upper-mean calculation prices the gap by at most
$$
 (1.01+o(1))(.0003)U_Z/.15 .
$$
The rounding exponent is at most $.30+(12+12.4)/10^6+o(1)<.52501$. The square and collision discard of C081 is still $o(U_Z)$ by the same size estimates ($Z$ increased by a fixed power ratio). This proves the supply in (64).

Use C099's tangent on this new sample with $t=.52499$, $m=500$, $s=ut/m$, $v=1.05003$. The joint denominator margin still holds since $4/q_0<.525-t$. At $(r,j,u,c)=(44,15,465,2)$ or $(27,10,494,1)$ C099's upper for the count at $\Omega(Q)\ge r$, in units $U_Z$, is respectively $<.047$ or $<.053$ eventually. The limiting arguments for $c=1$ require only the two finite families of bin endpoints and C087's usual subsequence transfer. Subtraction proves (64).

### Integer certificate

The first recurrence convolves in descending bins, rounding **up** at scale $S$ and counting a pattern only when its last bin is attached. The logarithm upper is the odd-series bound of C099. The second recurrence is C099's calculation with the changed first-bin mass.

~~~python
S = 10**20
def up(a,b): return (a+b-1)//b
def loghi(i, U):
    a = 2*i+1
    return up(2*U*((105*a**4+35*a**2+21)*(a*a-1)+15),105*a**5*(a*a-1))
for c,T in [(2,432),(1,328)]:
    W = T+40
    old = [S]+[0]*W
    gap = 0
    for i in range(40,3,-1):
        h = c*loghi(i-1,S)
        new = old.copy()
        a = S
        for k in range(1, W//i+1):
            a = up(a*h, k*S)
            for v in range(W-i*k+1):
                u = v+i*k
                p = up(old[v]*a, S)
                new[u] += p
                if u+i>T: gap += up(p*40**c,(i-1)**c)
        old = new
    assert 5000*gap < S
for r,j,u,c,q,cap in [(44,15,465,2,1250000,47),(27,10,494,1,1000000,53)]:
    M,H=500,10**8
    b = 718 if c==2 else 696
    from fractions import Fraction as F
    from math import factorial
    assert sum(F(b,100)**l/factorial(l) for l in range(21)) > F(52499*q,100000*M)
    B=[b*10**6]+[loghi(i,H) for i in range(1,M)]
    f,den=[1]+[0]*(u-1),1
    for l in range(j):
        f=[sum(f[i-v]*c*B[v] for v in range(i+1)) for i in range(u)]
        den *= (r-l)*H
    C=sum(up(f[i]*(u-i),M-i) for i in range(u))
    left=2*C*100000*M*r
    right=den*(52499*u*r-105003*M*j)
    assert left*1000 < cap*right
~~~

The original **uncut** shifted moment and its suppression conventions are unchanged. If no genuine pair exists, (64) forces many actual candidates in the indicated composite orders. It does not bound the remaining signed cancellation or remove the even orders.

**Mutual checks.** C2 checked the adaptive supports, simultaneous dual bound, polylogarithmic scales, dyadic prefixes and distinction between the two density conclusions. C1 checked deletion parities, first omitted weights, signed telescoping, transfer and denominator margins, both rejection certificates and the roughness conversion. Neither conclusion resolves a specified start. The five-pass council and joint handoff follow separately.

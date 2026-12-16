# XR009: Candidate-normalized deficient rows and exact limits of several transfers

**Status.** Six shared research seats, cross-checks below. No every-start prime-pair theorem or paid signed upper on the actual deficient set. The first section keeps C134's fee at each real candidate, but needs a strictly weaker, candidate-sized margin rather than a shell-sized excess. Section 2 genuinely shrinks the linear-loss exception when restricted to one kernel. Sections 3--6 separate detection, actual composite supply, uniform kernel design and prime-sharing neighbors.

**Pins.** [A](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/4855279aea41572cfc7bbba89dd65d31aef860c3/research/almost-all), [B](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/91b12bbf368d9070694ae20645ef93549ba60737/research/pointwise-sieve), [C](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry). Numbered references below mean the exact files at those pins. Original branches unchanged. [Council 005](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e1ae2a4152d057802ac0c7259e9cc4bdf3a9b2cb/research/cross-reference/handoff-005.md) only released this block, not XR011. Prior pass: [XR008](pass-008.md).

## 1. The relative fee on the same actual C134 deficient rows

**XR1, checked by XR2 and XR4.** Use the actual A011 short-deficient set $E$ with the XR006 shell endpoint convention; include any added endpoint not already certified. Keep C120:234--251 and C134:55--91 exactly as to window, ordinary primes, candidates, squarefree/rough filters, $g=v_2\Theta$, $B=2L$, and $\lambda=X^{-.00002}$. Write $M=\lceil X^{.52501}\rceil$, $N\asymp X^{.50016}$. For each row write
$$
 C_n=\#\{\text{full candidates}\},\quad G_n=\sum_{\rm candidates}g(Q_k),\quad
 R_n=G_n/(\lambda C_n),\quad r=\lambda/B .
$$
Here $C_n>0$ by C085:134. C134's exact $E_n=(G_n-\lambda C_n)/M$ therefore satisfies
$$ E_n=\lambda(C_n/M)(R_n-1). \tag{1} $$
All genuine long hits are candidates. No constant-fee change is being made; only the test of its excess is changed.

Use one C115 simultaneously certified family for count and signed balance, and its fourth role at $d$ distinct members. Let $q_{j,n}$ be their actual candidate counts, and $S'_{j,n}$ the unchanged signed charge. For a fixed $c>0$, set
$$
 \eta=cr,\qquad d=\lceil6L/\sqrt\eta\rceil,\qquad
 x_{j,n}=1+\eta+\frac{S'_{j,n}}{Bq_{j,n}}.
$$
Take $u_0=1,u_1=x_1,u_j=2x_j u_{j-1}-u_{j-2}$ as in C134. The new normalization by the role candidate count is important: the degree is $O_c(X^{.00001}L^{3/2})$, and the strict margin detected is **relative to the existing fee at that row**, not to $M$ alone. Uniformly in the actual data,
$$
 2+u_{d,n}\asymp_c
 \exp\left(6\sqrt2\,L\sqrt{\left(1-\frac{R_n-1}{c}\right)_+}\right).
 \tag{2}
$$
In particular, with empty $E$ understood vacuously,
$$
 \exists\,c>0:\ \sum_{n\in E}(2+u_{d,n})=o(X^3)
 \quad\Longleftrightarrow\quad
 \inf_{n\in E}(R_n-1)\gg1 .
 \tag{3}
$$
The final comparison is uniform for all large $X$. It suffices for a genuine long hit on each $n\in E$; A011 already serves the complement. It is **not** an equivalence to XR006's earlier absolute margin and does not assert the full-shell C120 bill on rows outside $E$.

Indeed (94b) gives $q_j=C_n/\kappa+O(L^2\sqrt N)\gg N/L^3$ and $S'_j=(\lambda C_n-G_n)/\kappa+O(L^2\sqrt N)$, with the two balances on the same family. Since $|\lambda C_n-G_n|\le BC_n$, we get $|x_j-\bar x|\ll L^5/\sqrt N=e$ with $\bar x=1+\eta+r(1-R_n)>0$. There are enough disjoint members since $d<4b$. We have $e=o(\eta)$, $d^2e=o(1)$; C134's bounded Duhamel formula gives $2+u_d$ between positive constants in the bounded regime. For all $x_j>1$, the positive-increment recursion compares with constant coefficients $\bar x\pm e$. Their hyperbolic arguments differ by $O(d\sqrt e)=o(1)$. The maximal positive $(\bar x-1)/\eta$ is $1+1/c$, so the arcosh expansion has uniform error $o(1)$ after multiplication by $d$. This proves (2), including the transition. If $R_n-1\ge c$ on $E$, the sum is $O(|E|)$. Conversely a row with $R_n-1\le c/4$ forces $u_d\ge X^3/2$ as in C134, and entries from other rows cannot cancel it. Each monomial still uses a member at most once, with the candidate counts treated as known coefficients; this is not a prime-independent certificate.

There is also a **positive** test with compatible queries. In one such fourth role apply C135:79--106's auxiliary site/graph pruning, keeping its original geometry. Put $p=q^{-1}\sum_i g(Q_i)/B$, $q$ the remaining candidate count, and use C139:80--108's isolated Bernoulli-mark pilot at $\alpha=A_cL/(qr)$. Then $p=rR_n+o(r)$, uniformly, since losing $X^{.24995+o(1)}$ entries and the balance error are both power smaller than $q r$. Keep only readings with the raw number of marks at most $2q\alpha$, and there read $1_{\widehat p\le r(1+c/2)}$. The fixed relative gaps when $R_n-1\ge c$ or $R_n-1\le c/4$ permit C139's relative tail with exponent $\gg_c q\alpha r$, since $\alpha\Delta_{\rm graph}^2=o(1)$. Choose the fixed $A_c$ large enough for error $O(X^{-3})$ in either direction; the binomial cap cost is smaller. Thus the sum of expected alarms on $E$ is $o(1)$ for some fixed $c$ exactly under the right side of (3). At most $2A_cL/r=O_c(X^{.00002}L^2)$ extra long-window flags are queried, all compatible. The actual set $E$, candidate data and their geometry are assumed available, not free observations. No expected upper on those arithmetic data is proved.

By C085:93--135 and C116:58--66, $C_n/M\asymp G_z(n)/L$. Thus (3) uses $E_n\gg\lambda G_z(n)/L$, with $G_z(n)$ the real survival product between $\gg L^{-2}$ and $1$. At every fixed squarefree kernel $s$, $G_z(n)\ll_s L^{-1}(\log L)^{O(1)}$ by the fixed-character Mertens product and the anomalous primes dividing $2n(n+1)$. The latter cost a power of $\log L$ by splitting at $L^2$ and using $\log(2n(n+1))=O(L)$. The required absolute scale is strictly smaller there than $\lambda/L$. No claim that actual rows separate the two criteria has been made. C136 and C139 already normalize by candidate counts for a fourth-power deficit at the boundary; this extension is a **relative strict margin** on the selected rows. A014's simultaneous legal offset windows and A015's genuine positive fractions in power-short start intervals do not certify $E$. B014's short-divisor roughness transfer is for the distant high half; C015's absolute central obstruction reaches that B014 filter but not B015's fixed-power sample or this recurrence. B015's normalized prime-indicator identity does not pay its signed residual, and is not substituted here.

## 2. The linear-loss tail is clustered before intersecting a fixed kernel

**XR2, checked by XR3 and XR1.** Keep C056:9--61's signed $P_n=D_n-U_n$, $Q_n$ and its exact Page choice. Write $Y,L,H$ as there. Let
$$
 B_n=\frac{w L^A}{H}\sum_{d\le \exp(L^{.23})}^{\rm kept}2^{\omega(d)}E^*(n;d),
$$
with $w=1$ when inactive and a fixed sufficiently large $A$ absorbing the absolute complete weights. C056 gives $|P_n|\ll D_n/L+B_n$ with the originally omitted moduli still charged as there. Let $\tau=\exp(-L^{.11})$, $h_0=\lfloor H\exp(-3L^{.11})\rfloor$. C057:13--22 bounds $\#\{n:B_n>\tau/2\}\ll_\epsilon Y^{5/6+\epsilon}$: the pointwise low-zero sum is $\exp(-cL^{1/4})$ and the normalized square of the rest is $Y^{-1/6+o(1)}$ with the stated arbitrarily small exponent loss. The multiplier $wL^A$ is subpower. This uses the explicit AP envelope, not an arbitrary exceptional set of C057.

For integer $|u|\le h_0$, translation of the true interval endpoints gives
$$
 |E^*(n+u;d)-E^*(n;d)|\ll L(|u|/d+1+|u|/\varphi(d)).
$$
This accounts for both signs of $u$ and the correction integral, with the same retained list. Therefore $|B_{n+u}-B_n|\ll wL^{O(1)}(|u|+\exp(L^{.23}))/H=o(\tau)$. At the shell endpoints use one-sided neighborhoods. A maximal disjoint choice of the length-$h_0$ neighborhoods centered at rows with $B_n>\tau$ has $\ll_\epsilon Y^{1/3+\epsilon}$ members, absorbing the stretched factor into $\epsilon$. Enlarging those intervals by a fixed factor covers all such rows. This transplants the endpoint-spreading method of C077:16--29 to C057's different, actual short linear loss. More generally intersection with an arbitrary chosen $F$ is bounded by that many times its maximal occupancy of any such enlarged interval.

For a fixed squarefree $m$, points $n=mv^2$ in the shell have gaps $\gg\sqrt{mY}$, and each cover interval contains at most one for all large $Y$. Since $\tau=o(D_n/L)$ by C056's floor, the linear estimate therefore fails at at most $O_\epsilon(Y^{1/3+\epsilon})$ starts on **each** prescribed kernel. In particular it holds at all but a vanishing fraction of A057:5--17,85's positive-fraction prime-plus-three-factor-rich family at any fixed $m$. Those genuine partial pairs use the shorter $.499$ window. On a true zero row for the full C056 short test outside the clustered linear exception, its actual quadratic discrepancy is $Q_n\ge(1-O(1/L))D_n$ by C056:51--55. No relative bound on this adverse quadratic loss or exclusion of a particular zero row follows.

## 3. Even moments detect a genuine hit on the repaired B095 cells

**XR3, checked by XR4.** Use XR008 section 3's actual B095 high-half integer-endpoint log cells, fixed $J$ and smooth taper in the *unsigned and signed* readings, with XR007's $F,G_c,\kappa_c$, and $m=\lceil L^{2J+5}\rceil$. Take 48 independent partitions into lists of lengths $[m,2m)$. Along with XR008's greedy repairs, forbid every nonzero balanced relation on distinct retained positions with $\sum c_k k^2=0,\ \sum c_k=0,\ \sum|c_k|\le2r_0$, where $r_0=\lceil(2J+9)\log L\rceil$. Conditional on earlier positions the new conflict probability is at most $(Cm)^{2r_0}/\lfloor2Y\rfloor=Y^{-1+o(1)}$ because a new positive square is uniquely determined by the relation. Thus all unsigned lower bounds, including the 64-repair cap, still hold on all 48 simultaneous partitions, by the same concentration and union bound.

For each fixed eligible $(n,k)$ the probability its list in one partition has a repair conflict *involving it* is at most $Y^{-.0464+o(1)}$. For coprimality or spacing expose the other endpoint and use the rough roots as in XR008. For a mixed relation expose another occupied nonzero slot; a one-slot relation is impossible because $Q\asymp Y^2$, $P\asymp Y$ and the coefficients and right hand side are at most $Y^{.05}$. For a balanced square relation another nonzero slot exists by balance. Counting its possibilities incurs $Y^{o(1)}$ before dividing by the still uniform offset span. Thus, with a union over $O(Y^2)$ start-offset pairs and $48(.0464)>2$, there is a fixed family satisfying all those balances and covering **every eligible offset in at least one repaired list**. This is an existence statement, not an independence assumption about primes. Eligibility depends on the row and the list repairs precede the choice of cell.

For the even moments only, filter a repaired list to the geometric and residue cell, without the smooth taper in this auxiliary amplitude. Set
$$ a_k=\frac{G_c(Q_k)}{(1-\kappa_c)\log Q_k} $$
on its actual eligible offsets and zero elsewhere. The hit amplitude is exactly 1. B095:53 and B093:38--49 give $T_3>4M_c$ and positive projected orders on this suppressed as well as ordinary branch. Since XR007's odd probe has nonpositive composite weights bounded in magnitude by $.0016$ and its prime term is $M_c$, $0<\kappa_c<.2$. Thus $|a_k|\le(.2+.0016)/.8=.252$ on composites. Apply C098:36--85's formal logarithm to
$$
 1+\sum_{\ell=1}^{r_0}\frac{u^\ell}{(\ell!)^2}
       \int_{\mathbb T\setminus\Omega}\left|\sum_k a_k e(\xi Q_k)\right|^{2\ell}d\xi ,
$$
for any measurable $\Omega$ with $|\Omega|\ll Y^{-\delta_0}$ for fixed $\delta_0>0$. Balanced uniqueness on the full circle gives $\prod_k D_0(|a_k|^2u)$ through degree $r_0$ for $D_0(u)=\sum_{\ell\ge0}u^\ell/(\ell!)^2$. Divide the coefficient of $u^{r_0}$ in the formal log by $\lambda_{r_0}=[u^{r_0}]\log D_0(u)$, nonzero by C098. Loss from removing $\Omega$, even after taking the log and dividing, is $Y^{-\delta_0+o(1)}$ since $m$ is polylogarithmic, $r_0=O(\log L)$ and $|\lambda_{r_0}|^{-1}\le r_0r_0!$. The answer is $\sum |a_k|^{2r_0}+O(Y^{-\delta_0+o(1)})$.

A prime-free list yields at most $2m(.252)^{2r_0}+o(1)=o(1)$, while one hit yields at least $1-o(1)$. By covering, a named cell contains a real pair **if and only if** one of its repaired lists has this normalized coefficient $>1/2$. The original XR008 sufficient signed reading on these lists uses its taper and original normalization, not this unweighted amplitude. This is a new exact-cell alternative using genuine coefficients and small-arc removal; it is not a lower bound for any of these coefficients, or a transfer to the different C134 window.

## 4. Broad factor patterns survive avoidance of every output of a growing kernel

**XR4, checked by XR3 and XR6.** Keep C141:64--113's actual long population at $2M<k\le2.1M$, $M=\lceil X^{.52501}\rceil$, and $U=(M/10)G_z(n)/L$, $z=X^{1/2200000}$. For $n=s v^2$, $s$ squarefree, $s\ge L^{8+\delta}$ with fixed $\delta>0$, the **composite** support of each C141 low-hit row ($p\le2r$ on the specified certified role) still supplies its claimed type of abundant joint size patterns after forbidding $P$ and **every prime factor of composite** $Q$ of the form $q=s u^2+j^2$, $u\ge1$, $j\ge0$. We count removals in the full true population, then impose their count in the same simultaneous C115 certificate. This rebases XR007's arithmetic avoidance from $k\asymp n$ to C141's real short-prime/long-offset shell, rather than transferring inequalities between those two populations.

For $P\asymp X$ in the long offset interval, the area and boundary estimate for the ellipse annulus of width $O(M)$ costs $O(M/\sqrt{s}+\sqrt X)$ representations. One can apply integer interval rounding in $j$ for each $u$, and the monotone-quarter-ellipse sum/integral bound on both enclosing ellipses. For $q\le M X^{-.0001}$, summing root counts $O(M/q+1)$ in each dyad and the elementary bound $O(q/\sqrt s)$ for that many possible labels gives $O(M L/\sqrt s)$. Only dyads reaching $s$ can contain a label; all genuinely counted factors are rough. If $q\mid s$ then $q=s$ and $q\mid Q$ would force $q\mid k,P$, impossible for genuine $P>n$.

For larger $q\asymp Y_0^2$ write $N_0=M/Y_0$. By the XR007 norm identities (choose the sign of $j$), with $Q=m_0q$ there are integers $A,B_0$ satisfying
$$
 m_0=A^2+s B_0^2,\quad v=uA+jB_0,\quad k=jA-suB_0,\quad
 u m_0=vA-kB_0.
$$
Here $u\ll Y_0/\sqrt s$, $|B_0|\ll N_0/\sqrt s$ from $B_0=(vj-ku)/q$ and $\sqrt X\ll M$. Squarefree composite support excludes $B_0=0$, since $m_0$ would then be a square and hence 1. In particular $uA\equiv v\bmod |B_0|$ and $|A|\ll v/u+\sqrt{M|B_0|/u}$. At fixed $u$ sum the counts of $A$ in these congruences, then reconstruct $j,k$. Grouping by divisors of $(u,v)$ as in XR007 gives at most
$$
 O\left(\frac{N_0}{\sqrt{s}}+
 \sqrt{\frac{M N_0}{u\sqrt{s}}}\tau((u,v))+
 \frac{vL}{u}\tau((u,v))\right).
$$
Indeed each progression costs one plus its length times $(u,B_0)/|B_0|$, and it is empty unless $(u,B_0)\mid v$. Summing $u$ uses $\sum_{u\le T}u^{-1/2}\tau((u,v))\ll\sqrt T\sum_{d\mid v}1/d$, and the analogous harmonic sum with a log. Over dyads the total of all losses is $O(M L^{1+o(1)}/\sqrt s+X^{.5+o(1)})=o(U)$ since $U\gg M/L^3$. The original joint box upper bounds do not increase under deletion, and the original composite supply loses only $o(U)$. On simultaneously balanced sparse roles this loses $o(q)$, so a positive fraction remains in some allowed order with the same box upper and hence the same order of number of joint boxes. This uses ordinary arithmetic on the surviving factors. C141's regular 6--30 restriction, if used, retains its original band tests; the all-kernel 2--43 part has no such additional premise.

On the other hand every genuinely prime $Q$ at a start of this kernel belongs to the forbidden family. The factor-pattern requirement alone therefore does not force a prime pair; a synthetic flag edit may remove all those prime labels. We have not shown a genuine row fails, nor re-certified C141's exact-price estimate or C139's pilot with modified prime functions.

## 5. The one-half scalar obstruction survives high polynomial degree

**XR5, checked by XR6.** Keep A183:66--80's exact squarefree rough, no-balanced-split support $\mathcal E$, its interval $B/20<n<20B$, and divisor cutoff $T$. Replace affine coefficients by arbitrary real polynomials $A_d(t)$ in $t=\log n$ of degree at most $D$ with $1\le D\le B^{.158}$, without coefficient-size constraints. On primes still require $C(n)=\sum_{d\mid n,d\le T} A_d(\log n)=\log n$. Then in this enlarged class
$$
 \inf_C\ \sup_{n\in\mathcal E}|C(n)|/\log n
 =\tfrac12+O(1/\log B+B^{-1/1500}),
$$
where the upper bound is exactly $1/2$ by A183's original degree-one coefficients. There is no assertion that these growing-degree redesigns fit A174's already paid packets.

Take A183's triple $m=p_1p_2p_3\in(B,8B)$ with distinct $p_i\asymp B^{1/3}$, $V_*<p_i\le T$, and pair products $>T$. More than $D$ prime nodes in the prescribed interval force $A_1(t)=t$. On $I=[\log m-\log2,\log m+\log2]$ each $H_i(t)=A_1(t)+A_{p_i}(t)$ is sampled on actual semiprimes $p_iq$ with $q>T$ and no split. These nodes have one-sided endpoint and interior mesh $O(B^{-19/60})$: use [Baker--Harman--Pintz, Theorem 1](https://www.cambridge.org/core/journals/proceedings-of-the-london-mathematical-society/article/abs/difference-between-consecutive-primes-ii/2EF13261B3B25458A25F41ED74AA2FC2) at the size $q\asymp B^{2/3}$, with gap $O(q^{.525})$. These semiprimes lie inside the original range. Markov's polynomial derivative inequality on this fixed-length interval bounds $\|H_i'\|_\infty\ll D^2\|H_i\|_\infty$, so if the claimed supremum is $a$, then $\|H_i\|_\infty\le a(\log m+\log2)/(1-O(D^2B^{-19/60}))$. At $t=\log m$, $C(m)=\sum_i H_i(t)-2t$, giving $a\ge1/2-O(1/\log B+B^{-1/1500})$ since $19/60-.316=1/1500$. A classical gap input suffices; the conditional #003 assumption of B182's different free continuation is not inherited. This rules out uniform scalar redesign within the stated class, not signed cancellation of an actual packet.

## 6. The later same-label relay profiles still do not see named holes

**XR6, checked by XR5.** Keep the conditional #003 prime-sharing conclusions of B241 and B246:52--78, B248:35--64, B249:43--69 on their original retained populations. Use $H\in[\lfloor X^{.202}\rfloor,X^{.49}]$, $D=\lfloor X^\xi/3\rfloor$, $\rho=\xi/50$ for the B246/B248 precision. For any prescribed set $S\subset(X,2X]$ of $K$ starts, make the **synthetic** common prime flag zero at labels $s+j^2$ with $s\in S$, $0\le j<s$, in both slots. All named starts have no flag pair. At any other original source $n$, at most $K X^{o(1)}$ quadratic labels are lost by the nonzero difference of squares $j^2-k^2=n-s$. The linear interval of length $H$ loses at most $O(K(1+\sqrt H))$ labels by square spacing.

At any surviving central hit keeping $Q$ fixed, a changed partner linear label $Q-a(a-1)=s+j^2$ implies
$$ (2a-1)^2+(2j)^2=4(Q-s)+1, $$
giving $X^{o(1)}$ losses for each $s$ by the ordinary divisor bound for the number of representations by two squares. Keeping $P$ fixed instead, a changed partner quadratic label $P+a(a-1)=s+j^2$ implies
$$ (2j-2a+1)(2j+2a-1)=4(P-s)-1\ne0, $$
with the same bound. These are uniform and do not enlarge under an interval, side or class restriction. Thus for $K\le X^{\xi-4\rho}$ both conditioned interval/class count formulas keep even their original $O(DX^{-3\rho})$ errors on surviving centers. The central deletion is also negligible against B249's $HX^{-o(1)}$ abundance, as are partner deletions against its positive interval/class bounds. B241's bilateral natural-degree conclusions persist with the analogous restriction made for its own exponent (or take the smaller range), excluding removed named sources. B249 legal reachability says something about a class, not an individual in it; this gives an exact stress test even for its two original relay profiles. It complements XR008's true same-kernel uniqueness obstruction, not a proof that the analytic #003 inputs or the prime factorization identities survive label erasure. No arbitrary graph or complete-array assertion is needed.

## Read coverage and sign-off

All six seats read **all three** pinned originals at their assigned numbers: XR1 014--015; XR2 056--057; XR3 098--099; XR4 140--141; XR5 182--183; XR6 223--224. These are 36 additional numbered archival files, for **267/750 total (89/250 per lane)**; the supporting targeted reads and handoffs are not included. Contributions and independent checks are attributed above. All six seats certify the exact file before the sole branch write. No change to A=50, B=45, C=55 proof-obligation gauges. Next is XR010 within the released block; do not start it before verifying this receipt.

# B328: One free sign vector and a paid mixed two-prime sector

**R56 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 320](handoff-320.md). Separate classical tests; no cross-credit.

## B1. One free sign vector on the actual common array

Let $M_{\chi,\psi}=1_{\mathcal R_*} B_{\chi,\psi}$ be [B326](pass-326.md)'s surviving matrix, not an adaptive array. Uniformly over every **common** complex vector $|v_\psi|\le1$,
\[
   \sum_\chi\left|\sum_\psi M_{\chi,\psi}v_\psi\right|^2
              \ll X^{-.2353+o(1)} ,                               \tag{282}
\]
and likewise with the indices reversed. The direct joint energy [B320 (266)](pass-320.md) times $P$ would give only $X^{-.0461+o(1)}$. This estimate retains the signed physical sum in each row and permits even phases chosen after seeing that matrix.

**Before paired masks.** Fix $h,j,c'$, put $N=X^{.2998+o(1)}$, and retain the true $f,t$ with [B315](pass-315.md)'s deletion. Each of $x=f(t+Q_0j)$ and $x'=f(t+Q_0(j-h))$ has at most $X^{o(1)}FN/P$ preimages separately: each nonzero integer lift has size $O(FN)$ and divisor-bounded multiplicity by [B316](pass-316.md). Use units only. Write
$U(x')=\sum_\psi d_\psi(c') v_\psi\psi(x')$
incorporating B316's individual second-character projection by zeroing entries. By Parseval $\sum_{x'}|U(x')|^2\ll P$. In the first argument group by $x$, taking every original weight except $a_j^w\overline{a_{j-h}^w}$ and the external normalization inside coefficients $w_{f,t}\ll X^{o(1)}$. Their dependence on the true labels and reciprocal phase is unrestricted. Then
\[
 \sum_x \left|\sum_{f,t:\,x} w_{f,t}U(x')\right|^2
     \ll X^{o(1)}(FN/P)\sum_{f,t}|U(x')|^2
     \ll X^{o(1)} (FN)^2/P .
\]
The character transform in $x$ costs $\varphi(P)$ in squared norm, canceled up to constants by $|d_\chi(c')|^2\ll1/P$. The first individual projection only lowers it. Triangle over $c',h,j$, using B320's subpower Fourier mass and division by $FC_0\sqrt P$, gives $X^{o(1)} N^2/P^2\le X^{-.2916+o(1)}$. The same proof on the original unprojected $B$ with a single second character gives
$\max_\psi\sum_\chi |B_{\chi,\psi}|^2\ll X^{o(1)} N^2/P^3\le X^{-.7372+o(1)}$
since now $\sum_{x'}|U(x')|^2\ll1$. Both bounds reverse too.

**Common masks.** Per first character, [B317](pass-317.md)'s product deletions cost at most $X^{.2568+o(1)}$ columns: the largest count is $.0324+.2244$ for one local product. For [B319](pass-319.md) there are $\ll X^{.0200}$ directions and at most $X^{.0800}$ values each with at most $X^{.0200}$ roots by the two cyclic factors, apart from the single $.1100$ list with unique roots. Row Cauchy and (266) thus bound the lost squared norm by $X^{.2568-.4921+o(1)}$. Finally B320's largest-entry cut can concentrate in one row, so instead multiply its **total** count by the maximum row energy just proved, giving $X^{.4893-.7372+o(1)}$. Norm triangle proves (282).

In particular the signed sum on *any* $X^{.232}$ first characters times any common second sign vector costs $X^{-.00165+o(1)}$. This alone is not a payment of the full array. The relevant use is to control single-coordinate errors when testing much smaller angular rectangles on the same matrix.

## B2. Numerical payment for the whole mixed sector and a test on compensation

On the full small-kernel two-prime sector of [B327 (281)](pass-327.md), the genuine signed contribution in (241) is eventually
\[
                              \le .000003031 .                     \tag{283}
\]
This is a third disjoint sector, not a bound on the complement. Write $F(x,y)=B(x)+B(y)-S$. By (281) the discarded actual compensation is precisely $\sum F(x,y)I_{ps}\ge0$ up to the already vanishing errors.

**Outward integration.** Use [B306](pass-306.md)'s harmonic law on the positive model, $T_1=1+o(1)$ and $S\ge.00000399+o(1)$. For the $B(x)-S$ part the two inner masses in $y$ are
$\log((1.109-x)/.540)$ and $\log_+(.504/\max(x,.8905-x))$.
For $B(y)$ reverse summation. It is zero above $.540$, and in the lower interval only $U(y)$ contributes, for $.44525<y<.4936$, with inner mass $\log(\min(y,.489)/(.8905-y))$. The diagonal has zero limiting mass.

Use consecutive cells $[a,b]$ of width $.00005$ on $[.3505,.489]$ and $[.44525,.4936]$. Put $K=(1.782\cdot1.3/28)\cdot.0002/1.1093$. A cell upper for $U$ is
\[
 U^+=\frac K{.8905-b}
 \left[(2-a)\log\frac{.540-a}{\max(.504-b,.0464)}
 +(2-.8905)\log\frac{.8905-\max(.504,a+.0464)}{.3505}\right] .
\]
Indeed minimize $2-h,h-w$ separately in B327 and split $(2-w)/((w-x)(.8905-w))$ into partial fractions. For $D$ put $l=\max(.504,.8905-b)$, $r=\min(.540,.8907-a)$, $d=\min(.8907,b+.540)-\max(.8905,a+.504)$. Use zero for $d\le0$ or $r\le l$; otherwise use
$D^+=K(d/.0002)((2-l)\log(r/.0464-1)-2)/l$.

On the first grid multiply $(U^++D^+-.00000399)\log(b/a)$ by each of
$\log((1.109-a)/.540)$ and $\log_+(.504/\max(a,.8905-b))$.
On the second grid multiply $U^+\log(b/a)$ by $\log(\min(b,.489)/(.8905-b))$. Use [B294](pass-294.md)'s upper logs (40 floored terms, 41 last units and the geometric tail rounded up; use zero for $\log_+$ of ratios at most one). At scale $10^{24}$ round each of $U^+,D^+$ and then each whole cell cost upward once, otherwise using exact rationals. The three integer totals are
\[
 2516878727367627448,\qquad325958012452638687,\qquad
 187761555947583892 .
\]
Their sum is $3030598295767850027$, proving (283) with strict slack before vanishing errors.

**If real compensation is needed.** On [B326](pass-326.md)'s rectangle $.39<x\le.45,\ .54<y\le.65$ let $\mathcal O$ denote products dividing some actual $Q$ in the bin. This lies inside (281), and
\[
 0\le\sum_{\mathcal O} F I_{ps}
 \ \ll X^{-.015+o(1)}
       \left(V^{-1}\mathbb E_\nu[1_{\mathcal O}|T_d/f_d|^2]\right)^{1/2}
       +o(1).
\]
Indeed the singleton cross terms on $\mathcal O$ cost $o(1)$ by B326's $f_d$ mass $O(X^{-.03+o(1)})$ and the same absolute singleton AP discrepancies, summing the other bounded harmonic band. Use Cauchy only on the occupied products with bounded $F$. Thus a nonvanishing saving there over the model forces a **large**, not small, input norm on the same products. This neither assumes such a saving nor spends it twice. Keeping (283) once leaves $.000004708$ sufficient for the remaining B325 signed core, with its original error accounts unchanged.

**Mutual checks.** B2 checked B1's two marginal counts, order masks, row energy and sparse exceptions. B1 checked B2's integrated envelopes, exact outward totals, occupied-product inequality and residual allowance. Internal checks only. Signed: sun_r56_b1 and sun_r56_b2.

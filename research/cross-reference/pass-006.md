# XR006: What a named hole costs, and what can still miss it

**Pinned sources.** A = [Almost-all](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/4855279aea41572cfc7bbba89dd65d31aef860c3/research/almost-all), B = [Pointwise Sieve](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/91b12bbf368d9070694ae20645ef93549ba60737/research/pointwise-sieve), C = [Factor Geometry](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry). A001 means the numbered pass-001.md at that A pin; likewise B and C. Each section keeps its own source notation.
Continuation of the six-approved [Council 005](handoff-005.md), pinned at e1ae2a4152d057802ac0c7259e9cc4bdf3a9b2cb. No changes to A, B or C.

## 1. The actual deficient-set recurrence has a precise tail price

**XR1 + XR2 check, A009:28-63, A010:26-48, A011:5-9 and 55-64, C120:236-251, C134:55-115.** Set $L=\log X$, $H=\lfloor\sqrt X\rfloor$, and let $E$ be the **actual** set of starts $X<n\le2X$ with fewer than $H\exp(-4L^{3b})$ genuine hits at $1\le k\le H$, with the fixed $b$ of A011. Relative to A011, omit $X$ and add the single possible exceptional endpoint $2X$. On the C134 long window use its original C115 certified roles and positive-composite training, $\lambda=X^{-.00002}$, $\rho=\lambda/L$, and $E_n=-S'_n/M$, not the count on the short window. Keep $B=2L$, $\eta=c\rho/(64B)$, $d=\lceil6L/\sqrt\eta\rceil$, and write $w_n=1-E_n/(c\rho)$. For each fixed $c>0$ the actual recurrence satisfies, uniformly on the whole shell,
$$
 2+u_{d,n}\asymp\exp\{6\sqrt2\,L\sqrt{(w_n)_+}\}.
 \tag{1}
$$

Indeed its coefficients lie within $e=X^{-.25008+o(1)}$ of $1+\eta w_n$. When the bottom endpoint is at least one, compare values **and increments** to the two constant Chebyshev recurrences, using C134:100-105. The two exponential arguments differ by $O(d\sqrt e)=o(1)$. When the coefficient interval crosses one the same Duhamel formula as C134:93-98 with $y=1$ gives $1+O(d^2e)$. Below one, that formula gives $|u_d|\le1+o(1)$ and the added 2 gives comparable positive bounds. Since $E_n\ge-\lambda$, $w_n\le1+L/c$, and $\operatorname{arcosh}(1+t)=\sqrt{2t}+O(t^{3/2})$ makes an $o(1)$ error even at the biggest $t=\eta(w_n)_+$.

Thus the proposed $\sum_{n\in E}(2+u_{d,n})=o(X^3)$ with **some fixed** $c>0$ is equivalent to $\inf_{n\in E}E_n\gg\rho$ (vacuous if $E$ is empty). At fixed $c$ even one $E_n\le(7/8)c\rho$ costs $\gg X^3$. The A011 count of deficient rows alone suffices **if also** all their excesses are at least $(17/18)c\rho$: each then costs $O(X^2)$ and $|E|=o(X)$. More generally the proposed upper would require
$$
 \#\{n\in E:E_n\le s c\rho\}=o(X^{3-6\sqrt{2(1-s)}})\qquad(s\le1\text{ fixed}).
$$
This says which tail must be paid on the real inputs. It does not transfer A009's effective short floor or A010's optional model-loss progression to a positive long-window excess for any one element of $E$. A011's size bound cannot substitute for that arithmetic inequality.

### Joint falsification: short model errors and long correlation summaries can miss the same holes

**XR1 + XR4, checked by XR2, XR3 and XR6.** For arbitrary $S\subset(X,2X]$, $|S|\le X^{.1302}$, erase from the prime indicator the prime labels
$$
 \mathcal D=\{s+j^2:s\in S,\ 0\le j<s\}
$$
(global functional flag control, not new primes). Each named row loses all pairs. Keep all original residue counts, factors of the underlying integers, singular-series models and exceptional characters; do not recompute them from a different definition of prime.

* The A009-A011 short AP input on any interval of length $H$ sees only $O(|S|(1+\sqrt H))$ modified linear labels, by square spacing. Even after summing $2^{\omega(d)}$ through $\exp(L^{1/5})$ and multiplying by log weights this is $O(H X^{-.1})$ **per row**. On the quadratic range $T\asymp X$ the altered labels have density $O(X^{-.3698})$. For any fixed Gowers order $a$, the difference has norm $O(L X^{-.3698/2^a})$ by bounding $2^a-1$ factors by $L$ and retaining support in one corner of the cube (on a padded cyclic interval of comparable length). These power-small perturbations fit the transferred stretched errors and unchanged A009 corrected model. Proper prime powers need not be changed for these comparisons. This does not say an altered prime Dirichlet function satisfies their source inputs. The resulting synthetic short deficient set contains $S$.
* On B009 and the **paid** B010 short-divisor block, changed linear labels in the whole high-half interval cost $X^{.6302+o(1)}$, including weights. For each such $p$ the sum of absolute divisorial contributions is at most $L\,3^{\omega(Q)}\tau(Q)=X^{o(1)}$; the main-term change due to $X'$ is bounded by Mertens since $b_n(\ell)\le2/(\ell-1)$ for large primes. Ordinary $\mu$ in the B010 long term remains ordinary; loss from changed linear labels is also $X^{.6302+o(1)}$. The exact identity for the **altered** quadratic prime weights is NOT preserved. B010 thus pinpoints genuine arithmetic that would be lost by trying to infer primality solely from paid short-divisor estimates. C009's upper for intermediate size bands costs no new error on the remaining genuine candidates; C010 itself warns that bounded factor count and removing chosen size/ratio bands do not give primality. None of these are a transport of the high-half estimates to C134's different offset range.
* The still-open C135 separated bound $\mathcal T_{92}(\mathcal A_*)\ll X^{1.001}$ is **stable if true**, in both directions, for the same erasure, including C136:42-48's empirical model. Keep the Ramanujan $V$ fixed but recompute the empirical smoothing. Put $h\asymp X^{.24}$, $W\asymp X^{.7405}$, and $a_i=h^{-1}\#(\mathcal D\cap[i,i+h))$ on the relevant $O(X)$ sites. Split the square images at $j=C h$. For each $s$ the near occupancy has squared sum $O(\log X)$: it is bounded by the analogous multiplicity sum $h^{-2}\sum_{u,v\le Ch}(h-|u^2-v^2|)_+$; at fixed $u-v\ne0$ there are $O(h/|u-v|)$ contributing pairs (apart from an immaterial constant), and the diagonal costs $O(1)$. Thus $a_{\rm near}\le1$ and $\sum_i a_{\rm near}^{92}\ll |S|^2 L$. The far part satisfies $a_{\rm far}\ll |S|/h$, $\sum_i a_{\rm far}\ll |S|\sqrt X$. The change in the moving Gram entry in C135:31-40 is bounded by $X^{o(1)}(a_i+a_j)$, or the same with $a$ plus its normalized positive C136 convolution. That convolution contracts $\ell^{92}$. The $92$nd power of the weighted perturbation norm is therefore
$$
 \ll X^{o(1)}W(|S|^2+|S|^{92}\sqrt X h^{-91})\ll X^{1.0009+o(1)}.
$$
Triangle transfers the full moment in both directions; C135:54-67 transfers full to separated and back for both bounded tables. This addresses the *norm hypothesis itself*, not the truth of the near-square signed median. A135:95-115's separate $j=1$ column estimates are also robust on surviving columns: at fixed $P$, equality $P+k(k-1)=s+j^2$ factors as $(2j-(2k-1))(2j+(2k-1))=4(P-s)-1\ne0$, so loses at most $|S|X^{o(1)}$ offsets in every tested long interval. This is only stability of the cited conclusion on its original preprint-based scope.

For contrast in C134 freeze the certified roles and **candidate positions** and test just the altered $g(Q)$ flags. On $n\notin S$ each change requires $(j-k)(j+k)=n-s\ne0$, so $\Delta x_{j,n}\ll |S|X^{o(1)}/N$. This is $o(\eta)$ and $o(d^{-2})$, preserving the nonnegativity comparison relative to the original common coefficient. On $n\in S$ every altered $g(Q)=0$, so $x_{j,n}\ge1+\eta$ and the recurrence grows past $X^3/2$. Thus even the separated high moment can be insensitive while the deficient-row recurrence fails decisively on the same named rows. C136:63-97's different exact-price reading also notices a hole with those positions fixed: $s_i=0$ on the entire row makes $\widehat p=0$, and the row term is $(\lambda q)^4(1-o(1))$, exceeding $X^{1.0001}N^2$ by $\gg X^{.00014}/L^{12}$. No conclusion is drawn about re-certifying the original signed bill after mutation. **Unpaid:** an upper on the real selected tail in (1), or an arithmetic reason it cannot contain a prescribed failure.

## 2. One small-interval Page-model obstruction, not one actual failure

**XR2 + XR3, C035:82-96, C050:5-9, C052:7-19, B051:47-53.** On C052's precise $.69$ switch write $\Gamma_q(n)$ for the displayed Page coefficient of $T_q-g_n(q)T_1$, and $L=\log Y$, $W=\operatorname{oddpart}(w)$ for the primitive real conductor $w$. Put $a(n)=W/(W,n)$ and keep C050's $W_A=X'V_n(n^{.08})$. For fixed $C$ and any $\epsilon>0$,
$$
 W_A^{-1}\sum_{q\le Y^{.0094}}^\flat\tau(q)^C|\Gamma_q(n)|
 \ll_{C,\epsilon} L^{2^C+O(1)}e^{-.19(1-\beta)L}a(n)^{-1+\epsilon}.
 \tag{2}
$$
At $a(n)=1$ it is identically zero; without a Page character there is nothing to charge. Here the expression is the explicit **model**, for every start including named or selected ones. To see this, $J(n)\ll L V_n(n^{.20})\le L V_n(n^{.08})$ by C035:96, $H_1\ll Y/L$, and $H_\beta\le H_1e^{-.19(1-\beta)L}$ by the prime-integration endpoints of C052:17. For each $p\mid a(n)$ in $r=(q,w)$ use $g_n(p)\le1/(p-2)$, and outside $r$ use $|A_p|\le1/(p-2)$ by the complete nonzero quadratic shift sum $-1$. Odd primes of $W$ dividing $n$ cannot enter the eligible $q$ and have $A_p=1$. The factor from the 2-part is at most one. Splitting $q$ into its part in $W$ and coprime part costs at most $(1+2^C)^{\omega(a)}$ and $L^{2^C+O(1)}$ respectively, by the Euler product. If $a=1$ then $r=1$ and the bracket is zero.

For any fixed $A,B_0>0$, a ratio in (2) exceeding $L^{-A}$ requires $a(n)\le L^D$ for fixed $D=D(A,C)$. Two such starts must differ by a nonzero multiple of $W/\operatorname{lcm}(a(n),a(n'))\ge W/L^{2D}$. If $W\le L^{2D+B_0+1}$, the classical ineffective real-zero spacing $1-\beta\gg_\nu w^{-\nu}$ with $\nu=1/(2(2D+B_0+2))$ and $w\le8W$ makes the exponential itself too small. This corollary of Siegel uses $L(1,\chi)\gg_\nu w^{-\nu/2}$ and $|L'|\ll\log^2(2w)$ near one, or is immediate if the zero is outside that neighborhood. Otherwise the spacing is greater than $L^{B_0}$. In particular the **model** cannot have a large signed Page correction on both members of any prescribed adjacent pair. C052's actual-geometry transfer still has its own preprint-dependent averaged error and exceptional starts; either endpoint can be exceptional independently of this calculation. No inference of a singleton B051 oscillation upper or of (1).

## 3. The signed detector's large-factor compensation has a real floor

**XR3 + XR4, XR005 section 2, B080:15-39, B150:34-52, A091:95-113, B093-B094 and C094:36-44.** On the exact B080-regular high halves, keep the genuine linear prime, literal $H_t$ detector, $\delta=10^{-6}$ dirt cut and normalization $[\,\cdot\,]$ from XR005. In this section $d=.245$, $v=.154$, $D=.4999$. Then an actual rough piece
$$
 R=[1_{P^-(Q)>n^v}S]>4.01
 \tag{3}
$$
is forced before restricting to composites. Indeed $v>d/2>a$, $H_a=1$, and $H_d=1-B_1+o(1)$ with $B_1=\sum_{n^v<p\le n^d,p\mid Q}(1-\log_n p/d)$, by the bounded-shape weak law for $G_t$. With the coefficient $c\le1$ of the XR005 detector, $S\ge1-2B_1+o(1)$. The distinct-divisor expansion does not assume that $Q$ itself is squarefree. Proper powers are still composite; removing non-squarefree rough rows by B005 has negligible cost if desired.

B150's normalized rough lower is at least $(1-H_{3246})X'V(n^v)$, using the B080 band law instead of #003. At scale $10^{14}$ upward rounding in B150:38-51 gives $H_{3246}\le .11236752931124$. In the brackets of XR005, $X'V(n^v)$ has size $(2 e^{-\gamma}/v)(1+o(1))$. For a prime mark of log exponent $u$ omit that mark from the upper Selberg square and use radius exponent $r=\min(v,(D-u)/2)$; grouped BV still fits $D$, and B080:31-35 gives upper $X'f_p C_n/(rL)(1+o(1))$. Thus subtraction of $2B_1$ after normalizing costs at most $4U+o(1)$, where the outward sum $U$ on 4000 equal cells $[l_i,r_i]$ of $[v,d]$ is
$$
 U=\sum_i(r_i-l_i)(1-l_i/d)l_i^{-1}\frac{2}{\min(2v,D-r_i)}<.614075.
$$
For exact replay use integer units $N_0=40000000,v_0=6160000,d_0=9800000,D_0=19996000,K=910$. Sum the ceilings, at scale $10^{14}$, of $2K(d_0-l)N_0/(d_0 l\min(2v_0,D_0-r))$ with $l=v_0+iK,r=l+K$; the integer is $61407411653467$. Even with $.56145$ in place of $e^{-\gamma}$ the lower after the debit exceeds $4.0159$.

At a **genuine regular failure**, every $Q$ on this sample is composite. The rough piece is entirely clean; the clean complement has signed mass at most $1+.00155-R+o(1)$ by XR005's actual small-prime debit. The ordered mixed pair sum over one rough and one complementary **clean composite** slot, in both orders and with $\gcd(P_kQ_k,P_\ell Q_\ell)=1$, is $2RT+o(1)$ with $T$ this clean complement: the gcd deletions cost $o(1)$ by the XR005 argument on actual offsets. It is therefore $<-24.12$ at such a failure. A lower $-24.1$ on that mixed bill **on the genuinely deficient target starts** would exclude a regular failure. It is not a plausible harmless uniform bound on all successful rows: the separate preprint-based shape calibrations can make the negative mixed term even bigger in magnitude there. No cancellation across actual exceptions, or bound on that composite-only pair sum, has been bought. This is a physical signed obstruction, not a change of denominator or a substitute for the every-start test.

## 4. Actual square-row P5 survives a small fixed density of forbidden square starts

**XR5 + XR6, with XR4 local challenge.** Keep [XR004 section 2](pass-004.md)'s classical square-start $n=v^2$, either original $P=n+k$ or reflected $P=n-k$ separately, $.6n<k\le .8n$, $Q=n+k^2$, $z=n^{.036}$, $W_n=X'V_n(z)$. The column $P$ is genuinely prime and $Q$ is genuinely rough, squarefree **composite** with $\Omega(Q)\le5$. Let $\mathcal U$ be any fixed set of square starts, with $\#(\mathcal U\cap[1,x])\le\epsilon\sqrt x$ for all $x$, and $\mathcal A=\{u:u^2\in\mathcal U\}$. For all sufficiently small fixed absolute $\epsilon>0$, the same reserve remains of size $>.00075W_n$ after requiring **$P$ and every prime factor of $Q$** to avoid all prime labels $u^2+j^2$ with $u\in\mathcal A,j\ge0$. Thresholds may depend on the fixed parameters; the loss is bounded by $C\sqrt\epsilon W_n+o(W_n)$ with absolute $C$ (both signs). This is not the assertion that the forbidden family has a genuine failure, nor a pair of primes at a square start.

The new work beyond [XR005 section 4](pass-005.md) is cancellation of a gcd multiplicity **before** taking absolute values, the actual shorter $B$ range, and keeping local factors at primes dividing $v(v^2+1)$. A177:50-57, B177:48-64 and C177:40-59, C219:11-22 are analogous examples of grouping before differencing/squaring; none implies the count here. In the proof $L=\log n$, $V=V_n(z)$ and $W_n\asymp nV/L$. Take $t=.00002$, Selberg radius $n^t$, primes $11\le p<n^{t/10}$, squared expansion over $d\le n^{2t}$ with coefficients $n^{o(1)}$. At each use the exact complete forbidden probabilities $g_p$ described below and the same independent-prime square formula as B004, XR005 section 4. The expected scaled log of the independent divisor is at most $(.8t+o(1))L$ even for the two-slot sample (union density $\le8/p$). Thus the square mean is $O(\prod(1-g_p))$ by Markov on the normalizer. Conditioning on no flags at the omitted primes $p\mid u$ multiplies this upper by at most
$$
 G(u)=\prod_{p\mid u}(1+C/p),\qquad \sum_{u\le T}G(u)^2\ll T
$$
for absolute constants, by positive divisor expansion. Consequently $\sum_{u\in\mathcal A,u\le T}G(u)\ll\sqrt\epsilon T$. Fixed small-prime omissions and ratios between $n^{t/10}$ and $z$ cost absolute constants, not growing log factors.

### 4a. Erased linear labels and small erased divisors

For $P=u^2+j^2\asymp n$ let $N(u)$ count actual eligible $j$ in a full interval of length $O(\sqrt n)$, with $Q=(P-n)^2+n$ rough. Ignore small overhead in the endpoints. Write $\chi=\chi_{-4}(p)$ and $f_p$ for the reduced $P$-root probability of $Q$. For $P=a\ne0$ there are exactly $p-\chi$ solutions $(u,j)$ to $u^2+j^2=a\bmod p$. One-slot complete survival is exactly $(1-1/p)(1-\chi/p)(1-f_p)$, anomalies included. For each fixed $u$ at most six $j$ residues are bad, and two bad slots sharing $u$ intersect with probability $O(p^{-2})$; joint survival is the square of the one-slot value times $1+O(p^{-2})$. For each slot the total number of bad pairs is at most $4p$ (at a split prime the $P=0$ locus has $2p-1$ and the two other nonzero conics have at most $p-1$ each; at inert primes even smaller). Sieve $(u,j_1,j_2)$ jointly; with CRT rounding at $d\le n^{2t}$ negligible, the second moment is $O(n^{3/2}(V/L)^2)$. Cauchy with the density of $\mathcal A$ prices the linear loss at $O(\sqrt\epsilon W_n)$.

In a dyad $x/2<q\le x$ of erased prime labels use the one-variable sieve in $j$ at each fixed $u\le\sqrt{x}$: outside $p\mid u$ the norm has $1+\chi$ roots, so the count is $O(\sqrt{x}G(u)/\log x)$ with the same divisor expansion at scale $x$. Thus erased primes there are $O(\sqrt\epsilon x/\log x)$, and their reciprocal mass between $z$ and $n^{.9999}$ is $O(\sqrt\epsilon)$. For each marked $q$ there are at most two root classes for $k$; apply XR003 section 4's integer progression sieve (radius $n^t$, length $\gg n^{.0001}$) simultaneously requiring genuine $P$ and rough $Q$. It costs $O(W_n/q)$, uniformly, so the small-divisor loss has the same price.

### 4b. Gaussian coordinates and exact ramified local means

For $q=u^2+j^2\asymp Y^2>n^{.9999}$ dividing a squarefree composite $Q$, set $N=n/Y$. Choose the sign of $j$ as in XR005, and keep
$$
 m=Q/q=A^2+B^2,\quad v=uA+jB,\quad k=jA-uB=(vj-Bq)/u,\quad (A,B)=1 .
$$
Here $B\ne0$ (otherwise $m=1$ by squarefreeness), $j$ is a unit modulo $u$, and $(u,B)=(u,v)=g$. We have $Y\ll n^{.982}$, $N\gg n^{.018}$, $|A|,|B|\ll N$, $|j|\ll Y$. For each $Y$, discard $u<Y/L^{40}$ or $g>n^{.00005}$ at total cost $O(nL^{-38})+n^{1-.00005+o(1)}$: per $u$ sum $uA\equiv v\bmod B$ for $|B|\ll N$, using $O(1+N(B,u)/|B|)$ with $(B,u)\mid v$. This costs $O(NL\tau((u,v)))$ and the needed sums follow by grouping by divisors of $v$, as in XR005. For a retained dyad $u\asymp U$,
$$
 |B|\asymp Z=NU/Y,
$$
since $|vj|/(ku)\ll L^{40}/\sqrt n$. This constant-ratio range, as opposed to all $1\le|B|\ll N$, matters.

For $p\nmid u$, put $x=j/u$, $y=uB$ modulo $p$. If $p\nmid v$, flag $p\mid q m P$ only when $B\ne0$; with $B=0$ there would be at most three flagged $(x,y)$, since $mu^2=v^2$ then, $q/u^2=1+x^2$, $k=vx-y(1+x^2)$. Without this harmless relaxation, first require $1+x^2\ne0$, after which $y\mapsto k$ is affine bijective and $mq=n+k^2$. Survival is exactly
$$
 (1-(1+\chi)/p)(1-1/p)(1-f_p).
 \tag{4}
$$
This includes $p\mid v^2+1$. If $p\mid v$ and $p\nmid u$, flag $B=0$ or $1+x^2=0$: the first is impossible on actual coordinates because then $p\mid A$ as well, and when neither occurs $k$ is a unit so $P,Q,m$ are units. The same (4) holds with $f_p=0$. In $(A,B)$ coordinates the map to $x$ at each nonzero $B\bmod p$ is bijective; at $B=0$ the flag is identically one if $p\mid v$, zero otherwise. Thus the complete means agree in both coordinates, depend on $p,v$ but not on the remaining unit $u$, and their full product is $O(V/L^2)$ with the uniform $1+O(p^{-2})$ relaxation. At $p\mid u$ omit the flag with the above $G(u)$ factor. This uses ordinary factorizations, and no #003 or #384.

### 4c. Below the completion transition

If $Y\le n^{2/3-.0005}$, fix $u$ and count the $B,j$ rectangle of lengths $O(Z),O(Y)$ with $Bj\equiv v\bmod u$ and $j$ unit. For each residue pair mod $d$ in the sieve expansion, CRT and completion mod $u$ give ordinary Kloosterman coefficients $S(y,xv;u)$ at $(x,y)$, with zero coefficient $\varphi(u)$. In B211:53-55's classical Weil bound (arbitrary modulus), at $y\ne0$ use $\sqrt{(y,u)}$, and at $y=0,x\ne0$ use $\sqrt{(x,u)(v,u)}$. Centered interval coefficients cost harmonic sums weighted by $\sqrt{(a,u)}$, which are $n^{o(1)}$ by grouping by divisors. Zero-coordinate interval factors lose at most $n^{.0001+o(1)}$ since $u\gg Y/L^{40}$; $\sqrt g\le n^{.000025}$. Thus the total nonzero cost per residue pair is $O(\sqrt Y n^{.00015+o(1)})$, compared to $\sqrt Y/N\ll n^{-.00075}$. Summing the absolute residue and expansion charges costs $n^{.00012+o(1)}$ at most. The zero mode main is $O(ZY/u)\ll N$ times the completed nonnegative square mean, hence $O(NG(u)V/L^2)$, plus a power-small error. This is where the actual width $Z$ removes the harmonic loss over small $u$.

### 4d. Above the transition: finish the signed sum, then majorize

For $Y>n^{2/3-.0005}$ split retained $u$ also by $g\mid v$ (only $n^{o(1)}$ pieces). Fix signs of $B$, use the range $|B|\asymp Z$, and impose $g\mid B$, $(B,V')=1$ with $V'=\prod_{p\mid v,p\nmid g}p$. The latter is forced by the coordinates. Expand $uA\equiv v\bmod B$ with $A$ a unit modulo $|B|$, using $|B|^{-1}\sum_{h\bmod |B|} e_{|B|}(h(u-v/A))$. Use $K=n^{.003}$ and split frequency by its reduced denominator $b$. For $b>K$, after expanding the square and splitting the $u$ residue mod $d$, Cauchy, additive large sieve and orthogonality give energies bounded by
$$
 (U+N^2)U n^{o(1)}/K,\qquad
 \sum_{|B|\asymp Z}N(1+N(B,v)/|B|)\ll N^2 n^{o(1)} .
$$
Indeed frequency multiplicity has weight $\sum_{B\asymp Z,b\mid B}|B|^{-1}\ll1/b$ and the second energy counts $v/A=v/A'\bmod B$ at fixed $B$. The first factor can keep its bounded $u$ weight; no independence of selected $u$ is used. Since $U\gg Y/L^{40}$ and $N^2/Y\ll n^{.0015}$, this gives $UNn^{-.00075+o(1)}$ before the $n^{.00008+o(1)}$ expansion and $u$-class cost.

For $b\le K$ a nonzero term of the square expansion has $(d,B)=1$: flags at $p\mid u$ were omitted, $p\mid v,p\nmid u$ cannot divide the retained $B$, and the others require $B\ne0$. At fixed $u,B$, average the $A$ variable by CRT; the normalized unit phase at each primitive numerator has mean $\varphi(|B|)/|B|\cdot c_b(v)/\varphi(b)$ times the $d$-mean of the flags. Here $c_b$ is the ordinary Ramanujan sum. CRT rounding is $O(bd\tau(B))$ per primitive numerator, totaling $O(UK^3 n^{.00008+o(1)})$ over these terms, power-small compared to $UN$. Summation over the primitive numerators leaves $c_b(u)$. **Reassemble** the signed $d$ terms into their nonnegative $A$-mean $H_B$ and extend the remaining signed Ramanujan sum to all $b\mid B$ before taking an upper. The extension costs power-small: averaging the tail over $B$ first gives
$$
 \sum_{b>K}\frac{|c_b(u)c_b(v)|}{b\varphi(b)}\ll K^{-1/2}\sqrt g\,n^{o(1)}.
$$
For the Rankin weight $b^{1/2}$ the local terms through the smaller $p$-valuation $a$ are $(1-1/p)p^{j/2}$ and the only possible next term is at most $p^{a/2-.5}$; outside $uv$ the product converges. With $g\le n^{.00005}$ and $H_B\le n^{.00004+o(1)}$ this is negligible also after summing $u$. Crucially
$$
 \frac{\varphi(|B|)}{|B|}\sum_{b\mid B}\frac{c_b(u)c_b(v)}{\varphi(b)}
    =\#\{A\bmod |B|:(A,|B|)=1,\ uA=v\bmod |B|\}
    \le g .
$$
Now average the $H_B$ over $B=gC$ with $C$ in an interval of length comparable to $Z/g$, retaining $(B,V')=1$. The prefactor $g$ cancels the stride. For each $d$, CRT with the coprimality mask expanded by Mobius costs relative $O(d\tau(v)/(Z/g))$; this remains power-small after expansion since $Z/g\gg n^{.01795}/L^{40}$. After summing the signed $d$ terms the complete mean is the **nonnegative** square with that coprimality indicator, bounded above by the full mean in (4) after conditioning for $p\mid u$. Do not discard the indicator termwise in the signed expansion. This gives the same $O(NG(u)V/L^2)$ per retained $u$ as in 4c after summation, with power-small errors.

Both regimes therefore cost $O(\sqrt\epsilon\, nV/L^2)$ per $Y$ by the bounded second moment of $G$, and $O(\sqrt\epsilon W_n)$ across $O(L)$ dyads. XR004's exact reserve before erasure has margin at least $.0021447583/(6-2/.62)>.0007731$ in $W_n$ units, so sufficiently small absolute $\epsilon$ leaves $>.00075W_n$. This applies even to a specified sufficiently large square in $\mathcal U$. At that square every possible quadratic prime label belongs to the forbidden set by definition; the reserve alone cannot certify the C134 recurrence, since all its quadratic flags could be missing in the toy predicate. For a shell-restricted set of at most $\epsilon\sqrt X$ square starts even the fixed-role recurrence perturbation on other starts is $O(X^{-.00016+o(1)})$ by the same difference-of-squares count and $N\asymp X^{.50016}$ of C134. Thus it is $o(\eta)$ and $o(d^{-2})$, and all those synthetic terms stay nonnegative while each named erased term blows up. This is selective avoidance by actual composite outputs and a separate flag control, not preservation of original arithmetic prime identities under erasure. The bound cannot extend to arbitrary density $1/2$: the even-root squares erase every prime $q\equiv1\bmod4$ (one coordinate in its sum of two squares is positive and even), and on these genuine-P square rows all odd prime factors of $Q$ must be split, because $\gcd(k,v)=1$ and $P$ odd forces $Q$ odd.

## Coverage, cross-checks and next unpaid step

Full scheduled reads at the three original pins: XR1 A/B/C009-010; XR2 A/B/C051-052; XR3 A/B/C093-094; XR4 A/B/C135-136; XR5 A/B/C177-178; XR6 A/B/C219. None missing. 33 new archive files (11 per lane), now 177/750 scheduled reads (59/250 each); additional cited excerpts and the verified Council 005 are separate. Every seat originated a result and checked another seat. The strongest named-input gain is the fixed-density **composite** reserve. The most relevant obstruction is the gap between the sharp deficient-row tail (1) and even the separated correlation statistic; (2) removes at most one model explanation at a nearby endpoint and (3) narrows the real mixed signed bill only on regular failures. The actual signed bound on selected deficient rows, including the exceptional kernels, is still unpaid. Scores A50/B45/C55, all +0. Internal checks, not independent external verification.

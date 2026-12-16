# A190: The remaining conductor slice and long-period prime-product means

## A1. A single near-one zero must survive on a long physical cofactor

Write $L=\log Y$, $l=\log L$, $V=Y^{.012}$. Suppose [Council 185](handoff-185.md)'s **classical A1 slice** fails to give $\sum_D\mathcal T_D^4=o(L)$. Then along a sequence there are constants $C,\kappa>0$, a primitive $\chi$ of $Y^{.003}<c\le Y^{.006}$ with $P^+(c)>\exp(\kappa L/\log l)$, and a zero $\beta+i\gamma$ of $L(s,\chi)$ with
$$
  L(1-\beta)\le C\log l,\qquad c\exp(L^{.01})<|\gamma|<12V.            \tag{1a}
$$
The following **one** matrix on the original grid then has $\sum_D\mathcal T_D^4\gg L/l^C$:
$$
 \boxed{\displaystyle \overline{\chi(n)}n^{i\gamma}
                      \prod_{p\mid n}(1-p^{iu/L}),\qquad n=P/e,\quad |u|\le l^C.} \tag{1}
$$
Use zero off these restrictions:

* $P$ is squarefree, prime to $c$, $P^-(P)\ge Z$ from [A188](pass-188.md), and $P/Y$ lies in a single interval inside $[1.1,1.8]$.
* List the prime divisors of $P$ at least $Y^{.042}$ in increasing order. A **fixed** subset of their positions determines $e$ by multiplication (empty allowed; missing positions fail). Use one lower cutoff on the marked primes and one interval for $\log_Y e$.
* Some $m\mid P$ has $e\mid m$ and $m_*e^{-U}<m\le R_1$ in A188's notation. Hence $n\gg Y^{2/3}$; no wave confined solely to the marked primes is admitted.

This implication does not assert such zeros exist or that their mere existence obstructs the trace.

### Localize even a solitary remaining prime

First remove [A186](pass-186.md)'s smooth conductors. Smooth the two endpoints as in A188, with fixed $J=1$, **before** height restriction. On these averaged intervals delete $|t|\le c\exp(3L^{.01}/2)$ by [A183](pass-183.md)'s low-height version: $Q_1^3 c\exp(3L^{.01}/2)\le cY\exp(-L^{.01})$. Then [A187](pass-187.md) through [A189](pass-189.md) still apply: after endpoint smoothing their proofs need only [A181 (1a)](pass-181.md)'s absolute height bound and the resulting supremum estimate, both valid on a restricted height set.

For any fixed $A>0$, up to $O_A(l^{-A})$ in A189's **integrated scalar mass** $\sum_\chi L\int|D_{d-k}(\chi,-t)|dt$, it suffices to keep
$$
  L(1-\beta)\le C_A\log l,\qquad |L(t-\gamma)|\le l^{C_A}
$$
for some zero of that same character. Here are details. In each [A177](pass-177.md) box use [A176](pass-176.md)'s moment $m_i=b_0/a_i$ with $b_0=\sum a_i>.654$, and $H=.0245$. Repeated slots and explicit-formula errors already save powers; the geometric bin estimate saves arbitrary powers of $l$ beyond $j=C'\log l$ by taking $C'$ sufficiently large, since $a_im_i-2.5H>.59$. For smaller bins A176 counts at most $l^{O(C')}$ zeros in total. For two or more slots $m_i\ge1+.04/1.05$. For each zero the tail of its kernel in $L^{m_i}(dt)$ beyond $|L(t-\gamma)|>R$ costs $O(L^{-1/m_i} R^{1/m_i-1})$ by the first kernel bound there. Sum by Minkowski, then use Holder with the other slots. Take $R=l^{C_A}$ sufficiently large after $C'$.

For a **single ordinary prime** remaining, choose its exponent weight smooth, supported in $[.656,1.02]$, one on $[.66,1.005]$, with fixed derivatives. This is exact before height truncation since $j\asymp Y/e$ and $e\le R_1$ there: the original prime floor and upper cutoff are inactive. Use this choice from the outset of the common-height representation. In the small bins the same zero integral in A176 now costs $O((1+j_0)^2(1+|L(t-\gamma)|)^{-2})$ by two integrations by parts, with $j_0$ the zero bin, not the prime. Thus even the $m_i=1$ tail gains $R^{-1}$ up to the indicated factors. This proves the localization. Choose $A$ after all fixed losses in A189's positive majorant and Fourier mass; the discarded part is negligible in aggregate norm.

### Keep the unmarked twist at that very zero

Use [A183 (1c)](pass-183.md) on A189's multiplier. Its omitted layer has negligible normalized Hilbert-Schmidt cost by the same injectivity and divisor moments, taking the norm at fixed $t$ first. We retain $s\psi(s)s^{it}1_{|t|<2\pi sV}$, $s=P/Y$, which gives (1a) by localization. In A189 extract each set of marked positions separately. **Before** Fourier inversion insert the last support test above for each such set, since otherwise its entire $m$ sum is zero. There are boundedly many sets. On $(P,c)=1$ the phases now give, up to a constant of modulus one,
$$
 \overline{\chi(n)} n^{i\gamma}\prod_{p\mid n}(1-p^{iu/L})
     \ s^{iw/L} \exp(i(u-w)\log_Y e)\prod_{p\mid e}\xi(p),
 \qquad w=L(t-\gamma).
$$
Indeed the marked characters cancel and $s^{it}e^{-it\log e}=Y^{-it}n^{it}$. The factors in $s$ including the sinc cutoff and in $\log_Y e$ have variation $O(l^C)$ on fixed compact intervals. The inward monotone prime floor can likewise be written as a mixture of thresholds (the upper cutoff is inactive); different thresholds on the selected positions may instead be avoided by replacing that floor by its sharp one. The latter costs arbitrary required log accuracy: hosts with a prime in the relative transition $L^{-M}$ have count $O(YL^{-M})$ by summing multiples, so use Cauchy and divisor moments as in A181, choosing $M$ sufficiently large. Thus one common lower cutoff suffices. Integrate interval indicators by bounded variation. All absolute weights still sum to $O(l^C)$. The fourth-norm triangle inequality now proves (1), not an upper bound for it. Neither #003 nor #384 was used.

## A2. A classical long-period deletion for the true semiprime means

Use [A188](pass-188.md)'s triple packet at every actual $x$. Mark **only the least prime** $V_*<p\le U=(20B)^{1/3}$. Put
$$
 H_p(v)=1_{\{v=qr,\ p<q<r\le T,\ q,r\ \mathrm{prime}\}},\qquad
 I_p=(B/(20p),20B/p).
$$
For each $p$ choose $1\le d_p\le X^{.072}$, subject to $[d_p,d_{p'}]\le X^{.072}$ for all pairs. This permits independent periods through $X^{.036}$ or any common period through $X^{.072}$. Let $b_{p,a}$ be the exact mean of $H_p$ on $I_p\cap(a+d_p\mathbb Z)$. With
$$
 C(n)=2\log n\sum_{\substack{V_*<p\le U\\p\mid n}} b_{p,(n/p)\bmod d_p},
 \qquad F_3(n)=2\log n\sum_{\substack{V_*<p\le U\\p\mid n}} H_p(n/p),
$$
we obtain **classically**
$$
 \boxed{Q_G(C)\ll X^{-.00039}/M,\qquad
        Q_G(F_3)=Q_G(F_3-C)+O(X^{-.00018}/M).}                        \tag{2}
$$
No #384 or #003 is used. The original $Q_G(F_3)\ll X^{-.0001}/M$ remains open, equivalently on the separate within-cell fluctuations $H_p-b_{p,a}$ combined in the same packet.

### A longer joint modulus by sampling two different ways

Extend [A189 (2)](pass-189.md) for these marked primes to **every** $s=s_{pp'}\le X^{.072}$. Indeed $pp's\le U^2X^{.072}<X^{.526}$ for large $X$. Use its $P,S,R'=PS,F,N$ and low range $R'\le X^{.435}$ unchanged. Above that low range consider first $P\le X^{.400}$. At a fixed shift, pair and detector frequency, Poisson gives the factor $B/(\ell\sqrt F)$ times a sum of $O(N)$ frequencies $k$ with bounded coefficients and twists $\alpha_{h,t}$ of A189. The coefficients are independent of $t$: one may use the exact integrals bounded by [A172](pass-172.md), dropping nonstationary tails. Average absolute values over $t\bmod s$. By Cauchy and orthogonality, grouping $k$ by residues modulo $s$ costs at most
$$
              X^{o(1)}\sqrt{N(1+N/S)} .
$$
Restoring all factors and absolute detector mass, the price including the shift enlargement is at most
$$
 X^{.00001+o(1)}\sqrt{(R'/B)(1+FP/B)}\ll X^{-.0564}
$$
since $R'\le X^{.472}$ and $FP/B\le X^{.095}$.

For $P>X^{.400}$, $N/S\gg X^{.040}$. Use A189's disjoint rectangles with $H_0=1/2$ if $R'\le X^{.515}$: distinct integer shifts are automatically separated, so no inverse deletion is needed. Its three final prices without the $H_0$ saving have exponents at most $-.05625,-.05811,-.0575+.25\epsilon$ before the shift enlargement. If $R'>X^{.515}$ then $N/S\gg X^{.083}$, so $H_0=X^{.0249}$ gives the same estimate as there; excluded pairs cost $\ll X^{-.058+o(1)}$. This proves the extension. Take $s=[d_p,d_{p'}]$: knowing the shift and $n\bmod s$ fixes both complementary labels since all marked primes exceed $s$. Equal marked primes are impossible off the diagonal in this shift range. Freezing and discarding the diagonal and tails as in A188 yields $|Q_{A_M}(C)|\ll X^{-.0004}/M$.

### Pay coherent aliases instead of assuming them absent

Write $\widehat b_p(k)=d_p^{-1}\sum_{a\bmod d_p}b_{p,a} e(-ka/d_p)$. In A188's Poisson formula the frequency $k/(p d_p)$ has coefficient $\widehat b_p(k)/p$ besides the common smooth and log factors. All $|k|\ll pd_p T_0/B$ and $k\ne0$. Distinct rational frequencies are separated by $(U X^{.072})^{-2}$, enough for repeated integrations by parts since $B/(U X^{.072})^2\gg X^{.082}$ and $T_0/Y\le X^{.03+o(1)}$.

For $p\nmid k$ the reduced denominator determines $p$. Parseval gives $\sum_{k\bmod d_p}|\widehat b_p(k)|^2\le1$, so these frequencies cost
$$
          \ll X^{o(1)}\sum_p p^{-2}(1+pT_0/B)\ll X^{-.025+o(1)}
$$
in $Q_1$. Unlike A188 there may now be many $k=pj$. For such a term let $s$ be the reduced denominator of $j/d_p$. We claim
$$
                  |\widehat b_p(pj)|\ll X^{o(1)}s^{-1/2}.             \tag{2a}
$$
Indeed with $V=B/p$ the coefficient is
$$
     |I_p|^{-1}\sum_{v\in I_p}H_p(v)e(-pjv/d_p)+O(d_p/V),
$$
by rounding the class sizes. The phase has denominator $s$ since $p>d_p$. On dyads $q\asymp Q,r\asymp R$, $QR\asymp V$, both lengths exceed $s$ with a power margin. Complete the allowed interval of $r$ for each $q$ on a common cyclic grid of size $\asymp R$ longer than that dyad. In signed frequency representatives the normalized coefficients are $O(1/(1+|l|))$ by the geometric sum. At each frequency $l$ the remaining bilinear sum with phase $e(aqr/s)$, $(a,s)=1$, and separate bounded weights costs $O(QR/\sqrt s)$ before this coefficient decay. In fact Cauchy in $q$ and extension to complete periods give squared bound $O(Q(Q/s+1)s R(1+R/s))$ by orthogonality. This proves (2a) after harmonic summation and covers the sharp product and ordering tests.

At fixed $p$, each $s\mid d_p$ occurs for $O(sT_0/B)$ nonzero frequencies since $|j/d_p|\ll T_0/B$. Their squared price before the $1/p$ multiplier is therefore $\ll X^{o(1)}T_0/B$ by (2a). Use the triangle inequality in norm over $p$ with $\sum 1/p\ll\log X$, not separation across equal frequencies. Thus $Q_1(C)\ll X^{-.025+o(1)}$. Add this divided by $M$ to the centered estimate and use Cauchy as in A188 to prove (2).

**Mutual checks.** A2 checked the lower-height deletion, density exponents, single-prime smoothing, high-ordinate localization and marked-character cancellation. A1 checked the least-prime slot, two grid regimes, ratio margins, distinct frequency spacing and coherent alias estimate. Internal checks only. Signed: sun_r36_a1 and sun_r36_a2.

**Milestone 50/100 (+0).** A1 isolates a necessary long-cofactor obstruction, not its exclusion. A2 removes actual long-period semiprime means, not the remaining signed fluctuations. Neither proves a prime pair for every start.

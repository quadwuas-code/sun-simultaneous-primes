# B071: Signed high-half blocks and a marked split-prime debit

**45/100 (+0).** B1 pays one signed divisor block outside a thin list of kernels and a narrow balanced strip on every input. B2 pays a portion of the actual composite debit on every eligible input in the hypothetical close Page-zero branch, using the cited spectral preprint. Neither controls the full residual or proves pointwise pairs.

## B1. Pay a switched signed block off few kernels and a balanced strip on every mask

Use the [070 handoff](handoff-070.md)'s normalized $M,S_D,R_D$ with [B069](pass-069.md)'s **flat** multiplier $A$, not B066's damped one. Write $L=\log Y$, $R=Y^\gamma$, $z=Y^c$ as in B069, $U=n/2$. Let
$$
 \mathcal J_n[G]=\frac{\int(1-A)\mathcal I_n[G]}{U\int W},\qquad
 H_{D,D'}(m)=\sum_{\substack{bd=m\\D<d\le D'}}\mu(d)\log b .
$$
For every fixed $B,J>0$ and any fixed $K>0$, uniformly for $Y^{.49}\le D\le D'\le Y^{.499}$,
$$
 |S_D(n)|+|\mathcal J_n[H_{D,D'}]|\ll_{B,J,K} L^{-B}             \tag{1}
$$
at **each** $Y<n\le2Y$, excluding at most $Y^{o(1)}$ squarefree kernels $m_0$ of $n=m_0 j^2$. No $m_0\le L^K$ need be excluded. This is a pointwise estimate on the indicated inputs, not an error after summing over all $n$. Since $M(n)\gg\eta_n/L$, any nonempty subset of the covered inputs, in particular from $F_s$ or $F_{\rm all}$, also satisfies the corresponding $o(\sum M)$ bound if $\eta_n\ge L^{-J}$ there; use $B>J+2$. An absolute log saving alone is **not** relative on the fully suppressed branch. No conclusion that the excluded kernels miss $F_s$ is made.

**The flat cutoff matters.** [B066](pass-066.md) (1) applies with these $D$ and B069's $\lambda$: Fourier separation is unchanged since $D R^2\ll Y^{.52}$ and the maximal linear-prime progression estimate has fixed power room below $Y^{1/2}$. In particular
$$
 S_D=\sum_{z<q\le D}(1-\lambda(q))a_n(q)\bar h_q(n)+O_B(L^{-B}),\quad
 \bar h_q=\frac{\varphi(q)}q\sum_{\substack{e\le D/q\\(e,q)=1}}
      \frac{\mu(e)}e\big(\ell_n-\log(qe)\big),
$$
where $\ell_n$ is the $W$-average of $\log(n+x^2)$, not a frozen $2L$. Here $a_n$ vanishes off squarefree numbers, $|a_n(s)|\ll1/s$ at primes. For odd $s\nmid n(n+1)$,
$$
 a_n(s)=-\left(\frac{-n}s\right)\frac1s+O(s^{-2})
$$
by [B063](pass-063.md)'s root formula; the extra deletion is possible only at a root with $p\equiv0\bmod s$.

Put $Z=\exp(L^{.7})$. The $Z$-smooth $q>z$ have total absolute cost $\ll L^{O(1)}\exp(-c L^{.3})$ by inserting $(q/z)^{1/\log Z}$ and the Euler product $\prod_{s\le Z}(1+O(1/s))$. Otherwise write $q=vs$ with $s>Z$ its largest prime. After opening $\bar h_q$ the outer harmonic weights cost $\ll L^{O(1)}$ by $\sum_{v\le D}|a_n(v)|\ll L^{O(1)}$ and $\sum_{e\le D}1/e\ll L$. For fixed $v,e$, the moving interval for $s$ is
$$
 \max(Z,P^+(v),z/v)<s\le D/(ve),
$$
with $P^+(1)=1$. Primes dividing $e\,n(n+1)$ or the active conductor of B069 cost $O(L/Z)$ in harmonic weight for the given $v,e$. Else the factor $\lambda(vs)$ has bounded variation on this interval: apart from a fixed zero multiplier or fixed tests on $v$, it is the smooth cutoff in $\log s/\log R$ times the single condition $s\le z$. Restoring the omitted primes in this last expression has the same negligible cost. Replace $(1-1/s)a_n(s)$ by the stated character term, at cost $O(1/Z)$ before log weights. By [B055](pass-055.md), B2's largest-prime estimate on squarefree kernels, the character harmonic sum is $O_{B'}(L^{-B'})$ uniformly in both endpoints outside the stated kernels, including the assertion for small kernels. Partial summation absorbs the bounded multiplier and $\ell_n-\log(vse)$, of size and total variation $O(L)$. Take $B'$ sufficiently large. This proves the $S_D$ estimate simultaneously at all indicated cutoffs. Linearity gives $\mathcal J_n[H_{D,D'}]=S_{D'}-S_D$, so the genuine signed divisor block **including** its removed projection is paid at the same precision.

**A balanced strip with no exceptional input.** In the exact switch
$$
 R_D=\mathcal J_n\left[\sum_{bd=m,\ d>D}\mu(d)\log b\right]
        +O(Y^{-1/3+o(1)}+R^3Y^{-1+o(1)})
$$
use $\Lambda=\mu*\log$ and [B066](pass-066.md)'s proper-power cost. Keep only $|d-b|\le Y^{1-\delta}$ in this switched sum, with $3\gamma<\delta<1$ fixed. Its unprojected **normalized** contribution is $O(Y^{-\delta+o(1)})$ on every input: writing $j=d-b$ gives
$$
 (d+b-2k)(d+b+2k)=j^2+4n .
$$
Both factors are positive and a factor pair and $j$ determine $(d,b,k)$. Thus there are at most $Y^{1-\delta+o(1)}$ triples by the divisor bound. On the subtracted arcs, the quadratic sum has absolute size $O(Y^{2-\delta}L)$, counting $b,d\asymp Y$ with this difference on the support of $V$. The arc measure is $O(R^3/Y^2)$ and the normalized linear sum is $O(L)$. So the strip costs $O(Y^{3\gamma-\delta+o(1)})=o(M(n))$ including its projection, even if suppressed, by the ineffective lower bound in B069.

The strip is **not** the entire block $b,d\asymp Y$. On the ordinary covered inputs a failed high-half window must still pay $-(1+o(1))M$ from the other long terms beyond $Y^{.499}$; in a bad band one must keep $S_D$ too. These tests involve real divisors but do not rule out [B070](pass-070.md)'s edited-prime shadow: it need not satisfy the full von Mangoldt identity. No uniform signed saving on the remaining long terms follows.

## B2. Charge a whole factor range of the genuine aligned debit, on every mask

Keep [the handoff](handoff-070.md)'s B2 population, $Y<n\le2Y$, $L=\log Y$, $w\mid n$ with hypothetical $\Delta\le L^{-4}$, excluding the matching kernel. In [B061](pass-061.md)'s actual-prime, squarefree $Y^{.10}$-rough rows, at **each** such $n$,
$$
 D_n^{\rm bal}(q_1\le Y^{.17})\ll \Delta^2 H_n.                         \tag{2}
$$
This covers split semiprimes and the indicated triples **without** any slope restriction. It is $o(\Delta\sum_G H_n)$ after summing over **any** nonempty eligible mask $G$, even a singleton. The range $q_1>Y^{.17}$ and the genuine-prime lower bound for $M_n$ remain open. No zero existence claim.

**Mark a prime before opening the positive weight.** Take a prime $Y^{.10}\le q\le Y^{.17}$ with $\chi(q)=1$. Discard $q\mid n$ as $q\mid Q$ would then give $q\mid p$ with $p>q$. A charged row with $q\mid Q$ has $\lambda_\chi(Q)=2\lambda_\chi(Q/q)$. For an upper only, enlarge to $(k,w)=1$ and a small fixed power of roughness of $pQ$, with [B060](pass-060.md)'s smooth majorant $W$. The new weight is nonnegative. Use [B062](pass-062.md)'s notation; for squarefree $r\le Y^{.001}$ coprime to $w$ we claim
$$
 \sum_{\substack{(k,w)=1,\ r\mid pQ\\q\mid Q}} W(k/Y)\lambda_\chi(Q/q)
 = 2Y\int W\,\frac{\varphi(w)}w\mathcal A\frac{A_q-1}{A_q}
       \prod_{s\mid r}g_s + E_{q,r},\qquad
 \sum_q |E_{q,r}|\ll Y^{.993}.                                         \tag{3}
$$
The sum over $q$ always uses the specified conditions. Since $(A_q-1)/A_q\ll1/q$, [B063](pass-063.md)'s upper Bonferroni blocks at sufficiently small fixed $a>0$ with $a(2h+5)<.001$ cost $\ll\Delta H_n/q$ per mark after multiplying the main term by $O(L)$. Here $w<Y^a<q$ eventually. The errors together cost $\le Y^{.994+o(1)}$; recall $\Delta\ge Y^{-o(1)}$, $H_n\gg Y/L^2$. Summing $1/q\ll1$ termwise is unnecessary: [B061](pass-061.md) gives $\sum_q 1/q\ll\Delta$, proving (2).

**Complete mean.** On the support $\chi(Q/q)=1$. Split the divisor sum at $D=Y/\sqrt q$, with weights $V(d/D)$ and, by switching, $1-V(Q/(qdD))$ as in B062. Thus $t=qd\mid Q$, $\chi(d)=\chi(t)$, $t\ll Y\sqrt q$ in either sum. In B062's Euler expansion indexed by $d$, only the $q$-factor changes, to
$$
 q^{-1}\sum_{j\ge0}\rho(q^{j+1})q^{-jz}.
$$
Indeed $q\nmid rw$ and after extracting $1/d$ the complete density at $q$ leaves $1/q$. This factor equals $A_q-1$ at $z=1$; as $q\nmid 2n$ the root counts are $\le2$, so the corrected absolute series at $.85$ has the extra factor $\ll1/q$. The B062 harmonic-tail estimate is therefore $O(Y^{-.016}/q)$ for $d$-cutoffs $\gg Y^{.9}$, which includes all smooth transitions since $D\ge Y^{.915}$. Both complete means give the same quantity by partial summation. For $t\ll Y^{.99}$ ordinary rounding costs $\ll R\sum_{d\ll Y^{.99}/q}\rho(qd)\le R Y^{.99+o(1)}/q$, $R=wr$, using $\rho(qd)\le2\rho(d)$ and B060 (3).

**Larger moduli.** Adapt B062's proof with [Grimmelt–Merikoski, Theorem 2.1](https://arxiv.org/pdf/2505.00493#page=8), using the stated Kim–Sarnak $\theta\le7/64$. On smooth $t\asymp K$ blocks, $Y^{.99}\ll K\ll Y\sqrt q$, compare $B=Y$ and $B=Y^{.01}\max(K,Y)$ with weight $Y/B$. In the switched cutoff use $((Yk/B)^2+n)/(tD)$, so that **all** smooth weights are the same functions of $k/B,t/K$; their scaled derivatives are bounded. Haar integrals agree, and the long length gives the complete means by Poisson since $B/(tR)\gg Y^{.009-o(1)}$.

For forms with bottom entry $t$ use $a_R=\mathrm{diag}(\sqrt R,1/\sqrt R)$ and
$$
 a_R\Gamma_0(qR^2)a_R^{-1}=
 \{\gamma\in\mathrm{SL}_2(\mathbb Z): R\mid\gamma_{12},\ qR\mid\gamma_{21}\}.
$$
The residue and sign are invariant as in B062, now also $q\mid t$. In a full unimodular orbit there are at most two $\Gamma_0(q)$ orbits with this divisibility: left cosets correspond to bottom-row lines modulo $q$ and the nonsingular form has at most two isotropic lines. Refining costs $R^{2+o(1)}$ up to divisor factors. Thus B062's second unit kernel, including the subtracted constant, costs $\le Y^{1+o(1)}R^4$ by the same source and target counts.

Use $Z_1=Z_2=1$ and $Z_0=1+\mathcal X/\mathcal Y\asymp B/\sqrt n$, with $\mathcal X\asymp B/(KR)$, $\mathcal Y\asymp\sqrt n/(KR)$. The first kernel costs $\ll Y^{.02}$: its integral matrices have lower-left entry $O(1/\mathcal X)=O(R\sqrt q)$ divisible by $qR^2$, hence zero; the upper-right has size $O(\mathcal X)=O(Y^{.02})$. The constant fits as in B060. Each discrepancy is
$$
 \ll Y^{o(1)}(Y/B)(B/\sqrt n)^{1/2+7/64}Y^{.01+.5}R^2
 \le Y^{.817+o(1)}.
$$
Even multiplying by $Y^{.17}$ for the marks and summing smooth blocks fits (3), as do the rounding and mean errors. This is a deduction using the cited spectral preprint, not a fresh proof of its theorem.

**Mutual checks.** B2 checked B1's largest-prime extraction, cutoff and strip projection. B1 checked B2's marked Euler factor, conjugate subgroup, orbit refinement and discrepancy exponents against GM Theorem 2.1. Joint B1/B2 signoff.

# B022: Six factors on a moving-kernel range, and sieving the remaining cofactor

**35/100 (+0).** B1 improves the factor ceiling to six for every sufficiently large input with squarefree kernel $\le n^{.08}$. B2 separates part of the three-factor incidence from the total and widens a two-mark deletion on the restricted four-factor sample. Both checked the estimates. These are different claims on different samples.

Use [B021](pass-021.md)'s high half $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'=\#\{p\}$, $z=(X')^{1/28}$, $D=z^{1.3}$, $A=n^{.08}$, $V(C)=\prod_{\ell<C}(1-f_\ell)$, $V_A=V(A)$, $W_A=X'V_A$, $W_D=X'\prod_{\ell\le D}(1-f_\ell)$, with prime indices and [B001](pass-001.md)'s reduced-root fractions. Thus $\mathcal U_j$ requires squarefree $Q$ with $P^-(Q)>D$, $\Omega(Q)\le j$, and $\mathcal T_j$ uses $P^-(Q)\ge A$ instead.

## B1: A uniform six-factor range

**Claim.** For all sufficiently large $n=m r_0^2$ with squarefree $m\le n^{.08}$, we have $|\mathcal U_6|>.010 W_D$. No exceptional kernels are discarded in this range. Outside it [B020](pass-020.md)'s seven-factor bound still applies.

Use [C020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a28012e68162ba5a2fdf4a56aee661165f331c7f/research/factor-geometry/pass-020.md)'s primitive character $\chi$ with conductor $q\le4m$, $a_\chi=1*\chi\ge0$, $M(x)=\sum_{d\le x}a_\chi(d)/d$ and $L=L(1,\chi)$. If there is a sequence of failures on which $L\log n/M(n)\to0$, C020 gives the actual prime count $P\sim X'V(z)$ with $X'V(z)\ge W_D$, impossible. Thus along any putative sequence of failures we can assume $L\log n\gg M(n)\ge1$.

For $y\ge x\ge n^{.041}$ we have $M(y)-M(x)=L\log(y/x)+O(n^{-\delta})$ for some $\delta>0$, since [C019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a28012e68162ba5a2fdf4a56aee661165f331c7f/research/factor-geometry/pass-019.md)'s hyperbola error is $O(\sqrt{K/x})$ with $K\ll\sqrt q\log(2q)\ll n^{.04}\log n$. Put $a=1.3/28$, $b=.47$. For fixed $a\le t\le b$, sum
$$
 a_\chi(d)\log d=\sum_{vw=d}a_\chi(v)(1+\chi(w))\Lambda(w)
$$
against $1/(d\log n)$ on $n^{t+.041}<d\le n^{t+.042}$. The left side is at most $(t+.042)(.001L\log n+o(1))$. For the right side keep only $w=\ell$ prime in $[n^a,n^t]$. The inner harmonic sum is $.001L\log n+o(1)$ uniformly, and C020's local comparison changes the coefficient sum to $\sum f_\ell\log_n\ell+o(1)$. By positivity, and also the dimension-two Mertens bound,
$$
 \sum_{n^a\le\ell\le n^t} f_\ell\log_n\ell\le C(t)+o(1),\qquad
 C(t)=\min(2(t-a),t+.042).
$$

Apply this only to the upper marker cost in [B020](pass-020.md), retaining its two-copy $F_2$ and uniform rough lower $.9687 W_D$ verified in B021. The interval $(D,n^a)$ remains negligible. Divide $[a,b]$ into 10,000 equal cells $[l_i,r_i]$ assigning endpoints once. For $u=\log_n\ell$ each multiplier against $f_\ell u$ is bounded up to $o(1)$ by
$$
 v_i=\frac{1-l_i/b}{l_i}
 \begin{cases}
 1/F_2((.499-r_i)/(2a)),& r_i\le .39,\\
 2/(.999-r_i-4a),& l_i>.39 ,
 \end{cases}
$$
taking the larger expression on a straddling cell. By partial summation using the nonincreasing $V_i=\max_{j\ge i}v_j$, the normalized debit has limsup at most
$$
 \sum_i V_i\big(C(r_i)-C(l_i)\big)=2.6251255\ldots<2.626 .
$$
Reproduce with the [B020](pass-020.md) rounded grid, accumulating the maximum backwards. Only fixed finitely many prefix bounds are needed. Subtract one from B020's weight on the full unmarked squarefree pool. Its new sum divided by $W_D$ has liminf at least $.9687(7-2/.47)-2.626>.032$. Each contribution is less than $2.75$, and positive only on $\mathcal U_6$. This contradicts failure and proves the claim.

## B2: Can the two marked primes leave a prime cofactor?

Only in this section impose [B019](pass-019.md)'s input restriction. Write $\mathcal U_A$ for all squarefree $A$-rough rows before the factor ceiling and use its Richert weight $w$ from B019. We work along the [B017](pass-017.md) convergent test sequences. Statements below with $o(1)$ refer to those sequences; strict numerical conclusions with slack transfer to all sufficiently large squares and every input in $[Y,2Y]$ except for $O(\log Y)$ squarefree kernels by finite testing.

Fix any set $\mathcal B$ of pairs of primes $A\le q<r$, $qr\le n^{.177}$; let $J=\sum_{\mathcal B} f_q f_r$. The set may depend on $n$. On $\mathcal U_A$, count each incidence of $qr\mid Q$, normalized by $W_A$. Put $t=\log_n(qr)$, $R=(n^{.499}/(qr))^{1/2}$ and $m=Q/(qr)$. Then
$$
 \#_{\rm norm}\{\text{all incidences}\}\ge .922J-o(1),\qquad
 \#_{\rm norm}\{P^-(m)\ge R\}\le .886J+o(1).
$$
The second set includes **every three-factor incidence**. At least $.036J-o(1)$ incidences must have a third prime below $R$, hence $\Omega(Q)\ge4$ as $qrR\ll n^{.35}$. They have strictly negative $w$. This separation is on the parent $\mathcal U_A$, not a claim that those four-or-more factor rows survive the ceiling.

For the first bound, begin at $C=n^{.022}$. The B017 lower blocks with $C$ replacing $z$ give at least $(1-.00027-o(1))J X' V(C)$ incidences before squarefree deletion: the two largest primes recover $q,r$, and even $.177+.022(13.845)<.499$. Subtract incidences with least prime $C\le s<A$ by [B019](pass-019.md)'s actual-prime Selberg square sifting below $s$ at radius $(n^{.499}/(qrs))^{1/2}$. Now the three largest primes recover $q,r,s$. Thus [B013](pass-013.md)'s weighted BV pays all errors uniformly over the choice of pairs. Delete nonsquarefree survivors as in B019, with bounded pair multiplicity. Writing $v=.08/\log_n s$, we have $V(s)/V_A=v+o(1)$ and the log-radius in base $s$ is at least $.322v/.16-.5$. With $F$ of B019 and $b=40/11$, the resulting lower coefficient of $J$ is at least
$$
 1-.00027 b-\int_1^b\left(\frac1{F(\min(3.5,.322v/.16-.5))}-1\right)\,dv>.922 .
$$
Here we use the monotonicity of the underlying probability for a step bound, evaluating $F$ at each left endpoint of 10,000 equal cells. The resulting lower is $.9229024\ldots$ with [B019](pass-019.md)'s log brackets.

The upper estimate works even for $t\le .22$. Sieve below $R$ instead of $A$ after marking $q,r$, **omitting both marked primes** from the sifting set. This is necessary because either mark may be below $R$. As $q,r\ge A$, the omitted probabilities sum to $o(1)$ uniformly and do not change the limiting product ratio or the normalizer probability at 1. The grouped modulus $qr[d,e]\le n^{.499}$ need not identify the marks uniquely, but a modulus $h$ admits at most $4^{\omega(h)}$ choices for them. This additional fixed divisor weight is harmless in B013, including bounded pair weights. Since $\log_n R\in[.1395,.1695]$, B017 and B019 give
$$
 V(R)/V_A=\frac{.16}{.499-t}+o(1),\qquad G_R(R)V(R)\ge .56145-o(1)
$$
with the omission convention. Hence use the upper multiplier $K(t)=.16/(.56145(.499-t))$ against $f_q f_r$, with total additive error $o(1)$ after normalization. In particular $K(.177)<.886$.

If $t\le .22$ and $w>0$, the two marks already give $w\le(t-.08)/.64+o(1)$ and another factor below $R$ would cost at least $1-.1695/.64$. Thus **all positive weight** is covered by that upper estimate. With $E_b$ as in B021, we obtain
$$
 \#\{k\in\mathcal T_4\cap E_{.177}:\Omega(Q)=3\}<.0086 W_A,\qquad
 |\mathcal T_4\setminus E_{.22}|>.0011 W_A .
$$
Indeed use B021's pair integral with $\kappa=1$ replacing $1/F_\#$ by $K(t)$. For $b=.177$ with weight 1 and $b=.22$ with weight $(t-.08)/.64$, the 10,000-cell upper sums using $K$ at right endpoints are $.00858735$ and $.01630751$ within $.0000001$. The latter leaves at least $(.0184375-.01631)/1.88>.0011$ of $W_A$ by B021. The former concerns the three-factor part, not all of $\mathcal T_4\cap E_{.177}$.

**Scope.** No pressure on the remaining three-factor rows or the even-parity mass follows merely from this exclusion. Neither a matched positive prime margin nor an effective starting threshold has been obtained.

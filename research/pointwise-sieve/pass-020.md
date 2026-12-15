# B020: P7 on the unmarked sample for every sufficiently large input

**35/100 (+0).** B1 supplies a uniform two-copy normalizer. B2 raises the roughness floor, then combines the two marker regimes into a positive weighted lower. Both checked the proof and numerical certificate. The all-input factor ceiling improves from [B007](pass-007.md)'s eight to seven, now with no [B016](pass-016.md) marks; this is **not** a prime-pair lower bound.

For $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, let $X'$ be the number of these $p$, $z=(X')^{1/28}$, $D=z^{1.3}$, $f_s=b_n(s)$, $V(C)=\prod_{s<C}(1-f_s)$, $V=V(z)$, $V_D=\prod_{s\le D}(1-f_s)$. Letters $s,q,\ell$ in sums/products denote primes. Write $\mathcal U_r$ for rows with $Q$ squarefree, $P^-(Q)>D$, $\Omega(Q)\le r$.

**Theorem.** For every sufficiently large $n$,
$$
 |\mathcal U_7|>.059 X' V_D >.034 X'V .
$$
There is **no exceptional kernel list** in this statement. The stronger [B019](pass-019.md) four-factor claim has different quantifiers.

## B1: A uniform two-copy lower for the Selberg normalizer

Use the [B018](pass-018.md) auxiliary random variable $W=\log_C d$ for an independent product with inclusion probabilities $f_s$ below (or through) $C$. Thus $\Pr(W\le x)=G_C(C^x)V(C)$ with the same endpoint convention in $G_C,V(C)$. The following bound needs no character equidistribution at growing conductor.

By [B001](pass-001.md), $f_s\le f_s^*$, where $f_2^*=0$, $f_3^*=1/2$, $f_s^*=2/(s-1)$ for $s\ge5$. Couple these Bernoulli indicators monotonically so that $W\le W^*$. Compare the latter to the sum of two independent canonical variables $W_0,W_0'$ using probabilities $1/s$. At each prime take two independent Bernoulli variables $I_s,J_s$ of that parameter; couple their union indicator and $I_s^*$ monotonically with one uniform draw, keeping the conditional distribution of the pair given its union. Use independence across primes. Then
$$
 \mathbb E|I_s^*-I_s-J_s|
 \le |f_s^*-(2/s-1/s^2)|+1/s^2\ll s^{-2},
 \qquad \mathbb E|W^*-W_0-W_0'|\ll1/\log C.
$$

At $j=1,\ldots,70$ set $t=j/20$. Take $L_j$ equal to the running maximum through $j$ of the following function rounded **down** to five decimals:
$$
 B(t)=.56145\begin{cases}
 t,&0<t\le1,\\
 2t-1-t\log t,&1<t\le2,\\
 2t-1-t\log t+2((t+2)\log(t/2)-2(t-2))-(t-3)_+^4/144,&2<t\le3.5 .
 \end{cases}
$$
Set $L_j=0$ for $j\le0$, $L_j=L_{70}$ for $j>70$. Our explicit lower step function is
$$
 F_2(x)=\sum_{j=1}^{70}(L_j-L_{j-1})L_{\lfloor20x\rfloor-j}.
$$
By [B019](pass-019.md)'s canonical inclusion-exclusion, for sufficiently small **fixed** $\epsilon>0$ the canonical distribution satisfies $\Pr(W_0\le j/20-\epsilon)\ge L_j$ at all 70 points for sufficiently large $C$. Indeed the continuous lower expressions with $e^{-\gamma}$ in place of $.56145$ give strict slack before taking this small shift. Thus $W_0$ is stochastically no larger than a discrete variable with mass $L_j-L_{j-1}$ at $j/20-\epsilon$ and leftover mass at infinity, and likewise independently for $W_0'$. The sum of these discrete variables is $\le x-2\epsilon$ with probability at least $F_2(x)$. The coupling and Markov's inequality now give, uniformly,
$$
 \Pr(W\le x)\ge F_2(x)-O(1/(\epsilon\log C)).
$$
In particular $F_2(4.85)=.9834764258>.983$.

## B2: Uniform unmarked count before restricting the factor number

Write $z_0=z^{.8}$ and $S(C)$ for the count of rows rough below $C$ before imposing squarefreeness. The [B015](pass-015.md) block lower at $z_0$ with $h_j=8+2\max(j-4,0)$ costs exponent at most $.8(16.25+1)=13.8$ in base $z$ including the correction. Its relative error sum has limsup at most
$$
 \sum_{j\ge0} \frac{4(\log4)^{h_j+1}}{(h_j+1)!}
 =.0010459\ldots<.0011.
$$
Thus $S(z_0)\ge(1-.0011)X'V(z_0)$ eventually. Subtract the incidences of least prime $z_0\le q\le D$, using [B019](pass-019.md)'s marked Selberg square at $R_q=(n^{.499}/q)^{1/2}$ sifting below $q$. All $\log_q R_q\ge(.499/(1.3/28)-1)/2>4.85$. The normalizer bound makes the total debit at most
$$
 \frac{X'}{.983}\sum_{z_0\le q\le D} f_q V(q)+o(X'V_D)
 =\frac{X'}{.983}(V(z_0)-V_D)+o(X'V_D)
$$
by telescoping. The same weighted BV transfer works since each $q$ is recovered as the largest prime in its grouped modulus. From B001, $V(z_0)/V_D\le(1.3/.8)^2+o(1)$. Nonsquarefree deletion on the surviving rows costs $o(X'V_D)$ by [B007](pass-007.md) and $V/V_D\le1.3^2+o(1)$. For the resulting unmarked squarefree pool $\mathcal U$ we obtain
$$
 \liminf\frac{|\mathcal U|}{X'V_D}\ge
 1-.0011(1.3/.8)^2-(1/.983-1)((1.3/.8)^2-1)>.968 .
$$

## B2: Two marker regimes and a numerical certificate

Put $a=1.3/28$, $b=.47$, $c=.39$, $y=n^b$, $u=\log_n\ell$. On $\mathcal U$ use
$$
 w(Q)=8-\frac{\log Q}{\log y}
 -\sum_{\substack{D<\ell\le y\\\ell\mid Q}}\left(1-\frac{u}{b}\right).
$$
Then $w\le8-\Omega(Q)$ by squarefreeness, and $w\le8-2/b+o(1)<3.75$.

For $D<\ell\le n^c$ use the B019 actual-prime square avoiding primes through $D$, with $R=(n^{.499}/\ell)^{1/2}$. Since $D\le n^a$, $\log_D R\ge(.499-u)/(2a)$. B1 bounds the main term by $X'V_D f_\ell (1/F_2((.499-u)/(2a))+o(1))$ uniformly, as the denominator stays positive. Moduli $\ell[d,e]\le n^{.499}$ again satisfy [B013](pass-013.md)'s weighted BV argument at a fixed exponent below $1/2$. The small interval from $D$ to $n^a$ costs $o(X'V_D)$ by Mertens and $f_\ell\le 2/(\ell-1)$.

For $n^c<\ell\le y$ use B019's integer-offset square at $R=(n^{.999}/\ell)^{1/2}$, sifting $p$ through $R$ and $Q$ through $D$. Here $D<R<\ell$ throughout. For the combined normalizer $G$, the same lcm convolution gives
$$
 V_D G\ge \log R-\sum_{s\le D} f_s\log s-o(\log n)
 \ge ((.999-u)/2-2a-o(1))\log n ,
$$
using only Mertens and the dimension-two bound. The main term summed over reduced roots at this marker is at most $X'V_D f_\ell(2/(.999-u-4a)+o(1))$. The B019 errors still sum to $o(X'V_D)$.

For both nonnegative debits use $f_\ell\le2/(\ell-1)$ and ordinary Mertens; **no B017 typical-input estimate** is applied. The limsup of the total debit divided by $X'V_D$ is at most
$$
 \int_a^c\frac{2(1-u/b)}{uF_2((.499-u)/(2a))}\,du+
 \int_c^b\frac{4(1-u/b)}{u(.999-u-4a)}\,du
 <3.235+.166=3.401 .
$$
Check: form $L_j$ using the [B019](pass-019.md) rational log series with upper log bounds for negative coefficients and lower for positive. Subdivide **each** interval into 10,000 equal cells $[l,r]$. Multiply the width by $2(1-l/b)/l$ and then by $1/F_2((.499-r)/(2a))$ or $2/(.999-r-4a)$, respectively. Both right multipliers are nondecreasing in $r$. The two upper sums are $3.23342\ldots$ (within $.00001$) and $.165175\ldots$. This generous rounding covers either choice of endpoint at mesh jumps.

It follows that
$$
 \liminf\frac{\sum_{\mathcal U}w(Q)}{X'V_D}
 \ge .968(8-2/.47)-3.401>.223 .
$$
Only $\mathcal U_7$ can contribute positively, each by less than $3.75$. This proves the theorem.

## Limit and council question

Every prime in the high half belongs to $\mathcal U_7$ eventually. On this subset [B016](pass-016.md) gives $H=|\mathcal U_7|$, and every composite costs exactly one in the total long part. [C017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/36f6d71f727afa5031640bf3d466e195007dd468/research/factor-geometry/pass-017.md) pays the near-balanced terms on this subset at cost $o(X'V_D)$ by product comparability; all far terms together remain uncontrolled. The signed target is a strictly positive matched margin, **not** the discarded $-.40$ test on the full sample. No effective crossover, all-input $P_4$ result, or genuine prime-pair lower is claimed. Stop for council.

# B278: Flexible trace periods and a nine-frequency marked test

**R51 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 270](handoff-270.md). The two applications of finite Fourier sums are separate. Neither transfers a gain to the other.

## B1. Three choices of period for the same signed correlation

The last cost in [B277](pass-277.md) used a shift annihilating **both** variable small factors. We can instead leave either or both non-common factors in the complete-trace estimate. This changes the available numerical range without a factorization assumption on the root coefficients.

Use [B276 (185)](pass-276.md) for general $q=fmQ_1$ of pairwise coprime factors with $m\asymp M$, $X^{.007}\le m\le X^{.016}$, $Q_1\ge X^{.38}$. The identical reassembly works up to $c\le X^{.0615}$: each selected free slot in the original balanced boxes is still $\gg X^{1-.6485-.0615}$, so the eligible pair is unique. Keep $C_0\gg X^{.0517}$. The gcd average in B277 is unchanged since $(M^2 C_0)^{1/4}\ll C_0$. For any fixed choice $i=0,1,2$ per outer block, in the last line of B277 we may replace
\[
 fM^2+\sqrt{Q_1}\qquad\text{by}\qquad
 fM^i+\sqrt{Q_1 M^{\,2-i}}.                                      \tag{189}
\]
If the choice is made per conductor, sort the terms by $i$ first; the mask costs nothing. No residual or diagonal term is omitted.

To see this, at the Cauchy step of B277 put $g=(m,m')$, $m=dv$, $m'=dv'$. The period used to translate, and the squarefree modulus left for completion, respectively may be
\[
\begin{array}{c|cc}
 i & \text{period}&\text{completion modulus}\\ \hline
 2 & f\,{\rm lcm}(m,m') & Q_1\\
 1 & fm                 & Q_1 m'/g\\
 0 & fg                 & Q_1 mm'/g^2 .
\end{array}
\]
The columns are coprime. At $Q_1$ the shifted correlation of the two products still has four distinct maps outside the bad primes of $s(v^2c-v'^2c')$ for nonzero shift index $s$. At each **new** prime in the completion column exactly one of $m,m'$ contains the prime. It does not divide $d$, so its normalized trace in (185) has nonzero slope: the frequency product there is $d^2 z$ times a unit. After translation there are only **two** maps, distinct unless that prime divides $s$. The same [Fouvry–Kowalski–Michel, Corollary 1.6 and §3.2](https://arxiv.org/pdf/1405.2293#page=18) gives $O(\sqrt p)$ with every additive twist in this two-map case. Thus the complete estimate has the old $(Q_1,v^2c-v'^2c')^{1/2}$ loss and a shift gcd against the full new completion modulus, whose average is still divisor-bounded. The whole-period term only improves. For the first two rows this proves (189) directly.

In the last row the period term in the off-diagonal correlation, **before** the final square root, is at most $X^{o(1)}(fd/Z_d)^{1/2}(v,v')^{1/2}$. Its mean over the ambient $v,v'\asymp V=M/d$ has no further power loss since
\[
 \sum_{v,v'\asymp V}(v,v')^{1/2}
 \ll V^2\sum_{a\le 2V} a^{-3/2}\ll V^2 .
\]
This term is additive, not multiplied by the $Q_1$ coincidence loss. The bound remains valid if the period exceeds $Z_d$, by the trivial estimate on that pair. Relative to the $d=1$ bound, the final period term now grows at most as $d^{3/4}$ against the $d^{-3}$ multiplicity from B277, still summable. This proves (189) also for $i=0$. A simultaneous divisor selection attaining the improved price on the desired conductors is a separate step.

## B2. Nine real twists and a paid high-multiplicity error

Keep [B277](pass-277.md)'s actual bins. For every eligible mark $v$ let
\[
 d_v=\#\{p\mid Q/v:p\le X^{.749}\}
\]
**in this section only** (not B275's smaller cutoff). Write $a_v=\log(Q/v)$ on two-prime marks and $-\log Q$ on prime marks. Put
\[
 C_j=\mathcal L_I\Big[\sum_v a_v\cos(2\pi j d_v/19)\Big]/(LV_D).
\]
Then
\[
 \frac{W_I}{LV_D}>
 \frac{.0986+2\sum_{j=1}^9 C_j}{19}-.0000112 .                  \tag{190}
\]
Thus $\sum C_j\ge-.0539$ suffices for the standalone test, or $\ge-.0493$ for the stricter conditional one. These are genuine signed twists of small-prime counts; their bound is **open**. No supposed cancellation of random phases is used.

Indeed the common flag of (188) equals $1_{d_v=0}$ on each mark, and $d_v\le32$ by roughness. The 19th roots of unity select zero and one alias, $d_v=19$. B277 gives $C_0>.0986$. For a lower bound it suffices to pay the alias on **positive** marks only. We pay even $d_v\ge19$ there.

**A four-divisor charge.** In each [B274](pass-274.md) cell $(l,h]$ put $z=.0464$, $b=.889-h$, $a=.890-h$, $R=2.0001-l$. On such a mark take unordered quadruples of the counted primes, $T$ the sum of their exponents. If $d_v\ge19$, then
\[
 \sum_{\rm quadruples}(b-T)_+\ \ge\
 B=\binom{19}4(b-4R/19)>0,
\]
since the total exponent is at most $R$ and the mean quadruple sum is at most $4R/d_v$. This uses the size of the **same** quotient. For $T<b$ there is at least $.001$ remaining level. Upper-sieve as in B274, leaving the same small block and omitting all marked primes. In $V(X^z)$ units the cost including the charge is at most
\[
 E(T)=\max(1.188(b-T),\,3.563z).
\]
Indeed use the first bound for $(a-T)/z\ge3$; below three shrink the sifting limit and use $(b-T)/(a-T)<1$. Over-admitting extra survivors for this upper does not discard actual squarefree rough marks.

The resulting alias upper before arbitrarily small errors in $LV_D$ units is the sum over cells of
\[
 \frac{.003(2-l)}l\log(h/z-1)\frac{D_0}z
 \left(\int_{u_i\ge z,\,\sum u_i<b}E(\sum u_i)\prod_{i=1}^4\frac{du_i}{u_i}\right)
 \frac1{24B}.
\]
The integral is the ordinary or fixed-kernel marked bound, not a postulate on large factors. For an outward check let $\delta=(b-4z)/100$ and take the fourth convolution of $K_i=\delta/(z+i\delta)$, $0\le i<100$, discarding indices $\ge100$. Replace the integral by $\sum_{j<100}(K^{*4})_j E(4z+j\delta)$, an upper by the left endpoints including boundary boxes. In $10^{-20}$ units round each $K_i$, convolution product, exact $E$, and multiplication up; use B274's upper log rule and multiply the five displayed factors left to right with the reciprocal last. The total is $1106941595319522$ units, less than $.0000111$, leaving room for (190). The nine remaining twists still involve joint labels beyond a single progression test.

**Mutual checks.** B2 checked all period/completion splits, the two-map condition, mean gcd and summability. B1 checked the mark count cutoff, alias signs, four-divisor charge and directed numerical upper. Internal checks only. Signed: sun_r51_b1 and sun_r51_b2.

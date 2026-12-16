# A268: Arithmetic retention of sharp centers and the screened high-half theorem

**R50 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A267](pass-267.md). A1 retains nearly all leading short mass with a deterministic gcd filter on tested profiles. A2 proves that even the necessary harmonic screen for the proposed native composite bound would already force genuine high pairs classically. These are distinct regimes, not a verification of the budget at a previously unresolved name.

## A1. Nearly all sharp centers without testing for an active output zero

Work on A264's tested kernel strip and the actual A258 primitive-short-good rows, at $R=\exp(T)$, $T=L/(\log L)^2$, keeping width $D/X$. For any **fixed** $B\ge10$ define the row-dependent multiplier $\Pi^{[B]}_{R;D}$ by retaining all reduced numerators exactly when
$$
 q\le R,\qquad (q,n)\le L^B .
$$
This is an explicit arithmetic restriction with no zero or sign information in the rule. It is not B067's damped high-half test $(q,2n)=1$. With the same true inputs we obtain uniformly
$$
 \langle R_{\{n\}},\Pi^{[B]}_{R;D}(v\Theta)\rangle
      =I\mathfrak S(n)\big(\alpha_B(n)+o(1)\big),\qquad
 \alpha_B(n)=D_n^{-1}\!\!\sum_{\substack{d\mid n\\d\le L^B}}a_n(d)
        \ge1-(1+o(1))/B .                                      \tag{268.1}
$$
This assertion does **not** require an ordinary output family or A266's increased kernel strip.

Indeed for every $p\mid n$, $a_n(p)=1/(p-1)$. Separate the principal squarefree index as $q=de$ with $d=(q,n)$ and $(e,n)=1$. Its total coefficient is exactly
$$
             \sum_{d\mid n,\ d\le L^B}a_n(d) F_{R/d}^{(n)}(n).
$$
All cutoffs exceed $\sqrt R$ eventually. Apply A264 to each term and use the positive divisor weight sum $\sum_{d\mid n}a_n(d)=D_n\ll L$. Under the normalized divisor weights each $p\mid n$ is included with probability $1/p$. The mean log divisor is
$$
 \sum_{p\mid n}\frac{\log p}{p}
 \le\sum_{p\le L}\frac{\log p}p+\frac{\log n}{L}
 \le\log L+O(1),
$$
giving the displayed mass bound by Markov. This retains **leading coefficient mass**, not a bound on every omitted signed contribution. It also deletes at most $(1+o(1))R/B$ denominator labels: the mean $\log(q,n)$ for $q\le R$ is bounded by $\sum_{p\mid n}(\log p)/(p-1)\le\log L+O(1)$ including powers.

The same unweighted two-slot expansion as in A263 applies to this subset of centers. For each conductor lcm $h$, the additional factor $1_{(he,n)\le L^B}$ simply restricts the sum over $e$ after the complete numerator calculation. Its crude bound and all ordinary wave costs are unchanged. If the exceptional wave occurs and $(w,n)>L^B$, every one of its three terms is killed. Otherwise the legal estimates of A265 give $|G_w-1|\ll w^{-1/2+o(1)}+(w/(8L^B))^{-1+o(1)}$. An active $w$ exceeds every fixed power of $L$ eventually, by the same ineffective Siegel bound as A266 since $1-\beta<1/(50T)$. Thus this correction, even with the restricted coefficient estimated absolutely by $O(L^3)$, is negligible against $1/T$. Both real factors are kept on the same actual center list throughout.

This proves (268.1). On every covered A011-deficient row the signed complement is at most $-(1-2/B)I\mathfrak S(n)$ eventually. For example $B=200$ gives the $.99$ fraction with no further Page taper. The complement includes the removed centers; **small label share does not give a sign or a small signed mass on them**. Next test: at the full $D$ denominator scale, can the same arithmetic rule replace the gap around dangerous conductors using cancellation at prime powers? No #003, #384 or external zero exclusion.

## A2. A genuine high pair on every would-be qualifying name, without the external exclusion

On every sufficiently large $X<n\le2X$ satisfying even the **necessary** [A262](pass-262.md) harmonic gate $H(\chi_m)\le.000106$, the number of genuine same-offset Sun pairs in $n/2<k\le n$ exceeds
$$
                            .60 W_h                                      \tag{268.A2}
$$
in [A266](pass-266.md)'s notation. No bound $m\le n^\epsilon$ and no external zero-free assertion is used. This is an obstruction to the original plan's ability to find a *new unresolved name*. It neither proves the premise ever occurs nor puts a high-half prime into the native debit.

**The actual remaining sites.** If the least prime of a composite $Q\le n^2+n$ exceeds $n^{.9999}$, then $Q=ab$ with $a\le b$ primes and $a\le n$, since the product of three such factors is too large. The high parent is squarefree. In a dyad $A\le a<2A$ with $n^{.9999}\le A\le n$, choose one reduced representative $F=(\alpha,\beta;\beta,\delta_F)$ in each primitive proper class of determinant $n$. The matrix with diagonal $a,b$ and off-diagonal $k$ is primitive and equals $g^t Fg$ with $g=(u,r;v,s)\in\mathrm{SL}_2(\mathbb Z)$. Use
$$
 U=3\sqrt{A/\alpha},\qquad V_0=2\sqrt{A\alpha/n},\qquad T=2n/A,\qquad
 |u|\le U,\quad 1\le v\le V_0,\quad |s|\le Tv .
$$
Indeed $a=\alpha(u+\beta v/\alpha)^2+nv^2/\alpha$ and $2|\beta|\le\alpha\le2\sqrt{n/3}$. The case $v=0$ would give $a=\alpha$; negate $g$ to take $v>0$. The identity $s/v=k/a+(\alpha u+\beta v)/(av)$ gives the last bound since $k\le n$ and $\sqrt{\alpha/A}=o(1)$. This enlarged box has $UTV_0=12\sqrt n$ and $U\ge V_0$. In the cusp $V_0<n^{.18}$ we have $\alpha\le n^{.3601}$, so the [B136](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-136.md) root sum gives at most $n^{.3601+o(1)}$ such representatives. Each costs $O(\sqrt n)$ by fixing $u,v$ and counting $s$ in its single class modulo $v$.

**Check the increased discrepancy level.** On each noncusp box and each group class $g_0\bmod d$ at squarefree level $d\le n^{.014}$ the count is
$$
 \frac{4UTV_0}{\zeta(2)|\mathrm{SL}_2(\mathbb Z/d)|}
       +O\big(d^2 n^{o(1)} UTV_0/\sqrt{V_0}\big).
$$
Here is the replay since the modulus exceeds B136's displayed range. At $v\equiv v_0\bmod d$ put $j=(v,d)$, $c=d/j$, $B=vj$. Then $(c,B)=1$. Impose the two classes for $u,s$ modulo $c$, $u\equiv u_0\bmod j$ and $us\equiv1+vr_0\bmod B$. These give all restrictions, since $j\mid v$ forces $s$ modulo $j$ and $v$ is invertible modulo $c$. The right side is a unit modulo $B$. Completing the two progression intervals modulo $B$ on the inverse graph gives constant term
$$
 \frac{4UT}{d^2}\prod_{p\mid v,\ p\nmid d}(1-1/p)+O(1+U/v+T)
$$
from $\varphi(B)/\varphi(j)$ complete points. For the remaining terms detect $u\bmod j$ by averaging additive characters; this shifts a frequency by multiples of $v$. At centered pair $(h,i)\ne(0,0)$ the classical Kloosterman bound as in B136 costs $n^{o(1)} j\sqrt v\,(h,i,v)^{1/2}$ since $(h+tv,i,vj)\le j(h,i,v)$, with invertible scaling harmless. A nonzero interval frequency carries normalized weight $O(1/|h|)$ or $O(1/|i|)$, paying its gcd by $\sum_{e\mid v}e^{-1/2}\le\tau(v)$ up to logarithms. The other frequency, if zero, costs $O(1+U/v+T)$. Summing over $v$ therefore fits the displayed error. The constant-term progression product sums to $(V_0/d)\prod_{p\nmid d}(1-p^{-2})+O(\log(2V_0))$ by divisor expansion. This proves the count with polynomial level losses explicit.

Apply [A267](pass-267.md)'s positive square to $ab(n+k)$, radius $n^{.007}$ through odd primes $p\le n^{.003}$. There are at most $n^{.014}$ square pairs with coefficients bounded by one, and at most $d^3$ group classes. The errors therefore cost $O(n^{1-.006+o(1)})$ per dyad over the $n^{1/2+o(1)}$ forms since $.014\cdot6-.18/2=-.006$. For the main use $48/\zeta(2)<30$, then **both** bounds (267.A2) so the two $D(y)$ factors cancel:
$$
 (30\sqrt n)(.00007\sqrt n\,D(y))
              \frac{2\cdot240000 V(Z_h)}{l^2D(y)}
        =1008\,n V(Z_h)/l^2 .
$$
There are at most $.0001l/\log2+O(1)$ dyads, including the clipped last one. Since $W_h\sim nV(Z_h)/(2l)$, the full central count is $<.30 W_h$ by $2016\cdot.0001/\log2<.291$.

Finally the [B015](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-015.md) lower and [C006](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/780262eeb38e85c93c82a0408148f1f7023c64dd/research/factor-geometry/pass-006.md) squareful deletion at its threshold give at least $(.96-o(1))W_h$ high-parent sites. Subtract [A266](pass-266.md)'s $<.053 W_h$ noncentral loss and the central loss just proved. This leaves more than $.60 W_h$ genuine prime pairs, with $k=n$ impossible as $P=2n$. The two subtractions use the same row and parent. This does not handle ordinary splitting profiles, any uncovered finite range, or the original strict signed comparison.

**Mutual checks.** A2 checked A1's factorization with the coprimality cutoff, both log means, and the two conductor cases. A1 checked A2's determinant boxes, lifted discrepancy level, dyadic sum and true high-half comparison. Internal only. Signed: sun_r50_a1 and sun_r50_a2.

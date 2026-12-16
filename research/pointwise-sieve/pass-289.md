# B289: Compress the true kernel rectangles and localize the missing high interaction

**R52 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 280](handoff-280.md). The integer switch below tests a relaxation, not the prime-row theorem.

## B1. A compressed rectangle test with all repeated kernels paid

Keep [B288 (207)](pass-288.md)'s exact $H$ on (197). There is a second **sufficient**, not equivalent, test in which the four true coefficient signs from the squarefree kernels are accounted for algebraically and the remaining entries must be used jointly. For $i=(v,c)$ put $w_i=w_0$ from $c=s^2w_0$ in [B280](pass-280.md). Define
\[
 J_{rs}=\frac{\mu(r)\mu(s)}{dN_d^2}
       \sum_{w_i=r,\ w_j=s}\overline{a_i}H_{ij}a_j .
\]
The indices here are positive squarefree integers, not conductors. Exactly
$\sum_{r,s}\mu(r)\mu(s)J_{rs}=a^*Ha/(dN_d^2)$. Thus the Möbius factors from the two original $\nu$'s are moved outside $J$, not dropped. Keep the magnitudes, masks, all signed conductor factors, true interval sums, taper derivatives and faces inside each entry. There are $\ll V\sqrt{C_0/r}$ choices in a nonempty fiber, where $V=M/d$. By B288,
\[
 |J_{rs}|\ll \frac{X^{-.05335+o(1)}}{d\,C_0\sqrt{rs}} .          \tag{208}
\]

Restrict to one rectangle $r\asymp U,s\asymp W$, with $U,W\ll C_0$. Its signed scalar to the fourth absolute power is at most
\[
 O\big((UW)^2\big)\operatorname{tr}((JJ^*)^2)
 =O\big((UW)^2\big)\sum_{r,r',s,s'}
 J_{rs}\overline{J_{r's}}J_{r's'}\overline{J_{rs'}} ,
\]
using the two sign vectors' Euclidean norms and the fourth power of the operator norm. In this **last** sum there are $O(UW(U+W))$ tuples with any repeated integer among the four indices (cross equalities only when the dyads overlap). After multiplication by $(UW)^2$ their total absolute price by (208) is
\[
 \ll \frac{X^{-.2134+o(1)}UW(U+W)}{d^4 C_0^4}
 \ll X^{-.2747+o(1)}/d^4.
\]
This beats $X^{-4(.0683)}=X^{-.2732}$. For the entire rectangle a sufficient size cutoff is $U^2W^2\le C_0^4 X^{-.0599}$ by counting all tuples.

Consequently it suffices on the remaining scales to price
\[
 (UW)^2\Re\!\sum_{\#\{r,r',s,s'\}=4}
 J_{rs}\overline{J_{r's}}J_{r's'}\overline{J_{rs'}}
 \ \le X^{-.2732+o(1)} .                             \tag{209}
\]
Only a logarithmic number of dyads intervene. This is not B287's four-$c$ test: here there are four **pair** entries, and their original sign factors occur twice at each kernel. Opening the trace by an absolute value on every term still loses up to $.0598$ in exponent at $d=1$. No estimate of (209) follows from the repeated-index result.

## B2. Bound the actual high core; exhibit the first uncontrolled interaction arbitrarily close to the AP depth

**Actual statement.** On the very same [B286](pass-286.md) upgraded bins,
\[
 -.119282<H_{\ge6}<.0000016 .
\]
Indeed $L_{\ge6}<.000562$: overcount its positives by **all** low subsets of sizes six and eight on the two-prime marks. The coefficients are at most $7/2$ and $49$ respectively, since $\kappa<.375$, $W_e\le8$. In [B285](pass-285.md)'s outward replay use $m=6,8$, $N=200$, $Y=z$ and $a<B_0-mz$ without the unmatched restriction, $J_6=1$, $J_8=14$. Both residuals satisfy $.001+d\le .001+.385-6z<3z$; this is an upper using the same marked-prime omissions and smaller sifting threshold, not a positive lower. The $12852,406$ boxes give respectively $56169672181839197,283674714$ units at $10^{20}$. Combine with B288's joint alias lower $>-.11872$ and B286's upper. Thus $L_{\rm true}+H_{<6}\ge .086882$ (strict $.088562$) suffices. Its same-bin **signed** price is open.

**Different statement: obstruction in the integer relaxation only.** Even matching every divisibility label and its first log moment through the full $.8905$ level, all low atoms, all higher-order aliases and several measured gross bounds can miss a switch in the **first** high order, inside $(.8905,.8905+\epsilon)$ for any fixed $0<\epsilon<.008$. This strengthens [B276](pass-276.md)'s location diagnostic. It does not match the true reduced-root law or impose $Q=n+k^2$ and $\Theta(n+k)$.

Take $Y\asymp X^2$ and primes $a,b,u,p$ asymptotic to the powers of $X$ with exponents $.235,.285,.520,.3705+\epsilon/2$ respectively. For each subset of $\{a,b,p\}$ and separately of $\{u,p\}$, let $s$ be the product of its primes. Give that subset a probability measure on $Q$ by multiplying $s$ by a prime bracketing $Y/s$, mixing the two bracketing choices to have mean $\log Q=\log Y$. For the empty subset first include a fixed prime at exponent $.891+o(1)$ in $s$ so even these outputs are composite. Every added factor exceeds $X^{.8905}$. Indeed the last target prime has exponent at least $1.1055+o(1)$; [Baker–Harman–Pintz, Theorem 1](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf) brackets it within $O((Y/s)^{.525})$ as in B276, so $|Q-Y|<X^{1.48}$. All factors are distinct and above $X^{.0464}$.

Use the even-cardinality subsets in one measure and the odd ones in the other, counting parity **before** padding. In either cube each $d\le X^{.8905}$ can only see a proper subset since the full product exceeds the level. Toggling a missing coordinate shows the two sides match $\int1_{d\mid Q}(\log Q)^j$ for $j=0,1$. This applies separately to each cube with equal mass per subset. Only $ab$ and $u$ are eligible marks, in the respective cubes. If $p$ is present it is the only counted cofactor prime, above $\beta$ and the survivor cutoff. Thus the only possible high atoms are $abp$ and $up$, at precisely the claimed product exponents.

**Calibrate without claiming prime data.** Use $L=\log X$ as log unit and total probability one in place of the physical measure normalized by $V_D$. Set $J=\log(Y/(ab))/L$, $K=\log Y/L$. Assign $.1024/J$ to each chosen subset in the first cube and $.050/K$ in the second. In both measures add a common mass $.135/J$ at a site law using $ab$ and two more primes of exponents $.070+o(1),.0905+o(1)$, completed by the same bracketing rule. Here only $ab$ is eligible, both extras and their product fit the low cutoff, and $D=2$. Fill the remaining positive mass with the padded empty-subset law. All log-moment equalities persist.

Both sides have $M_2/(LV_D)$ analogue $.2374$, $N=.050$, no aliases and no high core. The common added site's linear correction $\kappa W/2$ times its marked log mass tends to
\[
 C=.135\,\frac{.34}{5-1.1111/.369}\left(2-\frac{.1605}{.369}\right)>.0361 .
\]
This alone clears B283's $.035$ small-singleton credit. The zero mode tends to $.2374-.050-2C>.115$. Both low sums tend to $3(.1024-.050)-(.135-2C)/2>.1258$. Yet the even side has the pair mark with prime quotient and the surviving prime mark with composite quotient; the odd side reverses those statuses. Thus the two $W$ values in these units are $+.1024,-.050$ respectively, and $H_{<6}$ is $+3.5(.050)$ versus $-3.5(.1024)$. The full three twists total more than $.30$ on one side and less than $-.23$ on the other.

This is a limitation on these **summaries**. The incidence frequencies here need not match any actual AP main terms and the construction is not a row of the problem. It provides no counterexample or price for the genuine remaining high correlation.

**Mutual checks.** B2 replayed the compressed entry bound, spectral inequality, repeated-index count and remaining signed test. B1 replayed the two directed integers, true core prices, cube parities, log matching, bracketing support and calibrated signs. Internal checks only. Signed: sun_r52_b1 and sun_r52_b2.

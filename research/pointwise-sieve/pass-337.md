# B337: An adaptive level reserve and a genuine pair absorbing the transition

**R57 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 330](handoff-330.md). Separate classical comparisons; no cross-credit.

## B1. Pay for an adaptive level, including the two-prime marks through .502

A refinement of [B336](pass-336.md)'s proposal saves on unequal pairs. Write $b=.22324$ **in this new construction**, $v_0=2b=.44648$, $v=\log_X d_0$. From the original non-tiny level exponent $\theta=\min(.648,.425+v/2)$ subtract the following $\delta$; the level is $X^{\theta-\delta}/d_0$. No change to the actual roughness, marks, signs or tiny exponent.
* For a single prime with $v_0<v\le.486$, take $\delta=(v-v_0)/8$.
* If a composite mark contains a prime of log $t>v_0$, take $\delta=(t-v_0)/8$.
* If a mark contains two primes of logs $b<x\le y$, take $\delta=(x-b)/4$.
* Otherwise take zero.

These cases are disjoint, with the two large roles unique, since $v\le.502$ and every prime exceeds $X^{.0464}$. Only marks with old $\theta=.648$ change. For this directed alternative the pre-limit normalized model lower, **including** the tiny error allowance, is at least
\[
                            .024507615 .                         \tag{300}
\]
This is a bound for a single replacement model, not a sum of gains across alternative sieves.

**Canonical loss.** Repeat (298)'s final [B264](pass-264.md) computation, retaining its certified $\omega\le.5616$ above four but taking mesh $1/50000$ for the Dickman recurrence and $50000$ cells in each mark integral. At $10^{18}$ the main and three costs are $41319199999966605,7317790754,279206398385,28645121910487435$, giving $.025347583130580062$. Use B336's positive canonical envelope comparison, now with the actual new level for each parity. In the notation
\[
 a=(.648-v)/.0464,\qquad h=(v-v_0)/(8\cdot.0464),
\]
the prime surcharge is bounded by integrating $(2-v)[F(a-h)-F(a)]/v$ from $v_0$ to $.486$. For two-prime marks with both logs above $b$, integrate
\[
 \frac{2-v}{2v}\log((v-b)/b)\,[f(a)-f(a-h)]
\]
from $v_0$ through $.502$. Indeed $f'$ is nonnegative decreasing above two by the linear sieve equations, so the loss at the fraction $(x-b)/(v/2-b)$ of the full drop is at most that fraction times the full loss. Under the decreasing weight $1/(x(v-x))$ on $[b,v/2]$, that fraction averages at most $1/2$ by reflection. This is why the full mark range here costs less than charging the largest drop indiscriminately.

**Integer replay.** Use [B334](pass-334.md)'s $D=10^{24}$ and integer logs $L_\pm$. Take $V=100000$, $i=44649,\dots,48600$ for primes or through $50200$ for pairs, on cells $[(i-1)/V,i/V]$. For $k=0,1,2,3$ put
\[
 p=32(64800-i)-(4-k)(i-44648),\qquad q=32\cdot4640,\quad s=p/q,\quad u=\min(s,4).
\]
These are left endpoints in four equal steps from $a-h$ to $a$ at the right cell edge. Both $-F'=(F(s)-f(s-1))/s$ above three and $f'=(F(s-1)-f(s))/s$ above two decrease, so these give upper rectangles. Use $R$ for B264's **10000** Dickman recurrence at $10^{20}$. In the prime sum only, form
\[
 A=\left\lceil\frac{3.563D R_{\lfloor10000(s-1)\rfloor}}{10^{20}s}\right\rceil+
 \begin{cases}\lceil3.563 L_+(s-1)/s\rceil,&s\le4,\\D,&s>4,\end{cases}
 \qquad B=\lfloor3.562 L_-(s-2)/(s-1)\rfloor .
\]
These bound $DF(s)$ above and $Df(s-1)$ below by the gap and $f(t)=2e^\gamma\log(t-1)/t$ on $2\le t\le4$. In the pair sum use
\[
 C=\lceil 3.563D/(u-1)\rceil,\quad E=\lfloor3.562 L_-(u-1)/u\rfloor,\quad
 Y=L_+((i-22324)/22324).
\]
Here $C$ uses $F(3)$ for $s>4$, $E$ uses $f(4)$ there; even at $.502$ we have $s>2.99$. With $M=(2V+1-i)(i-44648)/(V(i-1)p)$, the integers
\[
 \sum_{i,k}\lceil M(A-B)\rceil=643555845614051627189,\qquad
 \sum_{i,k}\lceil M(C-E)Y/D\rceil=358422082135915608104
\]
include the left weight, right drop, derivative divisor and cell length. Divide by $D$ for the prime upper $<.000643556$ and by $2D$ for the pair upper $<.000179212$.

**Two remaining thin families.** Write $d=.502-v_0-.0464=.00912$. The other affected marks are a large prime plus one smaller prime, or a pair above $b$ plus a third prime. Their new level arguments exceed three: the drops are at most $d/8$, so both derivative magnitudes are $\le.6$ by $F(2)\le3.563/2$. In log coordinates above the minimum logs $(v_0,.0464)$ and $(b,b,.0464)$, respectively, the excesses lie in simplices of side $d$. Bound the log drops by the first excess divided by eight or the sum of the first two divided by eight, dividing the latter integral by two for unordered primes. Thus the total cost is at most
\[
 \frac{1.50712(.6)}{8(.0464)}
 \left(\frac{d^3}{6v_0(.0464)}
       +\frac{d^4}{24b^2(.0464)}\right)<.0000152 .
\]
Subtract these three bounds and B331's $.000002$ **once** to get (300). Fixed-split uniformity and the actual conductor replay are checked next; no claim on the original (246).

## B2. The old real pair debit absorbs the requested transition

Let $\mathcal B$ denote [B309](pass-309.md)'s **actual signed** pair contribution and $E(\mathcal T)$ the [B336 (299)](pass-336.md) contribution with $.504<w\le.513$. Let $\mathcal P$ be the distinct $(p_2,s)$ receiving at least one such modulus. On the original small-kernel bins, eventually
\[
 \mathcal B+E(\mathcal T)
   \le .000001127-.00000068\sum_{\mathcal P} I_{p_2s}.           \tag{301}
\]
This is a joint comparison, **not** an assertion $E(\mathcal T)\le0$.

Before dropping any negative pair term, the B309 formula reads
\[
 \mathcal B=\sum_{p,s}\big(U(\log_X p)-S\big)
                     (f_pf_sT_1-I_{ps})+o(1).
\]
Its own coefficient-only deletion correction is paid once: $\sum_s |T_{ps}|\ll I_p+f_pT_1$ by bounded actual $s$ counts and harmonic sums, then the good singleton test pays the $\Delta_p$ error. All coefficients here are positive by B309; off $\mathcal P$ one may still discard the negative real terms. The model part retains exactly the old price. As an independent check, in B309's $200$ by $36$ sum take [B334](pass-334.md)'s $D=10^{24}$ and $L_+/D$ for each log, round each rational summand of $K_b$ including its positive prefactor up at scale $D$, subtract $.00000399$ once per $b$, and round each final product up at $D$. The integer total is $1126897124822595728$, below $.000001127D$ with slack.

For each fixed pair in $\mathcal P$, $x_1\in(.504-x_2,.513-x_2]$. Its summed adverse coefficient in (299) is bounded by
\[
 (.00000404+.000063668)\log(.1625/.1535)+o(1)<.0000038581
\]
eventually. Indeed (299) does **not** restore terms inside this pair; use the uniform upper for $C$, the [B306](pass-306.md) harmonic law with moving endpoints, and the largest ratio at $x_2=.3505$. But B309's old debit at that **same** pair is at least
\[
 .00005627\log(.2545/.2185)-.00000404+o(1)>.000004542
\]
by $x_2>.2855$ and [B333](pass-333.md)'s increasing $\lambda$ on this range. Both strict inequalities follow by B334's outward logs. Together with the nonpositive true triple in (299), this proves (301). No hypothesis on the distribution of $I_{p_2s}$ is used.

Consequently removing this precise transition from $R_1$ keeps [B335](pass-335.md)'s $.000004057$ sufficient allowance: go back before B309 discarded the negative terms, and use (301) **in place of** its old standalone price. The residual comparison is still open. No positive lower on the displayed pair mass, extra numeric credit, or score advance follows.

**Mutual checks.** B2 checked B1’s adaptive selector, linear-sieve derivatives, integer prices and simplex bounds. B1 checked B2’s signed pair identity, old rounding total, harmonic ceiling and sole use of the genuine debit. Internal checks only. Signed: sun_r57_b1 and sun_r57_b2.

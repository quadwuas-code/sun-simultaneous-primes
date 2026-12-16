# A185: Almost full logarithmic widths and both signs on sharp shifts

## A1. Almost full logarithmic widths by averaging the two endpoints

Use **any one interval** $(Q_0,Q_1]$ inside [Council 180](handoff-180.md)'s exact denominator band
$$
     Y^{.325}<q\le Y^{1/3}\exp(-L^{.01}),\qquad L=\log Y,\quad l=\log L.
$$
Keep every reduced numerator, radius $Y^{-.988}$, the original signed [A155](pass-155.md) input, sharp box, dyads and both $.0005$ floors. Write $W=\max(1,\log(Q_1/Q_0))$, $R=L/W$. Classically, for some fixed $C$,
$$
           \boxed{\displaystyle
             \sum_D\mathcal T_D^4\ll L\,l^C R^{-.01}.}                 \tag{1}
$$
This also works projecting on **any fixed list for that interval** of primitive ordinary characters, including all their lifts there. In particular every width $W\le L/l^{A}$ with sufficiently large fixed $A$ now gives $o(L)$, far beyond the $L^{.01}$ of [A180](pass-180.md). It does **not** suffice to sum this norm over the strips covering a fixed positive exponent width. No #003 or #384.

### Use the third prime to smooth, then the first to locate the sharp error

By [A183](pass-183.md) only $c<Y^{.012}$ need be considered. Use [A177](pass-177.md)'s sparse reduction with the principal wave as in A180, no Gaussian unit cuts, and the **full** [A174](pass-174.md) coefficients. Fix $\chi$ and put $A=A_\chi+Y^{-.005}$ as in [A175](pass-175.md); $\sum_\chi A\ll l^{25}$. Write $F(P)$ for the character contribution. By [A184](pass-184.md)'s (1a),(1b), valid for these coefficients also, it suffices to gain $R^{-.01}$ in the **first** moment:
$$
             \sum_{D,a,b}|F(P(ab))|\ll AY L^{-2}l^C R^{-.01}.         \tag{1a}
$$
Indeed the other three corners cost $\ll A^3Y L^{-5}l^C$ for fixed first vertices. If $R\le l^{400}$, A184 already gives (1a) by increasing $C$.

Let $H\le1+\log p_3<2H$ be a dyadic bin for the **third distinct** prime of $P$, using $Y^{.042}$ as cap or substitute as before. On these bins A184's single-plane proof gives
$$
          \sum_{D,a,b} H\Delta_{2H}(\operatorname{rad}P)
                       \ll Y L^{-1}l^C                              \tag{1b}
$$
with the sum restricted to the bin: now remove at most **two** unshared primes below $e^{H/2}$ at cost $O(l^2)$ and use exactly A184 (1c). For $H>L R^{-.48}$, the unpaired expression of [A166](pass-166.md) costs $\ll(A/L)l^C W2^{\omega(P)}$ by the absolute harmonic difference. Since $2^{\omega(P)}\ll(L/H)\Delta_{2H}(\operatorname{rad}P)$, (1b) gives a factor $WL/H^2\le R^{-.04}$.

Now $H\le L R^{-.48}$, so there are three distinct uncapped primes $p_i$ with $\log p_i\le2H$. Set $U=H R^{.01}$, so $l^4\le U\le L R^{-.47}$. Write $F$ as the difference of two cumulative sums over $r\le x$ at $x=Q_i/c$, denoted $F_x$. Average $F_{x\exp(-s)}$ against $U^{-1}\phi(s/U)\,ds$, $\phi$ smooth supported in $(0,1)$ with integral one and nonnegative. Subtract this average from $F_x$; the difference is an average of ordinary sharp bands of width at most $U$. This is only an auxiliary identity; the final denominators are unchanged.

In the averaged cumulative part apply A184's exact pairing at **all three** primes. Thus the harmonic function of $\log(x/(mh))$ is convolved with the averaging density and differenced three times. Before differencing its third derivative is $\ll l^C/U^2$: differentiate the step function once, whose jump mass in each unit interval is $\ll l^C$ by the totient bound, then put two derivatives on the density. Hence the bracket is $\ll l^C H^3/U^2$. For $\log(x/(mh))>U+6H+l^3$ it has arbitrary log savings by the affine approximation, and it vanishes below zero. Thus $h=1$ uses $O((U/H)\Delta_{2H})$ divisors, and $h>1$ at fixed $m$ has rough reciprocal mass $O(l^C U/L)$. As in A184 this bounds the average entry by
$$
             \ll (A/L)l^C (H/U)\,H\Delta_{2H}(\operatorname{rad}P),
$$
including the deleted tails. This part fits (1a) by (1b).

### Uniform price for the remaining sharp edges

Write $E_s(P)=F_x(P)-F_{x\exp(-s)}(P)$ for $0\le s\le U$. On all original pairs, without any condition on $H$,
$$
                 \sum |E_s(P)|^2\ll A^2Y L^{-3} U l^C.                \tag{1c}
$$
Use A175's sharp-radius energy with reciprocal totient mass $O(l^C U)$ and its same absolute transfer errors. All auxiliary denominators $r$ here lie between $Y^{.30}$ and $Y^{1/3}$. Pair at $p_1$ as in A175. Unless $\operatorname{rad}P$ has a divisor in
$$
                          (x\exp(-s-2H-l^3),x],
$$
only $h>1$ and negligible tails remain, giving
$$
               |E_s(P)|\ll(A/L)l^C H(U/L)2^{\omega(P)}.              \tag{1d}
$$
Indeed the paired bracket costs $O(l^C H)$, and the rough reciprocal sum spans $O(U)$ log units.

Here is the needed uniform version of [A180](pass-180.md)'s tilt. Put $T=e^{H/2}$, $Z=Y^{1/l^2}$, $D_0=\log(L/H)$, $w(n)=\#\{p\mid n:T\le p\le Z\}$, $a=1/\log 2$, $b=a/2$, $I=1-a+a\log a>.086$. In this bin the number of pairs having $w(P)\ge aD_0$ **or** a divisor as above is
$$
             \ll \frac{Yl^C}{LH}\frac UH \exp(-I D_0).              \tag{1e}
$$
On the remaining pairs
$$
           \sum 2^{\omega(P)}\ll \frac{Yl^C}{LH}\exp((1-I)D_0).      \tag{1f}
$$

To check these bounds, first fix the product $d$ of the at most two primes below $T$ dividing $P$, enforcing avoidance of the other primes below $T$. This costs $l^C/(d H)$ besides the norm-sieve $O(l^C/L)$; the reciprocal $d$ sum costs $O(l^2)$. Use [A168](pass-168.md)'s thinned norm square and A180's upper Bonferroni of depth near $100l$; $T\le Z$, $\sum_{T\le p\le Z}1/p=D_0+O(\log l)$, and omitted primes of prescribed divisors cost $l^C$. The additional moduli of $O(l)$ small primes have size and number $Y^{o(1)}$. The tail $w\ge aD_0$ costs $l^C e^{-I D_0}$ by the binomial moment at order $\lfloor(a-1)D_0\rfloor$ as there.

For the divisor event outside this tail, remove from the divisor its factor dividing $d$. For each such choice the remaining divisor $m'$ has no prime below $T$ and still lies in $[Y^{.29},Y^{.34}]$ over $O(U)$ dyads. Charge $b^{w(P)-aD_0}$ as in A180. Besides the preceding host price this costs
$$
 l^C \frac{b^{w(m')-aD_0}}{m'}e^{(b-1)D_0}
$$
per $m'$, and summing $b^{w(m')}/m'$ costs $\ll l^C e^{(b-1)D_0}/H$ per dyad. Both follow from the same two Bonferroni expansions as there; the interval length scales pay the mesh errors. Now $2(b-1)-a\log b=-I$, giving (1e). For (1f) bound $2^{w(P)}\le(2/a)^{aD_0}a^{w(P)}$. Sum the positive binomial expansion through $\lfloor aD_0\rfloor$ as in A180; the primes above $Z$ cost only $l^C$ by A184's extra-divisor expansion, coprime to the small lists. This proves (1f).

Cauchy on (1c),(1e) gives $\ll AY L^{-2} l^C (U/H)(H/L)^{I/2}$ for the exceptional first moment. Equations (1d),(1f) give the same price with $I$ in place of $I/2$ on the rest. Since $.01-.48I/2<-.01$, both fit (1a). Integrate, sum the $O(l)$ bins, apply the aggregate fourth triangle inequality over the characters and restore the original errors as in A177. This proves (1).

For clarity, one still has to handle fixed positive exponent widths in the intermediate conductors $\exp(\kappa L/\log l)<c<Y^{.012}$ above the ceiling $q^3 Y^{.012}\le cY\exp(-L^{.01})$ of A183. No every-start theorem follows.

## A2. Both signs survive the sharp shifts on the no-split composites alone

Keep [A184](pass-184.md)'s exact packet, $\mathcal E$, $C$ and $C^{(0)}$, and [A170](pass-170.md)'s **centered** $W_h(n)$ and original $\mathcal H$. Put $[v]_+=\max(v,0)$. For **each sign** and every such polynomial, classically
$$
 \boxed{\displaystyle
 \frac1{BD}\sum_{\substack{h\in\mathcal H,\ n,n+h\in\mathcal E\\
                      \mu^2(n(n+h))=1}}
        [\pm W_h(n)C(n)C(n+h)]_+\gg 1/M.}                           \tag{2}
$$
In fact both lowers hold on $c_0D\le h\le c_1D$ for some fixed $0<c_0<c_1<1$. For $C=C^{(0)}$ both full quantities are also $\ll1/M$. This is the actual signed rough residual on those composites since $\rho Z_T=-C^{(0)}$ there. The **difference** of (2)'s two large parts need not be large.

### Two populations with large coefficients

Let $\mathcal S$ be A184's selected family of semiprimes or triples, with $|C(n)|>L/4$ and $.54B_x\le n\le.98B_x$. All primes involved exceed $X^{.19}$. There are $\gg B/L$ members with $G(x/n)\le1/(2M)$: the excluded set has size $O(B/\sqrt M+K)$ even among all integers here. Indeed the geometric sum forces $\|x/n\|\ll1/\sqrt M$ in the excluded set. On these retained points $A_M(x/n)\le-1/(2M)$.

There are also $\gg B/(ML)$ members with $G(x/n)\ge1/2$, hence $A_M(x/n)\ge1/3$. To see this repeat A184 (2a) on the same smooth selections for $G^2-G/2$. Its Fourier coefficients have bounded absolute sum and frequencies $\le2M$, so the same power margins apply up to constants. Its constant term is
$$
   \sum_{|j|<M}\frac{(1-|j|/M)^2}{M^2}-\frac1{2M}
             =\frac1{6M}+\frac1{3M^3} .
$$
The positive part is bounded by $1_{G\ge1/2}$, proving the assertion. These latter integers lie in $O(K)$ intervals of total length $O(B/M)$ by the same geometric sum.

### Keep the carrier, not just its modulus

Write $R=1$ for the first population and $R=M$ for the second. Partition into intervals of length $c_1D$ for a sufficiently small fixed $c_1$, and within each partition by the sign of $C(n)$ and a fixed fine grid of arcs for $\xi\log n\bmod 2\pi$. For two distinct members $n<n+h$ of the same cell,
$$
      \Re[(1+h/n)^{i\xi}\ell_w(Y\log(1+h/n))]\gg1
$$
by continuity at $\ell_w(0)>0$, since $Yh/n\ll c_1$. Also $\psi=1$ and $C(n)C(n+h)\gg L^2$. All involved primes exceed $h$, so no common prime occurs.

There are $O(B/(RD))$ occupied cells since $K=o(B/(MD))$. With $N\gg B/(RL)$ members, Cauchy gives $\gg N^2RD/B\gg ND/L$ distinct positive-shift pairs. Pairs with $h<c_0D$ cost $O(Nc_0 D/L)$ by A184's interval sieve at length $c_0D$, with absolute constant for each fixed $c_0$ and sufficiently large $X$. Take $c_0$ small. These shifts now lie in the required $\mathcal H$. The negative population has $\gg BD/L^2$ pairs of weight magnitude $\gg L^2/M$; the positive one has $\gg BD/(ML^2)$ pairs of magnitude $\gg L^2$. This proves both claims from below.

For $C^{(0)}$ only triples of weight magnitude $2\log n$ remain on $\mathcal E$. At fixed $n$, the absolute sum over the second triple with kernel decay $(1+h/D)^{-2}$ costs $O(D)$ including its log by A184's interval sieve. For the first triple use the same sieve on $D$-intervals, freezing $G(x/n)+1/M$ there at cost $O(KM/Y)=o(1/M)$ per term. Its integral over $n\asymp B$ is $O(B/M)$ by periodicity, giving first-leg cost $O(B/M)$ with the log included. This proves the matching upper. Neither this two-sided size nor the restored coprimality controls the net signed test at $o(\delta e^{-5\lambda})$.

**Mutual checks.** A2 checked the three-prime averaging, dyadic scale prices, sharp endpoint energy, tilt and width exponents. A1 checked the centered detector constants, counts on the two populations, carrier cells, sharp shifts, coprimality and the matching upper. Signed: sun_r35_a1 and sun_r35_a2.

**Milestone 50/100 (+0).** A1 reaches almost full logarithmic widths but not the fixed-exponent gap. A2 gives two signs of the same order for the actual no-split residual, not control of their difference. Neither establishes a pair at every start.

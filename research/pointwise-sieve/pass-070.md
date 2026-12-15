# B070: Long progressions, decoded erasure and two shrinking windows

**45/100 (+0).** The short-divisor estimate reaches near-linear cutoffs in mean, but can miss every genuine failure. The rectangular result allows a semiprime, or requires a hypothetical close zero for actual pairs. Neither gives a pointwise prime-pair lower bound. These are internal deductions.

## B1. The short divisor cutoff can approach $Y$ on long progressions; a decoded-erasure limit

Use [B069](pass-069.md)'s high-half weight $A$, $z=Y^c$ and genuine normalized projection $M(n)$. Let $Y^{.49}\le D\le Y$ in [B066](pass-066.md)'s $V_D$. Write
$$
 S_D(n)=\frac{\int(1-A)\mathcal I_n[V_D]}{U\int W},\qquad
 R_D(n)=\frac{\int(1-A)\mathcal I_n[\Theta-V_D]}{U\int W}.
$$
For **any** arithmetic progression $\mathcal P\subset(Y,2Y]$ of $T$ terms (no condition on its residues),
$$
 \frac1T\sum_{n\in\mathcal P}|S_D(n)|^2
 \ll Y^{o(1)}\left(\frac1z+\frac DT\right).                        \tag{1}
$$
For a singleton take step 1. As in B069 the estimate persists for any fixed sequence of linear weights bounded by a fixed power of $L$ in place of $\Theta(p)$. It does not allow those weights to depend arbitrarily on $n$.

For example take $D=Y^{1-2\epsilon}$ and $T\ge Y^{1-\epsilon}$ for any sufficiently small fixed $\epsilon>0$. Outside a power-saving fraction of this progression, $S_D=o(M)$ by (1) and B069's ineffective $M\ge Y^{-o(1)}$. At each of these starts a genuine failure in the window requires
$$
 R_D(n)=-(1+o(1))M(n).
$$
This follows from the exact decomposition $M+S_D+R_D$ of the normalized pair count. It is **not** a bound on $R_D$, nor a claim that the deleted fraction misses the actual short failures $F_s$.

### Denominator compression in both coordinates

Use B069's separated series and Fourier expansion. The arc comparison remains valid since $DR^2\ll Y^{1.02}$, so distinct centers are still separated by much more than $R/U^2$. For squarefree $q$ put
$$
 K_q(n,p)=\frac{\mu(q)}{\varphi(q)}c_q(n+(p-n)^2).
$$
The new ingredient suggested by B2 is to bound each compressed Fourier block by its entire **physical** operator, rather than use maximum entry sizes. The $q$ by $q$ matrix $K_q(n,p)/q$ on all residues has operator norm $\le q^{-1+o(1)}$: absolute row and column sums have this bound by expanding $c_q$ over divisors, since for every $d\mid q$ a monic quadratic in either coordinate has at most $2^{\omega(d)}$ roots modulo squarefree $d$. Explicitly the bound is $\sum_{d\mid q}2^{\omega(d)}/\varphi(q)$. The normalized double Fourier coefficient matrix is its two-sided unitary transform, so any submatrix obeys the same bound.

Write $n=n_0+rt$ on the progression. Group $q$ by $d=(q,r)$ and set $q=de$. By CRT, $K_q=K_d(n_0,p)K_e(n_0+rt,p)$. The first factor can be included in the input weights; their squared norm on $Y\le p\le4Y$ is now $\ll Y^{1+o(1)}/d$ by the same row bound, $d\le Y$ and $|K_d|\le1$. There are $Y^{o(1)}$ choices of $d$. On the second factor $t\mapsto n_0+rt$ permutes residues modulo $e$ and permutes the Fourier rows up to phases without changing their reduced denominators.

Group $e\asymp B$, and the two reduced denominators $u\asymp U_0$, $v\asymp V_0$ as in B069. Their lcm is $e$; in particular $U_0 V_0\gg B$. In the bilinear form of the combined matrix, bound each $e$-block by $B^{-1+o(1)}$ times the two restricted vector norms and use Cauchy over $e$. Each row coordinate occurs for $O(B/U_0)$ multiples of its denominator, each column for $O(B/V_0)$. Hence the combined norm is at most $Y^{o(1)}/\sqrt{U_0 V_0}$, including arbitrary bounded scalar coefficients depending on $q$. Applying the additive large sieve separately at the two denominator scales costs $\ll\sqrt{T+U_0^2}\sqrt{Y+V_0^2}$. Therefore after the $1/Y$ normalization and the input bound, the contribution to the mean square is at most
$$
 \frac{Y^{o(1)}}{d}
 \left(\frac1{U_0V_0}+\frac{U_0}{T V_0}
       +\frac{V_0}{Y U_0}+\frac{U_0 V_0}{TY}\right).
$$
Since $dB\gg z$, $B\ll D/d$, $T\le Y+1$ and $D\le Y$, this fits (1). Summing norms over blocks, $d$ and B069's absolutely summable twists costs only a subpower factor. The argument includes $e=1$.

### What the enlarged projection still cannot detect

Let $E\subset(Y,2Y]$ be any set of $N$ integer starts. In the **quadratic** prime argument only, artificially set $\Theta(m)$ to zero when
$$
 m-\lfloor\sqrt m\rfloor^2\in E.
$$
On $n/2<k<n$ this erases every witness for every $n\in E$. It does not change the genuine short-offset test through $\lfloor\sqrt Y\rfloor$ for the shell, since those outputs are $\le3Y$ and the deleted outputs have square root $\gg Y$. Indeed the decoded remainder is at most $2\lfloor\sqrt m\rfloor$. Keep $V_D$ unchanged.

Take $1\le P\le Y$ and **any** multiplier of absolute value at most 1 supported on the union of
$$
 |\alpha-a/q|\le P/(qY^2),\qquad q\le P,\quad (a,q)=1
$$
on the circle. Even if it adapts to the input or deletion, the alteration in its **unnormalized** high-half signed integral is at most
$$
 O_{W,V}(NP L^4).                                                   \tag{2}
$$
For one deleted start $n'$ write $m=j^2+n'$ with $j=\lfloor\sqrt m\rfloor\ll Y$. At fixed shift $\theta$ both the original linear-side polynomial and this deleted output polynomial on $a/q+\theta$ have the form of quadratic exponential sums with $O(Y)$ indices, coefficients $O(L)$ and a harmless constant phase. Their separate squared sums over all $a\bmod q$ are each
$$
 \ll q L^2\#\{j,j'\ll Y:j^2\equiv j'^2\bmod q\}
 \ll Y^2 L^2\tau(q).
$$
Indeed the map to $(j-j',j+j')$ modulo $q$ has fibers of size at most two, and at most $q\tau(q)$ residue pairs have product zero by summing gcds. Lift the residues using $q\le Y$. Cauchy in $a$, integration in $\theta$ and $\sum_{q\le P}\tau(q)/q\ll L^2$ prove (2), summing over deleted starts. Overlaps cost nothing extra in this absolute upper bound.

Thus for a single start one may use $P=Y/L^{10}$ and the change is negligible even against B068's $Y/L^2$ scale. For B069's possibly suppressed scale use $P\le Y^{1-\epsilon}$ for one start. More generally if $N\ll Y^{1-e}$ for any fixed $0<e<1$, choose $P=Y^{e/2}$ and B069's $\gamma<e/8$, so its arcs are inside the displayed union. Then (2) is $o(UM(n))$ at **every** input. This applies to the entire short-failure mask if one uses [C070](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/264ba7d80edbcc3697303fda6cf89e84b6cb7313/research/factor-geometry/pass-070.md)'s internal power exception estimate for the short witnesses. The short residual (1) is unchanged exactly. No artificial modification is being made to actual primes: this is a stop test for any purported argument that only needs the priced projections and short divisor control. A proof must constrain the remaining genuine long correlation in a way that fails on this shadow.

## B2. Localize both the starts and the high offsets

There is a fixed $\delta>0$ such that both assertions below hold on **any** rectangle
$$
 I=(x,x+J]\subseteq(Y,2Y],\qquad B=(u,u+K]\subseteq(.60x,.90x],
 \qquad Y^{1-\delta}\le J,K\le Y/100 .
$$
In particular $n/2<k<n$ throughout.

1. [B069](pass-069.md) holds with $k\in B$ and $K$ in place of $Y$ in its count (A), with no assumption on a Page zero. This includes its stronger unattenuated version for polylogarithmic input moduli. The large linear partner $p=n+k$ can still be a semiprime.
2. **If** the common Page zero has $w\le\exp(L^{.30})$ and $1-t^2\le c_*$ for a sufficiently small absolute constant, let $W$ be any multiple of $w$ up to $\exp(L^{.312})$. In every legal cell $n\equiv a,\ k\equiv b\bmod W$ with $\chi(a+b)=-1$, a positive fraction of those starts in $I$ have
$$
 \gg \frac{\Delta_Q K W}{\varphi(W)^2 L^2},
 \qquad \Delta_Q=1-\chi(a+b^2)t^2
$$
**genuine simultaneous-prime pairs** with $k\in B$. This includes either quadratic sign. Again many legal classes work at the same starts, by [B068](pass-068.md)'s incidence argument. This does not assert existence of such a zero.

The spectral qualifications of B069 and [B066](pass-066.md) remain. The reduction to equal side lengths $S=\min(J,K)$ costs only constants. If $J\ge K$, tile all but a remainder of the start interval by full blocks; if $K>J$, do so in the offset interval and double-count successful block–start incidences. In either case the full blocks cover at least half the longer interval. The containing sector above ensures the same angular estimates on every resulting square, even when the left endpoint of the start interval moves.

### Prime sums in a short radial band

We need a relative gain $S/Y$, not an estimate on the whole dyadic band. Use [Thorner–Zaman, Theorem 1.1](https://arxiv.org/pdf/2108.10878#page=1) with $\epsilon=.01$. For any fixed $\alpha_*>0$ used below, take $\delta$ sufficiently small in terms of it. On a scale $Y^{\alpha_*}\ll N\ll 10Y^2$, in every interval of length $\le C NS/Y$ inside a fixed positive compact multiple of $N$, the log-prime sum in a unit class $j\bmod q$, $q\le\exp(L^{.325})$, has density
$$
 \frac{1-\mathbf1_{w\mid q}\chi(j)v^{\beta-1}}{\varphi(q)}\,dv
$$
up to additive error $O_{\alpha_*,C}(NS Y^{-1}\exp(-L^{.327}))$, dropping the correction if no common zero. For length $h\ge NY^{-2\delta}$, their $\lambda h/\varphi(q)\ge N^{.90}$ eventually by (1.2), (1.7) there and the subpower modulus, and their exponential factor is $\ll\exp(-c_{\alpha_*}(L/\log L)^{1/3})$. Shorter pieces are trivial even with the log weight. Modulus one follows from two. A common zero at $Y^{.09}$ as in B068 enters their exceptional strip at every such multiple of $w$ since $1-\beta\ll L^{-1/2}$. Conversely any additional local correction would have $1-\beta'\gg L^{-1/2}$ by common Page uniqueness and be exponentially negligible on this band. Partial summation permits bounded-variation weights with the usual supremum-plus-variation cost.

Retain a common zero only through $\exp(L^{.31})$ now. In that case let $W\le\exp(L^{.312})$ be a multiple of $w$ and split the Jacobi divisors $e$ at $\exp(L^{.32})$. Otherwise take $W\le\exp(L^{.30})$ and split at $\exp(L^{.305})$, so no unretained conductor divides any small $eW$. These limits fit the preceding estimate. In the intermediate dropped range this gives the stronger attenuation factor $1$ in B069. Large $e\asymp F$ use the ordinary character large sieve **on a translated support of length $Z$**, where $Z=YS$ for $1+4Q$ and $Z=S$ for $4p-1$, up to constant factors. For bounded coefficients up to fixed log powers the cost after harmonic summation as in B068 is
$$
 \ll L^{O(1)} Z(F^{-1/2}+\sqrt{F/Z})
$$
by Cauchy and the squared-norm bound $Z L^{O(1)}$. This absorbs all required relative factors: the first term beats fixed powers of $W$ and $\Delta_Q^{-1}$ by the split, the second saves a power since $F\le Y^{.47058}$ or $F\le Y^{.999}$ respectively and $\delta<.0005$.

### Both reverse distributions on a square

Use the proof of B068 in the square of side $S$, area $S^2$. For the $\Theta(Q)$ test, use radial mesh $Y^{-3\delta}$, transitions $Y^{-7\delta}$ and angular degree $\lceil dW Y^{8\delta}\rceil$. The combined constant-mode edge error is now $O(Y^{2-3\delta+o(1)})$, and the radial weight $S/(2\sqrt Q)$ has size and variation $O(S/Y)$ on the translated $Q$-band of length $O(YS)$. The preceding estimates prove the main term with the $u$-integral in B068 replaced by the integral over the offset interval. Its same finite Type I/II inequalities retain strict margins for sufficiently small $\delta$: the additional powers of $Y$ are still $O(\delta)$ in the exponents. The total nonzero-mode cost can thus be made $o(Y^{2-3\delta})$.

For the integer switch the $p$-band has length $2S$ and the trapezoid has supremum and variation $O(S)$. Fixing other factors of product $m$, prime summation occurs on a band of length $\le 2S/m$ at scale $N\asymp Y/m\gg Y^{.10}$. Thus the error above, with the length weight, sums to $\ll S^2\exp(-cL^{.327})$ before small class and harmonic losses, by the same reciprocal bound. Replacement of each variable separately, including all partial intervals for ordering and factor cuts, therefore gives B068's integral and shape constants at area $S^2$. CRT rounding $Y^{1.999+o(1)}$ and unrestricted nonsquarefree cost $Y^{1.90+o(1)}$ remain negligible. This proves the local first moments in B069 and in B068's double-negative genuine result.

The ordinary cap uses the same sieve on length $S$, with unchanged rounding. For the suppressed cap in B069 use a fixed smooth majorant on the translated interval scaled to length $S$. In [B062](pass-062.md)'s comparison at lengths $D=Y,Y^{1.05}$ take $(Y/D)W_0((Yk/D-u)/S)$; its integrals match, and the same determinant, subgroup and orbit counts apply. As in B066, derivatives of fixed order $i$ lose $O_i((Y/S)^i)$ so the [Grimmelt–Merikoski, Theorem 2.1](https://arxiv.org/pdf/2505.00493#page=8) discrepancy loses at most $(Y/S)^{O(1)}$ and the longer Poisson ratio is still $\gg Y^{.026-o(1)}S/Y$. Choose $\delta$ small enough that the summed error is power-smaller than $S$. The translated $X_n$ moments are unchanged. This yields the corresponding positive fractions and proves assertion 1 and the double-negative part of 2.

### Mixed-sign genuine pairs: pay both length savings in the same debit

Take $\chi(p_0)=-1,\ \chi(Q_0)=+1$, $\Delta=\Delta_Q$. Restrict $p$ to $(x+u+S/2,x+u+3S/4]$ in class $p_0\bmod W$, with smooth nonnegative weight on $n=p-k$ supported in $(x,x+S/4)$, scaled to this length as in B066. Then $k\in B$. The [B064](pass-064.md) transposed argument uses $2W$ in the oriented progression, deleting the factors at the extra primes of $W$ exactly as in B069. The negative sign still excludes the matching kernel. For $\asymp S/(\varphi(W)L)$ such primes the rough weighted parent is $\asymp\Delta S R_p^{(W)}/W$ per prime. The average of $R_p^{(W)}$ is $\gg W/(\varphi(W)L)$ by B064's logarithm and Jensen argument: use the short-band prime formula for small symbol primes, the large sieve with $Z=S$ above the split. The rough exponent $\alpha$ is fixed first, and $\alpha_*<\min(\alpha,.10)$ in the prime estimate. Thus the aggregate lower is $\gg\Delta S^2/(\varphi(W)^2L^2)$.

In [B067](pass-067.md)'s composite overcount $A(Q)$ restrict $Q$ to the single radial band $u^2<Q\le (u+S+1)^2$ and its prescribed unit class modulo $W$. For any earlier product $m'$ the last split prime lies in a band of length $O(YS/m')$ on scale $\asymp Y^2/m'\gg Y^\alpha$ when nonempty. The short-band estimate gives
$$
 \sum_Q A(Q)\ll_\alpha \Delta^2 YS/(\varphi(W)L):
$$
one factor $\Delta$ from that last class and at least one from the earlier split-prime reciprocal sums. The same short estimate with $eW$ in the small-symbol calculation, and the large sieve with $Z=YS$ for the rest, retain B067's Jacobi replacement with a further $S/Y$ gain. Indeed before the angular prefactor the errors are $\ll_\alpha YS\exp(-cL^{.32})$ after summing the small classes and the large tail. Use radial bins of width $S$ in $\sqrt Q$, with the same angular length $10S/Y$ throughout. The harmonic and rounding errors in B067 are negligible since $2\delta<\kappa$ there and $W=Y^{o(1)}$. All constants are uniform in the band location. The upper sieve on $p$ now gives total composite charge
$$
 \ll_\alpha \Delta^2 S^2/(\varphi(W)^2L^2)
     +o(\Delta S^2/(\varphi(W)^2L^2)).
$$
Choose $c_*$ small after these constants. The same length-$S$ cap and second moment finish assertion 2. In particular power localization is not concentration on a prescribed thin failure mask.

**Mutual checks.** B2 checked B1's physical operator and progression reductions, including the unit denominator, normalization and arc separation, the deletion estimate at even moduli and C070's scope. B1 checked B2's two short-interval PNT thresholds, relative Page scale and conductor cutoffs, translated character sums, smooth cap, angular debit and unequal rectangles. Both sign off on these scopes. Stop after B070 for council.

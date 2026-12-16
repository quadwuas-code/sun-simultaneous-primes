# A209: A tilted endpoint test and a window of the actual sample spectrum

## A1. Two bounded competitors: a three-zero spacing test and an off-center projection

Keep [A208](pass-208.md)'s classical exact match with $\Delta\le48$, both norm floors and at most two competitive outer zeros in [A200 (1)](pass-200.md). Let $d_0$ be the best central deficit and $D$ the smallest deficit on the leading list. The [A195 (1)](pass-195.md) lower on positive measure follows in **any** of these cases, beyond the one-competitor result:

1. Either outer deficit is at least $75$.
2. Both outer deficits are at least $d_0+6$.
3. There are two central entries, the outer frequencies have opposite signs, and the better outer deficit is at most $D+.10$.

The third test has no large-frequency threshold. It is not the general four-wave inequality. As before choose $J$, then a sufficiently large $R_0$ for [A205](pass-205.md) if at most one competitor lies through it; henceforth take both through $R_0$. Case 1 is precisely [A207](pass-207.md)'s last omission: the gap there was used only to force the large deficit.

### Central reserve in Case 2

Normalize by removing $e^{-d_0y}$. The central product average has modulus $>.83$ at some scale. This holds by A207 unless the companion has deficit within six, in which case the gap $t$ lies in $(123,144]$. With $q=\log c/\log Y\in[.003,.006]$ put $x=497y/1500-5q/6$, $f(z)=\sqrt{1-\min(0,\cos z)^2}$. Each midpoint factor has modulus at least $f$ of its angle by [A197](pass-197.md). The following short grid calculation uses only five scales:
$$
 \min_{i,j}\max_{0\le k\le4}
       f(tx)f(t(y-x))>.8924,\qquad
 \begin{cases}
 t=123+.02(i+1/2),&0\le i<1050,\\
 q=.003+.0001(j+1/2),&0\le j<30,\\
 y=1+k/80.
 \end{cases}
$$
Indeed looping in the indicated order gives minimum between $.89252$ and $.89254$. The function $f$ is 1-Lipschitz (it is $|\sin z|$ on the negative-cosine arcs and one elsewhere). The total interpolation cost is at most $1.05\cdot.01+144(5/3)\cdot.00005=.0225$; A197's width cost is at most $.020742+o(1)$.

With two central entries the combined perturbation costs at most
$$
 (2e^{-1.92}+.046)(2+2e^{-3.90}+.0033)+2(2e^{-3.90}+.0033)<.782
$$
using [A200](pass-200.md)'s $p_*,q_*$ after charging the companion. With only the match replace the two standalone factors $2$ by $1$ (not the number of outer entries) and $.046,.0033$ by $.092,.0066$, costing $<.46$.

### Case 3 forces two gaps beside the center

By Case 1 take both outer deficits below $75$. The central gap exceeds $52$ by [A207 (1)](pass-207.md): the pair with ceilings $48,87$ at half-gap $26$, $h=.012$, polynomial parameter $.85$, costs $>.01410$. Moreover each outer entry is at distance **greater than 295** from the nearer central frequency. Indeed take $b$ at that central frequency and $h=.00575$, polynomial parameter one in A207. The budget is $<.010041$, whereas for either assignment of $48,87$ to $d,d'$,
$$
     F_h(d,0)+F_h(d',144)+F_h(75,295)>.010053.
$$
Use A207's recursion through degree 18 with remainder bounded by $h(1.8)^{19}I_{19}/19!<10^{-9}$ here. Monotonicity in $d$ extends to $h|z|\le1.70$ by the decreasing lower polynomial $1-w^2/2+w^4/24-w^6/720$ for $\cos w$ on $w\ge0$. Its mean at $w=1.70r$ under $r e^{-r^2}\,dr$ normalized to probability is $1-1.70^2/2+1.70^4/12-1.70^6/120>0$, and decreasing reweighting only increases this mean.

### Tilt beyond the extreme

Reflect signs if necessary so the better outer frequency $T$ is the rightmost. Its sorted distances $D_i$ to the four entries are bounded below by $0,295,347,642$ by opposition. Remove $e^{-Dy+i(T+78)y}$ and average at $y=1.025$ plus two independent symmetric uniforms of radii $a=.01475$ and $b=.01025$. The self term has mean of modulus at least
$$
 e^{-1.025\cdot.10}\operatorname{sinc}(78a)\operatorname{sinc}(78b)>.641,
 \qquad\operatorname{sinc}(x)=\sin(x)/x.
$$
Indeed $|\operatorname{sinc}(x+it)|\ge|\operatorname{sinc}(x)|$ by $\sinh^2 t\ge t^2$.

For fixed strip coordinate in [A206](pass-206.md), the other terms have absolute phase slope $\nu\ge78+.329D_i+2D_j/3$ and damping rate $\lambda\ge0$. Their modulus at $1.025$ is at most $e^{-\lambda}$ since the slot lengths at $y=1$ are positive. Thus each averaged modulus is bounded above by
$$
 W(\nu)=\prod_{r=a,b}\max\{|\operatorname{sinc}(r\nu)|,1/\nu\}.
$$
Indeed $\sinh^2(r\lambda)\le r^2(e^\lambda-1)$ for $r\le1/2$ by comparison with $\sinh(\lambda/2)$; split the factor $e^{-\lambda}$ equally between the two complex sinc multipliers.

Here are reproducible numerical envelopes for this single function. For each lower endpoint $l$ loop over $100l\le i<75000$, updating the maximum with $W((i+1/2)/100)$.

| $l$ | Grid maximum below | Uniform upper for $\nu\ge l$ |
|---:|---:|---:|
| 175 | .11193 | .113 |
| 192 | .05040 | .051 |
| 274 | .02257 | .023 |
| 600 | .01164 | .0125 |

The Lipschitz constant is at most $(a+b)/2=.0125$ by $|\operatorname{sinc}'|\le1/2$ and $1/l^2<b/2$. Above $750$ use $1/(ab\nu^2)<.01176$. For both grids in this pass use [A205](pass-205.md)'s range-reduced sine and cosine bounds; evaluate $f$ by the sine form on the negative-cosine arcs. Arguments are below $150$, so even $10^{-7}$ absolute evaluation error fits the indicated roundings. These are internal numerical checks only.

Among the other fifteen orders one each can use the $175,192$ bounds (the two central short slots paired with the endpoint), three the $600$ bound (opposite outer long slot, any nonendpoint short slot), and the other ten the $274$ bound. Thus the total is at most $.4315$. Including the $<.20$ above-curve cost from A208 leaves margin $>.009$ somewhere on the scale interval. For Cases 2 and 3 apply A197's rotation on a fixed subinterval, retaining $.005e^{-50.4}>e^{-57.2}$ and taking $R_*$ sufficiently large last. Neither external zero premise is used; there is no assertion of an actual matching zero or contradiction to Sun.

## A2. A whole frequency window, including the moving carrier

Use [A208](pass-208.md)'s external premise (RH suffices), no LPZ or local replay. Let $W\asymp V$ be an integer exceeding the diameter of the sample support, and put $H=\lfloor X^{.1958}\rfloor$. For $|\gamma|\le T_0$ set $Z_v^{(\gamma)}=(v/V)^{-i\gamma}Z_v$, with $Z_v$ from [A206](pass-206.md), extended by zero. Thus $\gamma=\xi$ gives **the original $g_0(v/V)$**. Uniformly for every packet, translate, cutoff and interval $I$ of at most $H$ consecutive residues modulo $W$,
$$
 \boxed{\displaystyle \frac VW\sum_{a\in I}
  \left|V^{-1}\sum_v Z_v^{(\gamma)}e(-av/W)\right|^2
           \ll X^{-.0004}/M^2.}                                      \tag{2}
$$
The full grid would be exactly the assigned square. The number of windows required still defeats the saving.

### The dual amplitude can move faster than the square-root scale

Test against $b(v/V)e(\alpha v)$ for any real $\alpha$, where $b$ is smooth on the fixed positive range and $b^{(j)}\ll_j X^{o(1)}H^j$ for each fixed $j\ge0$. We claim
$$
 \left|V^{-1}\sum_v Z_v^{(\gamma)}\overline{b(v/V)e(\alpha v)}\right|
              \ll X^{-.0004}/M.                                     \tag{2a}
$$
In A206's $C(n)$ take $c_p=1$ and insert $b(n/(pV))(n/(pV))^{i\gamma}$ in each summand. The constant detector contribution to $Q_G(C)$ is $\ll X^{o(1)}/(MD)$ by A208's separated prime transform with arbitrary bounded partner. In A206's linear Poisson expansion insert $b(y/(pV))(y/(pV))^{i\gamma}$ and replace the packet factor by
$$
               w((2\pi y\lambda+\gamma-\xi)/Y).
$$
Indeed freeze $b$ at $y/(pV)$, but linearize $\log(n/y)$ to $(n-y)/y$ in the new phase, keeping this linear term inside Poisson. On $|n-y|\le D X^{.001}$ the errors before summation cost $X^{o(1)}(HDX^{.001}/B+T_0(DX^{.001}/B)^2)\ll X^{-.42}$; the absolute original kernel row sums are bounded with marked multiplicity and the remaining tails negligible. We still have $|k|\ll UE$, $E=T_0/B$, though $k=0$ is now possible.

In the centered square the new powers of $y$ cancel exactly. For a detector harmonic $j\ne0$ write $F=K|j|$. Only $B|\lambda-\lambda'|\ll F$ matters by parts since $H+T_0/Y\ll F X^{-.12}$. Equal primes are nonstationary as in A206. Each retained integral for unequal primes now costs
$$
             X^{o(1)}(F^{-1/2}+H/F)
$$
before the $1/(pp')$ factors. Indeed the amplitude and first derivative in $u=y/B$ cost $X^{o(1)}$ and $X^{o(1)}H$ respectively. Take the part of phase derivative at most $\sqrt F$ in modulus by length. Elsewhere integrate by parts once: since the second derivative has size $\asymp F$, the inverse first derivative has integral $O((\log F)/F)$, and its variation costs $O(F^{-1/2})$.

A206's moving-interval inverse count applies with $F$ replacing $R$, hence the centered cost at this harmonic before detector weight is
$$
 \ll X^{o(1)}(1+EF/U)(F^{-1/2}+H/F)\ll X^{-.0558}.
$$
Indeed $E\sqrt F/U\le X^{-.06416+o(1)}$ and $EH/U=X^{-.055866\ldots+o(1)}$. The absolute detector weights sum to at most one, so Cauchy against $Q_G(F_{\rm bal})\ll X^{o(1)}/M$ gives (2a), with strict exponent slack before rounding.

### Build the test from the samples, not an arbitrary Fourier vector

On the $W$ grid write $P_I$ for orthogonal projection onto $I$. By [A196](pass-196.md)'s detector argument write $Z^{(\gamma)}=Z'+Z''$ with $\|Z'\|_\infty\ll X^{o(1)}/M$ and $V^{-1}\sum|Z''|^2\ll X^{o(1)}/U$: remove rows where the full detector mean exceeds $4/M$, using the same Poisson majorant on the fixed positive support of $\phi$. Take $b(v/V)e(\alpha v)=M(P_I Z')_v$ with $\alpha$ the first grid frequency of $I$ in turns per sample. This is admissible: after demodulation the continuous extension is convolution with $W^{-1}\sum_{0\le l<|I|} e(l(Vr-v')/W)$ against $M Z'_{v'}$ on one period. The absolute kernel sum over $v'$ is $O(\log W)$ uniformly in real $r$ by the geometric series; partial summation after $j$ derivatives costs at most $O_j(H^j\log W)$. Thus (2a), subtracting the negligible $Z''$ pairing by Cauchy, gives $M V^{-1}\sum |P_I Z'|^2\ll X^{-.0004}/M$. Restore $Z''$ by contraction and apply Parseval to obtain (2).

**Mutual checks.** A2 replayed the central grid, three-zero masses, shifted-window envelopes and perturbation costs. A1 checked the transformed packet, derivative tolerance, rare rows and bounded projection kernel. Internal checks only. Signed: sun_r40_a1 and sun_r40_a2.

**Milestone 50/100 (+0).** A1 covers further bounded cases under the hypothetical match, not the general four-wave problem. A2 pays a full frequency window, not all windows together. Neither proves a prime pair for every start.

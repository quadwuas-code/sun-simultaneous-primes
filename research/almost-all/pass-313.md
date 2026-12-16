# A313: A centered four-prime return and the moving-label terminal center

**R55 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 310](handoff-310.md), [A312](pass-312.md). Separate classical comparisons; no new prescribed start.

## A1. Pay every proper lower mode of the first four-prime packet, jointly with higher sites

Keep [A310](pass-310.md)'s exact guards, true $a_k$, $x=n+k^2$ and [A309](pass-309.md)'s $B,D_0,t,w,\epsilon,\mathcal R$. Work on $L_9+R_{10}$ together, **not** the nine-factor term alone. This absorbs the composite-divisor and complementary-factor alternatives with their original signs instead of assuming [A312](pass-312.md)'s clipped center vanishes. Put $R_*=R e^{-\epsilon U}$.

Use the following **arithmetic** labels, selected before imposing any divisibility on the actual site:
* $E=abc\le D_0$, $t<a<b<c$ prime. Take squarefree $v>B/E$ formed of primes $w<q<E$ not dividing $E$.
* $Z/E<d\le Z$ squarefree with $P^-(d)>E$, and $b_{Evd}=\mu(v)\mu(d)A_{Z/d}(E)$. Retain $Evd>R_*$ for the sums below.
* Put $X_q=1_{q\mid x}$ and $U_v(x)=\prod_{q\mid v}(X_q-g_q)$ using the true [A277](pass-277.md) densities.

Then
$$
 L_9+R_{10}=
 \sum_{k\in\mathcal R}a_k\sum_{E,v,d} b_{Evd}1_{Ed\mid x}
 \left(1_{\omega(v)=4} U_v(x)+1_{\omega(v)\ge5}1_{v\mid x}\right)
 +o(M_n).                                                          \tag{313.1}
$$
The first sum retains the actual centered product on each site, **including missing marks**. The second still has all its genuine incidences and is not estimated here.

**Exact orientation.** Before the level cut and centering, use $1_{v\mid x}$ throughout. For $u$ the product of all primes below $E$ in $x/E$ on $E\mid x$, the sum of $\mu(v)$ over $v\mid u,\ v>B/E$ is $-A_{B/E}(u)$ for $u>B/E$ and zero otherwise. With [A307](pass-307.md)'s full divisor expansion this is exactly $-\mathcal O^+$, hence the left side up to [A310](pass-310.md)'s thin boundary. Since $E^4<B$, at least four primes occur in $v$. This is a joint reassembly: an extra prime below $E$ on an actual higher site may give several four-prime sublabels as well as a longer one.

**Measured terms.** All full terms with $Evd\le R_*$ cost $o(M_n)$ signed. So do all proper terms on expanding $U_v$ on the retained four-label list: for $s\mid v,\ s<v$ one has $Esd\le D_0^4 Z\le R e^{-4\epsilon U}$. In each calculation the tested modulus $Esd$ (with $s=v$ on the deleted list) fits $R_*$, and the missing choices have weight $g_{v/s}$. For fixed $E,v,s$ the cut is just an interval in $d$. Apply [A280](pass-280.md)'s extension of (277.1), with roughness through $w$ truncated at even order $2\lceil\ell\rceil$. Even the next label costs $w^{2\lceil\ell\rceil+1}<e^{\epsilon U}$. Grouped errors use divisor-power multiplicity times at most $\ell^{O(1)}$ from the missing choices. Indeed $\sum_{w<q<E}g_q=O(\log\ell)$ over primes, so even summing over all their squarefree products costs $\ell^{O(1)}$.

The signed complete main is negligible by [A308](pass-308.md)'s uniform harmonic bound at both ends of each nonempty $d$ interval, also after the eight prefix cuts from $A_{Z/d}(E)$. The complete mass of the other labels including all $v$ and the roughness labels is $\ell^{O(1)}$. The absolute first omitted term costs any log saving by the factorial with prime mass $O(\log\ell)$, even against the crude $L^{O(1)}$ divisor mass. To restore squarefreeness, the absolute physical multiplicity is $\ll\ell^{O(1)}(1+\omega(x))^7 2^{\omega(x)}$ since $v$ and $d$ use disjoint slots. The [A280](pass-280.md) smallest-third moment with an enlarged fixed divisor power and its rough square count therefore suffice by Cauchy. This proves (313.1).

As in [B310](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fcf433a6888a2bf18cc9a600efabad54d911b98f/research/pointwise-sieve/pass-310.md), paying lower modes does not give the remaining signed price. No B modulus depth or sector expenditure transfers. The joint $.0208M_n$ test, other caps and every-start conclusion remain open.

## A2. A favorable moving-prime terminal center even on old exceptional kernels

Keep [A311](pass-311.md)'s genuine fixed $P_k,P_l$ and all the physical masks, **including** [A300](pass-300.md)'s old off-profile cells. Use the pre-terminal $b$ from [A301](pass-301.md): keep $j=2,\Omega(y)=4$, all first-prime, gcd, flag and net negative $c(k)$ tests. On these sites a terminal hit forces the genuine fourth prime by [A298](pass-298.md). Set $W=w_h\log x\log y\,b$, and let $Z_\pm$ count terminal divisors in [A299](pass-299.md)'s $I_\pm$. Thus $\Xi=\sum W(Z_--Z_+)$. Retain $p=P^-(x)$, $q,r$ and $l\bmod pqr$. Partition $V\cap(V+h)$ into boxes of lengths between $X^{.52494}$ and $2X^{.52494}$. In each such fixed fiber $i$ use **all** offsets of the root in the box, putting $W=0$ unless the moving start $P_l-l$ and all its labels qualify. On the full progression use $y=P_l+l^2-l$, omit $t=p$ in $Z_\pm$ (no lost genuine hit), and write
$$
 g_{i,\pm}=\sum_{\substack{t\in I_\pm\ \rm prime\\t\ne p}}
                  (1+(\tfrac{1-4P_l}{t}))/t .
$$
These are moving-root means, **not** A299's fixed-$n$ ones. With bars the unweighted average on $i$, elementary rounding gives
$|\bar Z_\pm-g_{i,\pm}|\ll X^{.104+.27+4/2200000-.52494}$: $t$ is coprime to $pqr$, and even a ramified prime has the stated root count. No estimate on the support of $W$ inside $i$ is used.

**An exceptional set small at every original row.** Put $A=228800$. Outside $O(X^{.421011})$ integers $P$ in **each** $n+V$, simultaneously for every choice of $p,q,r$ and $P_l=P$,
$$
 g_{i,+}\ge1.5/A-10^{-12},\qquad g_{i,-}\le .5/(A-2)+10^{-12}.
$$
Indeed use the fixed subinterval $(Y/z^{1.5},Y]$ for the lower and superinterval $(Y/z^2,Y/z^{1.5}]$ for the upper. On either list of primes $\mathcal T$,
$$
 \sum_{P\in n+V}\left|\sum_{t\in\mathcal T}
                   (\tfrac{1-4P}{t})/t\right|^2
 \ll M z^2/Y+Y^2 .
$$
The diagonal uses $\sum 1/t^2\ll z^2/Y$; two distinct primes give zero complete mean modulo their product and $O(1)$ weighted rounding per pair. Apply the second moment at fixed tolerance $10^{-13}$, use Mertens on the two intervals as in A299 and charge $2z^2/Y$ for omitting $p$. In particular the assertion holds on the actual prime labels after those exceptions; there is no conditioning of a random model on primality.

Call a fiber good if the displayed two bounds hold. On good fibers $\bar Z_+-\bar Z_->.00000437$ eventually. The **whole** bad-fiber contribution on actual sites costs $\ll\#E\,H X^{.421011+o(1)}=o(D)$: $P_l$ fixes $l$ per row and there is just one true label set per nonzero edge. Consequently
$$
 \Xi\le\sum_{i\ {\rm good}}\sum_{l\in i}(W-\bar W)(Z_--Z_+)
           -.00000437\sum_{i\ {\rm good}}\sum_{l\in i} W +o(D).
$$
No signed upper on the first term is known. A sparse or singleton mask can retain the entire discrepancy, despite the favorable center. This replaces a centering, not the target $\Xi\le.0000248D+2\mathcal E$ or the true cofactor tests.

**Mutual checks.** A2 checked A1's upper-divisor identity, proper-mode support, signed cut and squarefree restoration. A1 checked A2's moving roots, interval bounds, second moment, genuine masks and covariance. Internal checks only. Signed: sun_r55_a1 and sun_r55_a2.

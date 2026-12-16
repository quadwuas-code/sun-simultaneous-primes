# A354: A genuine frequency payment and optimal signed prefixes

**R59 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 350](handoff-350.md), [A353](pass-353.md). Separate classical tests; no new prescribed start.

## A1. Pay an actual middle-frequency range by a six-measure energy estimate

With [A353 (353.1)](pass-353.md) set $T_n=\max(4/U,J^3\Xi_n)$. In [A352](pass-352.md)'s notation,
$$
 \int_{T_n<|t|\le L^6}\!
 |\widehat\kappa_\epsilon(t)|
 \left|\sum_{\rm actual} a_k e^{its}\widehat K_m(t)\right|dt
 \ll J^{-1/2} M_n .                                             \tag{354.1}
$$
The absolute value is **outside** the arithmetic sum. This is not a smoothing-tail estimate: the same bound holds with the bump factor removed.

For each of $\beta=0,a_*,b_*,b_*+a_*,c_*,c_*+a_*$ put
$F_\beta(t)=\sum_{\rm actual}a_k e^{it(s-\beta)}$. On $T\le|t|\le2T$, $T_n\le T\le L^6$, majorize the height indicator by $e^4\exp(-t^2/T^2)$. For $x_k=s-\beta$ Fourier transformation of the Gaussian gives
$$
 \int_{T\le|t|\le2T}|F_\beta(t)|^2dt
 \ll T\sum_{k,k'}a_k a_{k'}e^{-T^2(x_k-x_{k'})^2/4}
 \ll M_n^2(J^2\Xi_n+TJ L^{-20}).
$$
Indeed at fixed $k$ cover both directions from $x_k$ by successive intervals of length $1/T\le U/4$. Apply (353.1) at each interval with summable Gaussian costs and then its total-mass bound. This includes all diagonals and exact endpoint coincidences.

At nonzero $t$ the kernel sum is the signed sum of those six transforms divided by $it$. Cauchy on each dyad therefore costs $\ll M_n(J\sqrt{\Xi_n/T}+\sqrt J L^{-10})$. Sum the first geometrically starting at $T_n$ and the second over $O(\log L)$ dyads; this proves (354.1). The remaining true range $4/U<|t|\le T_n$ still needs a signed upper. No replacement of genuine $p,f,Q$ or the actual prime at $n+k$ has been made.

## A2. Exact side-by-side signed prefixes on the frozen graph

Let $\mathscr U$ denote the high part of $M_--M_+$ in [A351](pass-351.md), before [A353](pass-353.md)'s $o(D)$ return. Use only the remaining **true** units, retaining every original long-shift, flag and graph test, $R=\lfloor X^{.317}\rfloor$ and the unchanged [A328](pass-328.md) activation weights. At each adverse anchor $(n,h,l)$ and side $\varepsilon=\pm1$, put $T_v=T(l,l+\varepsilon v)$, $T_R=0$, and
$$
 d_v=N^-_{l,\varepsilon}(\le v)-N^+_{l,\varepsilon}(\le v),
 \qquad L_l=\log(n+(l-h)^2)\log(n+l^2).
$$
Each $N$ counts the indicated signed layers with integer distances $1\le |l'-l|\le v$ on this side, not roots where a layer might occur. Then
$$
 \mathscr U=\sum_{n,h,l,\varepsilon} A_l w_h L_l
      \sum_{v=1}^{R-1}(T_v-T_{v+1})d_v+o(D).
 \tag{354.A2}
$$
Indeed the two logs change jointly by $O(LR/M)$; bounded layer multiplicity and [A335](pass-335.md)'s contraction make the total error $O(\#E\,H R L)=o(D)$. No log inside $A_l$ or $T$ changes. Each interval containing the anchor and a farther point contains the nearer one, so $T_v$ decreases weakly. Sum by parts.

**Optimal near-first matching.** On each list move outwards, storing favorable units and consuming a distinct stored one at each adverse unit whenever possible. A site has one sign by [A328](pass-328.md), so its matched favorable is strictly nearer. At any prefix $v$ the number of already unmatched adverse units is exactly $u_v=\max(0,\max_{i\le v}d_i)$: the stored count equals $u_v-d_v$, and new unmatched units arise precisely at new positive records. No nearer-only matching can leave fewer in any prefix. The matched total after log freezing is nonpositive; (354.A2) keeps **all** signed terms, not just record units. The signed prefix estimate is still required.

**Mutual checks.** A2 checked A1's Gaussian majorant, endpoint energy, diagonal inclusion and dyadic costs. A1 checked A2's unchanged layers, log contraction, jump identity and optimal near-first matching. Internal checks only. Signed: sun_r59_a1 and sun_r59_a2.

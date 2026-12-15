# B095: Spread the zero-centered debit and transfer conditional pairs to almost every start

**45/100 (+0).** B1 gives a quantitative raw test on every logarithmically short dyadic cell of a failed high half. B2 obtains a same-offset prime-pair asymptotic for almost every prescribed-class start in a separate square-root window under the hypothetical close zero. These are different scales. Neither eliminates all failures.

## B1. A zero-projection test with a uniform debit on the entire rough population

[B094](pass-094.md) paid a geometric penalty for every additional factor. We can remove that loss without counting primes separately in the **raw test**. Keep $t=.0464$, $N=43$, $B_j,T_j,M_c,P$ there. Set
$$
 r=1/5,\qquad
 R_0(m)=(\log m)\mathbf1_{P^-(m)>Y^t},\qquad
 F_0(m)=R_0(m)\left[
       \frac{\Im((ir)^{\Omega(m)})}{r}
       -r^4\,\frac{1-(-1)^{\Omega(m)}}2\right],
 \qquad
 \kappa_c=\frac{\mathcal L_c[\Pi F_0]}{\mathcal L_c[\Pi R_0]},
 \qquad G_c=F_0-\kappa_c R_0 .
$$
Thus the varying coefficient only multiplies the unsigned rough indicator; the two actual twists are fixed. At all sufficiently large inputs, in every B090 cell for sufficiently small fixed powers,
$$
 \mathcal L_c[\Pi G_c]=0,\qquad
                 .03\,M_c/P<\kappa_c<1/2.                            \tag{1}
$$
At **every** high-half failure and for any fixed $J>0$ the following holds simultaneously on all cells with $D\le L^J$, $H\ge Y/L^J$, $D\ge8$ dyadic and the prescribed odd class:
$$
        \mathcal L_c[G_c]<-.059\,(M_c/P)\,L V_D .                     \tag{2}
$$
Here $V_D$ is B094's survival product at $D_0=(X')^{1.3/28}$, **not** at the changing modulus. Outside at most $O(1)$ squarefree kernels per shell the right side in (2) can be replaced by $-.70M_c$. The first floor has no excluded kernel. These are necessary signs on a failure, not a lower bound ruling one out.

### Projection budget including the possible exceptional zero

Write $u=2/t=1250/29$. We use
$$
 H_3(u)<6.198,\qquad
 \sum_{j\ {\rm odd}}H_j(u)<12.106,\qquad
 \sum_{j\ {\rm even}}H_j(u)<12.106
$$
over $1\le j\le43$. To reproduce with [B089](pass-089.md)'s monotone recurrence take $N_0=1250$, $K=\lceil uN_0\rceil=53880$, $Q_*=10^{20}$. Initialize $U_k=Q_*\mathbf1_{k\ge N_0}$ for $0\le k\le K$. At each order $j=2,\ldots,43$ set a fresh array to zero and for $jN_0\le k<K$ form
$$
 U'_{k+1}=U'_k+\lceil U_{k+1-N_0}/(k-N_0)\rceil .
$$
Replace $U$ by $U'$. At $K$ this gives the scaled upper $619721151356442812228$ for the third order; summing at $K$ over odd orders including one gives $1210519195988978293296$, and over even orders $1210519195988978299790$.

By [B093](pass-093.md)'s shape calculation, the odd projections relative to $M_c$ are as close as desired to $H_j(u)$, including under suppression. The first twist of $F_0$ is $+1$ at one, $-r^2$ at three, and on all subsequent **negative** terms has magnitude at most $r^6$. Thus
$$
 \mathcal L_c[\Pi F_0]/M_c
 \ge 1-6.198r^2-12.106(r^6+r^4)-\epsilon>.731
$$
for sufficiently small fixed errors. For the denominator apply the two parity sums **before** integrating the real factors of B093. The opposite quadratic corrections add to zero in their upper bracket:
$$
 12.106(1-\chi_*(m)m^{\beta-1})+
 12.106(1+\chi_*(m)m^{\beta-1})=24.212.
$$
Here the character is evaluated on the legal residue and the real power on the continuous output. Both factors are nonnegative. The linear factor has mean $1+o(1)$ even with the dyadic restriction, by balance at the growing largest odd conductor prime with at most two deleted linear residues. Without an active zero both corrections are omitted. Consequently $\mathcal L_c[\Pi R_0]<24.25P$ with small enough errors. This gives the lower in (1); its upper follows because $T_3>4 M_c$ by B093's square lower at the new $t$, and all modeled counts are positive, with multiplier at most $r^4$ on all orders beyond one and nonpositive multiplier at three in $F_0$. The projected zero is exact by definition.

### Price every rough composite once

On every composite $m$, $F_0(m)\le0$: even counts give zero, three gives a negative value, and the largest positive sine after one occurs at five with size exactly $r^4$ before subtraction. Thus on any failed cell
$$
             \mathcal L_c[G_c]\le -\kappa_c \mathcal L_c[R_0].
$$
For the log-scale family of cells in (2) we have $\mathcal L_c[R_0]>1.99 L V_D$. Here is the uniformity check. Use just the **unmarked** lower of [B025](pass-025.md) with the stronger cutoff $D_0>Y^t$, retaining even nonsquarefree survivors. In a prescribed odd class, for any odd squarefree test modulus $d\le n^{.499}$ the unit-root fractions $f_d$ stay unchanged by CRT; the main prime count is now $(1+o(1))H\int W/(\varphi(D)L)$. To see the summed precision use [B013](pass-013.md)'s divisor-weighted Bombieri–Vinogradov argument at moduli $Dd\le n^{.4995}$ for large $Y$; the linear smooth taper costs bounded variation by endpoint integration. Root allocations and weight multiplicities remain divisor-bounded as in B025. Endpoint errors are $\ll_A Y/L^A$ for arbitrary fixed $A$, uniformly since the endpoints are comparable to $Y$. This also yields the asserted count at $d=1$. The loss $\varphi(D)Y/H\le L^{2J}$ and $V_D^{-1}\ll L^2$ are absorbed. Prime 2 is never a hit on these offsets. Hence B025's same blocks, telescope and excess budget retain the fraction $.99717$ of the main count times $V_D$. Restore the exterior normalization and $\log p\log m\sim2L^2$, giving the claimed rough lower. This works also for the bounded-variation interval of B094. Combining with (1) proves (2).

Along [B080](pass-080.md)'s ordinary weak-law sequences,
$L V_D/C_z(n)\to e^{-\gamma_{\rm E}}/(1.3/28)$ by squeezing between fixed exponents. Choose B069's cutoff power small enough for $P\le1.01C_z(n)$ eventually. Since $.059 e^{-\gamma_{\rm E}}/(1.01\cdot(1.3/28))>.70$, B080's finite-test argument transfers the strict $.70$ floor outside $O(1)$ kernels; the untransferred (2) remains available there.

### Open test and scope

Define $a^0_{c,k}$ to be the **raw** summands of $\mathcal L_c[G_c]$ with all exterior weights included. One cell per failure with $\mathcal L_c[G_c]\ge-.059(M_c/P)L V_D$ would suffice. Alternatively on any nonempty failed selection an upper
$$
 \sum_{n,c}\ \sum_{\substack{k\ne l\\ (p_k m_k,p_l m_l)=1}} a^0_{c,k}a^0_{c,l}
       \ \le\ .0034\sum_{n,c} ((M_c/P)L V_D)^2
$$
would contradict (2), since $.059^2=.003481$ and [B091](pass-091.md)'s deletion at $t/2$ includes the diagonal at negligible cost. On the ordinary covered family the alternative is $.48\sum M_c^2$ instead. No such estimate is proved. The raw weights, although exactly centered in projection, are again one-signed on failures. This is **not** a smaller bound on B090's old remainder, nor does the ambient distribution of prime pairs settle either test.

## B2. Almost every aligned start gets genuine double-suppressed pairs in a fixed positive offset class

Only under [B093](pass-093.md)'s **hypothetical** Page zero $w\le\exp(L^{.30})$, $\Delta=1-Y^{2(\beta-1)}\le L^{-4}$, $L=\log Y$. Take $K=\sqrt Y$, $J=(K,1.1K]$ of length $H=.1K$, and $w\mid n$ in $(1.41Y,1.49Y]$. For any fixed unit class $b\bmod w$ with $\chi(b)=+1$, let $C_{n,b}$ count $k\in J$, $k\equiv b\bmod w$ with $p=n+k,Q=n+k^2$ **both prime**. Set
$$
 z=\exp(L^{.64}),\qquad V=\prod_{\substack{s<z\\s\nmid w}}(1-1/s),
 \qquad X_n=\prod_{\substack{s<z\\s\nmid w}}\frac{1-f_s(n)}{1-1/s},
$$
with [B001](pass-001.md)'s linear-unit quadratic root fraction $f_s=\rho_n(s)/(s-1)$; $s$ denotes primes. Then
$$
                C_{n,b}=(1+o(1))\,\frac{H w\Delta^2}{4\varphi(w)^2 L^2}\,X_n      \tag{B}
$$
outside $o(Y/w)$ starts, uniformly in the **choice** of $b$. In particular almost every such aligned start has this estimate in all but a vanishing fraction of the positive classes, by averaging. The exceptional starts can depend on $b$. This is a transfer beyond [B094](pass-094.md)'s pooled result, proved here directly. It is not a guarantee for every input, and it concerns the **square-root box**, not the high half. No matching kernel need be removed first.

### Replace only the quadratic primes by a positive rough model

Write $P_z=\prod_{s<z}s$. On $2Y\le m\le3Y$, $m\equiv b^2\bmod w$, take
$$
 h(m)=\mathbf1_{m\ {\rm prime}}
     -\frac{w(1-m^{\beta-1})}{\varphi(w)(\log m)V}\mathbf1_{(m,P_z)=1},
$$
zero elsewhere. This is bounded by one for large $Y$, since $V\asymp w/(\varphi(w)\log z)$ and $1-m^{\beta-1}\sim\Delta/2$. For every fixed $B>0$ the Fourier sum of $h$ is $\ll Y\exp(-L^{.33})$ whenever $q\le\exp(BL^{.31})$ and $\|q\alpha\|\le\exp(BL^{.31})/Y$ for some positive integer $q$.

Indeed on every subinterval and residue modulo $[w,q]$ lifting $b^2$, the [Page formula used in B093](https://arxiv.org/pdf/2003.02201#page=2) gives prime density $(1-m^{\beta-1})/(\varphi([w,q])\log m)$ on units with cumulative error $O(Y\exp(-c\sqrt L))$. The real correction applies throughout these moduli since $1-\beta\ll L^{-5}$. For the rough indicator in one such unit class the density is
$$
           [w,q]^{-1}\prod_{s<z,\ s\nmid wq}(1-1/s).
$$
Use adjacent Bonferroni brackets through orders $j\asymp L^{.34}$: all moduli from the expansion are $\le z^{j+1}=\exp(O(L^{.98}))=Y^{o(1)}$, and the factorial error is at most $(O(\log L))^j/j!$. Every prime of $[w,q]$ lies below $z$, so the density times the displayed smooth factor matches the prime density exactly. Nonunits vanish on both sides. Partial summation, the number of classes and the modulation remaining after removing the rational phase cost at most $\exp(O_B(L^{.31}))$, proving the Fourier estimate.

Apply [Peluse and Prendiville, Theorem 1.2](https://arxiv.org/pdf/2003.04122#page=2) at $N=\lceil4Y\rceil$, $\delta=\exp(-L^{.31})$, to $f(n)$ arbitrary of modulus at most one on the eligible starts, $g(p)$ the genuine prime indicator on $p\equiv b\bmod w$ in B093, and $h(Q)$. The above major arcs include the theorem's entire alternative, and $N$ exceeds every fixed power of $\delta^{-1}$. Insert $k\in J$ by Fourier expansion of the interval modulo $10N$: total coefficient norm $O(L)$ by the geometric sum, with each phase absorbed in $g(p)$ and $f(n)$ since $k=p-n$. There is no wrap on support. Choosing $f$ to take the absolute row errors shows that the sum of these errors over $n$ is $\ll YK L\exp(-L^{.31})$. This absorbs any fixed powers of $w,\Delta^{-1},L$ by B056. The positive model coefficient can now be frozen at
$$
                B_Q=\frac{w\Delta}{2\varphi(w)L V}
$$
with relative $O(1/L)$. It remains to evaluate the count with genuine split prime $p$ and $P^-(Q)\ge z$.

### Sliding linear intervals: a power-saving estimate for the split surrogate

For now replace the genuine linear indicator on $p\equiv b\bmod w$ by $\lambda_\chi(p)\mathbf1_{(p,P_z)=1}/2$. Keep $k\equiv b\bmod w$. For **every** squarefree $e\le\exp(O(L^{.98}))$ coprime to $w$ and any residue $c\bmod e$, the sum of $\lambda_\chi(p)/2$ on $p\in n+J$, $p\equiv b\bmod w$, $p\equiv c\bmod e$, equals
$$
 \frac{H}{we}L(1,\chi)
   \prod_{\substack{s\mid e\\s\nmid c}}(1-\chi(s)/s)
   \prod_{\substack{s\mid e\\s\mid c}}\big(1+\chi(s)(1-1/s)\big)
       +O(Y^{.4+o(1)}) .                                              \tag{C}
$$
This holds simultaneously outside $Y^{.7+o(1)}$ starts. The sum in (C) does **not** yet impose roughness.

To see this use B094's two-piece smooth divisor identity at $X=Y$, divided by two, valid because $\chi(p)=+1$. Freeze $p$ to $n$ in the smooth weights at total error $O(H^2Y^{-1+o(1)})$ by the divisor bound. For $d\ll K$ with $(d,w)=1$, the constraint $d\mid p$ is compatible exactly if $(d,e)\mid c$. There is then a single class modulo $l=[we,d]$. Its count on $n+J$ is $H/l$ plus a discrepancy. One may replace $J$ by the interval of integer points of length $H+O(1)$ throughout, losing $Y^{o(1)}$ in the means. Expanding this discrepancy in $n\bmod l$, its nonzero frequencies $a/r$ in reduced form ($r\mid l$, $0<a<r$) have coefficients bounded by
$$
                 \ll \frac r{l\min(a,r-a)} .
$$
At fixed reduced frequency their absolute sum over all $d$ costs $\ll Y^{o(1)}/\min(a,r-a)$: $r/(r,we)\mid d$, $l\ge d$, and $we=Y^{o(1)}$. Thus the squared coefficient sum is $\le K Y^{o(1)}$ since $r\ll Kwe$. The [additive large sieve](https://personal.science.psu.edu/rcv4/personal/Publications/large_sieve.pdf#page=1) over $n$ costs a further $Y^{1+o(1)}$. This also holds for the maximum partial sum over $d$: binary decomposition as in B093, summing squared coefficient bounds over disjoint blocks at each scale below the full **absolute** grouping bound. The frozen weights have uniformly bounded variation in $d$ for each $n$, so partial summation suffices. Chebyshev at $Y^{.4}$ and a union bound over $Y^{o(1)}$ possible $(e,c,b)$ prove the discrepancy assertion.

For the means, extend the smoothed harmonic sum in $\chi(d)(d,e)\mathbf1_{(d,e)\mid c}/d$ to infinity. The tail past $t\asymp K$ costs $O(w e^{O(1)}/t)$ by expanding the gcd function on divisors of $e$ and using periodicity, since $(e,w)=1$. Each smooth piece is one initially and transitions at $d\asymp K$. At $s\mid e$ the positive powers are forbidden if $s\nmid c$, and multiplied by $s$ otherwise; this yields precisely (C).

### The local product and the nonprime deletion

In the surrogate sum sieve $pQ$ jointly below $z$ with the same adjacent orders $j\asymp L^{.34}$. At $s\nmid w$ the forbidden residues for $p\bmod s$ are zero and $\rho_n(s)$ unit roots. Thus by (C) the local survival is exactly
$$
 1-\frac{1+\chi(s)(1-1/s)+\rho_n(s)(1-\chi(s)/s)}s
   =(1-1/s)(1-f_s(n))(1-\chi(s)/s).
$$
At $s\mid w$ both outputs are automatically units. The summed additive errors are $Y^{.4+o(1)}$ since all test and root counts together are subpower. The excluded probabilities are $O(1/s)$ with survival uniformly bounded below, so the same factorial error is negligible even relative to the product. [B094](pass-094.md)'s one-variable normalization remains
$$
 L(1,\chi)\prod_{s<z}(1-1/s)(1-\chi(s)/s)\sim\Delta/(2L).
$$
Indeed between this $z$ and B094's larger cutoff the product is $1+o(1)$: inert primes cost $O(\sum_{s\ge z}s^{-2})$, split primes have reciprocal sum $O(\Delta\log L)$ by B075's Page argument, valid since $\sqrt{\log z}=L^{.32}\gg\log w$. Restoring the omitted primes of $w$, the resulting surrogate count is
$$
            (1+o(1))\,\frac{H\Delta}{2\varphi(w)L}\, VX_n .               \tag{D}
$$

At genuine primes the weight is one. Among **nonprimes** $p\asymp Y$ in class $b$ surviving the presieve, the total weight is
$$
       \ll Y L/z+ Y\Delta^2\log L/(\varphi(w)L).
$$
For squares use B094's divisor sum bound. All remaining positive terms are products of at least two distinct split primes. Given all but the last factor, of product $d$, the last prime is in one positive class up to $O(Y/d)$ and at least $z$; the Page upper there is $\ll Y\Delta/(d\varphi(w)L)$, since $1-u^{\beta-1}\ll\Delta(\log u)/L$. The prime reciprocal sum $O(\Delta\log L)$ pays the preceding factors, including weights $2^{j-1}$ at $j$ factors by a convergent geometric bound. Each $p$ can occur on at most $O(K/w)$ aligned starts in this box. Now $VX_n=\prod_{s<z,s\nmid w}(1-f_s(n))\gg(\log z)^{-2}$ by B001. Hence the aggregate nonprime loss divided by $(Y/w)$ times the minimum scale in (D) is
$$
                   \ll\Delta(\log z)^2\log L+o(1)=o(1).
$$
Markov therefore removes this loss relatively on almost every indicated start for each class. Multiply (D) by $B_Q$ and restore the negligible quadratic replacement error to prove (B). More generally for a fixed legal pair $a,b\bmod w$ with $\chi(a+b)=+1$, take $n\equiv a$, $p\equiv a+b$, $Q\equiv a+b^2\bmod w$. The same proof replaces $\Delta^2/4$ in (B) by $(\Delta/2)(1-\chi(a+b^2)Y^{\beta-1})$: use the latter quadratic sign in $h$ and its frozen coefficient, and $a+b$ in (C). Both outputs remain units at $w$; even with negative quadratic sign the model coefficient is $O(L^{-.36})$, and the quadratic coefficient cancels in the relative nonprime comparison. Errors are uniform per prescribed pair, not simultaneous over $w$. The proof does not turn a small exceptional fraction into an empty set or identify a particular failed input.

**Mutual checks.** R17 B2 independently reproduced B1’s three integer certificates and checked signs, projection, BV precision, ordinary transfer and coprime deletion. R17 B1 checked B2’s major-arc inverse, Fourier window, hyperbola frequencies and nonunit densities, split-prime normalization, contamination scale and the legal-class extension. Stop at 095 for the six-seat council. Joint B1/B2 signoff.

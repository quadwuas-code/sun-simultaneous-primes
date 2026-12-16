# A184: Two-prime pairing and a full absolute obstruction

## A1. Pair twice for the entire wide band

Use the same [A181](pass-181.md) test, $L=\log Y$, now writing $l=\log L$. Classically, for every fixed $J>0$ there is $\kappa_J>0$ such that **any** list of primitive ordinary characters with
$$
             1\le c\le \exp(\kappa_J L/\log l)
   \quad\text{has}\quad
       \boxed{\sum_D\mathcal T_D^4\ll_J L/l^J.}                       \tag{1}
$$
This improves the denominator $\log L$ in A181 to $\log\log L$, with a weaker but sufficient saving. It uses neither #003 nor #384. The new estimate is an absolute fourth bound on an interval of order $L$ in the denominator logarithm, not a sum of narrow-strip norms.

### A pointwise bound at the second prime scale

For each retained character take the high part $|t|>L^B$ of A181's harmonic formula, with $B$ a large fixed constant. Denote the corresponding coefficients by $C_{e,\chi}$ and put $A=L\sup_{e,s}|C_{e,\chi}(s)|$ as in [A174](pass-174.md). Use only the original rough $e$ (the weights vanish otherwise). Sum A174 (1a) over all squarefree lifts $r$ coprime to $c$ in the interval, without Gaussian unit cuts, obtaining $F(P)$.

Let $g\le G$ be one plus the logs of the first two **distinct** prime divisors of $P$, each capped at $Y^{.042}$ before taking logs, using the cap for missing primes. Put $\Delta_H(n)=\sup_v\#\{d\mid n:v<\log d\le v+H\}$. Then
$$
              |F(P)|\ll (A/L)l^C\,g\Delta_G(\operatorname{rad}P).       \tag{1a}
$$
If $(P,c)>1$ there is nothing to prove. Otherwise apply [A166](pass-166.md)'s pairing independently at every available one of the first two primes below the cap. In its variables, with both primes $p_1,p_2$ available, this leaves $m$ coprime to both and at **each** endpoint $R$ the bracket
$$
     (1-E_{p_1})(1-E_{p_2})H_{cp_1p_2mh}(R/(mh)),\qquad
                 E_pH(x)=H(x/p).
$$
Indeed neither prime can enter the rough marks, so the second pairing acts on the same three local choices as the first. Each first difference at $p_1$ costs $O(l^C g)$. If $p_1p_2mh\le R/\exp(l^3)$, [A175](pass-175.md)'s affine harmonic approximation gives arbitrary log savings since two differences kill both coefficients. On the rest the width in $\log(mh)$ is $O(l^3 G)$ up to $R$. Thus for $h=1$ there are $O(l^3\Delta_G(\operatorname{rad}P))$ possible $m$. For $h>1$ at fixed $m$ its rough reciprocal totient mass is $O(l^C G/L)$ by [A167](pass-167.md), also when the interval reaches the roughness threshold. Use $2^{\omega(P)}\ll (L/G)\Delta_G(\operatorname{rad}P)$ and the bounded number of rough marks. This also absorbs deleted tails. If only one prime is available, pair once at cost $O(l^C g)$ and use the bounded number of remaining divisors and bounded rough reciprocal mass. With neither, use the unpaired $O(L)$ price since $g\asymp L$. This proves (1a).

### Charge the width by inserting many small divisors

Write $W(P)=g\Delta_G(\operatorname{rad}P)$. We claim
$$
 \sum_{D,a,b}W(P(ab))\ll YL^{-1}l^C,\qquad
 \sup_{D,a,b}\sum_{a',b'}\prod_{i=1}^3W(P_i)\ll YL^{-2}l^C           \tag{1b}
$$
on the sharp tests of [A169](pass-169.md). Use that pass's three-corner sieve, or for the first estimate the single product plane with bounded multiplicity and one norm floor. The union of the norm and output zeros in the latter has density $(2+\chi_4(p))/p+O(p^{-2})$ by [A168](pass-168.md).

Take $\theta=.00005$, $Z=Y^{1/l^2}$. The small-product deletion of A169 works with $u=l^2$ and extra weights $\ll L^3$, by the same Rankin and moment argument. Use the exact small-prime lists $d_i$ there. To avoid losing $2^{O(u)}$ on primes above $Z$, discard primes above $Y^{\theta/2}$ from the divisor count at bounded multiplicative cost. Group those in $(Z,Y^{\theta/2}]$ into at most a fixed $k$ groups per edge of product $\le Y^\theta$ as in A169. Their divisor-count factor is at most
$$
          \sum_{d'_i\mid P_i,\ d'_i\le Y^\theta} 2^{k\omega(d'_i)}
$$
over squarefree products of those primes. Impose these extra divisibilities together with the exact lists, using no avoidance above $Z$. The relative mesh error still saves powers since the combined modulus with upper sieve is $\le Y^{4\theta+.0008}$. Their extra complete cost sums to $O(l^C)$ by the Euler product $\prod_{Z<p\le Y^{\theta/2}}(1+O_k(1/p))$; use the same local bounds even for shared primes. The norm and exact-list sieve prices are therefore $L^{-5}l^C$ and $L^{-2}l^C$ on the three- and one-edge spaces respectively, before summing the lists with their A169 densities.

For each edge sort $H\le G<2H$ dyadically, costing $O(l)$ choices. Remove the shared primes of $d_i$ at a divisor factor as in A169, leaving at most one unshared prime below $e^{H/2}$ if $H\ge2$; removing that optional prime costs $O(l)$ in reciprocal mass. For $H=1$ no such deletion is needed. The remaining unshared part $m$ has $P^-(m)\ge e^{H/2}$, allowing $m=1$. Uniformly for $1\le H\le L$,
$$
 H\sum_{\substack{m\le3Y\\P^-(m)\ge e^{H/2}}}
              \frac{\Delta_{2H}(m)}m
       \ll\sum_{n\le 3Y^2}\frac{\Delta_1(n)}n\ll Ll^{11/4}.             \tag{1c}
$$
Indeed multiply by all $v<e^{H/2}$. The product $mv$ determines both factors, and $\Delta_{2H}(m)\tau(v)\ll H\Delta_1(mv)$ by multiplying the selected divisors by **all** divisors of $v$. Now $\sum_{v<e^{H/2}}\tau(v)/v\gg H^2$ by two harmonic sums. Apply [Koukoulopoulos and Tao, Theorem 1](https://arxiv.org/pdf/2306.08615v4#page=2) as in A169. Since $g\le2H$, this pays every remaining unshared sum; the shared-prime product still converges. This gives (1b).

### Assemble the high waves without a power of $L$ in the loss

By (1a),(1b) the normalized aggregate fourth sum per character is $\ll A^4 L l^C$. A181's high-height proof with the new conductor cutoff gives $\sum_\chi A\ll l^{-K}$ for any desired fixed $K$ by choosing $\kappa_J$ sufficiently small. Indeed [Khale](https://arxiv.org/pdf/2210.06457#page=1) now gives $L(1-\beta)\ge(\log l)/(12\kappa_J)$ above ordinate ten. The same geometric bin argument saves arbitrary powers of $l$, while low ordinates cost arbitrarily little by increasing $B$. Use [A174](pass-174.md)'s $O_M(l)$ sinc estimate on $g_t$, not absolute integration at cost $L$. The exponents in (1a),(1b) are independent of $\kappa_J,B$.

For clarity, A181 had imposed both unit cuts before splitting. Here they can be removed from the high terms at power-saving Hilbert-Schmidt cost. Per character the entry is bounded trivially by $A Y^{o(1)}$ via the gcd sum of A181. On the actual vertices every excluded prime $p\mid N(ab)$ is at least $Y^{.0005}$. For $p\mid c$ the exceptional products cost $O(Y/p)$ per prime by plane counting, with boundedly many such primes. For $p\mid r$ with $p\mid P$, there are $O(Y/p^2)$ products per prime by the bounded norm-zero intersection on $P=0$, since $p\le Y^{1/3}$. Otherwise imposing $p\mid r$ gains $1/p$ in the absolute gcd sum, with boundedly many such primes per product. Sum using bounded multiplicity and $\sum A$. Thus the high-wave estimate applies to the required matrix. Use the aggregate fourth triangle inequality, restore A181's low heights and the smoothing and deleted-wave errors, and choose $K$ large. This proves (1); it does not yet cover every intermediate conductor.

## A2. The no-split obstruction has full order in the absolute packet

Keep [A183](pass-183.md)'s $T,V_*,\mathcal E$ and the same $x$ and [A169](pass-169.md) packet. For fixed nonzero packet shape define
$$
 P_F^+(y)=\frac{Y}{\sqrt B}\sum_{B/20<n<20B}\frac{|F(n)|}{\sqrt n}
        |\kappa(Y\log(y/n))|,\qquad
 Q_G^+(F)=\int \psi(x/(Ky))G(x/y)P_F^+(y)^2\,dy/y .
$$
This takes absolute values **inside** [A174](pass-174.md)'s square, including that of the carrier. For every allowed short polynomial $C$ through $T$ agreeing with $\log n$ on the primes, classically
$$
 \boxed{\displaystyle Q_G^+(1_{\mathcal E} C)\gg 1/M,\qquad
         Q_G^+(1_{\mathcal E} C^{(0)})\ll 1/M.}                       \tag{2}
$$
Here $C^{(0)}$ means $\beta=0$ in A183. Thus A183's obstruction is not confined to a few specially chosen integers. The absolute estimate already fails to save the needed stretched exponential on this subfamily alone. This is **not** a lower bound on the signed square.

### Equidistribution with arbitrary selections of one prime

Write $B_x=x/K\asymp B$. For any fixed smooth compactly supported $W$ on the positive axis, $uv\asymp B$, $u\asymp U$, $v\asymp V$, $X^{.14}\le U\le X^{.27}$, and any one-bounded coefficients,
$$
 \sum_{u,v}a_u b_v W(uv/B_x)G(x/(uv))
   =\frac1M\sum_{u,v}a_u b_v W(uv/B_x)+O(B U^{-1/2}).                \tag{2a}
$$
Indeed fix $0<|j|\le M$ and put $F=K|j|$. Cauchy in $v$ removes $b_v$; majorize its interval smoothly, then open the square. The diagonal costs $O(UV)$ before the outside Cauchy factor $V$. For $u\ne u'$ the phase $jx(1/u-1/u')/v$ has first derivative in $v/V$ of size $\asymp F|u-u'|/U$ with the same upper bound at every higher order. This scale lies between $X^{.05}$ and $O(X^{.375})$, whereas $V\gg X^{.41}$. Poisson in $v$ and repeated integration by parts thus save arbitrary powers including at mode zero. Sum using the detector's absolute coefficient sum one. In particular $b_v$ can count products of two primes in prescribed disjoint ranges, with either or both ranges thinned arbitrarily.

### Either semiprimes or triples carry enough mass

Consider three prime bands with exponent ranges in base $X$
$$
      [.20,.21],\qquad [.222,.226],\qquad [.243,.259].
$$
All lie in $(V_*,T]$. There are $\gg B/L$ triples with one prime in each band and product in $[.73,.77]B_x$, where $L=\log X$. Indeed after the first two primes the third interval lies inside its band since $.68-.21-.226=.244$ and $.68-.20-.222=.258$. Use the prime number theorem there and sum reciprocal primes in the first two bands. Each single prime $p$ participates in $O(B/(pL))$ such triples by summing another reciprocal prime and counting the remaining one.

Use A183's affine coefficients $A_d(t)$ with $A_1(t)=t$. Call a band prime $p$ bad if $|A_1(\log n)+A_p(\log n)|>L/4$ at some real $n\in[.70,.80]B_x$. By affinity the same lower bound holds throughout one of $[.54,.62]B_x$ or $[.90,.98]B_x$: continue from that point toward the end where the signed magnitude increases. Assign that side to $p$.

If $\sum_{p\ {\rm bad}}1/p$ exceeds a sufficiently small fixed constant, use semiprimes with the smaller prime bad and product in its assigned interval. Each has $|C(n)|>L/4$ and belongs to $\mathcal E$, since the other prime exceeds $T$. Smoothly count inside the intervals, with weight one on fixed closed subintervals of positive length. The prime number theorem again gives $\gg B/L$ total weight. Otherwise the bound on triples containing $p$ leaves $\gg B/L$ triples with three good primes. Use a smooth weight one on $[.73,.77]$, supported inside $[.70,.80]$ in the scaled variable. All these triples are in $\mathcal E$ and throughout the support $|C(n)|\ge2\log n-3L/4>L/4$ by A183. Take all smooth weights between zero and one.

In either case (2a), on ordinary dyads with the actual good or bad prime masks, gives
$$
    \sum_{\substack{n\in\mathcal E,\ .54B_x\le n\le .98B_x\\
                            |C(n)|>L/4}}G(x/n)\gg B/(ML).
$$
The total error $O(BX^{-.07}L^2)$ is negligible, and the selected products have unique representations. The masks may depend on $x$ and $C$.

### Restore the absolute kernel

Integrate $P^+_{1_{\mathcal E} C}$ against $\psi G\,dy/y$. On the selected integers replace $|C(n)|$ from below by $L/4$ and restrict $z=Y\log(y/n)$ to a fixed bounded interval on which $|\kappa|$ has positive integral. There $\psi=1$ and $G(x/y)=G(x/n)+O(KM/Y)$ by differentiation. Thus this first moment is $\gg1/M$, the error $O(LKM/Y)$ being negligible. Cauchy with the total mass $O(1/M)$ proves the lower bound of (2).

For the upper, A183 leaves only triples of primes $>V_*$ with weight $2\log n$ in absolute value. Each interval of length $D$ has $O(D/\log D)$ integers with this prime floor. For completeness set $R=D^{1/10}<V_*$, $H=\sum_{r\le R}\mu^2(r)/\varphi(r)\gg\log R$ by splitting integers into a square times a squarefree number, and
$$
       \lambda_d/d=\sum_{r\le R,\ d\mid r}
                     \frac{\mu(r/d)\mu(r)}{H\varphi(r)} .
$$
Then $\lambda_1=1$, $|\lambda_d|\le d$. Sum $(\sum_{d\mid n,\ d\le R}\lambda_d)^2$ on the interval. Its main coefficient is
$\sum_k\varphi(k)(\sum_{k\mid d,\ d\le R}\lambda_d/d)^2=1/H$
by inversion, with rounding error $O(R^4)$. This gives the count. Since $\log D\gg L$, summing the rapidly decaying kernel in $D$-length intervals yields $P^+_{1_{\mathcal E} C^{(0)}}\ll1$. This proves the matching upper. Cancellation, either within the subfamily or with the other signed terms, remains necessary.

**Mutual checks.** A2 checked the two harmonic pairings, joint exact lists and mesh, insertion of all small divisors, high-height bound and unit masks. A1 checked the prime-band ranges, bilinear detector estimate, affine alternative, absolute packet normalization and interval upper sieve. Signed: sun_r35_a1 and sun_r35_a2.

**Milestone 50/100 (+0).** A1 pays a wider range of small conductors, not yet the whole intermediate band. A2 shows that pointwise absolute control cannot suffice on the actual packets, not that the signed estimate fails. No every-start pair follows.

# B144: Separate low-list information from the full reflected trace

**R27. 45/100 (+0).** B1 constructs two model parent laws with identical visible data but different weighted six-factor bills. B2 pays the original reflected trace for all denominator powers as an internal deduction. This is not a prime-pair proof for every start.

## B1. Arbitrary signed tests of the complete low list can miss the weighted threshold

Keep [B143](pass-143.md)'s six-factor exponent test and far limit. Here is a **different** obstruction with a full, normalized parent. Call a factor visible if its exponent is $\le .5$. There exist two probability laws on finite unordered lists of real exponents $\ge a=.06$ summing to 2 such that

* the **entire visible list** has exactly the same distribution, including its multiplicity and total, so every bounded signed function of that list agrees;
* the limiting far weighted six-factor bill is $<.052$ for one law and $>.0818$ for the other, with the original four subset conditions.

These are model measures, not laws proved for the actual prime rows. Unlike B143 no claim is made that the second one satisfies the upper constraints involving any factor above $.5$.

**Baseline.** In the notation $F_m(c,u)$ of B143, allow an upper cutoff $b'$ in place of $.720$, writing $F_m^{b'}(c,u)$. Use the full harmonic measure
$$
     \frac{C}{m!}\prod_{i=1}^m\frac1{x_i}\,dx_1\cdots dx_{m-1},
             \qquad x_m=2-\sum_{i<m}x_i,\quad x_i\ge a
$$
on each order $1\le m\le33$, including the one-factor atom. Here $C^{-1}=T(2)$ with $T(u)=\sum_{m\ge1}F_m^\infty(a,u)$. One has $.105<C\le.12$. Indeed multiplying the integrand by $\sum x_i=u$ and canceling one denominator gives $uT(u)=1+\int_a^{u-a}T(z)\,dz$ for $u\ge a$, empty integral interpreted as zero. Thus $W(s)=aT(as)$ equals $1/s$ on $[1,2]$ and $(1+\log(s-1))/s$ on $[2,3]$. On this second interval $.5\le W\le .57$ by the chord and tangent bounds for the logarithm ($-\log .57<.57$). The same bounds propagate interval by interval since $(sW)'=W(s-1)$. For a positively weighted six-list each exponent is below $.998$. B143's upper recurrence with $d=60$, upper index 997 instead of 719, gives $H_6[2000]=431103407$, so the baseline bill is below $.12(.432)<.052$.

**Change only the large factors.** On a list with $j=3,4,5$ visible entries, let their sum be $t$, and $u=2-t$. If $u>(6-j)/2$, replace the whole invisible part by $6-j$ exponents $>.5$ summing to $u$: use uniform probability on the open simplex, or the forced singleton if $j=5$. Otherwise leave the list as is. The operation preserves the complete visible list. No proper subset sums exactly to 1 with positive probability on the six-list part: the visible variables in the changed strata have densities and the nontrivial splits have conditional densities. Consequently the weighted lower below passes to the far limit.

Count only visible lists with every visible entry $<.499$ and at most one $<.075$. The least pair then exceeds $.132$ and the least triple is at least $.210$, with equality negligible. Positive weight forces the other two restrictions automatically. The new weight is exactly $(7-j-u/.499)_+$ because **all** invisible entries exceed $.5$. Put
$$
 G_j(t)=F_j^{.499}(.075,t)
         +\int_{.06}^{.075} F_{j-1}^{.499}(.075,t-x)\,\frac{dx}{x}.
$$
The factorials already allow every choice of the possible smaller entry. Before the change the invisible part has density at least
$$
        D(u)=\frac{1+\log(\max(1,2u-1))}{u}
                  \qquad (u>.5)
$$
from just one or two hidden entries, using the factor $1/2!$ for two. Symmetry of the parent gives the new bill lower
$$
 \sum_{j=3}^5 .105\int_0^{(j-2)/2}
               G_j(t)D(2-t)(7-j-(2-t)/.499)_+\,dt.
$$
The three terms exceed $.04062,.03154,.00966$ respectively.

**Reproduction.** Take B143's lower recurrence ($N=1000$, $S=10^9$, $d=75$, last inner index 498), calling its arrays $L_j$. For $SG_j$ take
$$
  L_j[k]+\sum_{i=60}^{74}
        \left\lfloor\min(L_{j-1}[k-i],L_{j-1}[k-i-1])/(i+1)\right\rfloor .
$$
On each $k$th cell of $t$ use $u=(2000-k)/1000$ for both the denominator and the weight, and $u-.001$ in the log argument. The first 16 terms of B141's log series suffice from below. The resulting sums are $.04062439\ldots,.03154630\ldots,.00966735\ldots$. Thus even a complete low-list description with this particular parent law would not determine which side of $.072$ applies. This does not address a combination of that description and high-factor constraints, nor a direct proof of five-factor supply by another argument.

## B2. The residual trace, with no degree or valuation cutoff

Use [B129 (B1)](pass-129.md)'s **original** decimated $G=G_c$ and $F=\mathcal F$ and [B135 (B)](pass-135.md)'s notation, $mT\le W$, $y=\exp(\exp(2\sqrt{\log L}))$, $\mathcal B=B_tB_c$. In the full simultaneous [B131](pass-131.md) scope, off a further $O_\eta(X/W)$ starts, for every fixed $C'>0$ we obtain
$$
 \boxed{\displaystyle
 \sum_{\substack{p\in\mathcal S\\p\nmid n}}
 \left|\mathbb E_j(F-F_p)(z+j) G_p(x)
             (1_{k=n\bmod p}-1/p)\right|
                       \ll_{C'}L^{-C'}\mathcal B .}                    \tag{B}
$$
Here $G_p$ keeps **every** reduced order $q\le R$ with $p\mid q$. In particular (B) holds for the exact Council 140 residual: subtract [B140](pass-140.md)'s capped terms and B135 for $\omega(q)\le d$ with the cap exceeded. That last proof allows the common excess-power mask since it does not filter any inverted numerators. We do not infer this sublist bound from positivity of a signed trace.

### 1. Clip once, then complete separately on the derivative atoms

Work in one full physical class cell with a good witness. Fix $K$ large compared with the original simultaneous unions. Use [B141](pass-141.md)'s $d_0,R_+,\sigma$. First enlarge **all** orders to $R_+$ with exactly the same bump, paying [B138](pass-138.md)'s clipping cost once. For any candidate $M$ of B141 (including the initial primes of $2m$), put $C_0=mM/d_0$. On the complete offset coordinates let
$$
 D=D(j)=\prod_{\ell\mid M}\ell^{v_\ell((2b+2mj)/d_0)}.
$$
Prime-power lifts are independent uniform residues, extended if necessary; infinite valuations have measure zero. Since $(2b/d_0,2m/d_0)\mid2$, the divisibility estimate in [B142](pass-142.md) holds for **every** power. In particular
$$
        \mathbb E_j D^{4\sigma}\ll L^{O(1)},\qquad
        \mathbb E_j D^{1/2}\le R_+^{o(1)}.
$$
The latter follows from an $O(1)$ factor per prime and $\omega(M)\ll\log M=o(\log R_+)$. The part $D>R_+^{16}$ costs $\le R_+^{-3+o(1)}\mathcal B$ even pointwise: before further completion use $\|G_p\|_\infty\ll R_+ L^{O(1)}B_c$ on the enlarged list by coefficient Cauchy, the linear $L^2$ norm in $j$, and the square root of the tail probability. The number $T$ of potential marks is $R_+^{o(1)}$.

For each remaining $D$, put $N_D=d_0 M D^2$. Complete the output list on its atom to **all**
$$
        p\mid q,\qquad q/(q,N_D)\le R_+ .                              \tag{B1}
$$
Before imposing $p\mid q$ this is a union of full fibers under multiplication of a frequency by $N_D$. Exterior marking preserves that property. For $p\mid M$ it need not: one must instead subtract the mean over the entire $p$-coordinate before restriction, as in section 4. All added orders exceed $R_+$. The atom indicator is
$$
 \sum_{s\mid{\rm rad}(M)}\mu(s)\,
                1_{Ds\mid(2b+2mj)/d_0} .
$$
Each nonempty congruence is a single residue on its reduced modulus, so its Fourier $\ell^1$ cost is one. The number of $D$ for one $M$ is at most $(1+16\log_2 R_+)^{\omega(M)}=R_+^{o(1)}$, and the number of candidate $M$ is also $R_+^{o(1)}$.

Thus B138's fixed-linear-twist clipping still applies: for each fixed atom, $M,p$, the complete $L^2_z$ norm of the added response is bounded by
$$
 \ll L^{O(1)} 2^{\omega(M)}D_{\rm lin} T\sqrt{2m/R_+}\,\mathcal B ,
$$
where $D_{\rm lin}=W^{O(1)}$ bounds the original linear orders. Indeed the atom contributes only linear twists in $j$; each fixed twist preserves the distinct $z$ frequencies as the quadratic frequency varies. Expand the pin as in B138, applying $p\nmid n$ afterwards. All new periods and absolute expansion costs in the squares are $R_+^{O(1)}$, hence physical completion costs $X^{-\eta+o(1)}$ in normalized units. The same bounds fit B129's positive comparisons by [B140, section 2](pass-140.md), since $q\le N_D R_+\le R_+^{33+o(1)}$ and $R_+^{O(1)}=\exp(o(L^{u+.005}))$. Markov at $R_+^{-1/8}\mathcal B$ allows every second-stage union. Together with the first clipping at $R^{-1/8}\mathcal B$, taking its original fixed exponent sufficiently large, we lose $O(W^{-2K})$ of this class and the total changes are $o(y^{-1}\mathcal B)$ at every retained start, for every candidate $M$.

### 2. The pairing on a fixed atom

If (B) fails at threshold $L^{-C'}\mathcal B$ on a remaining set $E$ of density at least $W^{-K}$, choose **one** B141 progression $z=z_0+d_0Mt$ of density $\delta\ge W^{-K}$ of $E$. Every further class of modulus $r$ has density at most $\delta r^\sigma$.

Fix $D\le R_+^{16}$ and one $j_1\bmod MD$ in its atom. This fixes the atom, since the derivative changes by a multiple of $2C_0D$. Set $t=t_0+D^2v$, $j=j_1+MDi$ on the internal primes. As in B142 the linear and quadratic lift arguments above their base residues modulo $MD$ and $N_D$ are
$$
 i+d'v,\qquad v+B'i+C_0 i^2,\qquad
 d'=d_0D,\quad B'=(2b+2mj_1)/(d_0D).
$$
Now $B'$ is a unit on **every** internal prime since the atom is exact. The output polynomial at fixed base residue has squared coefficient norm $\ll L^{O(1)}B_c^2$ before marking. Indeed for an image frequency of order $\le R_+$ sum all its preimages in B129 (B1): this inserts $N_D$ times the indicator of that residue. The distinct image frequencies on the reindexed class have squared mean one against a unit test vector. Apply [B137](pass-137.md)'s positive dual comparison with these periods; no inversion over exact internal divisors is required.

Here is the pairing estimate for the resulting polynomials $U,V$ in the lift and exterior variables. Allow an additional pinned exterior mark $p$ after removing that coordinate as in B141; set $P_0=p$ then, $P_0=1$ otherwise. In the pinned case fix also $v\bmod p$. With $v$ averaged over the corresponding physical interval or class, we claim
$$
 \mathbb E_v 1_E\left|\mathbb E_{i,\ j_{\rm ext}}
                U(i+d'v,z+j)V(v+B'i+C_0 i^2,x)\right|
       \ll \delta (D^2P_0)^\sigma y^{o(1)}\|U\|_2\|V\|_2 .            \tag{B2}
$$
In this notation the second arguments of $U,V$ mean only exterior coordinates. The first arguments use the indicated lift origins. Higher unused digits are averaged out.

### 3. Combine compressed internal orders with exterior levels

Dualize (B2) with $|f(v)|\le1_E$. Split by the exact internal lift order $Q_0$ of $V$. Only that same internal order of $U$ contributes: after $u=i+d'v$ the map $\pi_v$ in [B143](pass-143.md) preserves the exact-order subspace. We will therefore sum in $Q_0$ by Cauchy, not by counting smooth orders. For fixed $Q_0$ use B143's matched central blocks. Its $J_0\mid Q_0\le R_+$ is the effective conductor; absorb each scalar phase $\varepsilon(v)$ in $f$ before restricting to $v\bmod J_0$.

On the exterior split the exact quadratic order as $hw$ as in B140 (B3): $h$ contains the full powers where the exterior linear order is nonconstant, and $w$ the others. These are coprime, $hw\le R_+$. Only linear orders dividing $h$ of radical $\operatorname{rad}(h)$ survive. The complete exterior $j$ average contributes a Gauss factor $w^{-1/2}$ in modulus, and on $h$ exactly B143's exterior phase kernel up to separate row and column phases by completing the square. Use independent local numerators on $h,w$. At a fixed $w$ numerator $\gamma$ the $H_\rho(v_*)$ of B143 is the conditional physical Fourier mean of the phased $f$ on $v=v_*\bmod J_0$ at exterior frequency $\gamma/w+\rho/h$ in $z$, up to a sign and the relative class-size correction $1+o(1)$. Here $z=z_0+d_0M(t_0+D^2v)$, with step a unit on these exterior orders after the optional pin. The class correction is a scalar multiplying the whole conditional mean; it makes the average over $v_*$ exact.

Uniformly in the central block and $v_*$, B140 (B2) and B139's full-modulus argument give, with the exterior coprimalities just stated,
$$
 \sum_{\substack{w\le R_+\\ \omega(w)=i_*}}
      \frac1w\sum_{\gamma\bmod w}^*\sum_{\rho\bmod h}
          |H_\rho(v_*)|^2
 \ll \delta^2 (D^2P_0J_0 h)^{2\sigma} b_{i_*}^2,\qquad
 b_i=(C_1(\log L)^4/i)^{i/2},\quad b_0=1 .
$$
Indeed the initial scaling is $(D^2P_0J_0)^{-\sigma}$ on these further classes. Their moduli and the additional $h$ are $R_+^{O(1)}$; the reindexed intervals still have length $X^{\eta+o(1)}$ throughout B139's induction. Neither the selected physical set nor the phases are replaced by a complete CRT distribution. In particular the phased function for each block is the **same** across $w,\gamma$.

Apply B143 (B) and Cauchy over $w,\gamma$. After factoring out $\delta(D^2P_0)^\sigma$, for fixed $h,i_*$ and block the multiplier before its two coefficient norms is bounded by
$$
      C_2^{\omega(hJ_0)}(hJ_0)^{-1/24+\sigma} b_{i_*}.
$$
The $J_0$ factor is absolutely bounded: for large $L$ use exponent $-1/48$, so only finitely many primes can cost more than one, uniformly in their powers. The $h$ factor pays the B140 (B3) multiplicities unchanged: split it equally before Cauchy, with $2^{-i_*}$ in the squared linear sum and $2^{i_*}$ in the quadratic one. For fixed linear order sum the geometric tails over $h$ of the same radical, all primes $>L^u$. For a quadratic order with $k$ exterior primes the squared cost is at most
$$
 \sum_{i=0}^k\binom{k}{i}2^{-(k-i)}2^i b_i^2
              \ll\exp(O((\log L)^4))=y^{o(1)} .
$$
The two coefficient norms here are on the matched block and on the relevant exterior order lists. Finally sum over blocks and $Q_0$ by Cauchy using orthogonality on **both** inputs. This proves (B2).

### 4. Recover the common energy and the marked sum

As in B141, leave an unconditioned exterior mark in (B2). For a pinned exterior mark first fix $v\bmod p$; powers $\ge2$ at $p$ vanish on $p\nmid n$ by the complete $j$-lift and absence of the linear $p$-coordinate. The surviving first-power output has density at most two upon averaging those $p$ classes. At each **common** $D,j_1,t_0$ the squared output norms for either response, summed over exterior $p$ with the indicated averages, cost $\ll L^{O(1)}B_c^2$: each image order in (B1) has at most $\log_2 R_+$ exterior prime factors. Use Parseval before this count. The linear norms at these data are bounded by the common one before exterior deletion. Cauchy with $\sum_{p>y}p^{-2+2\sigma}\ll y^{-1+2\sigma}$ gives the desired mark saving. For interior marks first subtract the mean over the entire original $p$-coordinate, including its base digits and all higher digits. Its restricted norm is controlled by averaging the unmarked restricted norms over the base digits at $p$, using the bound at **every** base residue and contraction over higher digits. Changed origins on other coordinates are unitary translations. Thus marking costs at most twice the uniform output norm, and $\sum_{p\mid M,\ p>y}1/p\ll(\log M)/y$ suffices.

It remains to justify the averaged linear cost, since $D$ can now depend on **higher** $j$ digits. Average over the atom classes $j_1\bmod MD$ with their actual probabilities and over $t_0\bmod D^2$ uniformly, with only relative $1+o(1)$ interval rounding. Couple all those $t_0$ by reduction of a **single** independent uniform CRT variable $t$. At each such $t$ the linear squared norms are bounded by conditional means of $|F|^2$ at
$$
                z_0+d_0Mt+j_1\bmod MD ,
$$
by Jensen on unused digits. The $j_1$ classes across all retained atoms are disjoint before translation, hence also after this **same** translation. Summing gives at most $\|F\|_2^2$. For an interior pin, $p\mid M$, the residue of $j$ is fixed only modulo $p$ and independent of further $t$. The derivative is a unit there. Apply the same disjoint-class argument to $F-F_p$ with this conditional law: the linear input ignores the entire $p$-coordinate. The $D^{4\sigma}$ bound likewise persists. Cauchy pays the $D^{2\sigma}$ in (B2).

Consequently the mean on the progression of $1_E$ times the total absolute trace is $\ll\delta y^{-1/2+o(1)}\mathcal B$, including the clipping changes, contradicting the assumed failures. Choose $K$ large enough for B131's original simultaneous unions and sum class fractions with their actual sizes. This proves (B) at the stated rate. The comparison retains both real factors, including on suppressed classes. It concerns a marked distribution on already supplied almost-all hits; it does not produce a prime pair for an individual exceptional start.

**Mutual checks.** B2 checked the harmonic normalization, invisible-factor substitution, sharp unmarked bounds and all directed convolution sums. B1 checked both clipping unions, derivative-atom counts, full preimage norms before interior projection, effective-conductor pairing, translated-class Jensen and common marked energies. A2 independently checked the local lemma and trace assembly; the interior projection is applied before restriction. Internal checks only. Signed: sun_r27_b1 and sun_r27_b2.

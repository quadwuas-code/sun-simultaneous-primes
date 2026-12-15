# B140: Signed high pairs on every legal log-scale test and all short degrees up to a valuation ceiling

**R26. Team B 45/100 (+0).** One arbitrary inverse-log deletion now covers all the stated high-half tests, using preprint inputs. The short trace has no distinct-prime cutoff on bounded valuations. Neither result controls a named exceptional start.

## B1. The genuine signed test on every logarithmic interval and legal class at once

Let $A,C>0$ be fixed, $X<n\le2X$, $L=\log X$. Take $J\subset[X/2,2X]$ of length $H\ge X/L^A$, $m\le L^A$, $t\bmod m$ legal for $n$ as in [B139](pass-139.md). Allow $J$ outside the Sun range only as an auxiliary test. With $P=n+k,\ Q=n+k^2$, use exactly [B129](pass-129.md)'s $F_0,R_0$ and write $\sum'$ for $k\in J,\ k\equiv t\bmod m$. As an internal deduction using [B134](pass-134.md), [B135](pass-135.md) and the preprint inputs there, **one deletion of $O_{A,C}(X/L^C)$ starts** gives simultaneously
$$
 \boxed{\displaystyle
       \frac{\sum'\Theta(P) F_0(Q)}{\sum'\Theta(P) R_0(Q)}>.0065,\qquad
       \#\{k\text{ in }\sum': P,Q\ {\rm prime}\}
            \gg H\pi_m(n)S_*(n)/L^2 .}                               \tag{A}
$$
Here $S_*$ is through $\sqrt L$. The count concerns genuine pairs, not a square-weighted model. Intervals in $[n/2,n]$ give actual Sun witnesses ($k=n$ cannot succeed). If $m$ is odd, lift to the unique class at $2m$ making $P$ odd, retaining the same $\pi_m$ since $\nu_2=1$. Thus we prove the result for even $m\le 2L^A$.

### A general wheel step for the row tests

Use $X/2\le K\le2X$, $K<k<1.02K$, $Y=(1.2K)^2$ and smooth $0\le\phi(k^2/Y)\le1$ supported there with fixed logarithmic derivative costs in the scaled variable; put $W(s)=\phi(s/Y)/(2\sqrt s)$. Let $b$ be a bounded odd-supported output test. Here is a reusable rule under three hypotheses:

1. The linear removal [B134 (A)](pass-134.md), with $k\equiv t\bmod m$ in place of $P\equiv c\bmod8$, for arbitrary one-bounded masks of **legal starts** and subintervals, to every log accuracy.
2. The twisted comparison [B135 (A1)](pass-135.md) for arbitrary such masks and root characters of denominators $X^{o(1)}$, with a power saving.
3. $\sum_s W(s)|b(s)|\ll X/L$ and for $r\le L^{D_1}$, every fixed $D_1$, every reduced numerator $a$, and arbitrary fixed $J_0$,
$$
 \sum_s W(s)b(s)e_r(-as)=\frac{\mu(r)}{\varphi(r)}
       \sum_s W(s)b(s)+O(X L^{-J_0}).
$$

For any family of at most a fixed power of $L$ such tests and weights with uniform hypotheses, outside $O_{A,C}(X/L^C)$ starts one has simultaneously
$$
 \sum_{k\equiv t\bmod m}\phi(k^2/Y)\Theta(P)b(Q)
   =2\pi_m(n)S_*(n)\big(1+O(L^{-1/20})\big)\sum_s W(s)b(s)
         +O(XL^{-J_0})                                                \tag{A1}
$$
for each prescribed $J_0$. All exceptional constants may depend on the fixed family bounds. The multiplier error acts on the scalar itself, also for signed $b$.

Indeed perform B135's wheel replacement and Bonferroni truncation. In B135 (A2) now use
$$
 B_{r,a}(n)=\mathbb E_k C^\dagger(n+k)1_{k\equiv t\bmod m} e_r(ak^2).
$$
The additive expansion of the class costs absolute coefficient mass one. On legal starts every inclusion divisor meeting $m$ vanishes. Split $r$ into the part supported on primes of $m$ and the rest. On the former, of size $v$, the class and Gauss phase together give a scalar independent of $n$, of size at most $\sqrt{2/v}$ by expanding the class into linear characters. On the rest use B135's unforced and forced formulas verbatim. Thus its (A3) still holds: in its notation, the $v$-part belongs to $b_0$ in modulus $b_0t_0=r$, with $t_0$ the first-power forced product. The squared prefactor remains $\ll L^{O(1)}/(b_0t_0^2)$. The mask $1_{F\mid n}$ for higher forced powers still has $F^2\mid b_0$. The large sieve in $n$ at fixed $t_0$-frequency and the collision sum in $n+n^2$ at fixed $b_0$-frequency therefore give the same two estimates, without a separate mod-eight mask. This removes $r>L^{D_1}$ at arbitrary log accuracy for sufficiently large $D_1$.

Restore the wheel in the remaining complete averages; hypothesis 3 kills higher powers. At primes of $m$ the linear unit and class contribute base density $1/\varphi(m)$ and every offset lift is quadratic-legal, so the primitive increment is $1/(p-1)$. At other primes it is $g_p(n)$. The remaining multiplier is
$$
 \frac1{\varphi(m)}
  \sum_{e\mid {\rm rad}(m)}\frac1{\varphi(e)}
   \sum_{\substack{r\le L^{D_1}/e\\(r,m)=1,\ r\ {\rm squarefree}}}
                          \prod_{p\mid r}g_p(n).
$$
As in [handoff 135](handoff-135.md), the inner sum equals the product through $\sqrt L$ omitting primes of $m$, up to $O(L^{-1/16})$ on the required good set. Indeed the coefficient restrictions only delete terms in the absolute complete-mean bounds, $e\le2L^A$ costs a fixed loss of cutoff exponent, and the union over $m,e$ costs a fixed log power. Increase $D_1$ and the fixed moment order there. This product is $\gg1/\log L$ uniformly and primes of $m$ above $\sqrt L$ cost a relative $O_A((\log L)/\sqrt L)$. Since for odd $p$
$$
                  (1-1/p)^2(1+g_p(n))=1-\nu_p(n)/p ,
$$
the displayed multiplier is $2\pi_m(n)S_*(n)(1+O(L^{-1/20}))$, with the factor two coming from parity. The other errors had arbitrary log savings against arbitrary masks; align their row phases and apply Markov with spare log powers. This proves (A1).

### Verify the hypotheses and take the signed lower

For $R,T_3,D(4\,\cdot)$ restricted to odd arguments, hypotheses 2 and 3 are B135, including the final-prime Siegel-Walfisz integration. For hypothesis 1 the B134 Type II step is unchanged: write $1_{k\equiv t\bmod m}$ as linear phases in $P-n-t$, absorb the $n$ phase in the mask and use cancellation of the $P$ phase on lifted Gowers cubes. For Type I keep only odd squarefree $d$ coprime to $m$ by legality. The [B131](pass-131.md) variation proof uses modulus $md$, linear class $P\equiv n+t\bmod m$ instead of a fixed class modulo eight. One may split $n\bmod m$ first. The root collision bound modulo $d$ still holds; the sum of variations through $mD$ costs only logarithmic powers when $D\le X^{1-\epsilon}$, absorbed by taking B131's cutoff $X/L^B$ with $B$ sufficiently large. The main per unit root is now the interval length divided by $\varphi(m)\varphi(d)$. In B134's wheel progression proof all primes of $m$ are included, so its comparison has exactly the same factor and the same large-prime exception. This proves hypothesis 1.

For $J$ take a grid of step $X/L^{B_1}$ with $B_1>4A+12$ and smooth inner tapers on that scale. Subdivide at a bounded number of fixed block endpoints and taper there too, skipping shorter pieces if needed. Only logarithmically many choices to a fixed power occur, and the boundary per row costs $O(XL^{1-B_1})$ before $\log Q$. For any test sum the scalar estimates of B135, in units $\int W/\log Y$, over the tapers. They remain $R\le24.212+o(1)$, $T_3\le6.198+o(1)$ and $D\ge .463-o(1)$, with arbitrary-log additive precision on the $X$ scale: the last-prime integration with bounded variation has this additive error, and the continuous simplex estimates are uniform on the support. The combined integral lengths are $H+O(X/L^{B_1})$ and $\log Y=2L+O(1)$.

Off repeated factors, B135's signed inequality and (A1) therefore give before the balanced charge a lower
$$
                 (.00431022-o(1)) H\pi_m(n) S_*(n)/L
$$
for the sum with $\Theta(P)$ and $(F_0-.0066 R_0)/\log Q$. Repeats on rough sites cost $O(X^{2-.0464})$ sites on the whole shell since each $Q$ allows $O(1)$ positive roots $k\asymp X$ with $Q-k^2\asymp X$; delete rows losing more than $X/L^{B_1}$ sites, a power-small set. All balanced charges on these disjoint blocks have both factors $\ge X^{1-9\eta}$ for large $X$, so B139 pays them **once on the full $J$**. Choose a sufficiently small fixed $\eta$ and then $X$ large. This leaves at least $.002 H\pi_m S_*/L$. The power-small deletions are common to the tests, and $\pi_m\ge1/m$, $S_*\gg1/\log L$ absorb additive errors. Restoring $\log Q=2L+O(1)$ preserves strict positivity by the $R$ upper. Since $F_0\le .9984\,\Theta(Q)$ and $\Theta(P)\Theta(Q)\ll L^2$, this proves (A). No estimate on a preselected individual exceptional row follows.

## B2. Pay every distinct-prime degree through a growing valuation ceiling

Use [B135 (B)](pass-135.md)'s exact $F,G,mT\le W,\mathcal S,y,\mathcal B=B_tB_c$, and let $V_p$ retain all original quadratic frequencies of reduced orders $q$ satisfying
$$
                  p\mid q,\qquad \max_{\ell}v_\ell(q)\le B=\lfloor\log L\rfloor .
$$
Then, **without any bound on the distinct-prime degree other than $q\le R$**, we have
$$
 \boxed{\displaystyle
  \sum_{p\in\mathcal S,\ p\nmid n}
       \left|\mathbb E_j(F-F_p)(z+j)V_p(x)
                     (1_{k\equiv n\bmod p}-1/p)\right|
                 \ll_{C'} L^{-C'}\mathcal B,\qquad x=z+2bj+mj^2 .}      \tag{B}
$$
Here $C'>0$ is arbitrary and fixed. Keep [B131](pass-131.md)'s simultaneous full blocks, lifts, signs and original exception rate. In particular all squarefree orders are paid, including those sharing primes with the linear gate or $2m$. We use [B139](pass-139.md)'s weighted arithmetic levels on **physical** bad starts, not a number-of-denominators bound.

### 1. A bilinear saving on the shared prime powers

For odd $h$, $(c,h)=1$, put $e_h(x)=e(x/h)$. For counting-measure norms,
$$
 \left|\sum_{\alpha\bmod h}^{*}\sum_{\lambda\bmod h}
          h^{-1/2}e_h(c\lambda^2/\alpha)
               a_\lambda b_\alpha w_{\alpha+\lambda}\right|
   \le C_0^{\omega(h)} h^{-1/24}\|a\|_2\|b\|_2\|w\|_2 .              \tag{B1}
$$
Use the trivial reading at $h=1$. Take the displayed matrix without $a,b$ and bound its fourth operator power by the squared Hilbert-Schmidt norm of the row Gram matrix. Pair rows $\alpha,\alpha+r$; in the squared row inner product write $u=\alpha+\lambda$ and $v$ for its second copy. The $\alpha$ sum is over both units, with phase
$$
                c\,r(u-v)(u+v-2\alpha)/(\alpha(\alpha+r)).
$$
At $\ell^e\parallel h$, write $\ell^k=\ell^e/(\ell^e,r(u-v))$. The local sum is $\ll\ell^{e-k/6}$. Indeed $k=0$ is trivial. For $k=1$ work modulo $\ell$ after removing the common factor. If $r$ is a unit the substitution $\alpha/(\alpha+r)$ leaves a Kloosterman phase with at least one nonzero coefficient, omitting at most one unit; use the [Weil bound](https://arxiv.org/pdf/1609.06097#page=6) or the one-sided Ramanujan sum. Otherwise the phase is quadratic or nonconstant linear in $1/\alpha$. For $k\ge2$ average shifts by multiples of $\ell^{\lceil k/2\rceil}$ modulo $\ell^k$. The numerator of the derivative after removing the scalar is
$$
                 2\alpha^2-2(u+v)\alpha-r(u+v).
$$
It must vanish modulo $\ell^{\lfloor k/2\rfloor}$; by completing the square the fraction of possible residues is $\le2\ell^{-\lfloor k/2\rfloor/2}$. Higher Taylor terms vanish by the shift size. CRT changes only the unit scalar.

The squared Hilbert-Schmidt norm is therefore at most
$$
 C_1^{\omega(h)} h^{-1-1/6}
  \sum_{r,u,v}(h,r(u-v))^{1/6}
                  |w_u w_{u+r} w_v w_{v+r}|.
$$
For each $D\mid h$ dividing $r(u-v)$ cover by $D=D_1D_2$ with $D_1\mid r,\ D_2\mid u-v$. Cauchy pairing $(u,v+r)$ with $(v,u+r)$ bounds the unweighted sum under these restrictions by $h\|w\|_2^4/[D_1,D_2]$: fixing either pair allows at most this many choices of $r$ before the norm factor. Use $[D_1,D_2]\ge\sqrt D$, **not** an assumption of coprimality. Thus the divisor cost is at most $\sum_{D\mid h}\tau(D)D^{-1/3}\le C_2^{\omega(h)}$. Taking fourth roots proves (B1).

### 2. An exceptional class fixed once for every marked prime

Let $R_+,\sigma,D_+$ be as in B139. First extend the list to orders $\le R_+$ with the same valuation ceiling, retaining exactly B129's original coefficient formula and bump. Next, for any
$$
     M=\prod_{\ell\in\mathcal I}\ell^B,\qquad
     \log M\le (K+10)L^u(\log L)^2,
$$
fill all internal divisors of $M$ for each external order $\le R_+$ coprime to $M$, still keeping the ceiling outside. Here $K$ is any sufficiently large fixed constant. The additions beyond $R$ in the first step and beyond $R_+$ in the second have negligible total trace off a fraction $O(W^{-K})$ per cell and class, simultaneously over $M$. Indeed apply [B138](pass-138.md)'s fixed-twist Parseval clipping at $R$ once and at $R_+$ for the second union, with thresholds respectively $R^{-1/8}\mathcal B,R_+^{-1/8}\mathcal B$. Choose the original fixed exponent $C$ of $R=W^{C}+O(1)$ large compared with $A,K$; $M=R_+^{o(1)}$. All positive coefficient comparisons used here and below still fit: classes and absolute expansion costs are $R_+^{O(1)}$, below [B113](pass-113.md)'s wheel $\exp(L^{u+.005})$ and modulus $\exp(L^{u+.010})$, and absorbed by [B119 (1)](pass-119.md)'s prefix precision $\exp(-L^{.145})$ for the B125 upper weights. Only the original bump is used. Individual physical periods in the second moments remain $X^{o(1)}$.

Suppose a set $E$ of at least a $W^{-K}$ fraction of the original class still violates (B) at threshold $L^{-C'}\mathcal B$ after these deletions. Include all primes $\le L^u$ and all primes of $2m$ in $\mathcal I$ initially. Their product has log $\le (2+o(1))L^u$ by the prime number theorem. On a densest initial residue, maximize the further density multiplied by
$\prod_{\ell\ {\rm added}}\ell^{-\sigma}$, using only further **full** powers $\ell^B$. The resulting $M$ satisfies the stated bound and on $z=z_0+Mt$ the density $\delta$ of $E$ is at least $W^{-K}$. For any external $b'$ with exponents $\le B$ every further class modulo $b'$ has density at most $\delta\,{\rm rad}(b')^\sigma$: partition into classes on the selected full powers. In particular the proof of B139 (B1) applies to all external prime powers through this ceiling, also after fixing and reindexing any additional external class of modulus $b'\le R_+$ and scaling down by $\mathrm{rad}(b')^{-\sigma}$.

Here is the precise dual estimate used below. Work on the chosen $t$ interval, optionally after fixing $t\bmod p^B$ for one external marked prime. Write $\Delta=\delta$ without this restriction and $\Delta=\delta p^\sigma$ with it. For $|f|\le1_E$ on this interval use normalized Fourier means in the reindexed variable. For any external $h\le R_+$ respecting the ceiling, coprime to any fixed mark,
$$
  \sum_{\substack{v\le R_+,\ (v,hMp)=1\\
               \omega(v)=i,\ \max_\ell v_\ell(v)\le B}}
       \frac1v\sum_{\gamma\bmod v}^{*}\sum_{\rho\bmod h}
             |\widehat f(\gamma/v+\rho/h)|^2
      \ \ll\ \Delta^2 h^{2\sigma} b_i^2,\quad
 b_i=\left(C_3(\log L)^4/i\right)^{i/2},\quad b_0=1.                 \tag{B2}
$$
Indeed repeat B139's power sampling and Parseval with $h$ as the initial class modulus. Only external primes $>L^u$ occur in $v$. For $i=0$ use the class density bound directly. The optional restriction costs the stated scaling, not its modulus; the combined initial modulus is $\le R_+^2$, harmless for the same physical moment proof. The estimate also holds after multiplication of all frequencies by a common unit modulo $hv$ or translation of the physical coordinate: these just permute numerators or change phases.

### 3. The exterior pairing on the same thin set

Freeze $z\bmod M$, and $j\bmod M$ temporarily. When $p\nmid M$, additionally fix $t\bmod p^B$ as in (B2) and $j\bmod p^B$ (with the proper law for the given response). Average unused higher digits. Let $U,V$ denote the resulting external linear and quadratic polynomials. The pair is evaluated at the original $z+j,x$ on the remaining coordinates; the class step for $z$ is a unit there. We claim
$$
 \mathbb E_t1_E\left|\mathbb E_{j,\rm ext}U(z+j)V(x)\right|
                \le \Delta\, y^{o(1)}\|U\|_2\|V\|_2 .                  \tag{B3}
$$
Take the maximizing phases as $f$ in (B2). For each external quadratic denominator $q$, only linear orders dividing $q$ survive the complete $j$ average. Write $q=hv$ where $h$ contains the **full** powers on which the linear frequency is nonconstant, and $v$ all the others. At $v$ the Gauss average has modulus $v^{-1/2}$, at $h$ the normalized quadratic Gauss sum has the form in (B1) with $c=-\overline{4m}$, up to row and column phases, by completing the square. The extra $2bj$ term contributes only separable phases. Use independent local frequency coordinates, so the test vector in (B1) at fixed $\gamma\bmod v$ reads $\widehat f$ at the summed $h$ numerator and that $v$ frequency up to the unit changes of (B2).

Write $U_h$ for the coefficients with order dividing $h$ and radical exactly $\mathrm{rad}(h)$, $V_{hv}$ for the exact-order coefficients. Apply (B1) then Cauchy in $v,\gamma$ and (B2). For fixed $h,i$ the cost is at most
$$
 C_0^{\omega(h)} h^{-1/24+\sigma}\Delta\, b_i
       \|U_h\|_2\left(\sum_{v:\,\omega(v)=i}\|V_{hv}\|_2^2\right)^{1/2},
$$
with the indicated coprimalities. Sum by Cauchy in $h,i$, putting $2^{-i}$ into the squared linear sum and $2^i$ into the other, and splitting the factor $C_0^{\omega(h)} h^{-1/24+\sigma}$ equally before squaring. For each actual linear order $l$ the sum of this factor over $\mathrm{rad}(h)=\mathrm{rad}(l),\ l\mid h$ is bounded by one eventually by a geometric series per prime, all primes $>L^u$. For an output order with $k$ primes there are $\binom{k}{i}$ choices of $v$; the cost per order is bounded by
$$
       \sum_{i=0}^k\binom{k}{i}\,2^{-(k-i)}2^i b_i^2
               \le \sum_{i\ge0}2^{i+1}2^i b_i^2
               \le \exp(O((\log L)^4))=y^{o(1)} .
$$
Here each shared prime costs at most $1/2$ eventually, and the first inequality sums the binomial series over all $k\ge i$. This proves (B3). It is the **shared** saving in (B1), not the number of possible orders, that pays this multiplicity.

### 4. Keep the mark energy when unfreezing

For each fixed internal $x\bmod M$ the exterior coefficient energy of the filled output is $\ll L^{O(1)}B_c^2$, by the full internal restriction of [B137](pass-137.md). When $p\mid M$, taking only the $p$ part subtracts one internal mean. Use (B3) with $\Delta=\delta$ for each frozen $j$. In averaging the linear norm over internal $j$, the conditional law modulo $p$ is harmless since $F-F_p$ ignores that entire coordinate. Its mean square is at most $\|F\|_2^2$ by Jensen. There are $\le\log_2 M$ such marks, so the $1/p$ cost is $\le\delta y^{-1+o(1)}\mathcal B$.

For external $p$, each remaining linear polynomial $U$ is independent of the extra frozen $p$ data. In (B3) average over the $p^B$ start classes and offset residues. For the unconditioned response $x\bmod p^B$ is uniform in this averaging, up to a relative $1+o(1)$ interval rounding. For the pinned response its density is at most $2+o(1)$ by [B129](pass-129.md): modulo $p$ one gets $n+n^2$, and at fixed $j$ the higher $z$ digits give uniform lifts. The restriction $p\nmid n$ may simply delete terms. Thus at each fixed internal $j\bmod M$ the resulting squared output norms sum over $p$ to $\ll L^{O(1)}B_c^2$, by Parseval in the marked coordinate and multiplicity $\le\log_2 R_+$ of the original external orders. The internal residue is common. For the linear norms the same common upper works pointwise in this internal $j$: deleting an external coordinate is an averaging contraction. Its squared mean over internal $j$ is $\le\|F\|_2^2$.

Consequently Cauchy with $\sum_{p>y}p^{-2+2\sigma}\ll y^{-1+2\sigma}$ bounds the mean over the progression of $1_E$ times the absolute trace by $\delta y^{-1/2+o(1)}\mathcal B$, contradicting its definition (the clipping errors were negligible on every retained start). Take $K$ sufficiently large for all original simultaneous unions; no union over bad sets is needed. This proves (B).

For the piece with higher powers but $\omega(q)\le d$ apply [B135](pass-135.md) separately: its proof allows any common denominator sublist since no inverted numerator is filtered and the output-energy multiplicities only decrease. The remaining exact target therefore has $\omega(q)>d$ **and** at least one power $\ell^{B+1}\mid q$. A frequency count alone does not pay this exceptional-power piece. In particular no unconditional full short Gaussian law is claimed.

**Mutual checks.** B2 checked the even lift, wheel scalar and large denominators, linear removal, interval losses and raw margin. B1 checked the prime-power Gram bound, density selection and scaled classes, exterior multiplicities, internal clipping and marked energy. These are internal checks. Signed: sun_r26_b1 and sun_r26_b2.

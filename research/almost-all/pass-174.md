# A174: Small conductor waves and a classical positive-packet reduction

## A1. Average the physical coefficients at small conductors, keeping the sharp radius

Work classically on the same strip as [A173](pass-173.md), now with **all** nonprincipal primitive $\chi$ of $c\le Y^{.002}$, powers allowed. Write $V=Y^{.012}$, $K_V(s)=\int_{-V}^V e(vs)\,dv$. In each population of [A155](pass-155.md) smooth the product cutoff and each prime floor inwards with relative transition $L^{-100}$ as in [A159](pass-159.md), writing $f_0$ for the result. By counting multiples this costs $O(L^{-100})$ in normalized squared mass. For $e\le Y^{1/3}$ put
$$
 C_{e,\chi}(s)=\frac eY\sum_j f_0(ej)\chi(ej)K_V(s-ej/Y),\qquad
 A_\chi=L\sup_{e,\,s\in[.5,3]}|C_{e,\chi}(s)|.
$$
Then
$$
 \boxed{\displaystyle \sum_{\chi} A_\chi\ll\log L.}                    \tag{1}
$$
This is not a sum of estimates for $Y^{.004}$ unrestricted inputs.

At $q=cr$, $r$ squarefree and coprime to $c$, the actual contribution on $P$ of the lifted numerator wave is, allowing conjugation in the character name,
$$
 \frac c{\varphi(c)}\overline{\chi(P)}\frac{c_r(P)}{\varphi(r)}
       \sum_{e\mid r}\mu(r/e) C_{e,\chi}(P/Y).                         \tag{1a}
$$
Indeed multiply the two conjugate Gauss sums on $c$ and open the input Ramanujan sum on $r$. [A160](pass-160.md)'s repeated-lift deletion still saves a fixed power since $.004+.012<.042$.

### No absolute sinc loss at high ordinates

For $a$ supported in $[1.1,1.8]$, bounded by one, of bounded variation $O(1)$ with first derivative $O(L^{101})$, uniformly in real $\gamma$ and $s\in[.5,3]$, taking the zero extension of $a$,
$$
 \left|\int K_V(s-t)a(t)t^{i\gamma}\,dt\right|\ll\log L.
$$
On $|t-s|\le b=\min(L^{-102},(1+|\gamma|)^{-1/2})$, freeze $a$ and linearize the log phase at $s$. The error costs $O(L^{101}b+|\gamma|b^2)$ since $|K_V(z)|\ll1/|z|$. The linearized integral over the symmetric interval is bounded by the bounded sine integral, after expanding the two exponentials and using oddness. For $b=L^{-102}$ use absolute values on the rest. Otherwise expand the sine and apply the second derivative test on $|t-s|\asymp h\ge b$: each such dyad costs $O(1/(h\sqrt{|\gamma|}))$ by partial summation. Sum geometrically.

### One free prime suffices

In $f_0(ej)$ count the slots of $e$ with multiplicity first. Expand $j$ into ordered prime slots divided by their factorial. There is at least one since $j\asymp Y/e$. The repeated primes within $j$ cost $O(VY^{-.042})$ by square divisors, with bounded multiplicity; repeats with $e$ need no deletion. Fix all but one prime, writing $j=dp$ and $M=Y/(ed)\gg Y^{.042}$. The other slots have total harmonic mass $O(1)$ by Mertens on the fixed exponent range. Thus it suffices to bound the last prime sum normalized by $1/M$, uniformly in $M$ and $s$, since the remaining multiplier is $1/d$ up to bounded factors.

Replace the free prime by $\Lambda/\log$ at normalized cost $O(VM^{-1/2}L^2)$. In [A159 (1b)](pass-159.md)'s Mellin explicit formula for this slot take $T=Y^{.0125}$ and the compact smooth weight
$$
 K_V(s-t)\,\psi(t)\xi(Mt)/\log(Mt)
$$
where $\psi,\xi$ are the product and free prime cutoffs. Derivatives of order $j$ cost $O_j(V^{1+j}L^{O_j(1)})$, giving negligible tails above $T$ by enough integrations by parts. The shifted line at $-1/2$ costs $O(M^{-3/2}VTL^C)$ by the functional equation and the possible trivial zero at zero costs $O(V/M)$. No pole occurs. By the sinc estimate applied also with $t^{\beta-1}L/\log(Mt)$ in the amplitude, the contribution per nontrivial zero $\rho=\beta+i\gamma$, $|\gamma|\le T$, is
$$
 \ll (\log L)L^{-1}Y^{-.042(1-\beta)}.
$$
All stated errors, even summed over $O(Y^{.004})$ characters, save powers.

### Sum even the worst choices of scale and center

Use [Jutila and Montgomery as stated in (1.6) and (1.5)](https://arxiv.org/pdf/1906.07717#page=2), for all primitive conductors at most $Y^{.002}$. The density base is $\ll Y^{.0165}$. Above $\beta=.8$ take bins $j\le L(1-\beta)<j+1$ and the log-free exponent $2.1$, using the lower cutoff $\max(.8,1-(j+2)/L)$ for the real part. The sum of the weights $Y^{-.042(1-\beta)}$ is bounded because $.0165\cdot 2.1<.042$.

For $1/2<\beta\le .8$ use the same bins down to $1/2$ and Montgomery with exponent at most $2.5$ and loss $O(L^{13})$. Here $.0165\cdot2.5=.04125<.042$ and $j\ge.2L-1$. Zeros with $\beta\le1/2$ cost $O(Y^{.0165-.021}L)$ by the total count. This proves (1); the uniformity is inside the character sum. It allows a separate trace estimate per character with linear loss in $A_\chi$, but does not by itself provide it.

## A2. A positive packet pays a free slot on either leg, classically

Keep the full [A170 (2)](pass-170.md) test and put
$$
 T=X^{.2385+.5\epsilon},\qquad V_0=B^{1/3}/4.
$$
For real $F$ bounded by $L^C\tau_j$ on the needed range ($C,j$ fixed), allow
$$
 C_T(n)=\sum_{d\le T,\ d\mid n} (a_d+b_d\log n),\qquad
 |a_d|+|b_d|\le L^C\tau_j(d)
$$
with real coefficients. We obtain, **without #384 or #003**,
$$
 \boxed{\displaystyle
  \mathcal B(F-C_T,F-C_T)=\mathcal B(F,F)+o(\delta e^{-9\lambda}).}     \tag{2}
$$
This controls the mixed legs **together**, not a claim of either orientation separately. In particular one may replace $V$ in both legs by the unmarked [A171](pass-171.md) expansion with $T$ replacing $R$: apply (2) twice at $F=\Lambda$, first with A170's exact Vaughan subtraction. The proof keeps the centered $A_M$, carrier and original shift endpoints in the conclusion.

### A square before deleting the diagonal and tails

Use [A169](pass-169.md)'s $\kappa$, $\ell_w$, and define
$$
 \begin{aligned}
  P_F(y)&=\frac{Y}{\sqrt B}\sum_{B/20<n<20B}\frac{F(n)}{\sqrt n}
         (y/n)^{i\xi}\kappa(Y\log(y/n)),\\
  Q_\Theta(F)&=\int_0^\infty \psi(x/(Ky))\,\Theta(x/y)|P_F(y)|^2\,dy/y,\qquad
      G=A_M+1/M\ge0.
 \end{aligned}
$$
On $B/3\le y\le4B$, $|P_F(y)|\ll X^{o(1)}$ by rapid kernel decay and $Y/B=1/D$. Thus $Q_1(F)\ll X^{o(1)}$ and $Q_G(F)\ll X^{o(1)}/M$ by periodicity. Both estimates include $C_T$ in place of $F$.

Expand $Q_{A_M}(F)$, choosing $n$ to be the smaller index, and freeze the two external factors exactly as in A169. Its proof gives error $\ll X^{o(1)}(1+KM)/Y\ll X^{-.24}$. The result is twice $\mathcal B(F,F)$ with **all** positive shifts, plus the single diagonal at shift zero. The diagonal is $\ll X^{o(1)}/(MD)$ by [A169](pass-169.md)'s absolute detector sum. The upper tail above $D X^{.00001}$ is negligible to any power by rapid decay of $\ell_w$.

For $F=C_T$ we therefore have
$$
                 |Q_{A_M}(C_T)|\ll X^{-.0004}/M.                    \tag{2a}
$$
Indeed [A172 (2)](pass-172.md) and [A173 (2)](pass-173.md) apply over $0<h\le D X^{.00001}$ at extra cost $X^{.00001+o(1)}$. The lower endpoint was unused. For the upper endpoint, all scaled derivatives of the smooth amplitude remain $X^{o(1)}$ by the Schwartz decay of $\ell_w$ also after differentiation. The carrier still costs $o(K)$ in the phase derivatives; A172's variation or A173's number of subintervals grows by at most this extra factor. A173's $N\ge X^{.40699+o(1)}$ still suffices. When $P=N_1N_2\ge X^{.462}$ we have $N_2\ge P/T>R$, and $P\le T^2$ gives A173's stated saving. Below that threshold use A172: the $1/N_2$ term costs at most $X^{o(1)}T\sqrt{KM}/B$ before the extra factor, and the other terms fit as there. In particular the small divisors are included, not discarded by changing the model.

### The missing constant is inexpensive

We claim $Q_1(C_T)\ll X^{-.025+o(1)}$. For $y\asymp B$ in the support, linearize $\log(y/n)$ to $(y-n)/y$, replace $n^{-1/2}$ and $\log n$ by their values at $y$, and extend the resulting sum on multiples of $d$ to all integers. This costs $O(X^{-.5})$ pointwise: inside $|n-y|\le D X^{.00001}$ the argument errors are $\ll (Y+T_0)(D X^{.00001}/B)^2$, and amplitude changes cost relative scale $O(D X^{.00001}/B)$ up to logs. The rest costs arbitrarily little by decay (for the extension sum over the $d$ first if needed). Poisson on this linear kernel gives
$$
 P_{C_T}(y)=\sqrt{y/B}\sum_{d\le T}\frac{a_d+b_d\log y}{d}
       \sum_{m\in\mathbb Z}w\!\left(\frac{2\pi y m/d-\xi}{Y}\right)e(my/d)
                 +O(X^{-.5}).
$$
In each A169 packet $w(-\xi/Y)=0$. Thus every frequency is nonzero and $\ll T_0/B$ in magnitude. At reduced denominator $q$ the grouped coefficients are $\ll X^{o(1)}/q$ with the same bound for each derivative in $y/B$ up to the additional factor $O_i((1+T_0/Y)^i)$. Distinct frequencies are separated by at least $1/T^2$. Repeated integration by parts kills their cross terms since $B/T^2\gg X^{.19}$ and $T_0/Y\le X^{.030+o(1)}$. The diagonal costs
$$
           \ll X^{o(1)}\sum_{q\le T} q^{-2}(qT_0/B),
$$
proving the claim. This uses the actual vanishing near zero of the packet spectrum, not a global prime correlation estimate.

By (2a), $Q_G(C_T)\ll X^{-.0004}/M$. Apply Cauchy to the positive squares $Q_G$ and $Q_1$ separately, then subtract $Q_1/M$. This yields
$$
      |Q_{A_M}(F-C_T)-Q_{A_M}(F)|\ll X^{-.00019}/M.
$$

### Return to the original sharp shifts

For the two now necessary tail estimates we need log powers, not an unspecified $X^{o(1)}$. Uniformly for either residue shift $v=0,h$ with $0\le h\ll B$,
$$
       \sum_{n\asymp B}|A_M(x/n)|\,\tau_j(n+v)^2\ll B L^{O_j(1)}/M.
$$
Indeed $\tau_j(n+v)^2$ is at most a constant times $\sum_{d\mid n+v,\ d\le B^{.1}}\tau_{j'}(d)$ for some fixed $j'$. Omit the bounded number of prime factors $>B^{.05}$ with multiplicity, and group the rest greedily up to product $B^{.1}$, closing each group when its product first exceeds $B^{.05}$. There are boundedly many groups. Use submultiplicativity, take the largest divisor weight and use $\tau_j(d)^k\le\tau_{j^k}(d)$ for fixed integer $k$ (at a prime power, realize any $k$ lists of $j$ counts of the same total as the margins of a $k$-dimensional table). On each residue class the detector costs $O(B/(Md)+K)$ by periodicity and A170's variation bound, also valid for its absolute value. Harmonic summation proves the estimate.

Consequently each of $F,F-C_T$ incurs at most $O(L^{O(1)}e^{-10\lambda}/M)$ for the shifts $0<h\le D/E$ or $h\ge DE$, using $2|ab|\le a^2+b^2$ and rapid decay for the upper tail. Since $1/M\asymp\lambda\delta$, this proves (2).

### What remains in the same shifted sum

All four separated factors of [A171](pass-171.md) can now be taken $>V_0$. In each unmarked tuple, if any slot exceeds $T$ take the first, exactly as in A171, with its complement $>T$. Otherwise every slot is $\le T$ and no mark is possible since $n\gg T^2$ with a power margin. If some slot exceeds $V_0$ take the first such, its complement automatically $>V_0$; the other slot restrictions stay internal to that complement. If none does, take the shortest prefix exceeding $V_0$. It is $\le V_0^2$, so its complement exceeds $V_0$ as $n\ge B/3$ on the packet. The same argument applies to $n+h$. Thus, besides deleting every free slot with complementary product $\le T$ on either side in the combined expansion, this raises the common four-factor floor to a constant times $B^{1/3}$. The bilinear correlation above that floor remains open.

**Mutual checks.** A2 checked the Gauss normalization, sharp sinc endpoints, last-prime slot and both density ranges. A1 checked the positive packet normalization and carrier, sharp-shift extensions, constant-mode exclusion and spacing, divisor-weighted tails, Vaughan subtraction and four-factor split. Signed: sun_r33_a1 and sun_r33_a2.

**Milestone 50/100 (+0).** A1 has a summed coefficient estimate, not yet the small-conductor trace. A2 removes short complementary products on either side but does not control the remaining shifted correlation. No every-start prime pair follows.

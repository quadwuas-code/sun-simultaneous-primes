# A129: Lower bounds inside the fixed grid and a local middle-third transfer

## A1. How much of the original tilted prime margin survives a norm-order cap?

Retain the exact [A125](pass-125.md) grid, $\mu,A,B$. For $b=.2499,\ z=b/4$ let
$$
   M_h=\int A\,s(V)\,1_{\{P^-(Q)\ge Y^z,\ \Omega(Q)\le h\}}\,d\mu .
$$
This keeps the real square weight, not just its zero-hit value. We obtain
$$
   \liminf M_8>4.78,\quad \liminf M_7>4.57,\quad
   \liminf M_6>3.45,\quad \liminf M_5>1.48.                       \tag{1}
$$
These are nested parts of the same $e\in(8,8.001)$ margin, **not additive**. Their $B=1$ masses all equal $\int AB\,d\mu$. Thus for example if the actual weighted fraction with $B=1$ in the $M_7$ sample has liminf at least $.062$, this proves the A125 Pearson goal: $.062(4.57)=.28334>d_*$, using $d_*$ in [A126](pass-126.md) and A125's intervals. We have not proved this fraction.

### A tangent valid on the physical grid

At prime $P$ the grid root is exactly the initial norm root $J_{b'}(Q)$ with $b'=1/e<.125$, since every linear increment vanishes. On a squarefree $Y^z$-rough $Q$ write $t_p=\log p/L$ and $S_y=\sum_{p\mid Q}(1-t_p/y)_+$. For $y\ge.125$, $0<c<1$, assume
$$
       (y/.125)^2(2c-c^2)\le1,\qquad 1/y+1-c/2<h+1 .
$$
Then
$$
 J_{b'}(Q)^2 1_{\{\Omega(Q)\le h\}}
   \ \ge\ (y/.125)^2(2c-c^2-2cS_y)-o(1).                        \tag{2}
$$
Indeed positivity of the right main term implies $S_y<1-c/2$ and hence $\Omega(Q)\le h$ by $\log Q/L=1+o(1)$. No two factors can multiply to $\le Y^{b'}$, as they would already contribute at least one to $S_y$. Thus only singleton divisors and one occur in the root expansion: $J_{b'}=1-S_{b'}+o(1)$ uniformly by [A069](pass-069.md)'s $G$ estimate and coefficient formula, with at most $O_z(1)$ factors. If there is a prime at or below $Y^{b'}$, then
$$
       1-S_{b'}\ge 1-S_{.125}\ge(y/.125)(1-S_y),
$$
by expanding the latter sums first over primes below $Y^{.125}$, of which there is at least one. Apply the tangent $u^2\ge2cu-c^2$ at $u=1-S_y$. If none lies at or below $Y^{b'}$, the root equals one and the first parameter restriction suffices.

### Price the tangent, not the full square

Use [A067 (2)](pass-067.md)'s genuine $\Theta(P)$ distribution to level $Y^b$. The argument of [A128](pass-128.md) with $g_*(p)$ in place of $g_p$ gives the lower price
$$
   C(b,y,c)=\frac2b(y/.125)^2\left[(2c-c^2)\log3-2c
     \left(\log(y/z)+(1-b/y)\log\frac{b-z}{b-y}\right)\right].
$$
Indeed the parenthesis is $\int_z^y(1-t/y)\,dt/(t(1-t/b))$. The lower and marked upper functions are used only at ratios $4$ and at most $3$, respectively. The avoided product through $Y^z$ is $(1+o(1))F_1 e^{-\gamma}/(zL)$ since $1-g_*(p)$ is joint survival conditional on a linear unit. Thus the normalization is $\mathcal N$ after restoring $\log Q\sim L$. The upper sieve on the same rough support absorbs the uniform $o(1)$; repeated factors are negligible as in A128. We may first count all prime $P$ there and then remove the two failed screens at $o(1)$ cost by A125 on the actual square. In order $h=8,7,6,5$ use
$$
       (y,c)=(.125,.74),\quad(.138,.57),\quad(.1625,.36),\quad(.197,.225).
$$
They give prices in $(4.786,4.787),(4.573,4.574),(3.459,3.460),(1.487,1.488)$, respectively. For rational interval checks on any displayed log, put $u=(v-1)/(v+1)$ for its argument $v$; sum $2\sum_{i=0}^{99}u^{2i+1}/(2i+1)$ and bound the tail by $2|u|^{201}/(201(1-u^2))$.

### The same tangent on nearby, screen-preserving shifts

In A128 decrease the screen-prime cutoff to $Y^{\min(.00004,\epsilon/100)}$ for choosing the certificates only. Set $\delta=.0001,\ D=\lfloor Y^{.4999}\rfloor,\ b=.1664,\ z=b/4$; now $\delta+b<(.4999-1/6)/2$. For the same adaptive $q$ conditions at the new budget and $W$ of A128, off a $\mu$-exception $o(1)$,
$$
 \frac{\mathcal N\,\varphi(q)}{D L W}\!
     \sum_{\substack{1\le j\le D\\q\mid j}}\!
       \mu(r,k+j) A_j 1_{\{P^-(Q_j)\ge Y^z,\ \Omega(Q_j)\le h\}}
       \ \ge\ z e^\gamma C(b,y,c)-o(1).
$$
Here $\mu(r,k+j)$ denotes the individual mass at the **new** site. This follows term for term from A128's simultaneous transfer and repeat bound, using (2) in place of its factor-count charge. Both screens are preserved. For $h=8$ take $(y,c)=(.125,1/3)$ giving $C>1.448$; for $h=7$ take $(.1415,.15)$ giving $C>.349$. There is still no assertion that any of these nearby sites has $B_j=1$.

## A2. Localize the middle-third transfer in both the start and a residue class

Use [A127](pass-127.md)'s notation, with the following replacements. Fix $A>0$, $L=\log Y$, $(N,N+H]\subset(Y,2Y]$, $H\ge Y/L^A$. Let $d\le L^A$ be **any odd modulus**, and take a class $a\bmod d$ with
$$
                    ((2a+1)(4a+1),d)=1 .                              \tag{3}
$$
Set $U=H/1000$ and take any $.49N\le K\le.51N-U$. Use $X=(1.1N)^2$ and
$$
 \mathcal P_K=\{P\ {\rm prime}: N+K+2U<P\le N+K+3U\},\qquad
 f(t/X)=\psi\left(\frac{(1+\sqrt t)/2-K}{U}\right)
$$
for a fixed smooth nonzero $0\le\psi\le1$ compactly supported in $(0,1)$. For $k\ge1$ on this support, $N+U<n=P-k<N+3U$, and $k/n\in[.4,.6]$. As before $I_f=\int W=2U\int\psi$. Restrict **both** the prime-pair count and balanced bill of A127 to
$$
                     P\equiv a+1/2,\qquad k\equiv1/2\bmod d.
$$
Thus $n\equiv a\bmod d$. Writing these counts as $C_{K,d}, B_{\eta,K,d}$, respectively, with the same smooth weight, we get uniformly for sufficiently small fixed $\eta>0$
$$
 C_{K,d}\ \ge\ .30\,\mathcal M_{K,d}- B_{\eta,K,d},
 \qquad \mathcal M_{K,d}=\frac{|\mathcal P_K|I_f}{\varphi(d)^2\log X}
                   \asymp\frac{U^2}{\varphi(d)^2 L^2}.                  \tag{4}
$$
The shrinking scale is logarithmic, not a power. The balanced charge at this smaller scale is **not** paid just by the global A128 bound.

### A square modulus without asking for nonsquarefree Type I information

Split the linear primes in the prescribed class into the $d$ lifts $b\bmod d^2$. At each lift write $h=4P-1$ as before and restrict $s\equiv 4b-1\bmod d^2$. On the physical squares this is exact: $d^2\mid(2k-1)^2$ iff $d\mid2k-1$. Both classes are units by (3). Carry out the same A127 decomposition. The Type II term uses [GMMP Proposition 2.4](https://arxiv.org/pdf/2610.41356v1#page=6) separately on $O(d^2)$ complementary residue pairs of the two factors, with shift bound $16Y$. The support in $t/X$ is inside $[1/2,1]$, and derivatives of order $i$ cost $O_{i,\psi}((Y/U)^i)$, allowed by GMMP section 2.1. There is still a fixed power margin.

For clarity we prove the needed Type I replacement **directly**. The small squarefree modulus $e$ from A127 (there called $2ed$) is $\le X^{.5-2\eta}$ up to a constant. Drop it if $(e,d)>1$ since $s$ is a unit there. Otherwise combine its zero class and the new condition to one class $s\equiv c\bmod M$, $M=ed^2\le X^{.5-\eta}$. For each $h$ the sum of $(\sigma_1-\sigma_0)(s-h)$ over that class equals
$$
 \frac{I_f}{M}\sum_{\substack{q\mid M\\q>R}}\sum_{u\bmod q}^*
                    \frac{G(u,q)}q e_q(u(h-c)) + O_A(Y^{-100}).
$$
Indeed Poisson summation on each positive root class modulo $M$ gives its integral divided by $M$, with arbitrary power accuracy since $U/M$ exceeds a fixed power. Expanding the complete square-root count in reduced additive frequencies gives all $q\mid M$. For the model, Poisson on the same progression of $s$ retains exactly the frequencies with $q\mid M,\ q\le R$; every nonzero difference from a progression frequency is at least $1/(MR)$, against a smooth length $\asymp YU$. Both smooth functions extend by zero away from their positive supports.

Take absolute values after summing over the selected $h$ at this lift, writing $\widehat\gamma(u/q)=\sum_h\gamma_h e_q(uh)$ for their exponential sum. For each $q$, the sum of $1/M$ over $e$ such that $q\mid ed^2$ is $\ll L(q,d^2)/(qd^2)\le L/q$ up to an absolute factor; decomposition multiplicities cost $Y^{o(1)}$. Thus on $q\asymp J>R/2$ the Gauss bound and additive large sieve give
$$
 \ll Y^{1+o(1)}J^{-3/2}\sum_{q\asymp J}\sum_u^*|\widehat\gamma(u/q)|
 \ll Y^{2+o(1)}\big(J^{-1/2}+(J/Y)^{1/2}\big).
$$
This saves a power at both ends since $J\ll X^{.5-\eta}$. No progression version of GMMP Type I is presumed.

### Local product at the lifted moduli

Repeat the recombined evaluation in A127 with both progressions retained. For $q>L^D$, $D=30(A+2)$, the same two large sieves cost $O(Y^2 L^{-D/2})$ per lift since restrictions only decrease the squared norms. Replacing $W(s-h)$ by $W(s)$ still saves a power, with a polylogarithmic derivative cost. For smaller $q$, apply Siegel-Walfisz with modulus $[q,d^2]$ to $P$ and the last prime of $v$ in $s=2^jv$. Cut $2^j>L^{10D}$ trivially. Thus the phases average over units conditional on the fixed classes modulo $d^2$, and each of the two unconditioned masses gets a factor $1/\varphi(d^2)$, with arbitrary log accuracy. For $v$ the fixed other factors are units automatically, and the same rough-product sorting applies since $U\ge Y/(1000 L^A)$; the final-prime sum still has only polylogarithmic relative losses in partial summation.

At $p^t\parallel d$ the levels above $p^{2t}$ vanish by averaging over lifts of $v$. Sum the remaining local frequencies including zero: the factor is the number of roots of $z^2\equiv0\bmod p^{2t}$, exactly $p^t$. Indeed the partial sums through $p^i$ are $p^{\lfloor i/2\rfloor}$ for $i\le2t$, so all primitive increments are nonnegative. The remaining odd primes and the factor at two are unchanged. Completing the product is valid uniformly: the exceptional odd levels have total absolute mass $d$, denominators dividing $d^2$, and the tail on the other odd primes above $L^D/(8d^2)$ costs $O(dL^{-D/2})$ by the summable half-power moment. The net multiplier from the $d$ lifts, local factors and progression masses is
$$
                       \frac{d\cdot d}{\varphi(d^2)^2}
                       =\frac1{\varphi(d)^2}.
$$
All remaining odd factors exceed one. The prime term and the $<.66$ debit of A127 apply on this scale by the prime number theorem with arbitrary log precision on intervals of relative length $\gg L^{-A}$ (at final primes $\ge X^z$). This proves (4).

**Mutual checks.** A2 checked the singleton-root tangent, all six prices, normalization and Pearson implication. A1 checked the square-modulus lift, direct Type I Poisson comparison, large-sieve endpoints and local product. Both approve.

**Milestone 50/100 (+0).** The original prime margin retains substantial mass even after norm-factor caps, but the second bit can still vanish there. The localized plateau inequality is not yet a lower free of the balanced bill.

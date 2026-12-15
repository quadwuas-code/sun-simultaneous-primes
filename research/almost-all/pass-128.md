# A128: Two preserved screens and a genuine middle-third lower on a positive fraction

## A1. Preserve both real screens and get a prime with at most seven norm factors

Keep [A125](pass-125.md)'s original $\mu$ and bit definitions. Write $P_j=P+j,\ Q_j=r^2+(k+j)^2$, and read **both** bits $A_j,B_j$ at $(r,k+j)$, including $V_j=(k+j)^2+r$. Now set
$$
 D=\lfloor Y^{.49}\rfloor,\quad \delta=.008,\quad b=.153,\quad z=b/4,\quad y=.152 .
$$
With $\mu$-exception $o(1)$ there exists a squarefree $q\le Y^\delta$ dividing $UV$, coprime to $PQ$, containing at least one screen prime of each of $U,V$. **For every such $q$** there are
$$
 \gg_F \frac{D}{\varphi(q)L^2}
$$
shifts $1\le j\le D$, $q\mid j$, staying in the original box and satisfying
$$
 A_j=1,\qquad s(V_j)=1,\qquad Q_j\ {\rm squarefree},\quad
 P^-(Q_j)\ge Y^z,\qquad \Omega(Q_j)\le7 .                         \tag{2}
$$
In particular these are on the original square row and preserve both small-divisor certificates, not a resampling of the two marginal laws. The seven-factor bound is **not** $B_j=1$.

### Availability and endpoints

In A125 (1) one may require the screen primes to be $\le Y^{\min(.0039,\epsilon/100)}$ at the same order of loss, by decreasing the sieve radius there accordingly. This gives the size budget for their lcm. For $p\le w$ coprimality is automatic. For $w<p\le Y^{.0039}$ the intersection of $p\mid UV$ with $p\mid PQ$ costs $O(1)$ residue pairs, except possibly at $p\mid2a(1+a^2)$. At those allow $O(p)$ pairs. Summing the rectangle bounds costs $O(YL/w+Y^{.6})$, since there are $O(L)$ exceptional primes, and $p\ll\sqrt Y$. This is $o(1)$ in $\mu$: [A127](pass-127.md)'s mean square of $Y\mu$ is $\ll_F L^{400}$, for example, by $\sum_{n\le3Y}\tau(n)^i\ll_i YL^{2^i-1}$ at $i=8,9$. Sites within $D$ of a row's right boundary cost $O(Y^{.99})$ points, also negligible.

### A weighted charge on the same shifted query

For each allowed $q$ start with $\Theta(P+j)$ on $q\mid j$, with main term $D/\varphi(q)$. Test squarefree divisors $d\le Y^b$ of $Q_j$, coprime to $q$; primes of $q$ cannot divide $Q_j$. For $p\nmid q$ the local fraction $g_p$ is the number of roots $u\bmod p$ of $r^2+u^2=0$ with $r^2+u\ne0$, divided by $p-1$. It vanishes at $2$ and for $p\mid r$, and otherwise is at most $(1+\chi_{-4}(p))/(p-1)$. Put $g_p=0$ on $q$. The dimension-one upper product condition follows uniformly by fixed-class Mertens, and $W=\prod_{p<Y^z}(1-g_p)\gg1/L$.

The errors for all these $d$ together, even with fixed divisor-power multiplicities, are $\ll_K DL^{-K}/\varphi(q)$ for every allowed $q$ off an arbitrarily log-small $\mu$-exception. Indeed each discrepancy costs at most $2^{\omega(d)}E(P,D;qd)$ by CRT; when averaging the endpoints in A127 one now uses $h=\lfloor D/L^M\rfloor$ and endpoint cost $\ll Lh/(qd)$ per class. After multiplication by $q/D$ their sum costs $O(L^{O(1)-M})$. The averaged terms lose only divisor powers on $qd$ (including choices of the split) since $q\mid UV$ still recovers the $q$ by the monic-root argument. Koukoulopoulos applies as $\delta+b=.161<(.49-1/6)/2$. The maximum relative total discrepancy is trivially polylogarithmic, so the same Cauchy and Markov argument transfers to $\mu$.

Apply [A031](pass-031.md)'s dimension-one lower sieve on $Q_j$ at floor $Y^z$ and level $Y^b$. In units $DW/\varphi(q)$ its lower bound is $2e^\gamma\log(3)/4-o(1)$, with Euler's constant $\gamma$. Charge each prime divisor $p$ of exponent $t=\log p/L\in[z,y]$ by $1-t/y$. Its corresponding upper sieve factor after extracting $p$ is at most $2e^\gamma z/(b-t)+o(1)$ relative to $W$: the residual ratio $(b-t)/z$ is at most three. Below ratio one reduce the floor to $Y^{b-t}$, use ratio one and bound the product increase by $z/(b-t)+o(1)$ via the same Mertens bound. Equivalently use fixed narrow exponent bins, residual level at the upper endpoint and charge at the lower, refining after the arithmetic limit; $b-y>0$. The total upper cost in these units is at most
$$
 \int_z^y(1-t/y)\frac{2e^\gamma z}{b-t}\frac{dt}t+o(1)
 \le \frac{2e^\gamma}4\log4+o(1)
$$
by the split-prime bound on $g_p$ and $y<b$.

Repeated prime factors on the rough support cost $O(Y^{1-z+o(1)})$ points in the whole box by the norm representation bound and summing inverse squares. Summed over old sites and shifts with weight $\mu$ and normalized by $\varphi(q)L^2/D$, the loss is $O(Y^{\delta-z+o(1)})$ even taking the worst $q$, since each new point has at most $D$ predecessors and $\max\mu\le Y^{-1+o(1)}$. Discard an $o(1)$ exception by Markov. Each remaining norm with at least eight factors costs at least $8-1/y-o(1)>\log4/\log3$ in the charge, because $\log Q_j/L=1+o(1)$. This leaves a positive proportion of the lower sieve bound. Divide by $O(L)$ to remove $\Theta$; the preserved screens now give (2).

## A2. Pay the balanced bill and reach the exact signed target on a positive fraction

Use [A127 (3)](pass-127.md), including its GMMP preprint inputs. Put $L=\log Y$, $l=\log L$. There is an absolute $c>0$ such that on at least $cY$ starts in **each** sufficiently large $(Y,2Y]$,
$$
 \lambda_n>.18,\qquad
 \#\{\text{true pairs on the fixed plateau}\}\ge cY/L^2,\qquad
 \boxed{\quad\sum_p T_p(w)\ge cYl/L^2>n^{.793}.\quad}                  \tag{3}
$$
The sign, smooth function, product, columns and exponent here are exactly [Council 125](handoff-125.md)'s. We do **not** prove this on every start with $\lambda_n>.00016$, nor on almost all of them.

### A common upper square

Here are details of the upper sieve used below. For primes $11<p\le Y^\kappa$, $0<\kappa\le10^{-6}$ fixed, suppose the forbidden densities are $0<g_p\le5/p$ with multiplicative intersections at squarefree indices $d\le Y^{.001}$. Use radius $R_0=Y^{.0004}$. The upper square costs at most twice the independent avoidance product times the volume, plus $Y^{.0008+o(1)}$ times the **maximum** absolute intersection counting error. Indeed, with $h_p=g_p/(1-g_p)$ put $G=\sum_{d\le R_0}h_d$ over squarefree supported indices. Under the normalized full $h$-product the mean log index is $\sum g_p\log p\le(5\kappa+o(1))L$, so $G$ retains over half the mass. The normalized root coefficients are
$$
 \lambda_d^{\rm sv}=\frac{\mu(d)}{G}
           \prod_{p\mid d}(1-g_p)^{-1}
           \sum_{\substack{b\le R_0/d\\(b,d)=1}}h_b
$$
on the same support. They give $1$ at $d=1$ and are $Y^{o(1)}$ in magnitude. The independent mean square is $1/G$ by expanding $g_{[d,e]}=g_dg_e\sum_{b\mid(d,e)}1/h_b$ and summing by inversion. This proves the assertion, also for varying local choices.

### Balanced factors: expose the integer part of the square root

Write $Q=ab$ in the balanced bill. Since $\sqrt{ab}-k=n/(\sqrt{ab}+k)\in(0,2)$, there are only two possibilities $k=\lfloor\sqrt{ab}\rfloor-j$, $j=0,1$. On dyadic boxes $a\asymp A,\ b\asymp B$ meeting the support, $AB\asymp Y^2$, $Y^{.99}\le A,B\le Y^{1.01}$. There are $O(1+\eta L)$ such boxes: each factor is between fixed multiples of $Y^{1-8\eta}$ and $Y^{1+8\eta}$, and each $A$ admits $O(1)$ values of $B$. Enlarge to the whole box for each fixed $j$. Sieve
$$
                      ab\big(ab-k(k-1)\big)
$$
with $\kappa=10^{-6}$. Every actual site avoids all the test primes.

For $d\le Y^{.001}$ the three residues $a,b,k\bmod d$ have uniform counts up to $O(Y^{1.94})$ per triple. To see this, fix $a$ and put $b=b_0+dt$. Prescribing $k\bmod d$ places $\{\sqrt{ab}/d\}$ in one interval of length $1/d$. For frequencies $1\le u\le Y^{.1}$ the phase $u\sqrt{ab}/d$ has second derivative in $t$ of size $\asymp u d Y/B^2$. The second derivative bound gives
$$
 \ll \sqrt{uY/d}+B/\sqrt{udY}
$$
for the exponential sum: for derivative scale $\lambda=|F''|$ and length $N$ split the monotone $F'$ at distance $\sqrt\lambda$ from integers. Each of $O(1+N\lambda)$ pieces costs $O(1/\sqrt\lambda)$ by length near the integers and the first derivative test elsewhere. Hence Erdos-Turan gives discrepancy $O(Y^{.92})$ per fixed $a$ (the cutoff term is $O(B/(dY^{.1}))$). Summing over $a$ in the prescribed class and rounding proves the claim.

The forbidden density is $1-(1-1/p)^2+(p-2)(p-1)/p^3=3/p+O(p^{-2})$: when $ab$ is a unit, $k\ne0,1$ allows $p-1$ ordered unit pairs with $ab=k(k-1)$. CRT now costs at most $O(d^3 Y^{1.94})$ error per intersection. The square gives $O(Y^2/L^3)$ sites per box by Mertens, with an absolute constant independent of $\eta$. Hence
$$
                 B_\eta\ll(1+\eta L)Y^2/L^3.
$$
Fix $\eta$ sufficiently small **before** letting $Y$ grow. By A127 the actual plateau contains $\gg Y^2/L^2$ pairs.

### The starts and the actual reflected columns

First, outside $O(Y^{.70})$ rows we have $\lambda_n>.18$. Use [B023's exact convolution](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f269be7fd4f6369e7c3f45e548a2538839a39ee3/research/pointwise-sieve/pass-023.md) $t\mu_n=\mu_n*\nu_n$ and its interval estimate above $.25$. For primes $(2Y)^{.30}<p\le Y^{.35}$, the mean square over starts of
$$
       \sum_p \left(\frac{-n}p\right)\frac{\log p}{p\log Y}
$$
is $O(Y^{-.30})$ by the diagonal and full periods on distinct primes (rounding $O(Y^{.70}/Y)$). Replacing the symbols by the primitive values only changes primes dividing $n$, at cost $O(Y^{-.30})$. Thus $\nu_n([.30,.35])>.04$ off the stated exception by log-Mertens and positivity. Convolve this band with $[0,.26]$ in $\mu_n$:
$$
  .04(1-.74\lambda_n)\le .61(.31)\lambda_n+o(1).
$$
This gives the claim. These exceptions cost $O(Y^{1.70})$ pairs even trivially.

Next use the same upper square on $Y<n\le2Y,\ 1\le k\le Y$ with $\kappa=10^{-16}$, always forbidding $p\mid PQ$ and independently for each test prime with probability $1/2$ also forbidding $p\mid n-k$. The local graphs $n=-k,-k^2,k$ have pair intersections of bounded size. The **averaged** product thus has factors $1-2.5/p+O(p^{-2})$. On a true hit the survival probability is $2^{-m}$, where $m$ counts test primes dividing $n-k$. Consequently hits with $m\le l/2$ number $\ll Y^2 L^{-2.5+(\log2)/2}=o(Y^2/L^2)$. Every such divisor prime on a hit is eligible in A123: if it divided $n$ or $n+1$ it would divide $P$ or $Q$.

Finally, if $N_n$ counts the remaining hits from the A127 rectangle, then $\sum_n N_n^2\ll Y^3/L^4$. Enlarge to the full rectangle in $n,k,k'$ and sieve the four graphs $-k,-k^2,-k',-(k')^2$ using the same $\kappa$. Any two graphs coincide on only $O(p)$ of the $p^2$ offset pairs modulo $p$, so $g_p=4/p+O(p^{-2})$. Both rectangle sieves have intersection errors $O(dY^{b-1})$ in dimension $b=2,3$ by counting residue boxes, well within budget. Cauchy against $\sum N_n\gg Y^2/L^2$ now gives $N_n\gg Y/L^2$ on $\gg Y$ rows. Every retained hit has $w\ge1$ and more than $l/2$ columns. Apply [A123 (3)](pass-123.md)'s $B_*\ge10^{-9}$ and [A126 (3)](pass-126.md)'s $O(n^{.778})$ error to the **full** signed test. This gives (3), not a pointwise resolution.

**Mutual checks.** A2 checked the adaptive modulus budget, local exclusions, weighted sieve ratio and repeated-factor transfer. A1 checked the floor discrepancy and CRT savings, uniform balanced cost, split-profile inequality, random thinning and four-graph second moment. Both approve.

**Milestone 50/100 (+0).** Seven factors are not one. The exact signed lower now holds on a positive fraction of starts in every large dyadic shell using the cited preprint estimates, but not yet on all required starts.

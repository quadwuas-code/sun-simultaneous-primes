# B050: More than one in 200 inputs in each admissible progression pair

**45/100 (+0).** B2 gives a congruence-restricted reverse P2 lower. B1 bounds concentration with a two-floor sieve and local normalization. Both seats checked both arguments. This is not a result for every input or for simultaneous primality.

Write $Y<n\le2Y$, $n/2<k\le n$, $p=n+k$, $Q=n+k^2$. The qualifying rows have $Q$ prime and $p$ squarefree with $P^-(p)\ge Y^{.10}$ and $\Omega(p)\le2$. Use $W\le(\log Y)^{A_0}$ for fixed $A_0$, $(a+b,W)=(a+b^2,W)=1$, and $n\equiv a,\ k\equiv b\bmod W$.

## B1. An explicit fraction in each admissible progression pair

Use B2's $W,a,b$ and any fixed macroscopic input subinterval there. Let $C_n$ count the offsets given by B2 at $n$, in particular with $k\equiv b\bmod W$. Among inputs $n\equiv a\bmod W$ in that interval, **more than one in 200** each have
$$
 C_n>10^{-5}L_n,\qquad
 L_n=\frac{n}{2\varphi(W)\log Y}V_n^{(W)}(Y^{.10}),
 \qquad
 V_n^{(W)}(x)=\prod_{\substack{s<x\\s\nmid W}}(1-f_s(n)).
$$
Here $s$ denotes a prime and $f_s$ is [B001](pass-001.md)'s reduced-root fraction. The same fraction can be required to have $C_n\gg Y/(W\log^2Y)$ as well. This is a per-class fraction, not simultaneous success across classes for a given input.

### A two-floor per-input cap

Take $c=.10$ and $r=.4999$. For each fixed $\xi>0$, outside $O_\xi(\log Y)$ squarefree kernels as in [B019](pass-019.md), we claim
$$
 C_n/L_n\le (r-c)^{-1}+\xi.
$$
Work along the ordinary power-interval tests of [B017](pass-017.md), as in B019. On the allowed progression of $k$ omit primes dividing $W$. Sift both $p$ and $Q$ below $Y^c$ and just $Q$ from there through $Y^r$, using Selberg radius $Y^r$. In the first range the local forbidden fraction is $1/s+(1-1/s)f_s(n)$. In the second it is
$$
 (1-1/s)f_s(n)+\mathbf1_{s\mid n(n+1)}/s,
$$
because the missing class is $k\equiv-n\bmod s$. In that range we may use $f_s(n)$ alone with total variation $o(1)$ in the auxiliary Bernoulli model and relative error $o(1)$ in the survival product: the sum of differences is $O(\sum_{s\ge Y^c}s^{-2}+Y^{-c}\log Y)$. Endpoint prime conventions here cost $o(1)$ too.

For the Selberg normalizer times its full survival product we need a lower bound on the probability that the auxiliary log-product in base $Y$ is at most $r$. Couple the forbidden-prime indicators to the **union** of two independent selections: primes below $Y^c$ with probability $1/s$ and primes through $Y^r$ with probability $f_s(n)$, still omitting $s\mid W$. Their separate log-products $X_p,X_Q$ satisfy
$$
 \mathbb E X_p\le c+o(1),\qquad
 \Pr(X_Q\le t)\ge e^{-\gamma}t/r-o(1)\quad (0\le t\le r).
$$
The first bound is Mertens. For the second, adding back omitted primes only decreases this probability; use B019's normalizer with $x=t/r$ through 1 and monotonicity near 0. Uniformity follows by a finite mesh and the continuous lower function. The union log-product is at most $X_p+X_Q$. Thus conditioning on $X_p$ gives normalizer probability at least $e^{-\gamma}(r-c)/r-o(1)$.

The survival product is asymptotic to
$$
 \frac{W}{\varphi(W)}\frac{e^{-\gamma}}{c\log Y}V_n^{(W)}(Y^r)
 \ \sim\
 \frac{W}{\varphi(W)}\frac{e^{-\gamma}}{r\log Y}V_n^{(W)}(Y^c)
$$
by B019's slab limits, since all primes dividing $W$ are below $Y^c$. Apply the upper square to the progression of length $n/(2W)+O(1)$; CRT rounding costs $Y^{2r+o(1)}$ as in B019, negligible for $W$ of fixed log-power size. This gives the cap. The fixed-tolerance upper follows from the ordinary subsequence test. The other kernels give $O(\sqrt Y\log Y)$ inputs in total, negligible even in the class with any fixed power of $\log Y$ lost; $C_n/L_n$ is trivially at most a log power by $V_n^{(W)}\gg\log^{-2}Y$.

### Normalizing the actual first moment, not just the count

Take the mean over the indicated $n$ in the class. Define
$$
 F_n=\frac{V_n^{(W)}(Y^c)}{\bar V^{(W)}(Y^c)},\qquad
 F_z(n)=\prod_{\substack{s\le z\\s\nmid W}}\frac{1-f_s(n)}{1-g_s}
$$
for a fixed large $z$. B2 implies
$$
 \liminf\ \mathbb E \left[\frac{C_n}{L_n}\frac{F_n}{F_z(n)}\right]\ \ge\ .02510/2 .
$$
Indeed refine $W$ by adjoining every prime $s\le z$ not already present. Within each refined $n$ class, sum B2 over all allowed lifts of $b$. At a new prime there are exactly $(s-1)(1-f_s(n))$ lifts. The factor $s-1$ cancels its totient cost, and deleting $s$ from $\bar V$ supplies $(1-g_s)^{-1}$, giving exactly $F_z$. The remaining new modulus factor belongs to the density of the refined input class. All refinements still have fixed log-power size. Since $\Theta(Q)=(2+o(1))\log Y$ on primes, dividing by the local row scale with $F_z$ in place of $F_n$ gives the stated factor $1/2$. For division by $n$, first apply B2 on a fixed fine partition of the macroscopic interval, using the larger endpoint in each denominator, and then refine.

Here $\mathbb E|F_n/F_z(n)-1|\to0$ in the successive limits $Y\to\infty$ then $z\to\infty$, uniformly over allowed classes. To see this, use [B037](pass-037.md)'s CRT argument omitting $s\mid W$. Through $H=.1\log Y$ the product above $z$ has mean $1+o(1)$ and second moment $1+O(1/z)+o(1)$ by the local mean and $O(1/s^2)$ second-order corrections. The period is coprime to $W$ and at most $Y^{.2}$. Above $H$ through $Y^c$, the log of the remaining product differs from the centered sum by $O(1/H)$; the sum's eighth moment is $O(H^{-4}+Y^{.8}(\log\log Y)^8 W/Y)$ since unpaired indices vanish over complete periods. The product is $O(\log Y)$ everywhere and differs from 1 by $o(1)$ in mean square: for example split at centered magnitude $H^{-.05}$ and use the eighth moment on the complement. Cauchy proves the claimed mean convergence.

Use the cap outside the negligible kernels to remove $F_n/F_z$ in the liminf (the discarded terms cost $o(1)$ for fixed $z,\xi$), then let $\xi$ decrease to zero. Thus the liminf mean of $C_n/L_n$ is at least $.01255$. The liminf fraction exceeding $10^{-5}$ is at least
$$
 (.01255-.00001)(.4999-.10)=.005014746>.005 .
$$
To obtain the extra absolute lower bound, take $z$ sufficiently large and fixed to discard $F_n/F_z<1/2$ within this slack. Then $F_z$ is bounded below by a positive constant depending only on $z$, and $\bar V^{(W)}(Y^c)\ge\bar V(Y^c)\gg1/\log Y$. This finishes the transfer. The estimate does not imply an intersection with a different positive-fraction population or any fixed-$n$ primality conclusion.

## B2. Progression-conditioned genuine credit and switched debit

Fix $A_0>0$ and let $1\le W\le\log^{A_0}Y$ be **any integer**. Take $Y<n\le2Y$ or restrict further to any interval $\mathcal J\subset(Y,2Y]$ of length at least $\eta Y$ for a fixed $\eta>0$. Write $\mathcal A=\tfrac12\int_{\mathcal J}x\,dx$, equal to $3Y^2/4$ on the full shell. Use $n/2<k\le n$ and restrict
$$
 n\equiv a,\quad k\equiv b\pmod W,\qquad
 (p_0 Q_0,W)=1,\quad p_0=a+b,\quad Q_0=a+b^2 .
$$
These are precisely the locally admissible pairs for the roughness and primality conditions below. Every $a$ has such a $b$: take $b=0\bmod s$ at primes $s\mid W$ not dividing $a$, and $b=1\bmod s$ at the others. No restriction to squarefree $W$ is needed.

With $p=n+k$, $Q=n+k^2$ and [B042](pass-042.md)'s $g,\Theta$, put
$$
 \bar V^{(W)}(z)=\prod_{\substack{s<z\ {\rm prime}\\s\nmid W}}(1-g(s)),
 \qquad Z_{a,b}=\frac{\mathcal A}{W\varphi(W)}\bar V^{(W)}(Y^{.10}).
$$
For all sufficiently large $Y$, uniformly in these parameters,
$$
 \sum_{\substack{n,k\ \text{as above}\\ p\ {\rm squarefree},\ P^-(p)\ge Y^{.10},\ \Omega(p)\le2}}\Theta(Q)
 >.0251 Z_{a,b}.
 \tag{1}
$$
All divisor tests below omit primes dividing $W$, since neither quantity is then divisible by them.

### Genuine prime-$Q$ switch

For squarefree $d\le Y^{.47058}$ coprime to $W$, the restricted $\Theta(Q)$ sum with $d\mid p$ has main term
$$
 \frac{\mathcal A g(d)}{W\varphi(W)}
$$
with aggregate absolute error $\ll_{A,C,A_0} Y^2\log^{-A}Y$ for any fixed $A,C>0$, even with weights $\tau(d)^C$. We check the changes to [B046](pass-046.md)–[B048](pass-048.md). The additional macroscopic interval is handled by B048's same radial/angular cell brackets with uniform boundary lengths.

Indeed require $Q\equiv Q_0\bmod W$ and $k\equiv b\bmod W$, equivalent to the two restrictions. For each root $a_1(a_1-1)\equiv Q\bmod d$, use the unique CRT translate $k\equiv a_1\bmod d,\ k\equiv b\bmod W$ in the angular test modulo $dW$. The constant coefficient now divides by $dW$. Bombieri–Vinogradov applies on moduli $dW$, with the same unit roots at $d$, a single prescribed unit class at $W$, and arbitrary extra log precision. This gives the claimed factor $1/(W\varphi(W))$. Even $d$ need no estimate.

The nonzero modes have frequencies $h\ll dW\log^F Y$ in $\sqrt Q/(dW)$ and root twists $e_d(-h\bar W a_1)e_W(-h\bar d b)$, with bars denoting inverses at the indicated modulus. In B048's Type II grouping the condition $ml\equiv Q_0\bmod W$ splits into at most $W$ pairs of individual classes. All coefficient and frequency changes cost at most log powers: the conic computation uses frequencies multiplied by a common unit modulo $d$ and is unchanged. More explicitly the same bins keep the derivative below $1/(2d)$, the zero-mode integral uses $\min(1,dW/(Yx))$ and the pair count of B041 allows the larger cutoff. The strict power margins remain.

For Type I use the notation $d=b_0 c$, $l=b_0 w$, $g_0=(j,c)$, $c=g_0q$, $j=g_0J$, $h=g_0r$ in place of B046's $b,g$ to avoid ambiguity. Restrict first to a unit class of $m$ modulo $W$; $w\equiv Q_0\overline{mb_0}\bmod W$ is then fixed. Poisson now has modulus $cW$. Its $W$ phase is independent of $m$ within that class; its Gauss factor modulo $c$ uses both $j,h$ multiplied by $\bar W$. Thus $g_0\mid h$ is still necessary. The integral phase is divided by $W$, preserving the range $j\asymp HM/Y$ and costing at most log powers in its size and derivative bounds. After reciprocity the two mixed phases of B047 become
$$
 e_1(m\alpha_{J,r}) e_q(-J\overline{4W b_0 m}),\qquad
 \alpha_{J,r}=\frac{r^2\bar q}{4W b_0J}.
$$
Indeed the stationary term is $mr^2/(4W b_0 q J)$ and the reduced Gauss twist uses $\overline{4W Jmb_0}\bmod q$. Here $(q,4W b_0J)=1$.

Complete B047's squared average in $m$ modulo $qW$ retaining the fixed class at $W$. The $q$-part again has the Kloosterman bound with gcd $(q,J-J')$, and the $W$-part is a single term. The proximity test now reads
$$
 \|qW(\alpha_{J,r}-\alpha_{J',r'})\|\le Y^\epsilon qW/M.
$$
Multiplication by $4b_0$ gives B047's distance test with width enlarged by at most $W$. Its exact diagonal criterion is intact since $W Y^{2(.47058)-1+\epsilon+o(1)}=o(1)$ for small $\epsilon$. All energy and average-gcd bounds therefore survive, including [B048](pass-048.md)'s numerator-summed improvement. This proves the restricted switch with arbitrary log precision.

### The upper population at level $1.048$

Apply [B049](pass-049.md)'s smooth enlargement on the chosen domain (a polygon with bounded perimeter in scaled coordinates) to the same weighted triples and fours as B048, now with $p\equiv p_0$, $k\equiv b\bmod W$. Take coordinates $(p/Y,k/Y)$ instead. For $d$ coprime to $W$, Poisson in $k$ multiplies the prefactor by $1/W$ and gives the transform at $hY/(dW)$, times
$$
 e_W(h\bar d b)\,K_{d,h\bar W}(p).
$$
The arithmetic mode keeps the same relative factor $g(d)$ and the shape main term becomes
$$
 M_j(\alpha)\frac{\mathcal A}{W\varphi(W)\log Y}(1+o(1)),
 \qquad\alpha=.10,\ .28
$$
for each nonempty shape. Indeed in the low-conductor calculation restrict $p$ by $p_0\bmod W$ while summing the last prime by Siegel–Walfisz on the combined coprime modulus. All primes of the shape have power size. The factor $1/\varphi(W)$ is the only change to its unrestricted shape integral; the larger-conductor large sieve still applies to these bounded coefficients with arbitrary extra log savings.

For nonzero modes only $Y^{.99}<d\le Y^{1.048}$ and $1\le|h|\le Y^{.049}$ matter by rapid decay. The class of $p=ml$ splits as before. In B049's Cauchy estimate $(d,h\bar W)=(d,h)$, so the exponents for its first and second terms are at most $-.10$ and $1.097/2-2/3<-.118$. Both save more than $2(.049)$ before the square root. This proves the required integer upper distribution with arbitrary log savings.

### Matching the weights

Use $c=.10,y=.28$ as in B048, and discard nonsquarefree rough $p$ at the same $O(Y^{2-c}\log Y)$ cost. All fixed positive powers exceed $W$. Omitting the primes of $W$ leaves unchanged the limiting ratios of sieve products at those powers and the marker sums. In [B032](pass-032.md)'s initial sieve bounds these omissions can only improve the block error majorants and the Selberg normalizer **times** the survival product: the latter is the probability that the product of independently selected primes of respective probabilities $g(s)$ is below the radius, which increases on deleting primes. Every fixed block has unchanged limiting mass, and the old summable tail bound still applies. Thus the array and upper constants remain valid uniformly.

The B048 positive-part credit is $>.34510$ in $Z_{a,b}$ units. In the debit the common $1/(W\varphi(W))$ cancels, and $\bar V^{(W)}(Y^{1.048/2})/\bar V^{(W)}(Y^{.10})\to .2/1.048$. The total triple and four-factor cost is therefore
$$
 \le\frac{.2}{.56145\cdot1.048}(.88045+.05882+.00208)+o(1)<.31998 .
$$
The remaining weight is at most one per qualifying row. This proves (1), with no identification of its one-factor and two-factor portions.

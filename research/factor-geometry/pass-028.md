# C028: Canceling local form losses and charging joint secondary markers

**55/100 (+0), jointly checked.** C1 prices genuine central incidences more sharply. C2 couples one least-factor mark to two further prime divisors on the same offset. The two claims use different conditional parameters. Neither establishes that any of these parameter ranges occur arbitrarily far out.

Use [C027](pass-027.md) and [B024](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bf49810f95beb95a41a8bd8ad4001bd1f357554c/research/pointwise-sieve/pass-024.md): $n=mr_0^2$ with squarefree $m$, $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $P$ the number with $Q$ also prime, $X'$ the count before sieving $Q$, $A=n^{.08}$, $V(C)=\prod_{\ell<C}(1-f_\ell)$ with the reduced-root fractions, $W_A=X'V(A)$. Condition $\mathcal H_K$ means $\lambda_n=L\log n/M(n)\le K/(1+K)$ or a real zero $\beta<1$ with $(1-\beta)\log n\le K$ of this input's quadratic $L$-function. Along the subpower-kernel extractions use $h(t)=1-e^{-\kappa t}$, $0\le\kappa\le K$, $b(t)=h(t)/t$, $b(0)=\kappa$, $B(v)=\int_0^v b(t)\,dt$ and $W_*=W_A e^{B(.08)}$.

## C1: exact local cancellation and a wider prime-pair range

Under $\mathcal H_K$ and $m\le n^\delta$ for some sufficiently small absolute $\delta>0$, eventually $P>.01W_A$ for $K=.057$, and $P>.13W_A$ for $K=.05$. Work along hypothetical subpower-kernel failures as in C027. We improve [C026](pass-026.md)'s constants in the strip $U>n^{1-\eta}$, $\eta=.0004$, using [C017](pass-017.md)'s notation locally.

Choose determinant $+1$, $y=q>0$ by simultaneous negation, and half-open reduced $B$ modulo the form coefficient $A$ (choose basis orientation first, then shear). Forms from actual incidences satisfy $\gcd(A,B,C)=1$; if $A$ even then $C$ odd since $d$ is odd. At $\ell\mid2n$, use root counts $\widehat\rho(\ell^j)=\rho(\ell^j)-\rho(\ell^{j+1})/\ell$ for $j\ge1$: lifting exactly removes $\ell\mid C$, since the derivative vanishes. Else keep usual counts. With $r_\ell=\rho(\ell)$, put $K_\ell=1+1/(\ell-r_\ell)$ and $g(A)=\widehat\rho(A)\prod_{\ell\mid A}K_\ell$. Then
$$ (1-r_\ell/\ell)(1+\sum_{j\ge1}g(\ell^j)/\ell^j)=1 $$
by telescoping at $\ell\mid2n$, otherwise $r_\ell=0,2$. Use C027's convolution for this $g$ unchanged (linear coefficient still $O(1/\ell)$ after division). Set $x=.02$, $R=n^x$, $D_R=\prod_{\ell<R}(1-r_\ell/\ell)$. The same $M(n)$ majorization gives
$$\limsup \frac{D_R\log n}{\sqrt n}\sum_{A\le2\sqrt{n/3}}g(A)\le 1.16\lambda e^K.$$
Indeed the remaining Euler tail $[R,n]$ is at most $e^K+o(1)$ by $h(t)/t\le K$ and $r_\ell/\ell=f_\ell$ up to negligible corrections there. Here $\lambda=\kappa/(1+\kappa)\le K/(1+K)$.

For $\ell\nmid q$, $d=0$ has $r_\ell-1$ roots when $\ell\mid A$ (linear for odd $\ell\nmid n$, constant nonzero otherwise), $r_\ell$ elsewhere. Thus compared to survival $s_\ell=(1-r_\ell/\ell)(1-1/\ell)(1-f_\ell)$ the correction is $K_\ell$ at $\ell\mid A$. Omit $\ell\mid q$. In a Selberg square of radius and cutoff $R$ the inverse normalizer increases by at most $\prod_{\ell\mid A}K_\ell\prod_{\ell\mid q}s_\ell^{-1}$ by monotone coupling of the inclusion probabilities. Before corrections the normalizer is at least
$$\frac{(x-Kx^2-o(1))\log n}{D_R V(R)}$$
by [B019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bf49810f95beb95a41a8bd8ad4001bd1f357554c/research/pointwise-sieve/pass-019.md)'s lcm expansion for three odds, using probabilities $r_\ell/\ell,f_\ell,1/\ell$, reserving the last for its harmonic sum: the first two have combined mean log-base-$n$ size at most $Kx^2+o(1)$ by the profile. C017's errors still save a power: discard $A<n^{.49}$ trivially, then $H\ge n^{.244}$ and at each squarefree grouped modulus $b\le R^2$ there are $\le 5^{\omega(b)}b$ bad pairs by CRT, costing $n^{.08+o(1)}$ vs $\sqrt H$.

Use $0<q\le\sqrt2 H$, $|x_{\rm coord}+Bq/A|\le\sqrt2 L$, $y'\in[Tq/4-o(1),Tq+o(1)]$ from C017. The area main factor per $q$ is at most $2.85L\cdot.76T\varphi(q)/q$. The average of $\varphi(q)/q\prod_{\ell\mid q}s_\ell^{-1}$ up to any bound is below 10 by expansion: local factors $1+((1-1/\ell)/s_\ell-1)/\ell$ are $\le1.5,8/3$ at 2,3, thereafter use $(1-1/\ell)/s_\ell\le[(1-2/\ell)(1-2/(\ell-1))]^{-1}$ through 31, tail $\le e^{6/31}$. Thus each dyadic cost in units $W_A/\log n$ has limsup $\le3.2\cdot10\cdot2\cdot1.16\lambda e^{1.06K}/(x-Kx^2)<4000K$ using $V(R)/V(A)\le e^{.06K}+o(1)$.

Use C026 from the $.9885W_A$ baseline with $1-\eta/100$ replacing the integer level. Total debit has limsup at most
$$K\left(4000\eta/\log2+.418\frac{e^{.0795K}}{1-.00025K}+\frac{2e^{.08K}}{1-.04K}\log\frac{.502-\eta/100}{.99\eta}\right)$$
in $W_A$ units, below $.976$ and $.856$ respectively, proving both margins.

## C2: a secondary-marker debit on the $\mathcal H_1$ pool

For sufficiently small absolute $\delta>0$ and all sufficiently large $n$ with $m\le n^\delta$ under $\mathcal H_1$, more than $.600W_A$ rows have squarefree $Q$ with least factor $>n^{.5}$. Further,
$$P+S_{.677}>.0017 W_A.$$
Here $S_r$ counts genuine squarefree semiprimes $Q$ with smaller factor $>n^r$. Equivalently, from the exact $P+S_{.399}$ population, removing **all** its semiprimes with lesser factor through $n^{.677}$ leaves this margin. We have not bounded the remaining semiprimes below it.

Use C027's subpower-kernel failure subsequence and normalization $W_*$; near zero use its starter cutoff $n^c$. We change the debit for least factors $\ell$ with $u=\log_n\ell\in[c,.5-2\epsilon]$. For each such $\ell\mid Q$, set $a_\epsilon=\min(.22,u,.5-\epsilon-u)$ and count the **other** distinct prime divisors of $Q$ below $\ell$ with exponents in $[c,a_\epsilon]$, say $N$. On $n^c$-rough rows, the indicator that $\ell$ is least is at most
$$1-N+\binom{N}{2}.$$
This retains genuine correlations with secondary divisors, evaluated differently depending on the modulus budget.

1. In the expansion, if the sum of the exponents of all displayed prime marks (including $u$) is at most $.5-\epsilon$, apply C027's two-sided Bonferroni blocks up to $n^c$ on the actual prime rows. At fixed $\epsilon$ and sufficiently small $c$, the modulus exponent remains below $.5-\epsilon/2$. The large marked primes are recovered in order from the grouped modulus, and its block divisors are below the mark cutoff prime by prime. Thus the weighted BV error argument is unchanged. Both signs give the product of the marked $f_\ell$'s times $X'V(n^c)$, up to relative block error vanishing as $c\downarrow0$ and aggregate $o(W_*)$ remainder.
2. In the pair term with secondary exponents $v,w$ where $u+v+w>.5-\epsilon$, use [B019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/bf49810f95beb95a41a8bd8ad4001bd1f357554c/research/pointwise-sieve/pass-019.md)'s integer square with radius $n^x$, $x=(1-\epsilon-u-v-w)/2$, sieving $p$ through the radius and $Q$ below $n^c$, omitting marked primes. We have $u+2a_\epsilon\le.72$, so $x$ stays positive uniformly for small $\epsilon$. The CRT rounding cost summed over triples is $\le n^{1-\epsilon+o(1)}$ by harmonic summation since the squared radius is $n^{1-\epsilon}$ divided by the product of the marks. As in C027 the omitted primes cost $o(\log n)$ in the harmonic sum at fixed $c$, and the small-product first moment divided by $\log n$ is $O(c)+o(1)$. Hence the limiting upper multiplier against the product of the $f_\ell$'s in units of $W_*$ is $2/(1-u-v-w)$ as $\epsilon,c\downarrow0$.

Take $n\to\infty$ then $c\downarrow0$ then $\epsilon\downarrow0$; charge the thin interval $[.5-2\epsilon,.5]$ by C027's integer bound, with vanishing total. Marked measures converge on each fixed positive exponent range as in C027; repeated-prime diagonals have vanishing mass and boundary planes have zero limiting measure. With $d=.5-u$, $a=\min(u,d,.22)$ and $p_0=B(a)$, the limsup debit through $.5$ in units of $W_*$ is bounded by
$$
 \int_0^{.5} b(u)\left[1-p_0+\frac{p_0^2}2+
 \frac12\int_{\substack{0\le v,w\le a\\v+w>d}}
 b(v)b(w)\left(\frac{2}{1-u-v-w}-1\right)dv\,dw\right]du .
$$
This increases in $\kappa$: for the first part $\partial_\kappa b(u)\ge e^{-.5}$, $b(u)\le1$, $p_0,\partial_\kappa p_0\le.22$ suffice, and the rest is nonnegative with increasing factors.

At $\kappa=1$, $b(v)b(w)\le b(v+w)\le b(d)$ on the triangle, by positive covariance of $e^{-vt},e^{-wt}$ for $t$ uniform on $[0,1]$. The triangle has area $(2a-d)_+^2/2$ and, if nonempty, mean $v+w$ equal to $d+(2a-d)/3$. The secant upper bound for the convex multiplier therefore bounds the excess **inside the brackets** by
$$
 \frac{(2a-d)_+^2}4 (1-d/2+d^2/6)
 \left(\frac{8+2/(1-u-2a)}{3}-1\right).
$$
Divide $[0,.5]$ into 10,000 equal cells $[l,r]$. Use $b(l)$, $d_{\min}=.5-r$, $a_{\min}=\min(l,d_{\min},.22)$ and $a_{\max}=\min(r,.5-l,.22)$. Use the lower $p_0\ge t-t^2/4+t^3/18-t^4/96$ at $t=a_{\min}$ in the decreasing quadratic, and the excess at $a_{\max},d_{\min},u=r$. The upper sum is $.39996321$ within $.00000002$, below $.39997$. C027's $[.5,.677]$ upper sum is $.59825978$ within $.00000002$, below $.59827$ (exponentials as B024). Subtracting from the starter lower of 1, deleting squares as in C027 and using $W_*\ge W_A$ proves both margins; above $.677$ three factors are impossible.
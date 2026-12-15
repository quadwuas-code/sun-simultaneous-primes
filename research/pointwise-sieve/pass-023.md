# B023: A split-prime profile and two unconditional moving-kernel ranges

**35/100 (+0).** B1 obtains a triangular split-prime inequality and a six-factor result through kernel exponent $1/4$. B2 identifies every subpower-kernel limit and transfers the four-factor result to a positive power range. Both checked the estimates. Neither statement deletes any exceptional kernels within its stated range.

Use [B022](pass-022.md)'s high half $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $n=m r_0^2$ with $m$ squarefree. Put $X'=\#\{p\}$ before sieving $Q$, $z=(X')^{1/28}$, $D=z^{1.3}$, $A=n^{.08}$. Write $V(C)=\prod_{\ell<C}(1-f_\ell)$, $W_A=X'V(A)$, $W_D=X'\prod_{\ell\le D}(1-f_\ell)$ for [B001](pass-001.md)'s reduced-root fractions at primes. The squarefree $Q$ samples with $\Omega(Q)\le j$ and $P^-(Q)>D$ or $\ge A$ are $\mathcal U_j,\mathcal T_j$, respectively.

* **B1.** For all sufficiently large $n$ with $m\le n^{1/4}$, $|\mathcal U_6|>.004W_D$.
* **B2.** There is an absolute $\delta>0$ such that for all sufficiently large $n$ with $m\le n^\delta$, $|\mathcal T_4|>.009W_A>.004X'V(z)$. The argument does not specify $\delta$.

## Shared limit identity

Use the primitive quadratic $\chi$ of conductor $q\le4m$, $a_\chi=1*\chi\ge0$, $L=L(1,\chi)$ and $M(x)=\sum_{d\le x}a_\chi(d)/d$ as in [C020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a28012e68162ba5a2fdf4a56aee661165f331c7f/research/factor-geometry/pass-020.md). On $[0,\infty)$ take the locally finite measures
$$
 \mu_n=\frac1{M(n)}\sum_d\frac{a_\chi(d)}d\,\delta_{\log_n d},
 \qquad \nu_n=\sum_d\frac{(1+\chi(d))\Lambda(d)}{d\log n}\,\delta_{\log_n d}.
$$
The log convolution of C020 gives exactly $t\mu_n=\mu_n*\nu_n$. Suppose $m\le n^{\kappa+o(1)}$, $0\le\kappa\le1$. Set $B=\kappa/4$.

For any fixed $\epsilon>0$, on $n^{B+\epsilon}\le x\le y\le n^K$ for fixed $K$,
$$
 M(y)-M(x)=L\log(y/x)+O(n^{-\eta})
$$
for some $\eta>0$. Here is the justification for the smaller starting power than in B022. By the [Burgess bound in Heath-Brown, Lemma 2.1 and the factorization following it](https://ora.ox.ac.uk/objects/uuid%3Ab63b8b4f-ad21-4de4-a86b-c82fdfc87997/files/m23439806c997d19e6ad333ac00b75a12#page=7) we have $\sum_{d\le u}\chi(d)\ll u n^{-\eta_1}$ for $u\ge H=n^{B+\epsilon/2}$. Indeed the odd conductor is squarefree. Split off the $2$-part of size $\le8$ by summing in its progressions, which become shifted intervals for the odd character. For odd conductor $q_1>1$, choose a sufficiently large fixed integer $j$ then a sufficiently small $\tau>0$ in the bound $\ll q_1^{(j+1)/(4j^2)+\tau}u^{1-1/j}$, using periodicity to remove full periods if needed. The bounded-conductor case follows directly. By partial summation through $U=\max(q,H)n$ and periodicity thereafter, $\sum_{d>H}\chi(d)/d=O(n^{-\eta_2})$: the last tail is $O(q/U)$ at $U=\max(q,H)n$, using the saving up through $U$. For $x\ge n^{B+\epsilon}$, split the convolution summatory function at $d=H$ in its $\chi(d)$ variable. The initial floors cost $O(H)$ and the remaining inner character sums cost $O(x n^{-\eta_1}\log(2x))$ in total. Hence $\sum_{d\le x}a_\chi(d)=Lx+O(x n^{-\eta_3})$ on this compact power range, and partial summation proves the claim.

Along a subsequence $\lambda_n=L\log n/M(n)\to\lambda$ finite by the interval $[n^{.5},n]$. The measures $\mu_n$ have mass 1 on $[0,1]$, are locally bounded and after extraction converge on compactly supported continuous tests to $\mu$ with $\mu|_{(B,\infty)}=\lambda\,dt$. Likewise $\nu_n$ has a limit $h(t)\,dt$, $0\le h\le2$ a.e., by log-Mertens, including the bound at the origin. On intervals bounded away from 0, the prime measure $\sum_\ell f_\ell\delta_{\log_n\ell}$ converges to $h(t)dt/t$ by C020's negligible prime-power and anomalous-prime corrections. Products of measures pass to the limit on compact tests; the nonnegative supports ensure this also for the convolution. Thus
$$
 t\mu=\mu*(h\,dt).
$$

## B1: A triangular inequality from the cutoff of the convolution

If $\lambda=0$, C020 already gives $P\sim X'V(z)$ for the prime-pair count along this subsequence. Otherwise define the entire function
$$
 F(s)=\lambda e^{-Bs}+s\int_{[0,B]}e^{-st}\,d\mu(t).
$$
In $\Re s>0$ this is $s$ times the Laplace transform of $\mu$. Transforming the identity gives
$$
 -F'(s)=F(s)\int_0^\infty (h(t)-1)e^{-st}\,dt .
$$
Since $F(1)>0$, the differential equation implies $F$ has no zeros in this half-plane. Both $F$ and $1/F$ grow at most polynomially on $\Re s\ge\epsilon>0$: integrate the logarithmic derivative from 1 to $s$ to obtain an integral of $(h(t)-1)(e^{-st}-e^{-t})/t$, bounded in absolute value by $O_\epsilon(1+\log(1+|s|))$ by splitting at $(1+|s|)^{-1}$ and at 1.

For fixed $\epsilon>0$ consider
$$
 G(s)=e^{-Bs}F(\epsilon-s)/F(\epsilon+s).
$$
It has polynomial growth in $\Re s\ge0$ by the explicit entire formula for the numerator after multiplication by $e^{-Bs}$. Its boundary modulus is 1 by conjugation. Hence $|G|\le1$ there: divide by $(1+\xi s)^J$ for large fixed $J$, apply the maximum principle on growing half-disks and let $\xi\downarrow0$. The inward derivative of $\log |G|$ at $iy$ is nonpositive. This yields
$$
 \int_0^\infty (h(t)-1)e^{-\epsilon t}\cos(yt)\,dt
 =\Re(-F'/F)(\epsilon+iy)\le B/2.
$$
Average in $y$ against the probability density $(1-\cos(Ty))/(\pi T y^2)$, whose Fourier transform is $(1-|t|/T)_+$ by convolving two interval indicators. Let $\epsilon\downarrow0$ in the resulting compactly supported integral. For every $T>0$,
$$
 \int_0^T(1-t/T)h(t)\,dt\le (T+B)/2.
$$

### Applying it at $B=1/16$

Use [B020](pass-020.md)'s full squarefree unmarked sample, of size at least $.9687W_D$ eventually by [B021](pass-021.md). Put $a=1.3/28$, $b=.53$, and
$$
 w'=7-\log Q/\log(n^b)-\sum_{\ell\mid Q}(1-(\log_n\ell)/b)_+ .
$$
Only $\mathcal U_6$ can contribute positively, each by $<3.23$ eventually. In the B020 upper bounds for the prime-marker debit the small regime still ends at $.39$, and $D<R<\ell$ still holds throughout the large regime up to $.53$. Define
$$
 v(t)=\frac{1-t/b}{t}\begin{cases}
 1/F_2((.499-t)/(2a)),& a\le t\le .39,\\
 2/(.999-t-4a),& .39<t\le b .
 \end{cases}
$$
By the prime-measure limit and B020 the normalized limsup debit is at most $\int_a^b v h$. At $T=.58$ this is at most
$$
 5.75(T+B)/2+2\int_a^b(v(t)-5.75(1-t/T))_+\,dt <3.111.
$$
Check: use 10,000 equal cells $[l,r]$, the prefactor at $l$, the multiplier at $r$ (maximum of both at the straddling cell), the triangle at $r$ and [B020](pass-020.md)'s downward-rounded grid. This gives $3.11068758$ within $.000002$. The normalized total weight thus has liminf at least $.9687(7-2/.53)-3.111>.014$, proving the six-factor claim by contradiction on any sequence of failures.

## B2: Exact subpower profile and transfer of four factors

If the second assertion failed, take a sequence of failures $n\to\infty$, $m=n^{o(1)}$ by choosing exponents tending to zero. Here $B=0$, so $\mu=\beta\delta_0+\lambda\,dt$ with $\beta=1-\lambda\ge0$. The convolution gives almost everywhere
$$
 \lambda t=\beta h(t)+\lambda\int_0^t h(u)\,du .
$$
If $\beta=0$ then $h=1$ almost everywhere. Otherwise the first-order equation for the integral gives $h(t)=1-e^{-\lambda t/\beta}$, including $\lambda=0$. In particular $0\le h\le1$.

Here is why mere **upper** slab control now suffices in [B019](pass-019.md), despite not asserting equality to the density $dt/t$.

* In [B017](pass-017.md)'s block lower, the fixed block masses and inverse products have limsups at most their canonical values. The same dimension-two majorant handles the tail, giving the lower $(1-.00027-o(1))X'V(z)$.
* At $C=n^{c+o(1)}$, $c>0$, the B019 auxiliary Bernoulli log product $\log_C d$ has limiting Laplace transform $\exp(-\int_0^c(1-e^{-s u/c})h(u)\,du/u)$ for $s>0$. Use B017's log-product argument above $n^\epsilon$ and first-moment cost $O_{c,s}(\epsilon)+o(1)$ below. Add an independent product variable formed with probabilities $(1-h(\log_n\ell))/\ell$ for $\ell<C$, using the continuous representative on positive arguments. The transforms multiply to the canonical limit with profile 1. Tightness follows from bounded first moments; the sum dominates the first variable. Thus the same B019 lower bounds on the normalizer apply by continuous minorants, uniformly on compact positive exponent ranges by subsequences.
* In the least-factor subtraction keep the main telescope $\sum_{z\le q<A} f_q V(q)=V(z)-V(A)$ exact. For the excess $1/F_*-1$ alone, use $V(q)/V(A)\le .08/\log_n q+o(1)$ and the limiting prime measure at most $du/u$. Likewise $V(z)/V(A)\le2.24+o(1)$. Thus B019's normalized $.9885$ rough lower survives after squarefree deletion.
* Both marker estimates require only upper bounds, and the integer-square normalizer uses $\sum_{\ell<A}f_\ell\log_n\ell\to\int_0^{.08}h(t)\,dt\le.08$. Hence the B019 normalized weight margin $.0184375$ and positive cap $1.88$ give the stated bounds, contradicting failures.

This does **not** transfer the sharper cofactor deletion of B022: an upper on the split density need not yield its upper on $V(R)/V(A)$ for $R>A$. Nor do the profile estimates supply the Möbius or three-factor debit necessary to infer simultaneous primality. No effective crossover is claimed.

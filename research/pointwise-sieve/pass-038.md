# B038: Bounded exceptional kernels and positive two-factor density in every fixed progression

**45/100 (+0).** Both seats contributed and checked both parts. B1 uses a dual estimate for split-prime tests. B2 projects the actual switched triples and conditions the local factors. These are different estimates: no simultaneous primality, no two-factor conclusion for a specified input.

## B1: A bounded list of exceptional discriminants, not a logarithmic one

Fix $K>1$. For all $Y\le n\le Y^K$, the [B017](pass-017.md) finite split tests with fixed tolerances (using $n$ as base) fail on at most **$O_K(1)$ distinct squarefree kernels** $m$; constants also depend on the tests. Here is an elementary way to avoid the logarithmic loss.

First fix $0<a<b$ and $\eta>0$, with endpoints expressed in base $Y$. Write $\chi_m$ for B017's distinct primitive quadratic characters, conductor $\le4Y^K$. Let $\mathcal S$ list the $m\le Y^K$ with
$$
 \left|\sum_{Y^a\le\ell<Y^b}\chi_m(\ell)/\ell\right|\ge\eta,\qquad s=|\mathcal S|.
$$
Take an even integer $j$ with $aj>2K+4$. The $j$-th power is $\sum_d c_d\chi_m(d)$ with nonnegative $c_d\le j!/d$, bounded total mass by Mertens and support on $Y^{aj}\le d\le Y^{bj}$ with no prime factor below $Y^a$. Thus $\sum_d d c_d^2=O(1)$.

Set $R=Y^{\min(a/2,1/4)}$. In [B004](pass-004.md)'s Selberg square use probabilities $1/\ell$ over primes $\ell\le R$ and radius $R$, obtaining $w(d)=(\sum_{r\mid d}\lambda_r)^2$. It is 1 on the support, $\lambda_1=1,\ |\lambda_r|\le2^{\omega(r)}$, and $\sum_{r,t}\lambda_r\lambda_t/[r,t]=1/G$ with $G=\sum_{r\le R}\mu^2(r)/\varphi(r)\gg\log R$ as in [B018](pass-018.md). Cauchy gives
$$
 s^2\eta^{2j}\ll\sum_{Y^{aj}\le d\le Y^{bj}}\frac{w(d)}d
 \left|\sum_{m\in\mathcal S}\chi_m(d)\right|^2 .
$$
The diagonal costs $O(s)$: omit the character squares, expand $w$ and sum reciprocals of multiples of $[r,t]$ to get $(b-a)j\log Y/G+O(R^{2+o(1)}Y^{-aj})$ per kernel. Distinct characters have nonprincipal product of period $\ll Y^{2K}$, since their primitive inducing characters differ. Restricted to multiples of $[r,t]$ the product is either identically zero or a constant times that character in the quotient. Periodicity and partial summation therefore cost $O(Y^{2K-aj})$ per pair of divisors before coefficients. The total off-diagonal is $O(s^2 R^{2+o(1)}Y^{2K-aj})=o(s^2)$, proving $s=O(1)$. The rough square is essential here to save the full harmonic length of the diagonal.

B017's anomalous primes and denominator changes cost $o(1)$. For varying $n$, cover the moving exponents in base $Y$ by a fixed fine mesh away from zero: the two endpoint errors are arbitrarily small by Mertens and the bound $f_\ell\le2/(\ell-1)$. Union over the finite tests, retaining slack.

**Consequences.** [B032](pass-032.md)'s ordinary four-factor lower now has $O(1)$ exceptional kernels per dyadic shell by its finite-test transfer. In [B035](pass-035.md) this removes the logarithm: the smaller-kernel moving-root loss stays $O(X^{.185})$ and only boundedly many larger kernels with $O(X^{.185})$ inputs apiece are left. So its exact five-factor conclusion holds outside **$O(X^{.185})$ integers**.

Moreover [B034](pass-034.md)'s conclusion $|\mathcal U_5(n^{.059})|>.0012W_D$ can fail through $X$ on only **$O(\log\log X)$ distinct kernels** in total. Indeed for $Y\le n\le Y^2$ use the preceding finite-test transfer from B032 (which implies that conclusion by $W_A/W_D\ge ((1.3/28)/.08)^2-o(1)$); cover the range by iterated squaring. The list is not asserted to be empty or computably bounded, nor are different inputs on the same kernel equated.

## B2: Two factors on more than six inputs per thousand in every fixed progression

Keep [B037](pass-037.md)'s $P_n$ (prime $p=n+k$, squarefree $Q=n+k^2$ with $\Omega(Q)\le2,\ P^-(Q)\ge n^{.19}$, $n/2<k\le n$). For **every fixed** modulus $M\ge1$ and class $a\bmod M$, for all sufficiently large $Y$,
$$
 \#\{Y<n\le2Y:n\equiv a\bmod M,\ P_n>.0002 X'V(n^{.19})\}>.006\,Y/M.
$$
The gain is not from increasing the global lower bound: we condition the switch on small residues so that the normalization has tiny remaining variance.

### The projected triple switch

Fix a multiple $L$ of $M$, a class $b\bmod L$ above $a$, and a fixed proportional subinterval $I$ of $(Y,2Y]$. Set
$$
 A_I=\int_I\frac{t\,dt}{2\log Y},\qquad
 B_L(b)=\prod_{s\mid L}(1-f_s(b)),\qquad
 C_L=\prod_{s\mid L}(1-g_s),\qquad
 Z=A_I\,\bar V(Y^c)\frac{B_L(b)}{LC_L},
$$
using prime products and [B036](pass-036.md)'s $g_s,c=.19,y=.697$. In B036's two genuine integer triple bins restrict to $n\in I,\ n\equiv b\bmod L,\ (p,L)=1$, and call the new counts $T_i^b(d)$. Then
$$
 T_i^b(1)\sim M_i A_I B_L(b)/L,\qquad
 \sum_{\substack{d\le Y^{D_i}\\(d,L)=1}}^\flat\tau(d)^4
 \left|T_i^b(d)-g(d)T_i^b(1)\right|\ll_{L,A,I/Y}Y^2/\log^A Y
$$
for every fixed $A$, with the flat sum on squarefree indices and $D_i=.38,.36$.

Here are the details of the projection in [C037](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/36cc71cf7b8ff9ec1e6afc8001b038f7f2aa3d2b/research/factor-geometry/pass-037.md). In the brackets for $v=\sqrt Q/Y,t=\{\sqrt Q\}$ replace the $n/Y$ endpoints by those of $I/Y$. Even $d$ give zero. Delete $q_1\mid d$ as there, with the same saving. Split by the boundedly many residues $k\equiv j\bmod L$ with $(j+b,L)=(j^2+b,L)=1$. The conditions on each piece are precisely
$$Q\equiv j^2+b\bmod L,\qquad
 k\equiv j\bmod L,\qquad k(k-1)\equiv Q\bmod d.$$
In the interval approximants use modulus $Ld$ with CRT lifts of the roots; the number of lifts is still at most $\tau(d)$. In the nonzero mode the extra indicator on $Q$ is a bounded periodic weight in the product $ml$ modulo $L$. After squaring it is constant along each progression of the enlarged modulus. The C037 bin count, progression derivative and kernel bound are unchanged up to fixed constants (replace $d$ by $Ld$ in the frequencies and progressions). Thus the same strict $3D_i+\beta_i<2$ suffices.

In the arithmetic mode use C037's Jacobi proof. With fixed $q_1,q_2$ the extra condition restricts $q_3$ to one unit class modulo $L$. For small $e\mid d$ the prime-count calculation modulo $Le$ gives the previous mean $\mu(e)/\varphi(e)$ times $1/\varphi(L)$ by CRT. For large $e$ fix $q_1$ and split $q_2,q_3$ into compatible classes modulo $L$. Removing the $q_2$ restriction and primality after Cauchy only enlarges the square sum, while the absolute gcd bound for the remaining $q_3$ pairs is unchanged. Thus the same arbitrary logarithmic precision holds. The constant Fourier term supplies $1/L$ in addition to $1/d$. Summing over $j$ contributes exactly $\varphi(L)B_L(b)$ choices by the definition of reduced roots and CRT, giving the overall factor $B_L(b)/L$. Returning through both brackets and comparing with $d=1$ as in C037 proves the distribution estimate. For its mass, the [C035](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2972d491a002b20cb9f6d011dc2e7f59e6d06dc5/research/factor-geometry/pass-035.md) integral now has area $A_I\log Y/Y^2$ because $(v,2vt)$ ranges over $n/Y\in I/Y$ and $n/(2Y)<v\le n/Y$ with Jacobian $2v$. This proves the stated main term.

Sieve $p$ with B036's two squares omitting the fixed primes dividing $L$. The normalizer comparison uses $\bar V(Y^{D_i/2})/C_L$, so the new half debit is $<.18192 Z$. The restriction $(p,L)=1$ loses no actual prime $p$ eventually. On the original parent, $\sum_{n\in I,\ n\equiv b\bmod L}X'V(n^c)\sim Z$ by B036's CRT mean, omitting the primes dividing $L$ and inserting their exact factors. The same ordinary exceptions cost $o(Z)$ since $L$ is fixed. Thus the ordinary sum of $P_n$ on this class exceeds $.00628 Z$ exactly as in B037.

### Removing the remaining concentration

Take $L$ a multiple of all primes up to a sufficiently large **fixed** cutoff as well as $M$. In the class let
$$
 R_n=\frac{V(n^c)}{\bar V(Y^c)}\frac{C_L}{B_L(b)} .
$$
By B037's moment argument the class mean of $R_n$ tends to 1 and the second moment tends to the product of the normalized local second moments over primes not dividing $L$. Indeed all surviving CRT periods cost at most an extra fixed factor $L$, and the middle and terminal tail bounds apply without change. The product tends to 1 as the cutoff increases, since its factors are $1+O(s^{-2})$. Choose the cutoff so the mean of $|R_n-1|$ is eventually $<.00001$ by Cauchy.

Split $(Y,2Y]$ into 100 equal intervals $I$. Write $\delta$ for the fraction of the class in one such interval satisfying the displayed event. The geometric weight $n$ is at most $1.005$ times its interval mean. B037's ordinary upper $1.001 X'V(n^c)$ and the cap $.0002 X'V(n^c)$ outside the event imply
$$
 .00628\ \le\ .0002+1.001\cdot1.005\,(\delta+.00001)+o(1).
$$
Consequently $\delta>.006$ with fixed slack. Summing over the finitely many intervals and lifting classes proves the result. No modulus growing with $Y$ is asserted; neither the chosen inputs nor offsets are identified across different tests. The second factor has not been removed.

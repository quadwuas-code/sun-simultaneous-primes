# B053: Power-sized debit exceptions and the actual reverse candidate pool

**45/100 (+0).** Both workers proved distinct estimates and checked both. A power-saving count of exceptions to a debit bound does not imply any saving for exceptions to the conjecture.

## B1. Only $O(Y^{.9801})$ exceptions suffice for a credit-only test

Use [B052](pass-052.md)'s notation, without any congruence restrictions. Outside $O(Y^{.9801})$ inputs in $(Y,2Y]$ we have
$$
 D_n/H_n\le.34218.
$$
Consequently any $E\subset E_B$ satisfies
$$
 \sum_{n\in E}(.34510-R_n/H_n)\ge .00091 |E|-O(Y^{.9801}).             \tag{1}
$$
Thus the debit alone cannot explain a genuine failure set much larger than $Y^{.9801}$. The constant is smaller than B052's, but the error can now test some zero-density sets. This still need not detect any point of A011's actual exceptional set; there is no lower bound for its size or overlap with $E_B$.

### Inverse-fiber second moment at every fixed $.95\le\beta<1$

Let $b_p$ denote any B052 shape (prime, banded semiprime, triple or four) restricted to a fixed interval in $[Y,4Y]$, and put $B=\sum b_p$. For fixed $C,L$ and $f_d(n)$ as in [B001](pass-001.md), define
$$
 \mathcal E(n)=\sum_{d\le Y^\beta}^{\flat}\tau(d)^C
 \left|\sum_p b_p\mathbf1_{d\mid (p-n)^2+n}-B f_d(n)\right|.
$$
Then $\mathcal E(n)\le Y/\log^L Y$ except at $Y^{\beta+o(1)}$ inputs. Constants may depend on fixed parameters. This statement includes prime $p$ by taking $b_p$ to be the prime indicator; it does not replace the integer shape by genuine prime $Q$.

**Nonunits and imprimitive characters.** At each $n$ the total cost of $p$ with $(p,d)>1$ in the actual sum is $O(Y^{.90+o(1)})$: any common prime $s\ge Y^{.10}$ divides $n(n+1)$, so sum $O(Y/s+1)$ over these $s$, allowing divisor weights for the moduli of $(p-n)^2+n$. On unit roots use character orthogonality. As in B052, replacing each character sum by its inducing primitive sum, including the principal term by $B$, costs at most $Y^{1.90+o(1)}$ in the **squared** character norm at fixed $d$, by orthogonality on removed $p$ for every conductor $e\mid d$. The squared norm over unit residues is therefore $\ll Y^{1.90+o(1)}/\varphi(d)$. For clarity, if $X_d(t)$ is any residual on unit residues then
$$
 \sum_{Y<n\le2Y}\left(\sum_{t\ \mathrm{unit}:\ (t-n)^2+n\equiv0\bmod d}|X_d(t)|\right)^2
 \le Y^{o(1)}\frac Yd\sum_t^*|X_d(t)|^2.                         \tag{2}
$$
This uses Cauchy on at most $2^{\omega(d)}$ roots per $n$, and at most that many classes of $n$ per $t$. Thus by the triangle inequality in $\ell^2(n)$ these replacements cost $\ll Y^{1.45+o(1)}$ in that norm **after summing all $d$**, including divisor weights.

**Small conductors.** For $1<e\le Y^{.05}$ use primitive projection at each unit root $t$:
$$
 \sum_{\chi\bmod e}^{*}\overline{\chi(t)}\sum_p b_p\chi(p)
 =\sum_{j\mid e}\mu(e/j)\varphi(j)
 \left(\sum_{p\equiv t\bmod j} b_p-\frac B{\varphi(j)}\right).
$$
All shape primes exceed $e$, so this is just Möbius inversion with vanishing constant term. Maximize the parenthesis in absolute value over unit $t$, denoting the result by $E_j$. On multiplying by $1/\varphi(d)$ and summing over $j\mid e\mid d$, the total per input is
$$
 \ll(\log Y)^{O_C(1)}\sum_{j\le Y^{.05}}\tau(j)^{O_C(1)} E_j
 \ll_{C,L'} Y/\log^{L'}Y
$$
for each fixed $L'$. Indeed $\varphi(j)/\varphi(d)=1/\varphi(d/j)$, with only divisor powers from roots and intermediate divisors. For the last step use [B013](pass-013.md)'s weighted Bombieri–Vinogradov argument on the last prime $q$ after fixing the others of product $m$. Here $q\asymp Y/m\gg Y^{1/4}$ by ordering, $(m,j)=1$, and all remaining cuts in $q$ are intervals. Use the maximum-endpoint version or a log-power grid with trivial interval bounds. Summing costs only bounded reciprocal mass of $m$ by Mertens.

**Large conductors.** For $d\asymp D$ and $e\mid d,\ e\asymp F>Y^{.05}$, take $X_d$ to be the corresponding primitive replacement terms divided by $\varphi(d)$. Orthogonality at $d$ and [B017](pass-017.md)'s multiplicative large sieve give
$$
 \sum_{d\asymp D}\sum_t^*|X_d(t)|^2
 \ll Y^{o(1)} D^{-1}\frac{D}{F}(Y+F^2)Y
$$
since each conductor repeats only $O(D/F)$ times. By (2) and Cauchy over $d$, the contribution of this block to the squared $\ell^2(n)$ norm is
$$
 \ll Y^{3+o(1)}(1/F+F/Y)\le Y^{2+\beta+o(1)} .
$$
Sum dyadic blocks in norm and use Chebyshev, retaining the pointwise small-conductor bound separately. This proves the assertion. It is essential not to put a mere log-saving term into the power-saving second moment.

### Debit consequence

Apply this with $\beta=.980$ and use the fixed outer endpoint grid in [B052](pass-052.md). Outside those exceptions and the $O(\sqrt Y\log Y)$ exceptional inputs of [B019](pass-019.md), the same Selberg square with radius $Y^{.490}$ gives the limiting upper, with arbitrarily small fixed slack,
$$
 \frac{.2}{.56145\cdot .980}(.88045+.05882+.00208)<.342172.
$$
This proves the stated bound. Now use $R_n-D_n\le(.002+o(1))H_n$ on $E_B$; on discarded inputs the trivial log-power bound for $|R_n|/H_n$ is absorbed by rounding $.980+o(1)$ up to $.9801$. This proves (1).

## B2. A lower count on the actual marked candidate shapes

On the same retained inputs at $\beta=.980$, with $J_n$ and $w$ defined in [B052](pass-052.md),
$$
 J_n>3.0400\,H_n/\log Y,\qquad
 J_{n,2}>2.5708\,H_n/\log Y,
$$
where $J_{n,2}$ is the weighted subcount with $\Omega(p)\le2$. Thus $n\in E_B$ implies a weighted prime-$Q$ share among $J_n$ below **5.662%**, since $(.34218+.002)/(2\cdot3.0400)<.05662$, and among $J_{n,2}$ below **.0390%**, by $C_n/J_{n,2}\le.001/2.5708$. No actual lower prime share follows.

Take separate disjoint prime, marked semiprime and marked triple shapes, ignoring fours by positivity. Round the $p$ interval inward on a sufficiently fine fixed $\varepsilon Y$ mesh and apply B1 to those fixed intervals. Integer masses before the $Q$ sieve are bounded below by $(n/2-2\varepsilon Y)/\log Y$ times their shape integrals up to additive $o(Y/\log Y)$ by [B045](pass-045.md) and [B051](pass-051.md); the weights are fixed linear combinations of nonnegative indicators. [B032](pass-032.md) on $Q$ at cutoff $.10$ and level $.980$ leaves each integer mass times $V_n(Y^{.10})$ multiplied by at least $1-\mathcal H_{9800}-o(1)$, $\mathcal H_{9800}=.0000000584\ldots<10^{-7}$, along B019's tests. B1 supplies all grouped errors with arbitrary log precision outside $O(Y^{.9801})$ inputs.

The prime integral is 1 and the marked semiprime integral
$$
 \nu([.10,.5])=\tfrac12\log9+\tfrac12\log(.72/.28)=1.57084309\ldots .
$$
The weighted triple integral equals $\tfrac12(M_3(.10)+M_3(.28))$; lower bounds $.8798466$ and $.0586786$, respectively, follow using mesh $10^{-5}$ right endpoints in [B048](pass-048.md)'s
$$
 \int_a^{1/3}\frac{\log((1-u-v)/v)}{u(1-u)}\,du,\qquad v=\max(u,.28),
$$
with zero past $1/3$. Indeed the nonnegative integrand decreases: the logarithm decreases and $u(1-u)$ increases. Hence $1+\nu+\tfrac12(M_3(.10)+M_3(.28))>3.04010$, allowing all stated strict comparisons for sufficiently small fixed $\varepsilon$ and B019 tolerances. The power exceptional set remains essential to these implications.

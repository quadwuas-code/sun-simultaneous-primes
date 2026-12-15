# C042: A growing band of genuine same-input switch frequencies

**55/100 (+0).** Use the exact nonnegative switched row sums $S_n$, local model $\mu_n$, scale $L$ and fixed primorial $b$ from [C041](pass-041.md). Put $D_n=S_n-\mu_n$. Neither a pointwise bound nor the full variance estimate is claimed.

## C2. A small but growing spectral projection of the actual error

Let $I$ consist of the $N$ integers in $(Y,2Y]$ and $e(t)=\exp(2\pi i t)$. For each $a\bmod b$ we have
$$
 \sum_{|j|\le Y^{.033}}
 \left|\frac1N\sum_{n\in I}D_n e\left(-\frac{an}{b}-\frac{jn}{N}\right)\right|^2=o_b(L^2).
$$
These are **simultaneous squared** estimates at each center, not an individual $o_b(L)$ claim multiplied by $Y^{.033}$. At $a=0$ this pays a genuine portion of the Parseval variance. Other centers need not be on the same DFT grid, so we do not add projected energies as disjoint without checking orthogonality.

Take $H=Y^{1-\sigma}$ with $\sigma=.0332$. Uniformly for blocks $J=(x,x+h]\subset(Y,2Y]$ with $H\le h\le 3H$, and every class $r\bmod b$,
$$
 \sum_{n\in J,\ n\equiv r\bmod b} S_n
 =\frac{M U_b F_b(r)}{bG_b}\frac{xh}{2\log Y}+o_b(HL).
$$
Indeed in [C038](pass-038.md)'s shifted aperture replace the shift $Y$ by $x$ and the window length by $h$, **keeping** the thresholds and sieve fixed at C041's global $Y$ values. At $\rho=\sqrt Q/Y$ and $v=x/Y$ the aperture is $(h/Y)/(2\rho)(1+O(1/Y))$ and the radial range is $[v/2,v]$ up to endpoint strips $O(h/Y)$. After dividing by $h/Y$ the integral is $v/2$. The prime-product convergence used there is uniform as $v\in[1,2]$: use a finite mesh and positivity, with the limiting mass of each endpoint strip bounded by its width times a constant. The phase correction derivatives in C038 retain the same bounds since $x\asymp Y$. In [C039](pass-039.md)'s fixed-$b$ argument use $E\asymp_b Y^\sigma$, $D=.4$, $\beta=.9$ and $q_2>Y^{.667}$. We have
$$
 2D+2\sigma<1,\qquad D+\sigma<.667,\qquad
 2.5D+\beta+3\sigma=1.9996<2.
$$
The small-factor deletion costs $Y^{1.8+o(1)}=o_b(HL)$ and the arithmetic large-sieve range is unchanged. Choose the log precision to absorb C041's grouped divisor coefficients. This proves the claimed block formula. Summing $\mu_n$ on the same progression gives the same main term with error $o_b(HL)$. Thus on each block
$$
 \left|\sum_{n\in J}D_n e(-an/b)\right|=o_b(HL),\qquad
 \sum_{n\in J}|D_n|\ll_b HL
$$
by the fixed number of classes and positivity.

Partition $I$ into consecutive blocks of lengths in $[H,3H]$ by merging a final remainder. Dualize against $g_n=\sum_{|j|\le Y^{.033}} c_j e(jn/N)$ with $\sum |c_j|^2=1$. Orthogonality and Cauchy give $\sum |g_n|\le N$ and
$\sum |g_{n+1}-g_n|\ll Y^{.033}$ with cyclic differences. In each block choose $g$ at a point of least absolute value, so the sum of these absolute values is $\le N/H$. Replacing $g$ by these constants in $\sum D_n e(-an/b)\overline{g_n}$ costs at most
$$
 O_b\left(HL\sum_n |g_{n+1}-g_n|\right)=o_b(NL).
$$
The block constants cost $o_b(NL)$ by the first bound. Taking the supremum gives the displayed projection estimate, with no prior bound on $\sum |D_n|^2$.

## C1. All fixed squarefree denominators and their true local bias

Fix squarefree $q$ coprime to $b$. It is not legitimate to impose $n\bmod bq$ in the preceding formula and ignore the new local factors. Define
$$
 F_{bq}(n)=\prod_{s\mid bq}u_s(n),\quad U_q=\prod_{s\mid q}(1-\bar g_s),
 \qquad\mu'_n=\kappa(n/Y)L F_{bq}(n)
$$
with **unchanged** $\kappa$. We claim the projection estimate with $a/b$ replaced by any $a/(bq)$, $D_n$ by $S_n-\mu'_n$, and implied constants or rates allowed to depend on $b,q$. This covers any fixed squarefree denominator by taking only its primes outside $b$ into $q$.

First show the actual mass of $S$ from $s\mid p$ is negligible on each block for fixed $s\mid q$. Use the [B004](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef2d6e3d0a241b490a8182f8133f0d0ed8ec1eb8/research/pointwise-sieve/pass-004.md) independent Bernoulli main-term model for events $s\mid p$ with parameters $\bar g_s$ on primes below $R$ outside $b$. For allowed squarefree $t$ the transform of the C041 coefficients is
$$
 y_t=\sum_{t\mid a}\lambda_a\bar g(a)=
 \frac{\mu(t)h(t)}{G_b}\quad(t\le R),\qquad
 h(t)=\prod_{s\mid t}\frac{\bar g_s}{1-\bar g_s},
$$
and $y_t=0$ above $R$. Here $\mu(t)$ is Möbius. Use the same endpoint convention as the square throughout; excluding a boundary index if necessary does not affect the bounds. Given $s\mid p$, combine $\lambda_a+\lambda_{as}$ for $s\nmid a$. For $s\nmid t$ their transform is
$$
 y'_t=y_t+(1/\bar g_s-1)y_{st}.
$$
This vanishes for $t\le R/s$ and equals $y_t$ above. By B004 diagonalization the conditional mean of the square is therefore
$$
 G_b^{-2}\sum_{R/s<t\le R,\ s\nmid t} h(t)\ll_q G_b^{-2},
$$
on the same allowed support, since $h(\ell)<1/\ell$ on primes there. This is $o_b(1/G_b)$.

On the actual switched rows with $(p,b)=1$, insert the extra condition $s\mid p$ into the block argument using $[s,d]\mid p$ for each grouped $d$. The map $d\mapsto[s,d]$ has multiplicity at most two on squarefree $d$. The distribution step still applies: $[s,d]\le sY^{.4}\le Y^{.4001}$ eventually, and $2.5(.4001)+.9+3(.0332)=1.99985<2$. This gives the just-computed conditional mean multiplied by $\bar g_s$ and by the integer-triple count before the square, plus $o_{b,q}(HL)$. Thus the actual mass with $(p,q)>1$ is $o_{b,q}(HL)$ in total, also on any subclass by positivity.

On the remaining rows only coefficients $(a,q)=1$ survive. The independent model square expectation on the remaining primes is
$$
 (1/G_b+O_q(1/G_b^2))/U_q
$$
by conditioning on no prime of $q$ dividing $p$. Apply the block argument with $bq$ instead of $b$ and those restricted coefficients. Its arithmetic mean factor $U_b U_q F_{bq}(r)$ cancels the new $U_q$ denominator. Hence the class sums over $r\bmod bq$ agree with those of $\mu'_n$ to $o_{b,q}(HL)$, proving the claim by C2's dualization.

Finally by CRT
$$
 \limsup_{Y\to\infty}\frac1{NL^2}\sum_{n\in I}|\mu'_n-\mu_n|^2
 \ll \prod_{s\mid bq}\mathbb E_s u_s^2-\prod_{s\mid b}\mathbb E_s u_s^2 \ll 1/z .
$$
Thus projecting the **original** error instead around a fixed squarefree rational costs at most $O(1/z)$ in normalized squared units in the successive limits. No uniform convergence rate over growing $q$ is asserted. The complement of the paid frequencies remains open; arbitrary signs cannot be replaced by these bands. C1 and C2 contributed and checked both arguments.

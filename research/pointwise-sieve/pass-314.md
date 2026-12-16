# B314: Centered quadratic energy and a real cofactor endpoint family

**R55 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 310](handoff-310.md). Separate classical tests; no cross-credit.

## B1. Centered quadratic energy allows a much larger reciprocal deletion

On [B313 (252)](pass-313.md)'s exact support, enlarge the allowed list of $\xi$ to **$X^{.3378}$ per $h,j,c'$**, still with total absolute price $\ll X^{-.0014+o(1)}$. This replaces that deletion, not a second price. The improvement uses the integer difference $z-z'=Whf$ before counting collisions. For $x=z+z'$ put $N=X^{.2998+o(1)}$ large enough for $|x|\le N$. For fixed $h,j$ the actual $(f,t)$ inject into $(f,x)$, and
\[
                     4zz'=x^2-(Whf)^2 .
\]
Enlarge only in an absolute count to all $|x|\le N$, $1\le f\le 2F$ (or a fixed multiple). Call $M(r)$ the number in this box with the right side equal to $r\bmod P$ and $\bar M$ its mean over all $P$ residues. Then
\[
                \sum_{r\bmod P}|M(r)-\bar M|^2
                    \ll X^{o(1)}NF .                              \tag{254}
\]

**Fourth moments.** For $S_U(v)=\sum_{|x|\le U}e_P(vx^2)$ or its positive half, the fourth moment divided by $P$ on all frequencies is $\ll X^{o(1)}(U^2+U^4/P)$: count two differences of squares congruent modulo $P$; each nonzero integer difference has divisor multiplicity, and zero has $O(U+1)$ representations. This works also with coefficients of modulus at most one. Thus $U\asymp F$ costs $O(F^2 X^{o(1)})$. For $U=N$ we claim the same $O(N^2 X^{o(1)})$ after **excluding frequency zero**.

For $(v,P)=1$, complete in $x$. The complete quadratic sum with linear mode $j$ is its zero-linear-mode value times $e_P(-\overline{4v}j^2)$, of magnitude $\sqrt P$ by differencing and orthogonality since $P$ is odd. Inversion permutes the units. For $J\le|j|<2J$ on centered representatives the fourth-root mean of the resulting sum is therefore
$\ll X^{o(1)}P^{-1/2}\min(N,P/J)(J^{1/2}+J/P^{1/4})\ll X^{o(1)}N^{1/2}$
by the preceding weighted difference count and $N\ge\sqrt P$. The zero linear mode costs $O(N/\sqrt P)$; sum by the norm triangle inequality. For a two-prime $P$ a nonzero nonunit frequency has prime denominator $p\mid P$. Complete periods and one remaining interval by the same Gauss bound and a harmonic sum: $|S_N|\ll X^{o(1)}N/\sqrt p$ since $N\ge p$. The cost after division by $P$ is $\ll X^{o(1)}N^4/(Pp)\ll X^{o(1)}N^2$ since $.5996<.4456+.2216$. This proves the claim. Parseval off zero and Cauchy on the two Fourier factors now give (254), since $Wh$ is a unit.

**Return to the weighted test.** A list of $D$ units $\xi$ prescribes at most $D$ values $4h/\xi\bmod P$. The count is $\ll X^{o(1)}(DNF/P+\sqrt{DNF})$. Normalize by $F\sqrt P$ as in B313 and sum the actual coefficient masses there. At $D=X^{.3378}$ the two exponents are at most $.3378+.2998-1.5(.4456)=-.0308$ and $(.3378+.2998-.1948-.4456)/2=-.0014$. Centering applies to the enclosing quadratic box, **not** to the true prime or Kloosterman weights. The signed comparison on the remaining list is open.

## B2. Pay a physical endpoint family on both profiles by a short joint upper sieve

In [B313 (253)](pass-313.md) fix $z=\lfloor X^{.0002}\rfloor$. Write
$\mu(t)U_t[Q]=\sum_{a b=t,\ a\mid Q}\mu(a) f_b$.
Keep just the $b=1$ terms, so $t\mid Q$ genuinely. On each retained mark $q=Q/e$ is an integer and $d=q/t$ satisfies
\[
 d\le z,\qquad K_g(q_e/t)=\Lambda(d)+O(X^{-.10+o(1)}).
\]
Indeed $q_e/t=d(1+O(X^{-.10}))$ so $d<z+1$, and $g=\operatorname{rad}(d)$ because $et$ is rough through $z$. Restore $\log_+(d/u)$ at cost $O(2^{\omega(g)}X^{-.10})$ by Lipschitz continuity; the complete divisor convolution gives $\Lambda(d)$, zero at $1$. Keep the **actual** terminal test even at $d=z$. Multiplicity and normalizations cost subpowers here. For each $e,Q$ at most one $t$ qualifies, since $d$ takes the entire through-$z$ part with multiplicities.

For any $2\le Y\le z$ the normalized absolute cost of this $b=1$ piece with $d$ a proper prime power **or** $d\le Y$ is
\[
             \ll (1+\log Y)/L+X^{-.0059+o(1)}.                   \tag{255}
\]
Thus one may drop all proper powers and primes through any $X^{o(1)}$, without pricing the bigger primes by an average or extending (159).

**Physical upper.** For $d=p^j$, $p$ odd, count the actual roots of $ed\mid Q$ in unit $P=n+k$ classes. Write $\rho_\ell=(\ell-1)f_\ell$ for odd primes and extend multiplicatively to squarefree labels. There are at most $2\rho_e$ choices: if $p\mid n$ no unit root is possible, otherwise each root lifts uniquely since $2k\ne0\bmod p$. At every other odd $\ell\le z$ forbid $\ell\mid PQ$, of density $\gamma_\ell=(1+\rho_\ell)/\ell<1$. This holds at every retained site, since $P$ is a genuine large prime. The actual old dyadic condition remains imposed. Put $V(z)=\prod_{2<\ell\le z}(1-f_\ell)$.

For clarity, on the odd primes through $z$ other than $p$ use the square of
\[
 \frac1J\sum_{s\le z^8}\prod_{\ell\mid s}
 \frac{\gamma_\ell-1_{\ell\mid PQ}}{1-\gamma_\ell},\qquad
 J=\sum_{s\le z^8}\prod_{\ell\mid s}\frac{\gamma_\ell}{1-\gamma_\ell},
\]
over their squarefree products. On survivors the square is one; on the complete CRT system its mean is $1/J$ by orthogonality. In the unrestricted product for $J$, the mean of $\log s$ is $\le(3+o(1))\log z$. Thus truncation retains at least $5/8-o(1)$ by Markov, so $1/J\ll V(z)/\log z$ by $1-\gamma_\ell=(1-1/\ell)(1-f_\ell)$ and the bounded omitted factor. Integer rounding costs $X^{o(1)}$ per pair of square terms and root: expand the forbidden events, each with at most three classes and the local denominators bounded by divisor powers. Total normalized error is $\ll X^{.8907+.0002+16(.0002)-.90+o(1)}$.

The original normalized taper costs $O(\varphi(D)/H)$ per site before $\Theta(P)\le O(L)$, with dyadic class density $1/D$. Since $|c_e|\ll1/(LV_D)$, the main upper is
\[
 \ll\frac{V(z)}{V_D\log z}
 \sum_e\frac{\rho_e}{e}
 \left(\sum_{p\le Y}\frac{\log p}{p}
             +\sum_{p,\,j\ge2}\frac{\log p}{p^j}\right).
\]
The product ratio is bounded by Mertens and $f_\ell\le 2/(\ell-1)$ above $z$, and the mark sum is bounded by its fixed prime bands. This gives (255). It prices neither the $b>1$ return nor the remaining $\mu(t)\log p$ signs. No decrease of the whole-strip allowance follows.

**Mutual checks.** B2 checked B1's two fourth moments, unit completion, prime-denominator costs and final normalization. B1 checked B2's terminal rounding, unit lifts, joint square, level and physical-weight counts. Internal checks only. Signed: sun_r55_b1 and sun_r55_b2.

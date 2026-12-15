# A157: The Ramanujan part across the mesh and thin packets of translated starts

## A1. Pay the entire reduced-numerator mean at the new radii

Keep [A156](pass-156.md)'s band $\mathfrak F$, with the **actual** signed input $f$ of [A155](pass-155.md). Define the orthogonal averaging operator $\mathscr R$ on that band, zero elsewhere, by
$$
 (\mathscr R\widehat f)(a/q+v/Y)=A_q(v)
  =\frac1{\varphi(q)}\sum_{b\bmod q}^*\widehat f(b/q+v/Y),
 \quad (a,q)=1,\quad |v|\le Y^{.012}.
$$
For $f_R$ its inverse Fourier transform and the original [A143](pass-143.md) normalization,
$$
 \boxed{\displaystyle
    \sup_D\mathcal T_D(f_R)\ll Y^{-.0002}.}                            \tag{1}
$$
Thus it suffices to control the **deviations from the mean over all reduced numerators**. This is not a bound on those deviations. No #003 or #384 input is used here.

### Repeated denominator primes

With $c_q$ the Ramanujan sum, we have
$$
 A_q(v)=\varphi(q)^{-1}\sum_n f(n)c_q(n)e(-vn/Y)
             \ll Y^{1+o(1)}/q .
$$
Indeed use $c_q(n)=\sum_{l\mid(q,n)}l\mu(q/l)$, $|f|\le1$, summing absolutely. For $p^2\mid q$ the expression vanishes unless $p\ge Y^{.042}$, since $c_q(n)=0$ when $p\nmid n$ and the support is rough. Hence the squared physical norm on the integer line of the nonsquarefree part, **divided by $Y$**, is
$$
 \frac1{Y^2}\sum_{q\ {\rm nonsquarefree}}\varphi(q)\int_{|v|\le Y^{.012}}
               |A_q(v)|^2\,dv
   \ll Y^{.012+o(1)}\sum_{p\ge Y^{.042}}\frac1{p^2}
   \ll Y^{-.030+o(1)} .
$$
By injectivity of $P=k+r^2$ on the [A066](pass-066.md) box and the Gaussian divisor bound, this also pays its squared normalized Hilbert-Schmidt cost up to $Y^{o(1)}$.

### Better coefficients on the complete unit groups

Now $q$ is squarefree. Use $g_q(u)=a_q c_q(u)/\sqrt{\varphi(q)}$ for fixed scalars $a_q$, so its normalized squared norm is $|a_q|^2$. On the Gaussian unit group expand $g_q(P(z))$ in multiplicative characters. At rational conductor $c$, with $q=cd$, the normalized coefficients satisfy
$$
             |b_q(\chi)|\ll Y^{o(1)}|a_q|\,c^{-1}d^{-3/2}.              \tag{1a}
$$
Indeed $c_p(P)=p1_{p\mid P}-1$. For a nonprincipal character use [A024](pass-024.md)'s $2\sqrt p$ bound on the **zero** fiber $z=r(i-r)$ at $m=1$, valid even for a trivial split component. Multiplying by $p$, dividing by the unit count $\gg p^2$ and then by $\sqrt{p-1}$ costs $O(p^{-1})$. For a principal character $p\mid P$ holds at $p+O(1)$ of the $p^2+O(p)$ units by the monic quartic of [A148](pass-148.md), so the coefficient is $O(p^{-3/2})$. Absorb two into the constants and multiply by CRT. It matters that this input is the **same on each primitive numerator**, not arbitrary as in [A147](pass-147.md).

On the fine [A149](pass-149.md) tiles let $S\le T$ be the physical sides. Then $ST=Y^{.475}$, $S\gg Y^{.1075}$ and $T\ge Y^{.2375}$. On each clipped dyad $q\asymp Q$ take the frozen matrix with **both** unit restrictions:
$$
                 \sum_q1_{(q,N(ab))=1}g_q(P(ab)).
$$
Use [A146 (1b)](pass-146.md) for each fixed $d$, $c\asymp C=Q/d$ (take $C\ge1$ up to constants). Its proof works here with an extra factor $1+C/S$: on the shorter square the single-modulus character square sum costs $O((S+C)^2)$ by orthogonality and the $O((1+S/C)^2)$ occupancy per residue; the longer square still uses A146 (1a), valid also for $C>T$. The common restriction at $d$ compresses both sides. By (1a) above, after dividing the operator norm by $ST$ the cost is at most
$$
 Y^{o(1)}d^{-3/2}
    (1/C+1/S)(1+C/\sqrt T+C^{3/2}/T)
                    \left(\sum_{q:\ d\mid q}|a_q|^2\right)^{1/2}.
$$
If $C\ge Y^{.04}$ the parenthesized product of prices is $\ll Y^{-.03125}$: in particular $C/(S\sqrt T)\ll Y^{.26-(.475+.1075)/2}$ and $C^{3/2}/(ST)\ll Y^{.39-.475}$. For smaller $C$ it is $O(1)$ and $d\gg Y^{.20}$, so summing $d^{-3/2}$ there costs $O(Y^{-.10})$. Thus the frozen bound saves at least $Y^{.03125-o(1)}$ against the direct-sum input norm.

### Restore the sharp box

In the moving problem the scalar at $s=P(ab)/Y$ is
$$
     a_q(s)=\frac{\sqrt{\varphi(q)}}Y
                \int_{|v|\le Y^{.012}} A_q(v)e(vs)\,dv.
$$
The squared direct-sum norm integrated in $s$ is at most one by projection and Plancherel. The same statements on derivatives and integrated absolute coefficients in A149 and A156 hold by contraction: the proofs use only the arc data and its squared mass. Apply A156 to cut both units, here using $d_2\mid q$ instead of $d_2^2\mid q$ in its last paragraph; exactly the same divisor-pair count and main term work. Keep only full interior tile pairs as in A149. Together these changes cost $Y^{-.00025+o(1)}$ in normalized Hilbert-Schmidt norm. Now use A149's tile minima, Taylor expansion, sum of squared block bounds and interpolation with the $Y^{o(1)}$ Hilbert-Schmidt bound. The derivatives retain the same Ramanujan shape, so the frozen estimate applies throughout. Restoring the errors, summing dyads and including the $(\log Y)^2$ factor give (1).

In particular, a sufficient further condition is $Y^{-1}\int_{\mathfrak F}|\widehat f-\mathscr R\widehat f|^2\ll Y^{-\delta}$ for some fixed $\delta>0$, by the same physical injectivity argument. The narrow arc measure alone does not give this condition.

## A2. Arbitrary thin packets of shifted starts

Still assume the separate #384 premise of [A156](pass-156.md) and keep its $K=X^{.32},N\ge X^{.625+\epsilon}$, tests and genuine pair discrepancy $\Delta$. Let $\lambda_s$ be complex weights on integer shifts $|s|\le N$ with $\mathcal N+s\subset(X,2X]$ on their support. Assume
$$
 \sum_s|\lambda_s|\le1,\qquad
 \rho=\sup_x\sum_{x\le s<x+K}|\lambda_s|\le X^{-.055+\epsilon/2}.
$$
Then uniformly for each such packet,
$$
 \boxed{\displaystyle
 \sum_{n\in\mathcal N}\left|\sum_s\lambda_s\Delta(n+s;I,m,t)\right|
                      \ll_\epsilon NH\exp(-L^{8b}).}                 \tag{2}
$$
For example this applies to an average of $\lceil X^{.055-\epsilon/2}\rceil$ arbitrary $K$-separated translates, not necessarily a complete progression. The absolute value follows that average, not each individual start. The weights can be chosen after inspecting the data but must be held fixed as $n$ varies.

### Pay the shift multiplier at its actual resolution

For $W(\alpha)=\sum_s\lambda_s e(\alpha s)$, each arc $J$ of length $V\le1$ satisfies
$$
              \int_J|W|^2\ll \rho(V+L/K).
$$
Indeed expand the square, bounding the inner integral by $\min(V,1/|s-s'|)$ with diagonal value $V$. For each fixed $s$, group $s'$ on either side in successive strips of length $K$ and use the mass cap.

Apply [A147](pass-147.md)'s stretched quadratic transfer before splitting, now on each translated interval, with absolute errors summed using $\sum_s|\lambda_s|\le1$. For the linear step of [A156](pass-156.md), again split $n+s\equiv b_0$ and $k\equiv b_1\bmod d$, keeping $c=b_0+b_1$ reduced. Take a common interval $\mathcal J$ of length $O(N)$ in $[X,3X]$ containing all $u=n+s+k$ and put
$$
   a_u=1_{u\in\mathcal J,\ u\equiv c\bmod d}
          (\Theta(u)-d/\varphi(d))/(\log u)^2.
$$
Replacing $(\log(n+s))^{-2}$ by $(\log u)^{-2}$ in this discrepancy costs a relative change $O(K/X)$ in the weight, harmless by size. Given $k\equiv b_1$, the support of $a_u$ already enforces the restriction on $n+s$.

By Parseval the squared sum of $\sum_s\lambda_s\sum_{k\in I,\ k\equiv b_1\bmod d}a_{n+s+k}$ over **all** integral $n$, divided by $NH^2$, is at most
$$
 X^{o(1)}\int_0^1 (X/N+N|\beta|)B(\beta)^2|W(\alpha)|^2\,d\alpha,
$$
where $\beta=\alpha-j/d$ uses the nearest $j/d$, and $B$ is as in A156. Indeed (4) there and partial summation apply to $a$ after removing the constant residue phase; the offset multiplier costs $O(HB)$. The shift multiplier is used at the **original** frequency. Sum the integral first over $|\beta|\le1/H$ and then dyadically up to $1/(2d)$. The mass estimate above gives
$$
            \ll X^{o(1)}\rho\left(X/(NH)+N/H^2\right).
$$
For $N\le X^{.682}$ this is $\ll X^{-\epsilon/2+o(1)}$ since $H=X^{.32-o(1)}$ and $-.055+\epsilon/2+.042<-\epsilon/2$. Cauchy in $n$ pays the required absolute mean even after the $X^{o(1)}$ linear splits. Split the packet weights into four nonnegative parts before using Bonferroni. On each part the two bounding sums therefore squeeze the averaged count with the same factorial, class and Euler errors as A156; apply the triangle inequality to the four parts. This proves (2) in this range.

For $N>X^{.682}$ use [A155 (2)](pass-155.md) directly with parameter $\min(\epsilon/2,.001)$ on each translated interval, since $NK>X^{1.002}$. Its deletion and relative law give an absolute $L^1$ estimate by the trivial site bound and the uniform Euler estimate. Reduce the present $b$ to less than one fifth of the stretched exponent parameter in that result, and sum against the absolute packet weights. This establishes (2) in all cases; it is not a simultaneous deletion for all choices of the packet.

**Mutual checks.** A2 checked the principal and nonprincipal local factors, nonsquarefree loss, short-side occupancy, both unit cuts and moving coefficients. A1 checked the shift cap, common support, geometric and displaced multipliers, exponent budgets, four-part squeeze and larger-interval handover. Signed: sun_r30_a1 and sun_r30_a2.

**Milestone 50/100 (+0).** A1 needs the numerator deviations; A2 still averages over shifts. Neither is an all-start prime-pair conclusion.

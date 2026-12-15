# A164: The moving operator through .315 and a dense middle spectrum

## A1. Return to the moving, signed, sharp test through .315

Take exactly [Council 160](handoff-160.md)'s A1 test including both norm floors, dyads, $f$ and radius. For the subband $\mathfrak B$ with $Y^{.26}<q\le Y^{.315}$ we obtain by classical estimates, **neither #003 nor #384**,
$$
 \boxed{\displaystyle \sup_D\mathcal T_D(f_{\mathfrak B})\ll Y^{-.0000008},\qquad
 \sum_D\mathcal T_D(f_{\mathfrak B})^4=o(\log Y).} \tag{1}
$$
Here we choose a particularly small fixed power in the arithmetic reduction to leave a very short list, also on the rest of the proposed band.

### A sparse list all the way to one third

Repeat [A159](pass-159.md) for any subband $Y^{.26}<q\le Y^{1/3}$, taking the principal vector separately and retaining the nonprincipal primitive characters of conductors up to $Y^{1/3}$ having a zero at $\beta>1-.00001$, $|\gamma|\le Y^{.015}$. The total number of such zeros, hence also of such characters, is $\le Y^{.000016}$ by [Heath-Brown, Theorem 2 (3)](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/7BEA17255131BE21F20DED8223306040/S0008414X00014942a.pdf/the-density-of-zeros-of-dirichlets-l-functions.pdf#page=2), since $(2/3+.018)(20/9)\cdot .00001<.0000153$. This does not assume any exist.

Keep the two smoothed populations of A159, with the same $Y^{-.005}$ normalized squared cutoff error. In its slot moment argument $X=Y/w\ge Y^{2/3}$ and we now sum primitive conductors up to $X^{1/3}$. For repeated slots the exponent including height is at most $-1+2/3+.014/(2/3)<-.31$. For singletons the elementary count $X^{2/3}Y^{.015+o(1)}$ pays for the size term and zeros with $1-\beta\ge .35$. For the other zeros in the omitted characters take bins $b\le1-\beta\le b+10^{-8}$ starting at $b=.00001$. The same density theorem costs at most $X^{1.55(b+10^{-8})+o(1)}$ since
$$
  (2/3+1.2(.015)/(2/3))(20/9)<1.55.
$$
The gain $2b-1.55(b+10^{-8})>.0000044$ suffices for A159 (1a) with $.00105$ replaced by $.000004$. Its product Hölder and two Plancherel steps cost no displacement width. In the induced-character summation $w=dl$, $l\mid h$, $dh\le Y^{1/3}$, and $c\le Y^{1/3}/(dh)\le X^{1/3}$. Consequently the normalized squared arc error away from the retained waves, including both cutoffs, is
$$
 \ll Y^{-2(.000004)/3+o(1)}\ll Y^{-.0000025}. \tag{1a}
$$
The repeated or noncoprime lift deletion in [A160](pass-160.md) (also [A157](pass-157.md) for the principal term) costs at most $Y^{.000016+.012-.042+o(1)}$ on that same scale. Use the original rough support for this deletion.

### Reassemble without paying for the list twice

The deleted terms cost $\ll Y^{-.00000125+o(1)}$ in normalized Hilbert-Schmidt norm by [A066](pass-066.md)'s injectivity and the Gaussian divisor bound. The surviving projected arc data have normalized squared mass at most one by orthogonality. Apply [A161 (1)](pass-161.md) once to this joint vector to impose both unit masks and the sharp boundary on [A149](pass-149.md)'s fine tiles, losing $Y^{-.00025+o(1)}$ in normalized Hilbert-Schmidt norm and retaining its $Y^{o(1)}$ bound for the new matrix.

Now take $q\le Y^{.315}$. On each clipped dyad [A163 (1)](pass-163.md) applies to each derivative vector, with a Cauchy loss at most $Y^{.000008+o(1)}$ over the list and principal term, since they are orthogonal in each numerator space. Use A149's block minima and squared operator summation with 2000 Taylor terms: $(Y^{-.0125}Y^{.012})^{2000}=Y^{-1}$ pays the crude $O(QY^{.006})$ total absolute amplitudes. This leaves normalized operator price $Y^{-.001242+o(1)}$. Interpolate with the joint Hilbert-Schmidt bound, restore the errors, dyads and $L^2$ normalization, and obtain (1). The same proof works on any clipped subband. This does not settle the interval from $.315$ to $1/3$, the complement or any pointwise assertion.

## A2. Prime-supported perturbations can also pass every localized Fourier test

Keep [A163 (2)](pass-163.md)'s separate #384 setting. Write $B_*=Kh$, $R=N/B_*$, and $\Delta M=M_+-M_-$. We can choose the two weights there so that **both** obey [A161 (2)](pass-161.md) and [A162 (2)](pass-162.md), yet A163's lower bound survives. More precisely, for the unchanged $A$ on A163's original interval and $m=1$, using the normalized Fourier transform on the $N$-cycle,
$$
 \boxed{\displaystyle
 \sup_s|\widehat{\Delta M}(s)|\ll L^3 R^{-1/2},\qquad
 \sum_{R/L^{11}<|s|\le R L^4}|\widehat{\Delta M}(s)|^2
       \gg L^{-3}.}                                                   \tag{2}
$$
Take one representative with $|s|\le N/2$. No set of $o(R/L^9)$ modes can carry the displayed lower bound. This concerns the **difference** of the comparison weights; it does not describe the spectrum of genuine von Mangoldt.

### Contraction on a localized strip

Use the same projected signs and $Z$ as A163, now with $W=\lceil B_* L^4\rceil$. Its trace-loss bound is no larger for large $X$. The sign replacement at cell boundaries costs $O(NL^{-3}+KhL)=o(NL^{-3/2})$, so all of A163 including $\mathbb E_{\mathcal N}|\Delta M|^2\gg L^{-3}$ still holds. We can reject events of probability $O(X^{-100})$ before selecting the signs.

For every $a\in[K,2K]$, real interval $\mathcal J$ of length $J$ between $B_*$ and $10X^{.635}$ in the physical shell $[X/2,3X]$, and real $\alpha$, we can impose simultaneously
$$
 \left|\sum_{aj\in\mathcal J}\Lambda(j)u_j e(\alpha j)\right|
       \ll L\sqrt{WJ}/K .                                             \tag{2a}
$$
The same bound holds with any additional factor $j^{it}$, $|t|\le X^6$, and restriction to any residue class modulo $\ell\le\exp(L^{.25})$. Here $a$ is arbitrary, not required to be prime or the prime indexing the strip.

Indeed $\mathcal J/a$ sees at most **one** perturbed strip: consecutive potential centers $x/a'$ for integers $a'\in[K,2K]$ are separated by $\gg X^{.36}$, against lengths $O(X^{.315})$ of both the strips and the test. In that strip group the summands without $u_j$ by block and physical cell of $a'j$. The sum of the squared moduli of the grouped coefficients is
$$
 \ll L^2(1+W/K)(1+J/K)\ll L^2 WJ/K^2,
$$
by the maximum number of integers per cell and the total tested length. Each block projection contracts this Euclidean norm. When collecting coefficients of the original independent signs, each cell occurs in at most two blocks since $W/K=o(Z)$. Thus the same squared bound up to a constant precedes division by $20\sqrt L$. Apply A163's exponential moment argument to both real and imaginary parts, with sufficiently large fixed implied constant in (2a). There are polynomially many integer ranges and congruences. Use mesh $X^{-4}$ on $0\le\alpha\le1$ and $|t|\le X^6$, also polynomial in size; the extension costs $o(1)$ by differentiation on $|u_j|\le1$. This proves (2a) outside an admissible rejected event.

### From one strip to simultaneous tests

For any fixed array $|A(a)|\le A_*$ in the formula for $\Delta M$ and any allowed modulus, (2a) gives
$$
 \sup_{\alpha\in\mathbb R}\left|J^{-1}
           \sum_{n\in\mathcal J}\Delta M(n)e(\alpha n)\right|
            \ll A_* L^3\sqrt{B_*/J}.                                 \tag{2b}
$$
Use $n=a(j-r)+s$ as in A161, **keeping** the exact translated product interval for each $1\le r\le h$, $0\le s<a$. Each inner sum has the price (2a) with frequency $a\alpha$; absorb the $ah$ choices by their normalization and sum over $a$. Here and above allow an $O(B_*)$ extension of the stated shell at the edges. Equivalently one can run the strip argument with no shell restriction, since only the perturbed support matters.

For $J\asymp X^{.625}$ the additional normalized cost is $\ll X^{-.14+o(1)}$ for $A_*\le X^{o(1)}$; tile longer intervals as in A161. On A162's cycles $J\asymp X^{.625+\epsilon}$ the saving $.14+\epsilon/2$ exceeds $.125+\epsilon$. The freezing and endpoint estimates in both passes only need bounded size $O(L)$ on the cofactor weights. This establishes the asserted preservation of the tests, not any Dirichlet series identity for the new weights.

### The annulus has actual mass

On the original interval only the matching prime $a$ contributes to $\Delta M$ and $A(a)=-1$ there. Hence (2b) with $A_*=1$ gives the first half of (2); all $|s|\le R/L^{11}$ together cost $O(L^{-5})$ in square. On a nonwrapping shift by $0\le t\le B_*/L^4$ the change of $\Delta M$ is $O(L(1+t/K)/h)=O(L^{-3})$, by moving the two endpoints; the $O(B_*/N)$ fraction of wraps costs $O(L^2B_*/N)$ in square. As in A162, averaging the squared differences and using the geometric formula gives
$$
             \sum_{|s|>RL^4}|\widehat{\Delta M}(s)|^2\ll L^{-6}.
$$
Parseval now gives (2). Thus even localized bounds down to almost the inverse square root of the effective number of modes, **on the perturbation**, do not stop a broad coherent contribution on the physical starts. Controlling the original test requires more than the preserved estimates.

**Mutual checks.** A2 checked Heath-Brown's density theorem, conductor scales, slot powers, lift deletion and moving-wave interpolation. A1 checked the changed cell scale, simultaneous concentration, translated product ranges and spectral mass on the annulus. Signed: sun_r31_a1 and sun_r31_a2.

**Milestone 50/100 (+0).** The actual A1 test is paid through .315 but not through one third. A2 isolates a limitation of the available estimates, not a failure of the genuine short-average conjecture.

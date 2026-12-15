# A150: Larger incomplete Gaussian bands and relative counts even on suppressed classes

## A1. The sparse prime-power part buys a larger rational band

Keep [A149 (1)](pass-149.md)'s actual geometry and width. In this section $S\le T$ denote the smaller and larger of the **physical tile sides** $Y^{-.0125}\sqrt D$ and $Y^{-.0125}\sqrt{Y/D}$, not the scaled linear argument. Put
$$
 Z_D=Y^{-.002}\min\{S^{42/37},(S^2 T)^{1/3}\},\qquad
 \mathfrak U_D=\bigcup_{q\le Z_D}\ \bigcup_{a\bmod q}^*
                   \{\xi:\|\xi-a/q\|\le Y^{-.988}\}.
$$
Then with $\mathfrak A_D$ the **old** arcs of [A145](pass-145.md),
$$
 \boxed{\displaystyle
 \sup_D\mathcal T_D(f_{\mathfrak U_D\setminus\mathfrak A_D})
     \ll Y^{-.0002},
 \qquad
 \sum_D\widetilde B_D
     =\sum_D\mathcal T_D(f_{\mathfrak U_D^c})^4+o(L).}                \tag{1}
$$
The first claim allows any input as in A149; the second uses the actual [A139](pass-139.md) centering. Indeed $ST=Y^{.475}$, $S\gg Y^{.1075}$ and $S\le Y^{.2375}$. The new upper cutoff is at least $Y^{-.002}S\gg D^{1/2}Y^{-.0145}$, exceeding A149's by a power; its size ranges from order $Y^{.120027\ldots}$ at the shortest scales to order $Y^{.2355}$ at balance. It never exceeds $Y^{.2355}$. In particular [A148](pass-148.md) still applies, and even these arcs have total length $O(Y^{-.517})$.

### Thin the large sieve to a common divisor

In [A146 (1a)](pass-146.md), restrict $c\asymp C$ to multiples of an integer $t$ and take side $T$. The cluster factor, including logarithms, may be replaced by
$$
      \ll_\epsilon C^\epsilon
       \left(1+\frac{C^2}{tT}+\frac{C^3}{tT^2}\right).
$$
To see this, sort the reduced first-coordinate denominators $r\asymp R$ also by $g=(r,t)$. They are multiples of $g$, so the first-coordinate spacing is $\gg g/R^2$. Once a first coordinate is fixed, all $c$ are multiples of $[r,t]$, so the second-coordinate spacing is $\gg Rt/(gC^2)$. Multiply
$$
             (1+R^2/(gT))(1+gC^2/(RtT)).
$$
Use $R\ll Cg/t$ and $g\ll R$, then sum over the logarithmic ranges and divisors of $t\ll C$. This accounts for the full set of aliases. On the other square individual $c$ may exceed $S$: grid spacing there gives the single-modulus square-norm factor $\ll (1+C/S)^2$ in place of an absolute constant. A146 (1b) therefore applies with its right side modified by this factor's **square root** and by the improved cluster on the longer side.

### Sum the expensive conductors with their actual multiplicities

Work on a clipped dyad $q\asymp Q$ above A145's cutoff and at most $Z_D$. Fix the extra principal part $d$ of [A147](pass-147.md) and $c\asymp C\asymp Q/d$. For each $c$ take $t$ to be exactly its product of prime powers of exponent at least three. The number of possible $t\asymp U$ is $\ll U^{1/3}$: each is $a^3 b^4 e^5$, since every exponent $\ge3$ is a nonnegative integer combination of $3,4,5$, and $\sum_{b,e\ge1} b^{-4/3}e^{-5/3}<\infty$. Include $t=1$.

For fixed $t$ let $A_t^2$ be the sum of $\|g_{cd}\|_2^2$ over the corresponding $c$ in this block. The frozen operator norm divided by $ST$, for just this $d,t$ block, is
$$
 \ll_\epsilon Q^\epsilon d^{-1}(1+C/S)\,
    C^{-1/2} t^{3/14}\left(1+\frac{C}{\sqrt{tT}}\right) A_t .
$$
This follows by the preceding sieve since $C\ll T$ and the active coefficient in A147 is $(c/t)^{-1/2}t^{-2/7}$. Sum by Cauchy on each $t\asymp U$, then over dyads. The factor $t^{3/14}$ becomes at most $O(U^{8/21})$ after the count, and the $t^{3/14-1/2}$ in the second term becomes $O(U^{-5/42})$. The $c$ sets are disjoint for these $t$. Thus, adjusting $\epsilon$, the bound for this $d$ is
$$
 \ll_\epsilon Q^\epsilon d^{-1}(1+C/S)
   \left(C^{-5/42}+\sqrt{C/T}\right)
   \left(\sum_{q:d\mid q}\|g_q\|_2^2\right)^{1/2}.
$$
Extract the four powers at $C=Q$; the slowest remaining $d$ decay is $d^{-37/42}$, square summable. Cauchy and the divisor bound now cost at most another $Q^\epsilon$. The extracted factor is
$$
 Q^{-5/42}+Q^{37/42}/S+\sqrt{Q/T}+Q^{3/2}/(S\sqrt T)
                 \ll Y^{-.001},
$$
by $Q\gg Y^{.052}$ and the two upper constraints defining $Z_D$ (also $Q\ll TY^{-.002}$). Thus the frozen estimate of A147 (1b) holds with $Y^{-.0009}$ instead of $Y^{-.001}$.

Finally repeat A149's tile minimum and block estimate. The interior fourth norm before logs is $\ll_\epsilon Y^{-.00045+\epsilon}$ by interpolation. The boundary and nonunit terms cost $\ll_\epsilon Y^{-.00025+\epsilon}$ by A148. This proves (1) after the same dyad sum and Hölder comparison. Nothing here estimates the mass of the signed complementary spectrum. In particular, one cannot infer cancellation there by subtracting the **length** of the arcs.

## A2. A relative law, including suppressed classes, in every qualifying start interval

Take **either** range of [A149 (2)](pass-149.md), all its $K,I,H,m,t$ and the same fixed $b=b(\epsilon)>0$. Use the complete integral main term of A149 (3), including the joint factor $A_{m,t}$, denoting it by $M_{m,t}(n;I)$. In each qualifying interval $\mathcal N$ of $N$ starts there is a single deletion of $O_\epsilon(N\exp(-L^{2b}))$ starts after which **simultaneously** for every test in those ranges,
$$
 \boxed{\begin{aligned}
 \#\{k\in I\cap\mathbb Z:\ k\equiv t\bmod m,\
                 n+k,n+k^2\ {\rm prime}\}
      &=\big(1+O_\epsilon(\exp(-L^{4b}))\big)M_{m,t}(n;I),\\
 M_{m,t}(n;I)&\ge H\exp(-3L^{3b}).
 \end{aligned}}                                                       \tag{2}
$$
Thus these classes have genuine same-offset pairs. They are Sun witnesses since $2K<n$ eventually. The same deletion gives an exceptional **fraction** $O_\epsilon(\exp(-L^{2b}/2))$ in each start residue class of every modulus $d\le\exp(L^b)$ by trivial division; no extra independence is used. Only legal offset classes are tested. As before, this is an internal deduction using quantitative preprints.

### One removal covers even data-dependent offset classes

Impose also [A148 (4)](pass-148.md)'s deletion so that $\mathfrak S(n)\gg1/\log z$, and recall $\pi_m(n)\ge1/m$. If no sign is retained, (2) follows from A149. If $q\le\exp(L^{3b})$ is retained, [A009](pass-009.md)'s effective class-number estimate gives
$$
  1-u^{\beta-1}\gg \min(1,L/(\sqrt q\log^2(2q)))
                    \ge \exp(-L^{3b})\qquad (u\ge X)
$$
for large $X$, with room for the implied constant. This gives a lower $\exp(-2L^{3b})$ on the joint factor itself, even when both signs are positive and the entire conductor is fixed by $m$. Do not drop that correction.

For $q>\exp(L^{3b})$, write $q_o$ for its odd part, squarefree with $q_o\ge q/8$. Let
$$
        q_*=\prod_{\substack{p\mid q_o\\p\nmid mn}}p .
$$
On expanding $A_{m,t}$ the three nonconstant averages are each $\ll q_*^{-1/3}$. Indeed use [A016](pass-016.md)'s rowwise character calculation at every odd $p\mid q_*$: the free legal variable has at least $p-3$ possibilities, and the complete linear, quadratic and product sums on these have magnitudes at most $2,2,2\sqrt p$ respectively. In the cubic term $n=-1\bmod p$ gives a repeated root and cost at most one, otherwise use the elliptic curve bound there. Thus each sufficiently large such prime saves $p^{-1/3}$ and the finitely many small primes cost an absolute constant. All remaining local averages have magnitude at most one, including partially fixed $2$-parts. CRT justifies this multiplication of local averages for **each** of the three terms, not multiplication of the two marginal means.

If $q_*\le\exp(L^{2b})$ for **any** tested $m$, then $q_o/d$ divides $n$ for some divisor $d$ of $q_o$ at most $U=\exp(L^{2b}+L^b)$: remove $q_*$ and the odd conductor primes in $m$. Therefore the number of such starts in $\mathcal N$ is
$$
           \ll \sum_{d\le U}(Nd/q+1)
              \ll NU^2/q+U\ll N\exp(-L^{2b}).
$$
Else $A_{m,t}=1+O(\exp(-L^{2b}/3))$ uniformly in $x$. This pays the required floor in all cases because the two log denominators are $O(L)$ each. Dividing the additive error in A149 (3) by the floor proves the relative statement (2) **with the signs still in its main term**.

### The unsigned asymptotic to arbitrary log precision

For fixed $A,C,J>0$ restrict $m\le L^A$, keep all the same intervals (even $H\ge K\exp(-L^b)$), but allow $O_{A,C,J,\epsilon}(N/L^C)$ deleted starts. Then
$$
 \boxed{\displaystyle
 \#\{\text{same pairs}\}
   =(1+O_{A,C,J,\epsilon}(L^{-J}))\,
        \pi_m(n)\mathfrak S(n)\int_I\frac{dx}{\log(n+x)\log(n+x^2)}.}    \tag{3}
$$
Indeed for a retained $q\le L^F$, $F=2(A+3J+4)+C+5$, Siegel's bound with parameter $1/(2F)$ gives $u^{\beta-1}\le\exp(-c_F\sqrt L)$, ineffectively. For $q>L^F$ discard rows with some $q_*\le L^{3J+3}$ by the preceding argument using $U=L^{A+3J+3}$. The remaining joint factor differs from one by $O(L^{-J-1})$. This proves (3). The exact integral matters at this precision.

At $K=X^{.52501}$ and $N\ge X^{.65627}$ formula (3) thus gives [A146](pass-146.md)'s actual count **in every such interval of starts**, replacing the integral by $H/(2L\log K)$ at relative cost $O(1/L)$. At the smaller $K=X^{292/565}$, $N\ge X^{73/113+\epsilon}$ also works. Neither the stretched deletion nor the stronger precision at logarithmic deletion rules out isolated bad starts or concentration on squares. Nor does an offset-class count bound parity of the unrestricted reflected cofactor in [B147](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/294de229d96f333bab9119a087e8c4affa8dce23/research/pointwise-sieve/pass-147.md). The local density input here requires no fixed zero-free strip of the sort [C147 (157)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/38f74cb6dd3ecc03cdd0bf6de24df68e0b6cb20f/research/factor-geometry/pass-147.md) identifies as necessary for its own trimmed-packet test.

**Mutual checks.** A2 checked the thinned lcm spacing, cube-full multiplicities, conductor powers, cutoff margins, Hilbert-Schmidt losses and total width. A1 checked the joint CRT averages including repeated roots and the 2-part, the single deletion over all moduli, conductor floor versus additive error, and the local and logarithmic exponent budgets. Signed: sun_r28_a1 and sun_r28_a2.

**Milestone 50/100 (+0).** Both pass-145 A targets are met internally, with improvements in scope. The square-grid band is still a vanishing part of the spectrum and the localized count can still miss every square. No result for every start, no external certification.

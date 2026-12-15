# C174: Exceptional quadratic phases and a four-corner test without free signs

**55/100 (+0) on the every-start prime-pair target.** Both arguments are classical. C1 bounds the exceptional set of phases with the actual prime columns but does not show it is empty. C2 gives a physical correlation test on separated inputs for the original sharp-window diagnostic, not a bound on its remaining signed sum.

## C1. With actual primes, only very few common quadratic phases can fail

Classically use [C171 (205)](pass-171.md)'s exact $T_d$, with **prime** columns, full $\mathcal D$ and twisted presieve. Write $n=n_0+u$, $0\le u<N$. For a fixed piece put
$$
 \mathcal E=\left\{x=(\alpha,\theta+2n_0\alpha)\bmod1:
 \sum_d3^{\omega(d)}|T_d(\alpha,\theta)-T_1(\alpha,\theta)/d|>
                  MN e^{-.2K}\right\}.
$$
Then with Haar probability denoted by $|\cdot|$,
$$
 \boxed{\displaystyle
 |\mathcal E|\le N^{-3}\exp((3.10+o(1))K),\qquad
 |\operatorname{proj}_\alpha\mathcal E|\le N^{-2}\exp((2.20+o(1))K).}  \tag{211}
$$
The projection allows **every** linear frequency on each retained $\alpha$. This is not the required supremum: a single exceptional phase would still matter.

Put $R=e^{.9K}$. Define $\mathcal B$ by the union, for integers $1\le r\le R$, $a,c\bmod r$, of boxes
$$
                  \|x_1-a/r\|\le 2R/(rN^2),\qquad
                  \|x_2-c/r\|\le 20R/(rN).
$$
Off $\mathcal B$ the unweighted sum of $\chi_x(u)=e(x_1 u^2+x_2u)$ is $\ll N L^{1/2}/\sqrt R$, $L=\log X$. Indeed take Dirichlet's reduced $a/r$ with $r\le\lfloor N^2/R\rfloor$ and error $\le1/(r\lfloor N^2/R\rfloor)$. If $r>R$, one differencing bounds the square by
$$
 N+2\sum_{h=1}^{N-1}\min(N,1/\|2h x_1\|)
                    \ll L (N/r+1)(N+r).
$$
In blocks of length $\lfloor r/8\rfloor$ the frequencies are separated by $\gg1/r$, by the approximation.

Otherwise expand $e(a u^2/r)$ into linear phases with each coefficient $\le\sqrt{2/r}$ by squaring the Gauss sum and differencing. For $\beta=x_1-a/r$ the perturbation $2\beta u$ has size at most $4R/(rN)$. The nearest frequency $x_2+i/r$ therefore contributes $O(N\sqrt r/R)$ by the first derivative bound, the others $O(\sqrt r\log(2r))$ together by spacing. The derivative bound follows by summing differences of consecutive exponentials with their geometric denominator: its reciprocal has size and total variation $O(1/\eta)$ for monotone increments at distance $\ge\eta$ from the integers inside one unit interval.

Choose $J$ points $x_j$ in $\mathcal E$ with all pair differences outside $\mathcal B$. On $(n,P,d,\pm)$ with **integer** columns give the two signs weights $3^{\omega(d)}1_{d\mid Q}$ and $3^{\omega(d)}/d$ respectively. Total mass is $\ll MN L^3$ by [C173 (209)](pass-173.md) without presieve at zero. For each $j$ take a vector with entries $\pm z_{dj}\chi_{x_j}(u)$ and choose $|z_{dj}|=1$ to align the centered discrepancies, absorbing the constant phases. Against $1_{P\ {\rm prime}}1_{(Q,W)=1}$ its weighted sum thus exceeds $MN e^{-.2K}$.

For $j\ne l$ the weighted inner product is $\ll MN e^{-.43K}$: apply (209) without presieve at the difference with $\lambda=0$, then bound both $1/d$ contributions by the preceding unweighted estimate times $O(ML^3)$. Cauchy on the sum of the vectors gives
$$
 J^2 e^{-.4K}\ll L^3(JL^3+J^2 e^{-.43K}),
$$
hence $J\ll L^6 e^{.4K}$. By maximal selection $\mathcal E$ is covered by that many translates of $\mathcal B$. Its area before translation is $\ll R^3/N^3$ and its first projection has length $\ll R^2/N^2$ by adding the boxes, proving (211). The translates are not required to be rationally centered.

## C2. Remove both arbitrary weight lists on the physical remainder

Use [Council 170](handoff-170.md)'s prime band and original sharp $V$ at a fixed start. This is a different reduction from the transformed tests (208) and (210). Classically [C170 (204a)](pass-170.md)'s high-modulus argument pays the part where $uvw$ has a divisor in $[X^{.482},X^{.518}]$, even with arbitrary phases on the primes. On the remaining part put
$$
 v_s=1_{\nexists d\mid s:\ X^{.482}\le d\le X^{.518}}
     \sum_{uvw=s}g_1(u/U)g_2(v/T)g_3(w/Z),\quad J=M/C,\quad
 A_{cp}=\frac pJ\sum_{cs-n\in V}v_s h_p(n,cs).
$$
Then $J\gg X^{.422}$ and $|A_{cp}|\le X^{o(1)}$: use the divisor bound and sum the absolute centered factor over periods, with the entry zero if $p\mid c$. Use measures $\mu(c)=1/C$ on the cofactor dyad and $\nu(p)=1/p$ on the prime band, both of bounded total mass. Write $\int$ for summation with the indicated measures, independent in each label. The normalized remaining target is the norm
$$
 B=\sup_{|a_c|,|z_p|\le1}\left|\int a_c z_p A_{cp}\,d\mu(c)d\nu(p)\right|,
$$
since $CJ=M$. No restriction on the signs is needed.

Consider the **unweighted-by-phases** rectangle
$$
 F=\int A_{cp}\overline{A_{cp'}A_{c'p}}A_{c'p'}
       \,d\mu(c)d\mu(c')d\nu(p)d\nu(p').
$$
It is nonnegative by summing in the primes first. We have
$$
 B^4\ll F\le X^{o(1)} B .
$$
Indeed apply Cauchy twice for the first inequality. For the second, fix $c',p'$ and use the other two adjacent entries to test $A_{cp}$, dividing by their subpower bounds before applying $B$.

### Only distant, arithmetically separated rectangles are needed

Expand the four entries, naming the positive integer in each corner $s_i$ and its cofactor and prime $c_i,p_i$. Define $F_*$ by keeping just terms satisfying all the following, with $H=X^{.001}$:

* $p\ne p'$, $(cc',pp')=1$, $|c-c'|\ge C/H$, $(c,c')\le H$.
* Within each cofactor the two $s$ values differ by at least $J/H$; every pair among the four satisfies $(s_i,s_j)\le H$.
* For each corner let $q_i$ be the other prime. Require $q_i\nmid c_i s_i$ and $q_i\nmid n+(c_i s_i-n)^2$.

Then
$$
 \boxed{\displaystyle B^4\ll |F_*|+X^{-.001+o(1)},\qquad
          |F_*|\le X^{o(1)}B+X^{-.001+o(1)}.} \tag{212}
$$
In particular a bound $|F_*|\ll X^{-.0004}$ uniformly in the start would suffice for the assigned test. This leaves a specific signed sum with no adjustable coefficients $a_c,z_p$.

To check the deletion, the total absolute weight at a corner for fixed labels is $X^{o(1)}$, as for $A_{cp}$. Equal primes cost $O(X^{-.029})$ in measure by summing $1/p^2$. Nonunit cofactors already give a zero corner. Close cofactors have measure $O(1/H)$; for shared divisor $d>H$ sum $O(1/d^2)$ over $H<d\ll C$. For the remaining cofactors their $s$ intervals are disjoint: the centers differ by $\gg X/(CH)\gg J$. For a fixed corner, any subinterval of length $Y$ costs $\ll X^{o(1)}(Y+p_i)/J$ by periods, so deleting either short difference costs $X^{-.001+o(1)}$.

At the same corner a prescribed class modulo $d$ coprime to $p_i$ costs
$$
 \ll X^{o(1)}(1/d+p_i/J)
$$
by the identical count in that progression. This pays both wrong-prime conditions, each using at most two classes. For a shared divisor $d>H$ between two $s$ values, fix the first value and sum over its divisor-many choices for $d$. The second corner obeys this progression bound if its own prime does not divide $d$; otherwise the whole progression gives zero by unit support of that corner. This proves (212) by absolute estimates on the deleted terms. No cancellation in $F_*$ itself is claimed, and the dual divisor filter must not be imposed on this physical sum.

**Mutual checks.** C2 checked C1's quadratic and linear estimates, lifted positive measure, Gram bound, packing and projection. C1 checked C2's physical filter, normalizations, rectangle inequalities, progression costs and deleted configurations. Internal only. Signed: sun_r33_c1 and sun_r33_c2.

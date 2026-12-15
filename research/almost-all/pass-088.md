# A088: Marginal parity in the square box and a conditional sign test

## A1. Actual marginal Möbius cancellation and an odd-only pair test

Return to the **physical** [A084](pass-084.md) square box, with its exact positive weight on retained offsets denoted $dM$. Write $i=\Omega(P),j=\Omega(Q)$ and $u=1/J_P,v=1/J_Q$. The two marginal signs cancel:
$$
 \int \mu(P)\,dM=o(1),\qquad \int \mu(Q)\,dM=o(1).                  \tag{1}
$$
There is no conditional assertion on rows or on the opposite sign.

### Transfer beyond fixed factor counts

Compare either coordinate with its [A087](pass-087.md) single-integer measure $F_i^2\,d\nu_i/J_i$ (subscripts here mean the side). For each fixed $\epsilon>0$ the two agree to $o(1)$ on any prescribed factor count with all exponents at least $\epsilon$. Primes and semiprimes are A084. For three or more linear factors use [A085](pass-085.md)'s direct transfer with the least slot split off, between $\epsilon$ and $1/3+o(1)$. For three or more norm factors use the underlying completed fixed-bin distribution of [A076](pass-076.md) at level $.33332$ before the upper sieve, just as for A084's semiprime norm: the large-slot saving is still $1/3-.33332>0$ and the grouped large-conductor estimate has strict slack. On the fixed bins one can bracket the actual prime slots by inner and outer smooth cutoffs; the opposite square is nonnegative and the simplex boundary is null. The response on the shaped side is a finite continuous inclusion-exclusion sum as in A085, so fixed-bin refinement suffices. Ordered prime slots give the same unordered simplex masses as A087, with repeats negligible. The number of factors allowed at this fixed floor is bounded.

For completeness, the tiny-slot leakage is $O(\epsilon)+o(1)$ on **both** measures. Take $\epsilon<10^{-5}$ so a single prime tag on either side still fits [A067](pass-067.md)'s mixed levels. Majorize the excluded mass by inserting $\sum_{w<p\le Y^\epsilon}1_{p\mid n}$ on that side. In [A069](pass-069.md)'s independent law condition on a marked $p$, put $\xi=\log_Y(p)/t$, and set $x_d=\log_Y(d)/t$. In the affine root, terms for $d,pd$ with $p\nmid d$ have combined coefficient $f(x_d)-f(x_d+\xi)=2b\xi$ if $d\le Y^t/p$; the remaining strip has coefficient $f(x_d)$. By orthogonality and A069's uniform harmonic estimate the conditional second moment divided by the original is
$$
 \ll \xi^2 + \frac{G_i(Y^t)-G_i(Y^t/p)}{G_i(Y^t)}
 \ll \xi+(\log L)^{O(1)}/L .
$$
Here $G_i$ is the harmonic normalizer, not A085's second root. Multiply by $g_{i,p}$ and sum by prime harmonic summation. The extra single tag costs only a divisor factor for the mixed distribution, and [A069](pass-069.md)'s pre-sieve, moment coupling and repeat deletion still apply (the physical tag count is $O(L)$). For the one-integer law use A087's same complete counts at the enlarged levels. This proves the leakage bound. First take $Y$ large, then send $\epsilon$ to zero.

Consequently even bounded functions of the full single-side count transfer (truncate by the fixed floor). In A087's one-coordinate law the Möbius sum against $F_i^2$ is $o(1)$ by the signed divisor estimate in its proof of (1) with level $2t<1$. This proves the actual claim (1).

### A test with no semiprime debit at all

Set $\rho=\int\mu(P)\mu(Q)\,dM$, and let $D$ be the mass on $i,j$ **both odd** with at least one of them $\ge3$, counted just once. Thus $D$ is not restricted to two composites. Squarefreeness and (1) imply
$$
 Z=\frac{1+\rho}{4}-D+o(1),
$$
where $Z$ is the actual prime-pair mass. In particular
$$
 \liminf\rho\ge-.04,\qquad \limsup D\le.2399
 \quad\Longrightarrow\quad\liminf Z\ge.0001.
$$
This avoids every semiprime, including cross terms, by selecting the common odd population rather than deleting semiprimes from cap-two. In the product benchmark $\rho=o(1)$ and $D=1/4-uv+o(1)<.22959+o(1)$; in A087's anti-parity example $\rho\to-1$. Neither required **joint** bound is established. In particular (1) cannot be multiplied to estimate $\rho$.

## A2. Parity after the genuine norm cut: leave just a triple and two centered errors

In **[A086 A2](pass-086.md)'s $.499$ cell**, keep the same $P,Q$, squarefree $.103$-rough linear floor and genuine norm prime. Use either the **original** half-marker $W_y=(1-\ell_y/2)_+$ at $y=.1635$ or, separately, $y=.1375$, where $\ell_y$ counts linear prime factors through $X^y$. Set the marker to zero off the linear floor and squarefreeness. No masses from the two tests will be added.

Write $H_y,T_y$ for the ordinary $J_r$-unit means of the genuine-$Q$ counts with respective weights
$$
 F_y(P)=W_y(P)\mu(P),\qquad B_y(P)=W_y(P)1_{\Omega(P)=3}.
$$
Here $H_y$ includes the prime term with its **negative** sign; $T_y$ is just the triple part of the original $D_{23}$ when $y=.1635$. Let $v_i$ be [A086](pass-086.md)'s linear volumes with the indicated marker, $v_1=1$, and put
$$
 h_y=\sum_i(-1)^i v_i,\quad e_y=H_y-h_y,\quad b_y=T_y-v_3.
$$
The errors can be represented after **both short divisor projections** as detailed below. We obtain two separate sufficient conditions:
$$
\begin{array}{c|c|c|c}
 y&\limsup e_y\ \text{at most}&\limsup b_y\ \text{at most}
       &\text{then }\liminf x\ \text{above}\\ \hline
 .1635&.08&.03&.000269\\
 .1375&.20&.075&.000433
\end{array}
$$
Here $x$ counts genuine prime pairs as in A086. Neither hypothesis is known. These tests do not rely on a large depletion of all composites. **All even orders cancel**, including semiprimes, and the unwanted odd orders above three are paid absolutely. A sign estimate alone would not remove the triples.

### The calculation on the actual population

If $G_y$ is the total marked mass with genuine prime $Q$, then exactly
$$
 x=(G_y-H_y)/2-T_y-\sum_{j\ge5,\ j\ {\rm odd}} D_j(y)
$$
with $D_j(y)$ the corresponding marked $j$-factor mass. The $G_y$ lower $M_y$ is [A084 A2](pass-084.md)'s marker sieve at the new end, with the same $\theta=.3319$. For the final sum use that pass's switched upper
$$
 C_y=(2/.2489)\sum_{j\ge5,\ j\ {\rm odd}}v_j.
$$
The floor is unchanged and a least slot now has exponent at most $1/5+o(1)$. This covers only $5$ in the original case and $5,7$ at the shorter end since $.103+7(.1375)>1$. For either end, [A086](pass-086.md)'s individual cap $36.732$ permits ordinary extraction. Hence
$$
 \liminf (x+e_y/2+b_y)\ge M_y/2-h_y/2-v_3-C_y,
$$
whose right side exceeds $.070269$ or $.175433$ respectively. The individual cap again turns either positive conclusion into positive ordinary row density in the fixed rectangle. No statement for every row follows.

### Short projections on the same sample

Use [A066 A2](pass-066.md)'s $Z_P,Z_Q$ at $.0489,.2489$ and let brackets here denote smooth summation in any fixed **legal** lift, divided by [A080 A2](pass-080.md)'s unit $F_m I_\eta/(L^2 N_{PQ}(d))$ for the lifted modulus $d$. For $(U,u)=(F_y,h_y)$ or $(B_y,v_3)$,
$$
 \left\langle(U(P)-uZ_P)(1_{Q\ {\rm prime}}-Z_Q)\right\rangle
       =\langle U(P)1_{Q\ {\rm prime}}\rangle-u+o(1).          \tag{2}
$$
Indeed the three projections of A066 are respectively $u+o(1),1+o(1),1+o(1)$. For the first, include the exact single linear prime via [A057](pass-057.md), semiprimes as in [A065](pass-065.md) and each higher order by the same least-slot split as A086. Use fixed exponent boxes for individual cuts or a distinguished small slot and the complementary large slots, with no change in the bilinear ranges. For the second use A065's norm-prime distribution at the smaller level $.0489$ and A066's derivative evaluation of $b_c$. With a prime indicator rather than a log weight, include $L/\log P$ or $L/\log Q$ in the smooth weight **before** applying the log-saving estimates; derivatives remain bounded on the scaled compact support and the main integrals change by a relative $O(1/L)$. The last projection is unchanged. No replacement with a pointwise relative error inside an absolute divisor sum is needed.

For precision, to get the ordinary errors from (2), use a smooth row cutoff with average one over the row interval, supported in its interior, approaching the flat interval in normalized $L^1$. For $d=W\prod_{p\le R,\ p\nmid W}p$, average the left side **first uniformly over the legal offset lifts** above each fixed row class, then uniformly over those row classes. Within one row class the units are equal and sum to the truncated row unit times the row integral divided by $d$, with factor $\prod_{p>R}\bar f_p$ as in A080. Thus the averaged right side differs from the ordinary error by $o(1)$ in the order $X\to\infty$, $R\to\infty$, then row cutoff approaching flat. Indeed the bounded physical count in true units has absolute value $\le36.732+o(1)$, so [A082](pass-082.md)'s local-product mean tail controls replacing truncated by true units, also for the signed count. We make no rowwise bound on the short sums in (2). This gives a formulation in terms of residual correlations; it does **not** bound them or assume decorrelation.

### Outward replay

Use [A053](pass-053.md) with first line as below and orders $2$ through $7$. The arrays $p,q$ start with order $2$.

~~~python
N,S,t,z,y=100000,10**12,33190,10300,16350
# A053
for y in (16350,13750):
 M=2*N*l[t*N//z]//t-sum(up(N*H[up(N*(t-j),z)],j*(t-j-1))
                         for j in range(z,y))
 p,q=volumes(False),volumes(True)
 h=sum(q[::2])-sum(p[1::2])-S
 C=up(2*N*sum(q[3::2]),24890)
 print(M,h,q[1],C,M//2-up(h,2)-q[1]-C)
# 2494819696238 507669056 1104605853955 72280990728 70269168908
# 3449276346711 195275348 1306482592628 242624454416 175433488637
~~~

**Mutual checks.** A2 checked A1's tagged tiny-slot bound, extension to finitely many prime slots, transfer of the signed marginal and odd-only identity. A1 checked A2's two distinct marker choices, projection normalization, odd deletions and outward replay. Both approve.

**Milestone 50/100 (+0).** Actual single-side parity cancellation in the square box does not control a joint sign. Neither the joint odd-only test there nor the two projected errors under the prime-norm restriction in the other cell are established.

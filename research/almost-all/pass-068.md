# A068: Positive composite tags and two forced prime–triple orientations on failure

## A1. A positive test with at most three and four large tags

For the **same** $m=1$ square-root box as [A067](pass-067.md), write $x=\mathcal N^{-1}\sum_\Box\Theta(P)\Theta(Q)$ in this section only. Set
\[
 z=Y^{1/800},\quad D_P=Y^{.287},\quad D_Q=Y^{.204},\qquad
 W_i(n)=\sum_{\substack{p\mid n\\p>D_i}}\log p .
\]
Use only pairs of **squarefree composites** with no prime below $z$ in either argument. Write $C=\mathcal N^{-1}\sum_{\rm these\ pairs} W_P(P)W_Q(Q)$. There are at most three and four choices of large tag, respectively, though there may be more factors. Put
\[
 A=e^{-\gamma}(1+800\cdot .713),\quad
 B=e^{-\gamma}(1+800\cdot .796),\qquad K=(A-1)(B-1).
\]
Then
\[
 \limsup|x-1-(C-K)|<.00001.                                  \tag{1}
\]
In particular $\liminf C\ge K-.99$ would give $\liminf x>.00998$. This target uses a positive actual composite count, not signs of long Möbius sums. Its precision is demanding: $K\approx114206.62$, so this is less than one unit in a hundred thousand. No such comparison is assumed.

### Exact tag removal before the sieve

On the rough support, before imposing squarefreeness, replace $W_i(n)$ by
\[
 V_i(n)=\log n-\sum_{\substack{z\le p\le D_i\\p\mid n}}\log p .
\]
This is everywhere nonnegative and equals $W_i(n)$ on the rough squarefree support. Rough nonsquarefree points cost $Y^{1-1/800+o(1)}$ even with the tags: use injectivity of $P$ and the norm representation bound for $Q$, summing over squares of primes $\ge z$. Write $R_i$ for no prime below $z$ in the argument $i$. Thus up to $o(1)$
\[
  C=U-U_P-U_Q+x,\qquad
  \mathcal N(U,U_P,U_Q)=\sum_\Box
    (R_PR_Q V_P V_Q,\ \Theta(P)R_Q V_Q,\ \Theta(Q)R_P V_P).
\]
We estimate the three positive terms separately, not by using a signed sieve on their difference.

### A precision sieve with explicit coefficient budget

In $U$ exclude $p\mid PQ$, and in each single-prime term exclude $p$ dividing the other coordinate, for $p<z$. Partition the primes into $[z^{2^{-j-1}},z^{2^{-j}})$, $j\ge0$. Use the even Bonferroni upper $H_j$ at depth $h_j=16+2j$ and the odd lower $H_j-B_j$ one step earlier ($B_j$ is the elementary symmetric sum of order $h_j$ in the bad indicators). Then
\[
 \prod H_j-\sum_j B_j\prod_{\ell\ne j}H_\ell\ \le\
       1_{\rm survives}\ \le\ \prod H_j
\]
by telescoping using nonnegative uppers. The modulus costs at most $Y^{\sum h_j 2^{-j}/800}=Y^{.045}$ on each side. Expand $1_{p\mid PQ}=1_{p\mid P}+1_{p\mid Q}-1_{p\mid P,p\mid Q}$. Each modulus pair identifies the chosen primes and the local terms uniquely before the sum in $j$, which has $O(\log L)$ nonempty groups. The prime tags in $V_i$ are outside this sieve; all coefficients cost at most divisor and log powers. In total $.287+.045=.332<1/3$ and $.204+.045=.249<1/4$. Apply the complete mixed estimate of A067 for $U$ and the two genuine-prime levels of A066 and A067 for $U_Q,U_P$ respectively. All model errors are $o(Y)$ in the unnormalized counts. For the genuine norm mass use $M=(4/\pi)\int_\Box 1+O_N(Y L^{-N})$ by A066's small-modulus sector mesh (apply it to the principal count with arbitrarily fine log mesh).

In each independent-prime model let $a_j$ be the sum of local bad probabilities for group $j$ and $v_j$ the probability of surviving it. The relative width of the brackets about the exact model product is at most
\[
 t e^t,\qquad t=\sum_j a_j^{h_j}/(h_j!\,v_j).
\]
Indeed each $\mathbb E B_j\le a_j^{h_j}/h_j!$ and $\mathbb E H_j\le v_j+\mathbb E B_j$. For fixed $j$, $a_j\to2\log2$ and $v_j\to1/4$ in the joint model, or $\log2,1/2$ in either single model. These follow from $\rho_P(p)=1/p$, $\rho_Q(p)=(1+\chi_4(p))/p+O(p^{-2})$, $\rho_{PQ}(p)=O(p^{-2})$ and the corresponding $b,g$ of A066–067 by Mertens in fixed classes. For the tail $a_j=O(1)$ uniformly by the same harmonic bounds; $v_j$ is uniformly bounded below since every local bad probability stays bounded away from one. Factorial decay permits dominated convergence. In particular
\[
 \limsup t\le4\sum_{j\ge0}\frac{1.4^{16+2j}}{(16+2j)!}
 \le \frac{4(1.4)^{16}}{16!}\frac1{1-1.4^2/(17\cdot18)}
 <4.2\cdot10^{-11}.
\]

### Exact local benchmarks

The joint survival product is asymptotic to $F_1 e^{-2\gamma}/\log^2 z$; after fixing prime $P$ or prime $Q$ the respective products are asymptotic to $F_1 e^{-\gamma}/\log z$ or $(\pi/4)F_1e^{-\gamma}/\log z$, by [A022](pass-022.md)'s unit counts and Mertens. The model means of $V_P,V_Q$ divided by $L$ tend to $.713+1/800,.796+1/800$ in their respective models by prime harmonic summation. Their joint mean factors up to $o(L^2)$ because the shared-tag correction costs $O(\sum_{p\ge z}\log^2 p/p^2)$; the smooth $\log(n/Y)$ terms are bounded. These means are independent of all the excluded-prime tests in the model, since tags start at $z$.

Hence the three exact normalized benchmarks tend to $AB,B,A$. Their total is below $120000$ (for example $e^{-\gamma}<.565$). Multiplying the preceding relative width by this total proves (1). The single-label erasure of A065 cannot justify (1) with altered prime labels: the decomposition of $C$ uses the **actual** complement of composite numbers. The small error in this decomposition does not itself control $C-K$.

## A2. Two genuine prime–triple alternatives in the original marked population

Here $x$ reverts to [A065](pass-065.md)'s **wider** $.499$ sparse-$m$ target, with $I_i,J_j,X_{ij},B,E$ as in [A067](pass-067.md) (allow $i,j=1$ again). Write $A=I_1+I_2,\ D=J_1+J_2$. Then, in the same cell,
\[
\begin{array}{ll}
 \liminf(x+X_{13})>.0600,&\quad \liminf(x+X_{31})>.4154,\\
 \liminf(x+X_{A4})>4.437,&\quad \liminf(x+X_{4D})>1.754.
\end{array}
\]
In particular an $x\to0$ sequence cannot be explained by an absence of primes in one direction. Both exact prime–triple orientations would have positive mass, in addition to A065's two composite mixed orientations. These are separate offset populations, not intersections of the sets of rows.

For $X_{13}$ use a **contained** weight: keep the $.050$ floor but extend the half-charge interval from $.110$ to $.151$, decreasing $g$ pointwise. Apply [A057 A1](pass-057.md) with this floor and end, at $t=.2489,\theta=.3319$ for the direct and switched levels. On four or more factors the first-product exponent is at most $.849+o(1)$; the largest slot has exponent at most $1-.050-2(.151)+o(1)=.648+o(1)$. The balanced split, angular estimate and repeated-slot costs therefore still hold. The gain is the half-charge lower $M'$ less $2/\theta$ times the new four-and-higher volume $V'$. Converting $\Theta(P)$ to $L1_{P\ {\rm prime}}$ costs $o(1)$ in these normalized inequalities since $P\asymp X$.

For $X_{31}$ instead take $Q$ prime, raising the linear floor to $.130$, without a marker on $P$. Use A065's genuine norm-prime level $\theta$ for the lower sieve and its direct $P$-shape distribution at $t$ for the upper sieve on $Q$. Indeed the least of four or more slots is between $.130$ and $.250+o(1)$, still within that bilinear range. The upper price for a **prime** is $2/t$ by [A055](pass-055.md)'s Selberg calculation, not the price of an arbitrary marked norm. Thus the gain is $M''=2l(\theta/.130)/\theta$ less $2/t$ times the four-and-higher volume $V''$ at this floor. Again the smaller shape is contained in the original one.

For the last two bounds use the unaltered A065 sieve prices, rounding $C$ up to $6.090711242140$ and $M$ down to $6.368684575438$. For any union $E'$ of the $J_j,j\ge3$ and $B'$ of the $I_i,i\ge3$, we have
\[
 X_{AE'}+x\ge Cq_{E'}-1.780283+o(1),\qquad
 X_{B'D}+x\ge Mp_{B'}-1.780283+o(1).
\]
Indeed subtract the switched upper $C(q_E-q_{E'})$ from the lower $(1+p_2)M$; in the reverse direction subtract the entire A067 upper on $X_{BE}$ from $Mp_{B'}$. Use $E'=J_4,B'=I_4$.

**Replay.** In [A053](pass-053.md)'s code use factor indices $2,\ldots,9$ and $(t,z,y)$ indices $(4978,1000,3020)$ then $(6638,2600,2600)$. At scale $10^{12}$ the two outputs of $(M,\mathrm{sum}(\mathrm{volumes}(\mathrm{True})[2:]))$ are $(3689382677921,602292921175)$ and $(2652677501898,278417985584)$ respectively. The differences after the two upper debits exceed $.060018$ and $.415489$. The original lower fourth volumes from the same routine in A065 order are $p_4\ge.555023483092$, $q_4\ge1.020782676354$. No positive lower for $X_{33}$ or $x$ follows.

**Mutual checks.** A2 checked A1’s Bonferroni signs, level budget, shared tags, local factors, factorial tail and constants. A1 checked A2’s two mask containments, sieve levels and four margins. Both approve.

**Milestone 50/100 (+0).** Neither the tag comparison nor the marked same-offset two-factor bound is proved.

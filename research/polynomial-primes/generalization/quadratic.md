# Prime values of a fixed quadratic with a varying affine prime shift

**Research proof for independent checking, 1 January 2027.** The proposed extension works directly with the quadratic. This is a modification of the proofs in [Grimmelt, Merikoski, Pandey and Pascadi, v1, §§5, 7–8](https://arxiv.org/pdf/2610.41356v1#page=12), abbreviated GMPP. The statements of their two preprint estimates for squares alone do not imply the variant by substitution. Below I give the two estimates in the ranges used here, crediting the underlying arguments to GMPP. The most important parts to referee are the coupled root sum in §3 and the small conductors in §4. The claims have not had independent peer review.

## 1. Proposed result

Fix integers $A>0$, $B,C$ and $a\ne0$. Set
$$
 P(k)=Ak^2+Bk+C,\qquad Q_p(k)=P(k)+ap,\qquad L=\log X .
$$
Take intervals $I,K\subset[cX,C_0X]$ with $0<c<C_0$ fixed and $|I|,|K|\ge X/L^b$ for any fixed $b\ge0$. Let $\mathbb P$ denote the primes. For each prime $\ell$ write
$$
 r_\ell=\#\{k\bmod\ell:P(k)=0\bmod\ell\},\qquad
 u_\ell(p)=\#\{k\bmod\ell:Q_p(k)=0\bmod\ell\}.
$$
Use the finite product
$$
 S_X(p)=\prod_{\ell\le\log\log X}\frac{\ell-u_\ell(p)}{\ell-1}.
$$
My claim is the following absolute mean, uniform in the indicated intervals.
$$
 \sum_{p\in I\cap\mathbb P}
 \left|\#\{k\in K\cap\mathbb Z:Q_p(k)\in\mathbb P\}
           -\frac{|K|}{2L}S_X(p)\right|
 =o(|I||K|/L^2).                                                \tag{1}
$$
Consequently the total count of pairs is
$$
 \frac{|I||K|}{2L^2}\big(\mathcal C_{a,P}+o(1)\big),\qquad
 \mathcal C_{a,P}=
 \prod_{\ell\nmid a}\left(1+\frac{r_\ell-1}{(\ell-1)^2}\right)
 \prod_{\ell\mid a}\frac{\ell-r_\ell}{\ell-1}.                  \tag{2}
$$
No squarefreeness or sign restriction is imposed on the discriminant. In particular $A$ can be nonsquare and $a$ negative. For $a=-1$ this counts representations of $P(k)$ as a sum of two primes with one of them on the scale of $k$. A single prescribed $p$ is outside (1).

For $\ell\nmid 2A$, the root count $u_\ell(p)$ equals $1+(\frac{B^2-4A(C+ap)}{\ell})$. At odd $\ell\mid A$, it is 1 if $\ell\nmid B$, otherwise it is $\ell$ or 0 according as $\ell\mid C+ap$ or not. At 2 it is the number of zeros of $(A+B)k+C+ap$ modulo 2. The same rules with $p=0$ compute $r_\ell$. The only obstructions to positivity of (2) are $r_2=0$ with $a$ odd, and $r_\ell=\ell$ for some $\ell\mid a$. Outside the finite set of bad primes the deviations are $O(1/\ell^2)$.

For example, $Q_p(k)=2k^2+k+p$ has $\mathcal C_{1,P}=\prod_{\ell>2}(1+1/(\ell-1)^2)$, exactly half the constant for $k^2-k+p$. For $Q_p(k)=3k^2+2p$ the factor at 2 is 1 and that at 3 is $3/2$. All others are 1, so $\mathcal C_{2,P}=3/2$.

**Factor law.** Fix $0<\theta<1$. Give a squarefree $q$ with all prime factors at least $q^\theta$ the value $\Phi_j(s_1,\ldots,s_j)$ where $j$ is their number, $s_i=\log \ell_i/\log q$, and the $\Phi_j$ are bounded continuous symmetric tests on $\sum s_i=1$, $s_i\ge0$. Give all other integers value zero. In (1) one can replace the prime count by this weighted sum and multiply the predicted value by
$$
 \mathcal H_\theta(\Phi)=
 \sum_{1\le j\le1/\theta}\frac1{j!}
 \int_{\substack{s_i\ge\theta\\\sum s_i=1}}
 \Phi_j(s)\frac{ds_1\cdots ds_{j-1}}{s_1\cdots s_j}.               \tag{3}
$$
Here $s_j=1-\sum_{i<j}s_i$, and the term at $j=1$ is $\Phi_1(1)$. Equivalently the cutoff can be $X^{2\theta+o(1)}$ uniformly on the box. The same multiplier applies to (2).

**Residues.** Fixing $k=r\bmod D$ replaces $P(k)$ by $P(Du+r)$ and the length by $|K|/D$, with precisely the local factors of that substituted polynomial. Restricting $p$ to a reduced class modulo $m$ restricts the sum in (1). In (2) divide by $\varphi(m)$ and at primes dividing $m$ replace the displayed factors by $(\ell-u_\ell(p))/(\ell-1)$ in that class. Thus fixed residue conditions in the original coordinates $p=n+k$, $k$ are possible, including either of two opposite roots separately. For a rational polynomial $P$ and rational nonzero $a$, partition $p,k$ by a common denominator, keep the classes where $P(k)+ap$ is integral, and apply the argument on each class. More explicitly, after $k=Du+r$ the nonconstant coefficients are integers, and $h=ap+P(r)$ is an injective integer shift on the chosen class of $p$. For the local averages avoid dividing by a nonunit modulo $\ell$. Condition $p$ also modulo $D\ell$ at the finitely many primes dividing $D$ to evaluate $h\bmod\ell$. The proof below needs exactly this fixed finite partition.

## 2. A model in the original variable

Write $F(x)=Ax^2+Bx$, $h=ap+C$, $\beta=B/(2A)$, $c_*=B^2/(4A)$. Thus $F(x)+c_*=A(x+\beta)^2$. We first allow arbitrary complex weights $|\gamma_h|\le1$ on integers $|h|\le H$, where $H\asymp\sqrt Y$ and $Y\asymp X^2$. Use a real smooth weight $0\le f\le1$ supported inside $(1/2,1)$ with derivatives $O_j(L^{O(j)})$. Put
$$
 S=\sqrt{Y/A},\quad \psi(t)=\mathbf1_{t>0} f(t^2),\quad
 I_f=\int\psi(t)dt,\qquad
 W(v)=\frac{f((v+c_*)/Y)}{2\sqrt{A(v+c_*)}} .
$$
The last expression is zero off the positive support. It is the density after changing from $x$ to $v=F(x)$ on $x+\beta>0$. Use $e(t)=\exp(2\pi i t)$, $e_r(t)=e(t/r)$ and
$$
 G_F(z,r)=\sum_{x\bmod r}e_r(z F(x)),\quad
 K_r(v)=\frac1r\sum_{z\bmod r}^{*}G_F(z,r)e_r(-zv).
$$
The star denotes a sum over units. Orthogonality gives $\sum_{r\mid d}K_r(v)=\rho_d(v)$, the number of roots of $F(x)=v\bmod d$. By inversion $K_r$ is multiplicative in $r$. For $(z,r)=1$ the usual squared Gauss sum bound gives $|G_F(z,r)|\le\sqrt{2Ar}$. If $s$ is squarefree, $(s,2A)=1$, then $K_s(v)=(\frac{B^2+4Av}{s})$.

Fix $\theta$ in (3) first, taking $\theta=1/16$ if only primes are wanted. Choose $0<\delta<\min(1/1000,\theta/10)$, $\eta=\delta/10$, $R=Y^{\eta/100}$, keeping $\delta$ fixed during each asymptotic. Define
$$
 \sigma_1(v)=\sum_{x\in\mathbb Z:F(x)=v}\psi((x+\beta)/S),\qquad
 \sigma_0(v)=W(v)\sum_{r\le R}K_r(v),
$$
$$
 A_q=\sum_h\gamma_h\sigma_1(q-h),\qquad
 B_q=\sum_h\gamma_h\sigma_0(q-h),\qquad E_q=A_q-B_q.
$$
The subscripted letters $A_q,B_q$ denote sequences. The coefficients $A,B$ remain fixed. Both sequences have $q\asymp Y$. Consecutive $F(x)$ in this support have spacing $\asymp\sqrt Y$, so $|A_q|\ll1$ and $|B_q|\ll R^{3/2}$. Write $\preccurlyeq$ to allow a factor $Y^{o(1)}$ and call $O(Y^{1-\kappa})$ for some fixed $\kappa>0$ negligible. Fixed divisor powers in coefficients are always allowed.

The three estimates needed in the sieve are as follows.

1. For squarefree $d\le Y^{1/2-\delta/2}$ the sum over $d$ of $|\sum_{q:d\mid q}E_q|$ is negligible.
2. For squarefree coprime $d_i\sim D_i$, $D_1\le Y^{0.39}$, $D_2\le Y^{0.34}$, $(d_2,2A)=1$, the sum of $\alpha_{d_1}\lambda_{d_2}\sum_{q:d_1d_2\mid q}E_q$ over these pairs is negligible for independent coefficients.
3. For $Y^\eta\le N\le Y^{1/4-\eta}$ the sum $\sum_{n\sim N,m}\lambda_n\alpha_m E_{mn}$ is negligible if $n$ has squarefree support. The large variable $m$ is unrestricted. Here and below $n\sim N$ means $N\le n<2N$.

### Common main term in the first two estimates

For $d\ll Y^{0.73}$ squarefree, summing $W(q-h)$ against the Fourier expansion on $d\mid q$ gives
$$
 \sum_{q:d\mid q}\sigma_0(q-h)
   =\frac{S I_f}{d}\sum_{\substack{s\mid d\\s\le R}}K_s(-h)
       +O(Y^{-100}).
$$
Indeed $\int W=S I_f$, and Poisson summation with periods $[d,r]\le dR<Y^{0.8}$ leaves only $r\mid d$ at frequency zero. The corresponding complete-root contribution to the actual sequence is $S I_f\rho_d(-h)/d$. Their difference, after summing over $h$ and taking absolute values in $d$, costs per dyadic block $s\sim T$, $T\ge R/2$,
$$
 \preccurlyeq \frac{\sqrt Y}{T}\left(T\sqrt H+H\sqrt T\right).       \tag{4}
$$
To see this, sum $1/d$ over multiples of $s$ and write $s=s_0s_1$ with $s_0\mid\operatorname{rad}(2A)$. Absorb the bounded $K_{s_0}(-h)$ into the shift weight. The remaining symbol has numerator $B^2-4Ah$, a distinct integer for each $h$ and of size $O(H)$. Split by sign, absorbing the negative sign into the denominator coefficient, and extract arbitrary phases of the symbol sums. The numerator zero contributes nothing for $s_1>1$. Now apply [the quadratic large sieve, GMPP Lemma 3.3](https://arxiv.org/pdf/2610.41356v1#page=10). This proves (4), including the range beyond $\sqrt Y$. For the small divisors simple summation by classes of $x\bmod d$ gives a rounding error $\preccurlyeq1$ per $h,d$ since $\rho_d(v)\ll_A2^{\omega(d)}$. This finishes estimate 1.

## 3. Factorable divisors for the quadratic

This section adapts [GMPP §5](https://arxiv.org/pdf/2610.41356v1#page=12). It is needed because replacing $q$ by $4Aq$ in a square estimate would create nonsquarefree moduli and lose information on the selected root.

For $d=d_1d_2$ the nonconstant part in Poisson summation on $x$ is
$$
 \frac S d\sum_{t\ne0}\widehat\psi(tS/d)
       \sum_{\substack{z\bmod d\\ F(z)+h=0\bmod d}}
              e_d(t(z+\beta)).
$$
Denote its weighted sum over $d_1,d_2,h$ by $E$. Throughout §3 take $\epsilon=10^{-5}$. All Fourier truncations with a factor $Y^\epsilon$ have arbitrarily small power tails by smoothness. In particular the initial $t$ range can be left untruncated.

### 3.1. Coupling and Poisson summation in $h$

Use Möbius inversion for $(d_1,d_2)=1$ with an index $r\mid d_1,d_2$. Retain $z_1\bmod d_1$ with $F(z_1)+h=0\bmod d_1$ outside the inner sum over $d_2,t$. To couple the roots take independent uniform labels at every prime $l\le2D_2$ coprime to $2A$. At $l\nmid d_1$ take two labels and at $l\mid d_1$ take $l$ labels. Index the available extensions of $z_1$ from $l^{v_l(d_1)}$ to $l^{v_l(d_1)+1}$ by any consistent ordering, leaving unused labels inactive. These counts fit because a quadratic has at most two roots at a good prime and a fixed class has at most $l$ lifts. For squarefree $b$ on these primes let $j(b)$ denote the product of the numbers of labels. The sum over extensions to $d_1d_2$ equals $j(d_2)$ times the label expectation of the selected phase, with zero value on inactive labels.

Apply Cauchy–Schwarz with $d_1,r,z_1,h$ and the labels outside. The mass of these outer indices, counting the labels by probability, is $\preccurlyeq D_1 H$ since each $z_1$ permits $O(1+H/d_1)$ shifts and $D_1\ll H$. Bound the outer coefficient by $\preccurlyeq S/D_1$. In the resulting nonnegative square enlarge the $h,d_1$ sums using fixed smooth majorants $w_0(h/H),w_1(d_1/D_1)$ supported on $[-2,2],[1/2,5/2]$ respectively. This discards the support restrictions on $d_1$ before expansion. The labels above are defined for all extended $d_1$.

Write $d_2=gb$, $d'_2=gb'$ with $g$ their gcd, $b,b'\asymp D_2/g$ and $(b,b')=1$. Put $Q=d_1gbb'$ and $s=b't-bt'$. The two phases use one common root modulo $Q$ since the labels coincide on $g$. The extra factor after expectation is $j(gb)j(gb')/j(gbb')=j(g)$. Summing over $r\mid(d_1,g)$ turns this into $2^{\omega(g)}(d_1,g)$, by the two label counts and squarefreeness of $g$. Sum over $z_1$ and then apply Poisson summation on $h\equiv-F(z)\bmod Q$. This leaves the complete sum
$$
 \mathcal G=e_Q(\beta s)\sum_{z\bmod Q}e_Q(-\ell F(z)+sz).
$$
In particular, up to negligible Fourier tails,
$$
\begin{aligned}
 |E|^2\ \preccurlyeq\
 &\frac{Y H^2}{D_1}
 \sum_{g\le2D_2}\frac1{g^3}
 \sum_{\substack{b,b'\asymp D_2/g\\(b,b')=1}}\frac1{(bb')^2}
 \sum_{|\ell|\ll Y^\epsilon D_1D_2^2/(gH)}\\
 &\left|\sum_{d_1}\frac{(d_1,g)}{d_1} w_1(d_1/D_1)
 \widehat w_0(\ell H/Q)
 \sum_{t,t'\ne0}
 \widehat\psi(t S/(d_1gb))
 \overline{\widehat\psi(t' S/(d_1gb'))}\,\mathcal G\right|.
                                                                    \tag{5}
\end{aligned}
$$
Here the two independent divisor weights in $gb,gb'$ were bounded outside the absolute value. At $\ell=0$ we must have $Q\mid s$, whence $t=bu$, $t'=b'u'$ and $u=u'\bmod d_1g$. Fourier decay gives $0<|u|,|u'|\ll Y^\epsilon d_1g/S$ up to a negligible tail, hence $u=u'$. This contribution is $\preccurlyeq Y^\epsilon H^2\sqrt Y D_1$ by $\sum_{d_1\asymp D_1}(d_1,g)\preccurlyeq D_1$ and $\sum_g 1/g\ll\log Y$.

### 3.2. Reciprocity for the translated root

Write $G(u,r,v)=\sum_{x\bmod |r|}e_r(ux^2+vx)$, allowing a negative denominator. By [GMPP Lemma 5.4](https://arxiv.org/pdf/2610.41356v1#page=17), with $j=4A\ell\ne0$,
$$
\begin{aligned}
 \mathcal G
 &=e_Q(\beta s)G(-\ell A,Q,s-\ell B)\\
 &=\sqrt{\frac Q{8A|\ell|}}\,
   e\left(-\frac{\operatorname{sgn}\ell}8+
       \frac{s^2}{jQ}+\frac{\ell c_*}{Q}\right)
   G(Q,j,2s-2\ell B).
                                                                  \tag{6}
\end{aligned}
$$
The linear cross term cancels exactly. The phase $e(\ell c_*/Q)$ belongs to the smooth $d_1$ weight since $|\ell|/Q\ll Y^\epsilon/H$. The term $-2\ell B$ in the last Gauss sum gives $e(-Bu/(2A))$ at residue $u\bmod |j|$, independent of $d_1,t,t'$. It will disappear when we bound the sum individually in $u$.

Replacing $e(s^2/(jQ))$ by 1 incurs pointwise error $O((|t|+|t'|)^2/(D_1g|j|))$. Set $P_0=D_1D_2/\sqrt Y$. The transformed prefactor in (5), before summing over $g,b,b',j,d_1,t,t'$, is bounded by
$$
 \ll_A \frac{YH^2}{D_1^{3/2}D_2^3}\,g^{1/2}\frac{(d_1,g)}{\sqrt{|j|}} .
$$
The sum of the two Fourier weights in absolute value times $(|t|+|t'|)^2$ is $\preccurlyeq P_0^4$ by Schwartz decay, also for $P_0<1$ since $t,t'\ne0$. The last Gauss sum has size $\ll\sqrt{|j|(j,Q)}$, and $\sum_{0<|j|\le Y^2}(j,Q)^{1/2}/|j|\preccurlyeq1$ by summing over divisors. Thus the total error in (5) is
$$
 \preccurlyeq \frac{YH^2 D_2^2}{D_1^{3/2}D_2^3}\,P_0^4
             \sum_{g\le2D_2}g^{-5/2}
 \ll \frac{H^2D_1^{5/2}D_2^3}{Y}.                               \tag{7}
$$

### 3.3. The remaining count

Expand the last Gauss sum. Apply Poisson summation to $t,t'$ separately. For instance the first sum becomes
$$
 -\widehat\psi(0)+\frac{d_1gb}{S}
   \sum_{n\equiv2b'u\bmod |j|}\psi(nd_1gb/(Sj)).
$$
The second is the conjugate with $b,b'$ exchanged. Bound the resulting four products after summing in $d_1$. The remaining phase in $d_1$ is $e_j(d_1gbb'u^2)$ with weight $(d_1,g)$ times a smooth function of $d_1/D_1$. The derivatives of order $i$ after normalization are $O_i(Y^{i\epsilon})$ for large $Y$, by the indicated supports and Fourier decay. Expanding $(d_1,g)=\sum_{r\mid(d_1,g)}\varphi(r)$ and applying Poisson on $r\mid d_1$ bounds the last sum by
$$
 \preccurlyeq D_1
 \sum_{\substack{|m|\ll Y^{2\epsilon}g|j|/D_1\\
             m\equiv g^2bb'u^2\bmod |j|}}1
$$
up to negligible tails. Indeed the frequency for $r$ has residue $rgbb'u^2$ and cutoff $\ll Y^{2\epsilon}r|j|/D_1$, so multiply it by $g/r$. This is also [GMPP Lemma 5.5](https://arxiv.org/pdf/2610.41356v1#page=18).

Use $|j|\asymp J$, $1/2\le J\ll_A Y^\epsilon D_1D_2^2/(gH)$ and put $B_0=D_2/g$, $M_0=Y^{2\epsilon}gJ/D_1$, $T_0=J/P_0$. For fixed $g,J$ let $\mathcal N$ count all $j,b,b',m,u$ just specified with $u\bmod |j|$, $|m|\ll M_0$, and $(b,b')=1$. Weight each by
$$
 \left(1+P_0\sum_{\substack{|n|\asymp_A T_0\\n\equiv2b'u\bmod |j|}}1\right)
 \left(1+P_0\sum_{\substack{|n'|\asymp_A T_0\\n'\equiv2bu\bmod |j|}}1\right).
$$
The comparison constants include the full smooth supports, in particular $D_1/2\le d_1\le5D_1/2$. A present $n$ or $n'$ is always nonzero. This avoids relying on the numerical lower endpoint in [GMPP (5.17)](https://arxiv.org/pdf/2610.41356v1#page=19). The remaining contribution to (5) is
$$
 \preccurlyeq\frac{YH^2}{\sqrt{D_1}D_2^3}
     \sum_{g\le2D_2}\sqrt g\sup_J\frac{\mathcal N}{\sqrt J}.
$$
I use
$$
 \mathcal N\preccurlyeq (1+M_0)J(B_0^2+J).                       \tag{8}
$$
Here are details of the count, following [GMPP §5.4](https://arxiv.org/pdf/2610.41356v1#page=21).

* With neither $n$ present, put $d=(g^2bb',j)$, $v=|j|/d$. If $d\mid m$ the count of $u$ is at most $Y^{o(1)} d\sqrt{(m,v_\square)}$ where $v_\square$ is the largest square divisor of $v$, by the elementary prime power root bound. Otherwise it is zero. For $m=0$ sum $d\sqrt{v_\square}$ using $\sum_{v\le T}\sqrt{v_\square}\ll T\log(2T)$ and $d\mid g^2bb'$. For $0<|m|\ll M_0$, summing $\sqrt{(m,v_\square)}$ costs $\preccurlyeq M_0$ by expanding over divisors. Summing $d$ over $j$ costs $\preccurlyeq J$. This gives $\preccurlyeq (1+M_0)JB_0^2$.
* With $n$ alone, $j$ divides $g^2bn^2-4b'm$, which is nonzero since $|g^2bn^2|\gg_A g^2B_0 T_0$ and $|b'm|\ll B_0M_0$, with $gT_0/(Y^{2\epsilon}J/D_1)\to\infty$ uniformly. Each $j$ allows at most $2(j,b')\le2(g^2bn^2,b')$ values of $u$. Sum the divisor bound for $j$ and absorb this gcd by summing over $b'$. This gives the same estimate since $P_0 T_0=J$. Interchanging $b,b'$ covers $n'$ alone.
* With both present, $j\mid g^2nn'-4m$, again nonzero by the same size comparison. Also $bn=b'n'\bmod |j|$, and there are at most two choices of $u$ by Bézout. The number of primitive $(b,b')$ is $O(1+(n,n')B_0^2/J)$ by [the slope spacing bound, GMPP Lemma 5.7](https://arxiv.org/pdf/2610.41356v1#page=21). Indeed after removing $(n,n',j)$ from the modulus the determinant of any two such vectors is divisible by the remaining modulus. Distinct slopes differ by at least this modulus divided by $O(B_0^2)$. Sum the divisors $j$, then use $\sum_{|n|,|n'|\asymp_A T_0}(n,n')\preccurlyeq T_0^2$. This yields $\preccurlyeq(1+M_0)J^2(1+B_0^2/J)$.

Inserting (8) with the upper bound for $J$ gives
$$
 \preccurlyeq Y^{1+5\epsilon}H^{3/2}(1+D_2^2/H)(1+D_1/H).
$$
The powers of $g$ sum as $g^{-2}$ and $g^{-1}$. This saves a power against $YH^2$ since $H\asymp\sqrt Y$, $D_1\le Y^{0.39}$, $D_2\le Y^{0.34}$. The same holds for (7) by $2.5(0.39)+3(0.34)=1.995<2$, and for the $\ell=0$ bound. This proves estimate 2.

## 4. A bilinear estimate for the same model

This follows the two Cauchy–Schwarz steps and conductor split of [GMPP §§7–8](https://arxiv.org/pdf/2610.41356v1#page=36). We specialize to $H\asymp\sqrt Y$, using elementary spacing for the first moment of representations. Here reset $\epsilon=\eta/1000$.

Put $\sigma=\sigma_1-\sigma_0$. To prove estimate 3, Cauchy–Schwarz in $m$ and extension of the nonnegative square give
$$
 \left|\sum_{n\sim N}\sum_m \alpha_m\lambda_n E_{mn}\right|^2
 \preccurlyeq (Y/N)\mathcal U,\qquad
 \mathcal U=\sum_m\left|\sum_{n\sim N}\lambda_n E_{mn}\right|^2 ,
$$
where $m$ ranges on the support. We show $\mathcal U\preccurlyeq NH^2/\sqrt R$. Equal $n$ terms cost $\preccurlyeq Y R^3$ by the divisor bound and §2, admissible since $N\ge R^{100}$.

For an unequal pair write the indices as $n_0n_1,n_0n_2$. The three factors are squarefree and pairwise coprime, $n_i\sim N'=N/n_0$ for $i=1,2$, $n_1n_2>1$. Set $U=HN'$. For fixed $\kappa\bmod n_0$ define
$$
 Q(u)=Q_{12}(u)=
 \sum_{\substack{n_2v_1-n_1v_2=u\\v_1\equiv\kappa\bmod n_0}}
      \sigma(v_1)\sigma(v_2).
$$
This $Q$ is local notation in §4. On setting $u=n_1h_2-n_2h_1$, $\kappa=-h_1\bmod n_0$, these two conditions are equivalent to $v_i+h_i=mn_0n_i$ for a common integer $m$. This uses $(n_1,n_2)=(n_0,n_1)=1$.

### 4.1. Bounds before the second Cauchy–Schwarz step

Uniformly for any fixed $C_1$,
$$
 \sum_{|u|\le C_1 U}|Q(u)|\preccurlyeq R^3H/n_0,\qquad
 \sum_{|u|\le C_1 U}|Q(u)|^2\preccurlyeq H/n_0.                  \tag{9}
$$
For the first bound count each of the four terms after expansion. The first variable has mass $\preccurlyeq H/n_0$ in the actual sequence since $F(x)=\kappa\bmod n_0$ has $\preccurlyeq1$ roots. Its model mass in absolute value is $\ll R^{3/2}H/n_0$. For each $v_1$, the other variable lies in an interval of length $O(H)$. Its actual mass is $O(1)$ by spacing and its model mass is $O(R^{3/2})$.

For fixed $u$ the term with two actual factors is $\preccurlyeq1$. Indeed
$$
 n_2(2Ax_1+B)^2-n_1(2Ax_2+B)^2
      = 4Au+(n_2-n_1)B^2 .
$$
A zero right side is impossible. Otherwise multiply by $n_2$ and count principal ideals of the resulting nonzero norm in $\mathbb Q(\sqrt{n_1n_2})$, as in [GMPP Lemma 7.7](https://arxiv.org/pdf/2610.41356v1#page=35). There are at most a divisor power many ideals by prime ideal factorization. The possible generators for each differ by units, with the absolute value of the real embedding between fixed powers of $Y$ and $Y^{-1}$ by the nonzero norm and bounds on both embeddings. This leaves $O(\log Y)$ units by the uniform positive lower bound on the regulator of a real quadratic field, also immediate from integral trace and norm.

In either mixed term the actual value $v_i$ is fixed modulo $n_0n_i$ by the equation and the first-variable congruence. Thus $\preccurlyeq H/N$ possible roots remain. The model factor costs $O(R^{3/2}/H)$ each. With two model factors there are $O(Y/N)$ choices of $v_1$ and a unique $v_2$, giving $\ll R^3/N$. Multiplying the first-moment bounds for the separate terms by these respective suprema proves the second bound of (9).

For fixed $u,\kappa$ the number of pairs $|h_i|\le H$ is $\ll H/N$, by fixing $h_1$ modulo $n_0n_1$. Thus the part of $\mathcal U$ at fixed $n_0,\kappa$ is $\preccurlyeq R^3NH^2/n_0^3$. Summing over $n_0>R^5$ and $\kappa$ costs $\preccurlyeq NH^2/R^2$.

### 4.2. Reducing the remaining terms to a sum over conductors

Suppose $n_0\le R^5$. Let $\omega$ be a fixed nonnegative smooth function equal to 1 on $[-4,4]$ and zero outside $[-8,8]$. Write $b_{12}=\lambda_{n_0n_1}\overline{\lambda_{n_0n_2}}$ with all preceding restrictions on $n_i$ retained. Cauchy–Schwarz on $h_1,h_2$ bounds the contribution at $n_0,\kappa$ by $\preccurlyeq H\mathcal V^{1/2}/\sqrt{n_0}$, where
$$
 \mathcal V=\sum_{h_1,h_2\in\mathbb Z}
 \omega\!\left(\frac{h_1}{UR^{-4}}\right)
 \left|\sum_{n_1,n_2} b_{12}\omega(u/U)Q_{12}(u)\right|^2 .
$$
The congruence on $h_1$ has been dropped in a nonnegative square and $UR^{-4}\gg H$. It suffices to prove $\mathcal V\preccurlyeq N^2 H^2/(n_0^3 R)$, since the resulting bound on $\mathcal U$ involves only a harmonic sum after summing the $n_0$ residue classes. On expanding $\mathcal V$, the second pair is $n_3,n_4$, its argument $v=n_3 h_2-n_4 h_1$. If $\Delta=n_1n_4-n_2n_3=0$, the pairs coincide by coprimality. For fixed $u$ only $O(H/R^4)$ pairs $h_1,h_2$ remain. By (9) the cost is $\preccurlyeq N^2H^2/(n_0^3R^4)$.

For $\Delta\ne0$, change variables to $u,v$. The lattice image is defined by $u=\tau v\bmod |\Delta|$ with $(\tau,\Delta)=1$. Indeed take $\tau=x n_1+y n_2$ where $x n_3+y n_4=1$. Then $n_3\tau=n_1$ and $n_4\tau=n_2$ modulo $|\Delta|$, giving both the unit assertion and integrality in the inverse map. We have $h_1=(n_3u-n_1v)/\Delta$. Set
$$
 \mathcal F_{12}(\xi;b,d)=\sum_u\omega(u/U)e(\xi u/U)e_d(bu)Q_{12}(u).
$$
The off-diagonal is bounded, up to negligible Fourier tails, by
$$
 \preccurlyeq
 \sup_{\substack{1\le J\ll (N')^2\\|\xi|\ll Y^\epsilon R^4 N'/J}}
 \sum_{n_1,n_2}\sum_{d\le J}\frac1d
       \sum_{b\bmod d}^{*}|\mathcal F_{12}(\xi;b,d)|^2 .          \tag{10}
$$
For completeness take $J/2<|\Delta|\le J$. Expand the congruence by additive orthogonality, grouping frequencies by reduced denominator $d\mid\Delta$ with prefactor $1/|\Delta|$. Fourier inversion of $\omega(h_1/(UR^{-4}))$ gives separated frequencies $\xi_1=tR^4 n_3/\Delta$, $\xi_2=tR^4n_1/\Delta$ with density $\widehat\omega(t)dt$. Apply Cauchy–Schwarz to the two transforms. Multiplication of $b$ by $\tau$ permutes the units, so the resulting sums are symmetric. In the first change $t$ to $\xi_1$. Its absolute density is bounded by $O_j((J/(R^4N'))(1+|\xi_1|J/(R^4N'))^{-j})$ for arbitrary $j$. This permits a common integral, then the indicated supremum. For fixed $n_1,n_2,\Delta$ only $O(1)$ pairs $n_3,n_4$ are possible by coprimality and dyadic lengths. Summing $1/|\Delta|$ over multiples of $d$ gives $\ll(\log Y)/d$. This proves (10).

Let $D_*=Y^{\eta/8}N'$. Above $D_*$ the additive large sieve and (9) bound (10), after dyadic summation, by
$$
 \preccurlyeq (N')^2\left((N')^2+U/D_*\right)H/n_0
 \preccurlyeq N^2H^2/(n_0^3 R),
$$
since $N^2/H\ll Y^{-2\eta}$. Below $D_*$ set $T=1+|\xi|$. We have $Td\ll D_*$ from $d\le J$.

### 4.3. Small conductors and the translated quadratic

In every Poisson expansion below first truncate both integer Fourier indices at $Y^{10}$ in absolute value. In the original real variables the support lengths are $O(Y)$, the periods are $\le Y$ and derivatives of the full smooth integrand of order $j$ are $O_j(Y^{2j})$. Integration by parts in a coordinate of largest absolute index $M$ therefore gives $O_j(Y^2(Y^3/M)^j)$ for the transform. Summing over $O(M)$ pairs at each $M>Y^{10}$ absorbs every other polynomial factor on choosing $j$ large. The subsequent one-variable integrations by parts need only handle polynomially many surviving pairs.

Apply two-dimensional Poisson summation in each of the four products defining $\mathcal F_{12}$. An actual variable is $x$, value $F(x)$, weight $\psi((x+\beta)/S)$, period $dn_0$. A model variable is $v$, value $v$, weight $W(v)$, period $dn_0r$ after opening $K_r$ with $r\le R$. Use both periods even for the second variable where there is no $n_0$ restriction. The zero-frequency integral is common since $v=F(x)$ changes the actual measure to $W(v)dv$. Its size is $\ll H$, by the strip of width $O(H)$ in the second value. Frequencies other than zero are negligible in every term containing a model variable. Indeed, if the second is a model variable use $z=(n_2v_1-n_1v_2)/U$ instead of $v_2$. Its Fourier index has absolute value $\ll Y^\epsilon Tdn_0 r n_1/U\ll Y^\epsilon D_*n_0R/H=o(1)$ by integration by parts in $z$. With this frequency zero the phase $e(\xi z)$ is independent of the first variable, so integration by parts in that variable leaves only zero as $Y^\epsilon d n_0 R\ll H$ and both variable lengths are at least of order $H$. Interchange variables as needed. These bounds hold with arbitrary power tails after summation, since the derivatives in the rescaled variables cost at most logarithmic powers and the complete sums are polynomially bounded.

For the zero term define
$$
 E_w(\lambda,d)=
 \sum_{\substack{v\bmod dw\\v=\kappa\bmod w}}e_d(\lambda v)
          \sum_{\substack{r\mid dw\\r>R}}K_r(v).
$$
The complete coefficient with denominator $(dn_0)^2$ is
$$
 M=E_{n_0}(bn_2,d)\,n_0 E_1(-bn_1,d).
$$
Indeed in the actual term the complete multiplicities are $\rho_{dw}(v)$, and in the averaged model only $r\mid dw$ survives on summing the $r$ lifts of each $v\bmod dw$. The second period can first be reduced from $dn_0$ to $d$, leaving the factor $n_0$. For a surviving term in $E_w$ the unit frequency $z\bmod r$ obeys $w z/r=w\lambda/d\bmod1$. Thus $r'=r/(r,w)=d/(d,w\lambda)$ and there are at most $(r,w)$ choices of $z$. The bound on $G_F$ gives at most
$$
 \ll_A d\sqrt{(r,w)/r'}\le \sqrt{d w(d,w)(d,\lambda)}
$$
up to a fixed constant. There are only a divisor number of $r$. The second factor vanishes if $d\le R$. By pairwise coprimality,
$$
 |M|^2\preccurlyeq \mathbf1_{d>R}\,n_0^3d^2(d,n_0n_1n_2).        \tag{11}
$$
This explains why even the primes dividing $2A$ need no exceptional rule in the analytic comparison.

For the term with two actual variables put $w_i=x_i+\beta$ and
$$
 V_0=U/\sqrt{N'Y},\quad W_0=\sqrt{N'Y},\qquad
 V_0 s=\sqrt{A n_2}w_1-\sqrt{A n_1}w_2,\quad
 W_0 t=\sqrt{A n_2}w_1+\sqrt{A n_1}w_2 .
$$
Then $u/U=st-(n_2-n_1)c_*/U$. The support has $s,t=O(1)$ and $t\gg_A1$, with Jacobian $\asymp_A H$. At frequencies $\lambda_i=k_i/(dn_0)$ the phase, up to a constant, is $\xi st-\alpha s-\zeta t$, with
$$
 \alpha=\frac{V_0}{2\sqrt A}
       \left(\frac{\lambda_1}{\sqrt{n_2}}-\frac{\lambda_2}{\sqrt{n_1}}\right),
\quad
 \zeta=\frac{W_0}{2\sqrt A}
       \left(\frac{\lambda_1}{\sqrt{n_2}}+\frac{\lambda_2}{\sqrt{n_1}}\right).
$$
The transformed smooth amplitude has derivatives of logarithmic cost. Integrating twice in $s$ bounds the integral by $\preccurlyeq H\int_{t\ll1}(1+|\xi t-\alpha|)^{-2}dt\ll H/T$ up to $Y^{o(1)}$. Repeated integration in the variable with the larger frequency permits restriction to $|\alpha|,|\zeta|\ll Y^\epsilon T$. Consequently
$$
 |n_1k_1^2-n_2k_2^2|\le M_0,\qquad
 M_0=C_A Y^{2\epsilon}T^2 d^2 n_0 N/H .
$$
Here $C_A$ is a sufficiently large fixed constant, by multiplying $\alpha$ and $\zeta$. Both $k_i$ are bounded by fixed powers of $Y$. Since $M_0/N'\ll_A Y^{2\epsilon+\eta/4} N^2/H=o(1)$, the squared number of nonzero frequency pairs is $\preccurlyeq M_0$. For $M_0<1$ this is immediate since $n_1n_2$ is nonsquare. Otherwise the ratio $|k_2/k_1|$ approximates $\sqrt{n_1/n_2}$ within $O(M_0/(N'k_1^2))$. Both indices must be nonzero. In lowest terms these are continued fraction convergents by Legendre’s criterion, giving $O(\log Y)$ possibilities. The gcd of $k_1,k_2$ is at most $\sqrt{M_0}$ by the nonzero integer inequality. This proves the claimed count, as in [GMPP Lemma 7.6](https://arxiv.org/pdf/2610.41356v1#page=34).

The complete coefficient at each pair has size
$$
 \preccurlyeq n_0 d(d,n_0)\sqrt{(d,n_1)(d,n_2)}.                 \tag{12}
$$
For the first variable choose a root of $F(x)=\kappa\bmod n_0$ in $\preccurlyeq1$ ways. Substitute $x=x_0+n_0 y$ to get a Gauss sum modulo $d$ with quadratic coefficient $b n_2 A n_0^2$. For the second use modulus $dn_0$ with coefficient $-b n_1 A n_0$. The squared Gauss bound including arbitrary linear terms gives (12), absorbing fixed $A$.

Finally insert these bounds in (10), using $\varphi(d)/d\le1$ and denominator $(dn_0)^4$ after squaring. The term (11) costs $\preccurlyeq (N')^2 H^2/(n_0R)$ by $\sum_{d>R}(d,m)d^{-2}\ll\tau(m)/R$. The nonzero frequency part costs
$$
\begin{aligned}
 &\preccurlyeq \frac{H^2}{T^2n_0^2}\sum_{d\le D_*}
      \frac{(d,n_0)^2}{d^2}\,M_0
      \left(\sum_{n\sim N'}(d,n)\right)^2\\
 &\preccurlyeq Y^{2\epsilon} HN (N')^2 D_*
 \ll Y^{2\epsilon+\eta/8}HN^4/n_0^3.
\end{aligned}
$$
In the first line $M_0$ depends on $d$. Use $\sum_{n\sim N'}(d,n)\ll N'\tau(d)$ and $\sum_{d\le D_*}(d,n_0)^2\le D_* n_0\tau(n_0)$. The result fits $N^2H^2/(n_0^3 R)$, because $N^2/H\ll Y^{-2\eta}$. This proves estimate 3.

## 5. Averaging the model with arbitrary signs

Set $\gamma_{ap+C}=\epsilon_p$ for primes $p\in I$ with $|\epsilon_p|\le1$, zero otherwise. The map is injective since $a\ne0$, and $H$ can be taken a large fixed multiple of $X$. Let $b(q)$ count labelled factorizations into a fixed number of primes in prescribed intervals of $\log \ell_i/\log Y$ bounded below by a fixed $\theta_0>0$. At $j=1$ take all primes, avoiding any interval endpoint at the limiting atom. Let $\mathcal J$ be the corresponding integral in (3) without the factorial and with test 1. For the smooth box,
$$
 \sum_q b(q)B_q
 =\frac{S I_f}{\log Y}\mathcal J\sum_{p\in I\cap\mathbb P}\epsilon_p S_X(p)
   +o(S I_f|I|/L^2)+O_D(Y/L^D)                                  \tag{13}
$$
for each fixed $D>0$, with uniform relative errors for a fixed finite set of boxes. Here a term written $o(S I_f |I|/L^2)$ means bounded by that scale times a uniform quantity tending to zero.

First replace $W(q-h)$ by $W(q)$, at total cost $\preccurlyeq Y H^2 Y^{-3/2} R^{3/2}$ by differentiation and the Gauss bound. For $T<r\le2T$, $L^{D_1}<T\le R$, the additive large sieve on both variables gives
$$
 \ll_A T^{-1/2}\sqrt{(H+T^2)H}
                  \sqrt{(Y+T^2)\sum_q|b(q)W(q)|^2}
 \ll_A Y/\sqrt T .
$$
Choose $D_1$ sufficiently large depending on $D,b$. The symbols $D_1,D$ here are just logarithmic exponents. For $r\le L^{D_1}$ average $q$ over the units by Siegel–Walfisz on one last prime. If $t$ is the product of the other primes, the last prime lies on scale $Y/t\gg Y^{\theta_0}$ and the partial summation error for one residue is $O_M(\sqrt Y/(tL^M))$ for any $M$. The sum of $1/t$ is bounded by Mertens, so any fixed logarithmic losses are harmless. The shared residue-independent last-prime integral, summed over the remaining primes, is
$$
 \frac{S I_f}{\log Y}(\mathcal J+o(1)).
$$
Indeed $\int W=S I_f$, $1/\log(v/t)=(1/\log Y)(1-\log t/\log Y)^{-1}(1+O_{\theta_0}(1/L))$ on the contributing support, and the other reciprocal-prime measures converge to $ds/s$. The last-prime endpoints are treated by bounding a small boundary strip by its reciprocal mass times $O_{\theta_0}(S I_f/\log Y)$, then shrinking it. This is uniform even when $I_f$ is small because $W\ge0$.

The mean of $K_\ell(q-h)$ over $q$ a unit is
$$
 g_\ell(p)=\frac{1-u_\ell(p)}{\ell-1}.
$$
This follows by summing the roots over all $q$ except zero. Higher powers have mean zero since every lift of $x$ at a solution $F(x)+h=q\bmod\ell^i$ determines one lift of the unit $q$. This also works at 2 and at primes dividing $A$. By CRT only squarefree $r$ survive, with coefficients $g_r=\prod_{\ell\mid r}g_\ell$.

Over unit residues of $p$, $\mathbb E g_\ell=(r_\ell-1)/(\ell-1)^2$ for $\ell\nmid a$, by summing $u_\ell(p)$ over $p\ne0$. At $\ell\mid a$ it is $(1-r_\ell)/(\ell-1)$. Outside the finite bad set $|g_\ell|\le 1/(\ell-1)$. Thus
$$
 \prod_\ell(1+2|\mathbb E g_\ell|+\mathbb E g_\ell^2)<\infty.
$$
All terms in $S_X(p)$ occur in $\sum_{r\le L^{D_1}}g_r(p)$ for large $X$, by the prime number theorem and $D_1>2$. The remaining terms have a prime above $\log\log X$. The mean square of their sum over primes in $I$ tends to zero by Siegel–Walfisz on each pair of moduli up to $L^{2D_1}$ and the absolutely summable bound just given. The second moment of the short product is bounded in the same way. This controls the shared integral's relative error before taking any signs in $p$. Cauchy–Schwarz proves (13) and the mean of $S_X$ is $\mathcal C_{a,P}+o(1)$. Conditioning on fixed reduced classes changes only the finitely many local expectations indicated in §1.

## 6. The sieve and its two boundaries

Here are the details needed to use the comparison with signed shifts, following the reconstruction in [the earlier factor distribution argument, §5](../round4/moments.md) and [GMPP §§9–10](https://arxiv.org/pdf/2610.41356v1#page=49).

**Boundary bound.** Let $0.45\le u\le v\le1.05$ and $z=X^{1/1000}$. On an $I,K$ box the number of pairs with prime $p$, no prime below $z$ dividing $q=Q_p(k)$ and some prime divisor of $q$ in $[X^u,X^v]$ is
$$
 \ll (v-u+1/L)|I||K|/L^2 +O(X^{1.88}).                           \tag{14}
$$
Fix such a divisor $l$. For fixed residues of $p,k$ modulo squarefree $d<X^{1/40}$, counting both as integers with $l\mid q$ gives
$$
 \frac{|I||K|}{ld^2}
     + O\big((X/(d\sqrt l)+\sqrt l)L^2\big).
$$
Indeed the nonzero additive frequencies modulo $l$ give linear sums in the $p$ progression with total absolute value $O(l\log l)$ since $l\nmid ad$. The quadratic progression in $k$ costs $O((1+X/(dl))\sqrt l\log l)$ by complete periods and Fourier completion since $l\nmid 2Ad$. The rounding in the zero frequency fits the error. Sieve out primes $t<z$ not dividing $2aA$ where $t\mid p q$. There are $2t-r_t$ bad pairs, at most $2^{\omega(d)}d$ in the CRT product. The [Selberg upper sieve](https://arxiv.org/pdf/math/0209360#page=11) with divisor cutoff $X^{1/80}$ gives the mass times $O(1/L^2)$ and a remainder weighted by $3^{\omega(d)}$. Indeed the local bad probabilities are $\le 2/t$ and their survival product is $\ll1/L^2$. The mean log of the product of independently selected primes with these probabilities is at most $2\log z+O(1)$, so the sieve denominator retains at least half the unrestricted mass by Markov. The summed remainders are $\ll X^{1.05+0.775+2/40+o(1)}$ and the prime reciprocal sum is $\ll v-u+1/L$. Omitting $l$ altogether gives the analogous rough-pair bound $\ll |I||K|/L^2 +O(X^{1.1})$ for arbitrary subboxes by elementary CRT rounding.

**Transfer of sifted sums.** Let $V=Y^{\delta/4}$, $Z=Y^{1/4-\delta}$, $U_0=Y^{1/2-\delta}$ and $\rho_Z(t)$ indicate no prime below $Z$ divides $t$. With unmarked quotient $v$, each sum
$$
 \sum_{v,l_1,\ldots,l_j} E_{v l_1\cdots l_j}\rho_Z(v)
             \prod_{i=1}^j c_i(l_i)                               \tag{15}
$$
is negligible for the following choices of distinct marked primes and bounded independent weights. Take $j=0$, or $j=1$ with $Z\le l_1\le U_0$, or $j=2$ with $Z\le l_1\le Y^{0.38}$ and $Z\le l_2\le Y^{0.34}$. Expand $\rho_Z(v)$ by inclusion-exclusion over squarefree $d\mid v$ supported below $Z$. For $d\le V$ estimates 1–2 apply, using $d_1=d l_1,d_2=l_2$ for $j=2$. The factor $l_1$ is uniquely recoverable and $l_2$ avoids $2A$. For $d>V$ take the shortest increasing prefix of its prime factors with product $w>V$. Thus $w\le VZ$, $w/P^+(w)\le V$, $P^+(w)<P^-(d/w)$ where $P^+,P^-$ denote greatest and least prime factors. This characterizes the split. The last inequality separates at $O(\log Y)$ cost by finite Fourier expansion of a positive difference on a cyclic group of size $\lceil 20Y\rceil$, using $3\lceil Y\rceil$ as sentinel for infinity. Each nonconstant normalized coefficient is bounded by a constant divided by the absolute least residue. All other variables go in the large coefficient, which has at most a fixed divisor power in multiplicity. Estimate 3 applies since the small variable runs from exponent $\delta/4$ to $1/4-3\delta/4$ with power slack, even after dyadic splitting. This proves (15).

**Recovering the patterns.** For a fixed $\theta$ choose $\theta_0<\min(1/20,\theta/2)$ and $\delta$ sufficiently small in terms of it. In all counts of numbers supported above $Y^{\theta_0}$, repeated prime factors cost $\ll Y^{1-\theta_0}R^{3/2}$ up to a constant, negligible by §2, also with bounded tuple multiplicities. Work first with sizes relative to $\log Y$. All model counts in (15) expand into a bounded number of labelled prime tuples, dividing by the factorial of the number of unmarked factors. The quotient cannot be 1 since the marked product is $\le Y^{0.72}$.

* For labelled boxes with some factor in $[Y^{\theta_0},Z)$ split at $Z$ and use the first such label as the small squarefree variable of estimate 3. The other factors form the independent large coefficient. This gives (13) for these actual boxes.
* For all factors at least $Z$ there are at most four. A four-factor tuple contains a prime in the band $[1/4-\delta,1/4+3\delta+O(1/L)]$. By (14) its actual count is $O(\delta+1/L)$ in units $|I||K|/L^2$, with negligible additive error. Its model mass is also $O(\delta)$ in the limit by (13) and bounded simplex density. In using (14) the smooth support may be inside an enlargement of $K$ by a fixed factor.
* For three factors, with smaller sizes $s\le t$, partition $s\ge1/4-\delta,\ s\le t,\ s+2t\le1$ into a fine rectangular grid. Here $s\le1/3$ and $t\le3/8+\delta/2$. Use (15) with two marks, $l_2$ the smaller, $l_1$ the middle. On interior cells a prime quotient must be the largest factor for large $X$. A composite quotient gives four factors, already bounded. Boundary cells are controlled first by their positive actual counts via (15) and (13) with all shift signs 1. The extra triple mass tends to zero with the mesh. Each four-factor tuple occurs at most 12 times over the grid, so its cost is independent of the mesh. Approximate continuous weights on interior cells by constants.
* For two factors, use (15) with one mark and subtract triples, counting all marked coordinates in the specified interval. The same grid handles the subtraction by bounded multiplicities. There can be at most one marked semiprime factor $\le U_0$ since $U_0^2=o(Y)$. If both exceed $U_0$, the smaller is in $[1/2-\delta,1/2+O(1/L)]$, costing $O(\delta)$ in the limit by (14) and (13). Finally the unmarked sum in (15) minus the just determined composite counts gives the prime count.

All inequalities discarding sets apply to actual counts with signs removed. Formula (13) supplies the limiting model masses before using any positivity. Pass first to $X\to\infty$, then to mesh zero and $\delta\downarrow0$. The fixed cutoff $\theta$ can be imposed by a grid boundary, and the change from $\log Y$ to $\log q$ or a uniformly $o(1)$ perturbation of the cutoff costs a vanishing boundary mass. The prime atom is counted whole. Dividing labelled tuples by $j!$ gives (3).

Finally partition $K$ into a bounded number of pieces fitting scales $Y\asymp X^2$ with $1/2<A(k+\beta)^2/Y<1$, leaving fixed room at both ends of the smooth support. This is possible by a finite overlapping cover of the fixed compact positive range of $k/X$. Sandwich each indicator by smooth functions transitioning over $|K|/L$ in $k$. The derivatives in the rescaled argument are of logarithmic cost and the total mass error in $S I_f$ is $O(|K|/L)$. For sharp intervals with signs, bound the difference on the actual sequence by the unsigned rough-pair estimate after (14). For a bounded continuous test use a fixed majorant for its absolute value. Taking $D>2b+4$ in (13) absorbs all additive errors. The comparison holds uniformly for arbitrary phases $\epsilon_p$. Choose them to give the absolute values in (1), and use $\log Y=2L+O(1)$. This completes the proposed proof.

## 7. Joint prime counts with one shared prime

An immediate further family has $r$ fixed quadratic expressions $Q_{i,p}(k_i)=P_i(k_i)+a_i p$ obeying §1, with separate variables $k_i\in K_i$ and a common prime $p\in I$. Define $u_{i,\ell}(p)$ as before. The number of tuples giving primes in all $r+1$ positions is
$$
 \frac{|I|\prod_{i=1}^r |K_i|}{L(2L)^r}
 \left(
  \prod_\ell\left[
  \frac1{\ell-1}\sum_{p_0\bmod\ell}^{*}
  \prod_{i=1}^r\frac{\ell-u_{i,\ell}(p_0)}{\ell-1}
  \right]+o(1)
 \right).                                                        \tag{16}
$$
All but finitely many factors equal $1+O_r(\ell^{-2})$ by expanding the product and using the individual first moments in §5. For instance (16) allows counting $p$, $p+2k_1^2+k_1$ and $3k_2^2+2p$ all prime. The product for this example is
$$
 \frac{15}{8}\prod_{\ell\ge5}
 \left(1+\frac1{(\ell-1)^2}
          -\frac{(\frac3\ell)}{(\ell-1)^3}\right).                \tag{17}
$$
The local means at 2 and 3 are $1$ and $15/8$. At larger primes the two discriminants are $1-8p$ and $-24p$. Writing $\chi$ for the Legendre symbol, their character product sums over the units to $-\chi(3)$ since $\chi((1-8p)(-24p))=\chi(192-24/p)$. The omitted residue is $192=64\cdot3$. This gives the last term in (17), which measures the dependence induced by the common prime. The variables $k_1,k_2$ range independently. Imposing $k_1=k_2$ would be a separate problem.

To justify this deduction let $Z_i(p)$ be the actual count multiplied by $2L/|K_i|$. For every fixed positive integer $m$, its $m$th moment over the primes in $I$ is bounded. Indeed sieve the $m+1$ variables $p,k_1,\ldots,k_m$ for the one family $i$ against $p\prod_{t=1}^m Q_{i,p}(k_t)$, omitting a fixed finite set including primes dividing $2a_i A_i$ and all primes $\le 2m+2$. The local survival probability is
$$
 (1-1/\ell)^{m+1}\frac1{\ell-1}\sum_{p_0\bmod\ell}^{*}
         \left(\frac{\ell-u_{i,\ell}(p_0)}{\ell-1}\right)^m
 =(1-1/\ell)^{m+1}(1+O_m(\ell^{-2})).
$$
Use the same upper sieve as in (14), with level $X^{1/40}$ and sifting primes below $X^{1/(1000(m+1))}$. The failure probability is at most $(m+1)/\ell$ by a union bound, so the same Markov estimate applies. There are at most $d^{m+1}$ bad classes per modulus and rounding per class costs $O_m((X/d)^m)$. The total error is $\ll X^{m+1/20+o(1)}$ and the main bound is $O_m(|I||K_i|^m/L^{m+1})$. Repetition of the $k_t$ is allowed. This proves the moment bound.

The short products $S_{i,X}(p)$ have all fixed positive moments bounded by the same local expectation and Siegel–Walfisz on the primorial. Interpolation of (1) with these bounds gives $Z_i-S_{i,X}\to0$ in every fixed finite absolute moment. Telescoping the difference of products and applying Hölder gives (16) by CRT. On the set where $S_{i,X}>0$, all fixed moments of its reciprocal are likewise bounded in the unconditioned average with the zero terms omitted. For the finitely many obstructing primes use the finite restricted average, and elsewhere expand $(1+g_\ell)^{-m}$ whose expectation is $1+O_m(\ell^{-2})$. Thus the relative error $Z_i/S_{i,X}-1$ also tends to zero in every fixed finite moment on admissible prime shifts whenever these have positive limiting proportion. These statements use the finite product of §1. They do not require convergence estimates for the infinite singular series of an individual shift.

## 8. Interpretation and prior work

For a fixed region with boundary of area zero in positive bounded $(p/X,k/X)$ coordinates, the same aggregate law follows by rectangular approximation. In the original variables $p=n+k$ this linear map has determinant 1. In particular one may average $n+k$ and $a n + A k^2+(a+B)k+C$ on $X\le n<2X,\ 1\le k<n$. The main term is $3\mathcal C_{a,P} X^2/(4L^2)$ for primes. The edge $k\le\varepsilon X$ is harmless by the rough-pair estimate, except when a prime $q<X^{1/1000}$, including near cancellation for $a<0$. Such a positive $q$ forces $k=O(\sqrt X)$ and costs $O(X^{3/2})$ trivially. A fixed residue restriction on $n,k$ can be converted to one on $p,k$. Arbitrary signs on $n=p-k$ would entangle the shift and the quadratic argument and are outside the proved comparisons.

The expected local constants for affine combinations are already in [Lyall and Rice, §5, Theorem 3](https://arxiv.org/pdf/1103.5030#page=9). They bound both primes by the same parameter. At that parameter $X^2$ the total volume is of order $X^3$, while the present volume is $X^2$. [Matthiesen, Teräväinen and Wang, Theorem 1.1](https://arxiv.org/pdf/2405.12190#page=2) also uses the longer base range for the corresponding quadratic patterns. [Blanco-Chacón, McGuire and Robinson, Theorem 1.4](https://arxiv.org/pdf/1707.06014#page=2) study $m^2+m+p$ in a longer shift range. [GMPP](https://arxiv.org/abs/2610.41356v1) supply the essential analytic ideas at the critical scale for the pure square. I found no indexed theorem giving all of (1)–(3) in this range and make no priority claim. This proof addresses varying shifts. No fixed univariate quadratic is proved to take infinitely many prime values.

[Finite checks](quadratic_check.py) exercise the local factors, the model completion, the reciprocity phase, and the transformed bilinear identity. They do not verify the analytic estimates.

# A proposed lower bound below the critical scale

> [Audit update](audits/README.md) · The [independent computation](audits/mass.md) confirms the integral margin. The [transfer review](audits/transfer.md) gives two counterexamples to intermediate steps in the input literature and proposed repairs that still need independent review.

**Status.** This is a candidate deduction from [Grimmelt, Merikoski, Pandey and Pascadi (GMPP), v1, Definition 1 and Propositions 2.1–2.4](https://arxiv.org/pdf/2610.41356v1#page=5). It needs independent review, especially the use of Proposition 2.3 for weighted divisors. [The earlier input audit](../audit/inputs.md) describes a support error in the proof of Proposition 2.2 and a proposed repair. The earlier critical-scale argument did not need Proposition 2.3. I take the four estimates as stated, without claiming to have verified their proofs.

## 1. Proposed theorem

Write $X$ for the size of the polynomial argument and $L=\log X$. For $X^\alpha\le H\le X$, all but $O_A(H/L^A)$ integers $1\le h\le H$, $h\equiv3\bmod8$, obey
$$
 \#\{x\in I\cap\mathbb Z_{\rm odd}:(x^2+h)/4\text{ is prime}\}
 \ \ge\ \kappa\,\frac{|I|}{4L}\,\mathfrak S_4(h),\qquad
 \mathfrak S_4(h)=2\prod_{\ell>2}\left(1-\frac{(-h/\ell)}{\ell-1}\right).
 \tag{1}
$$
Here $(\cdot/\ell)$ is the Legendre symbol, products run over primes in increasing order, $A>0$ is arbitrary and fixed, and $I\subset[X,5X]$ is any interval of length at least $\epsilon X$ for fixed $\epsilon>0$. The same exceptional set works simultaneously for all those intervals at a given $X,H$. Constant factors in the range of $H$ are harmless. A further variant allows any $1\le h\le H$ and counts primes $x^2+h$ with all integer $x\in I$. Replace $|I|/(4L)$ by $|I|/(2L)$ and use $\mathfrak S_1(h)=\mathfrak S_4(h)/2$, with the odd-prime formula extended to every positive $h$.

| $\alpha$ | Shift exponent relative to output size $X^2$ | $\kappa$ | Certified lower bound on sieve integral |
|---:|---:|---:|---:|
| 0.770 | 0.385 | 0.03 | 0.031298 |
| 0.774 | 0.387 | 0.08 | 0.089254 |
| 0.780 | 0.390 | 0.16 | 0.160822 |
| 0.800 | 0.400 | 0.32 | 0.325707 |

For example, with $X^{0.77}\le P\le X$, all but $O_A(P/L^A)$ primes $P\le p<2P$ have
$$
 \#\{X\le k<2X:k^2+k+p\text{ is prime}\}
 \ \ge\ 0.03\,\mathfrak S_4(4p-1)\frac{X}{2L}.
$$
Neither $4p-1$ nor $h$ needs to be squarefree. The conclusion is a one-sided lower bound for almost every shift.

More generally consider
$$
 Q_p(k)=k^2+Bk+ap+C,\qquad
 4Q_p(k)=(2k+B)^2+h_p,\qquad h_p=4(ap+C)-B^2 .
$$
Allow $B,C$ to vary with $X$, with $B$ odd, $|B|\le X$ and $a+C$ odd. Take $1\le |a|\le L^D$ for any fixed $D$, and suppose $1\le h_p\le P L^{D'}$ throughout $P\le p<2P$, for fixed $D'>0$ and $X^\alpha\le P\le X$. Applying (1) with the shift bound enlarged by that logarithmic factor is legitimate by the fixed exponent margins below. The map $p\mapsto h_p$ is injective and the exceptional estimate absorbs the logarithmic enlargement on increasing $A$. This gives the same conclusion with $\kappa,\mathfrak S_4(h_p)$ for $X\le k<2X$. If $a+C$ is even then every value for odd $p$ is even. For even $B$, use the ordinary-square version on $x=k+B/2$, shift $ap+C-B^2/4$ positive in the same range, and omit the parity condition on $a+C$. One can replace $[X,5X]$ in (1) by any fixed compact positive range times $X$.

For clarity, when taking a mean over odd prime inputs, put $\Delta=B^2-4C$ for odd $B$. The local factors of $\mathfrak S_4(h_p)$ averaged over unit classes of $p$ are
$$
 2\quad(\ell=2),\qquad
 1-\frac{(\Delta/\ell)}{\ell-1}\quad(\ell>2,\ \ell\mid a),\qquad
 1+\frac{(\Delta/\ell)}{(\ell-1)^2}\quad(\ell>2,\ \ell\nmid a).
$$
Indeed the complete affine character sum is zero for $\ell\nmid a$, and removing $p=0$ removes $(\Delta/\ell)$. For even $B$ change the factor at $2$ to 1. For $Q=k^2+k+p$ the factors reproduce the constant of [the critical-scale note](../audit/critical-scale.tex). Equation (1) uses the separate local product for each shift, so it requires no replacement by a mean on a varying family.

[GMPP Theorem 1.2 and footnote 1](https://arxiv.org/pdf/2610.41356v1#page=2) give 0.400 with constant 0.098 for the ordinary shifted square and mention an unverified suggestion of 0.391 with constant 0.0001953. The proposed 0.385 would improve that exponent, subject to checking the argument. [Blanco-Chacón, McGuire and Robinson, Theorem 1.4](https://arxiv.org/pdf/1707.06014#page=2) study the polynomial $k^2+k+p$ with a much longer shift range and a squarefree condition. [Zhou, Theorem 1.2](https://arxiv.org/pdf/1704.01908#page=2) takes the shift length above the square-root scale by logarithmic factors for a shifted monomial. I make no priority claim.

## 2. Minorant and its pointwise proof

Localize $x^2$ by a fixed nonnegative smooth $f(x^2/Y)$ supported strictly inside $(1/2,1)$, with $Y\asymp X^2$. The output $q$ lies in $[Y/8,Y)$ for large $X$ in either variant. All sizes below are logarithms to base $Y$. Write
$$
 \nu_0=(1-\alpha)/2,\quad v=\nu_0+0.0001,\quad
 w=1/4-v/2,\quad z=w-v,\quad u=2w-0.0001,\quad b=1/2-2v ,
$$
and use capitals $V,W,Z,U$ for $Y$ raised to the corresponding exponents. Set
$$
 G=[z,v),\quad C_*=(w,u),\quad S=(w,b),\quad
 E=G\cup(w,\infty),\quad J=[z,w/2).
$$
Endpoints can be assigned consistently, for instance remove every factor in $[v,w]$. First work with squarefree $q$ having all prime sizes in $E$ and at most one size in $J$. Let $g,c,s$ be the numbers of prime factors in $G,C_*,S$. Write
$$
 D(q)=\sum_{d\mid q}\Psi_Y(d),
$$
where $0\le\Psi_Y\le1$ is smooth, equals 1 on $[U,\sqrt Y]$ and vanishes outside $[U/2,2\sqrt Y]$. Choose fixed smooth transitions in the two endpoint ratios. Define the weight
$$
 M(q)=\left(1-g+\binom g2\right)(1-c-D(q))-\binom g3
                  +(1-g)\binom s2 . \tag{2}
$$
Set it to zero on excluded outputs. This is bounded uniformly, since $z$ is bounded below.

**Claim.** $M(q)\le 1_{\mathbb P}(q)$. For $g\ge1$ the part independent of $c,D,s$ is $-\binom{g-1}{3}$, and the remaining terms are nonpositive. For $g=0$ and $q$ prime the value is 1. For a composite with $s\le1$, either $c\ge1$ or the least prime factor lies in $[U,\sqrt Y]$. This suffices.

For $s\ge2$ every pair of $S$-primes gives a division of $q$ into two parts both at least $U$. The pair has size $\ge2w>u$ and its complement has size $\ge1-2b-O(1/\log Y)>u$. The smaller part contributes to $D$. Two such pairs give distinct divisions unless they are complementary pairs of a product of exactly four $S$-primes. Thus $D\ge\binom s2$ except in that case, where $D\ge3$, $c=4$, and $1-4-3+6=0$. This proves the claim.

The choice of $G$ lets us keep primes below the Type II interval. A marked prime of $G$ can start the product in the inclusion-exclusion split below. Two primes in $J$ already form a Type II variable since $2z>v$. These two facts allow the improved parameters.

## 3. Comparison, including the extra divisor input

Use the sequences $a_m,b_m$ of GMPP Definition 1 with $|\gamma_h|\le1$ on the allowed shifts, and zero elsewhere. Write $\eta=0.000005$, $R=Y^{\eta/100}$, $H=Y^{1/2-\nu}$, so $\nu\le\nu_0+o(1)$ and $\nu\ge-o(1)$. In the divided case use $A_q=1_{q\ {\rm odd}}a_{4q}$, $B_q=1_{q\ {\rm odd}}b_{4q}$. In the ordinary case use $A_q=a_q,B_q=b_q$. Put $E_q=A_q-B_q$. We seek errors saving a fixed power over $H\sqrt Y$ in this section.

Here and below $K_r(t)$ denotes the GMPP quadratic Gauss kernel, whose sum over $r\mid d$ counts roots modulo $d$. Explicitly $K_r(t)=r^{-1}\sum_{a\bmod r}^{*}\sum_{y\bmod r} e^{2\pi i a(y^2-t)/r}$, with the star selecting units. It equals $(t/r)$ at odd squarefree $r$. On $t\equiv1\bmod8$ the $2$-power values from exponent zero are $(1,0,1,2,0,\ldots)$. Here $\sum_{d\mid q}$ denotes summation over multiples $q$ of the fixed $d$. The three Type I comparisons used here follow from Propositions 2.1, 2.2 and 2.3. In the divided case take odd squarefree moduli $d$ and use
$$
  \sum_{d\mid q} A_q=\sum_{2d\mid m} a_m .
$$
Indeed an even $x^2+h$ forces $x$ odd and $x^2+h\equiv4\bmod8$. The identity needs a correction for the model. With $I_f=\int_0^\infty f(t^2)\,dt$, the two model zero frequencies per shift, before multiplication by $\gamma_h$, are
$$
 \frac{\sqrt Y I_f}{2d}\sum_{r\mid d,\ r\le R}K_r(-h),
 \qquad
 \frac{\sqrt Y I_f}{8d}\sum_{i=0}^3 c_i
     \sum_{r\mid d,\ 2^ir\le R}K_r(-h),\qquad (c_0,c_1,c_2,c_3)=(1,0,1,2).
$$
Their difference uses only $R/8<r\le R$. Smooth progression summation is valid since all these $d$ are at most $Y^{0.74}$ including fixed factors. The period is at most $8dR$, so nonzero Poisson frequencies save arbitrary powers. For the correction the additive large sieve and Cauchy–Schwarz give, after summing multiples $d$ of $r$ with any fixed divisor-power multiplicities,
$$
 \ll Y^{o(1)}\sqrt Y\left(H/\sqrt R+\sqrt{HR}\right).
$$
This follows from the squared Fourier coefficient norm $\le 2$ of $K_r$ and $\sum_{r\sim T}|\sum_h\gamma_hK_r(-h)|^2\ll(H+T^2)H$. See also [the division argument in Section 3 of the note](../audit/critical-scale.tex). The ordinary case has no correction.

Concretely the comparisons permit the following sums.

* Proposition 2.1 handles a single squarefree modulus of size $\le Y^{1/2-\eta}$, counting the factor 2 in the divided case.
* Proposition 2.2 handles two coprime squarefree factors of sizes $Y^{a_1},Y^{a_2}$, with independent divisor-bounded weights, for $a_1<1/2-\nu-\eta,\ a_2<3/8-3\nu/4-\eta,\ 2.5a_1+3a_2<2-\eta$. Include 2 in the first factor in the divided case.
* Proposition 2.3 permits summation over $d_0\le Y^{1/4-\eta}$ with divisor-bounded weights, and over $l$ with $\mu^2(d_0l)\psi(d_0l/M_0)$ for $M_0<Y^{1-\eta}$ and fixed smooth $\psi$ compactly supported in $(1,2)$. In the divided case include 2 in $d_0$ so $l$ must be odd. The correction above uses the total odd modulus $d_0l/2$.
* Proposition 2.4 bounds $\sum_{t,n}\beta_t\lambda_n E_{tn}$ with $V\le t\le W$ squarefree and separate divisor-bounded weights. In the divided case take $m=4n$ in the large coefficient and restrict both factors to odd numbers. Dyadic $m\sim M_0$ gives $Y/M_0\asymp t$ with fixed slack between $Y^{\nu+\eta}$ and $Y^{1/4-\nu/2-\eta}$. Also $\nu<1/6-2\eta$. The saving is $Y^{-\eta/400+o(1)}$.

All sizes invoked with fixed multiplicative constants have strict exponent margins. The first three inputs have saving $Y^{-\eta/200+o(1)}$ before the correction.

### Square factors and separating coprimality

For any fixed $\xi>0$, divisor-bounded weights supported on $q$ divisible by some $r^2$ with $r>Y^\xi$ can be discarded at power-saving cost, on $A$ and on the **signed** sum with $B$. For $r\le\sqrt H$, fixing $x$ leaves $O(H/r^2+1)$ shifts. For $r>\sqrt H$ use $|A_q|\ll1+H/\sqrt Y=Y^{o(1)}$ by spacing of squares. The bounds are $\ll Y^{o(1)}(\sqrt Y H/Y^\xi+Y/\sqrt H)$, sufficient since $H\ge Y^{0.385-o(1)}$.

For $B$ freeze the smooth kernel at zero shift, costing $O(Y^{o(1)}H^2R^{3/2}/\sqrt Y)$ by differentiation. If $a(q)$ is any divisor-bounded weight supported on these $q$, then $\sum_q|a(q)|^2\le Y^{1-\xi+o(1)}$. On a dyadic block $r\sim T\le R$ the Gauss bound and additive large sieve in $h,q$ give
$$
 \ll T^{-1/2}((H+T^2)H)^{1/2}
 \left((Y+T^2)Y^{-1}\sum_q|a(q)|^2\right)^{1/2}.
 \tag{3}
$$
Frequencies multiplied by 4 have multiplicity at most four. Since $R^2=o(H)$ this suffices. This proof estimates the sum with the assembled coefficient $a(q)$, never the termwise absolute value of the model.

When a Type II split needs $(t,l)=1$, expand via $\sum_{r\mid t,\ r\mid l}\mu(r)$. For $r\le Y^{\eta/1000}$ the separate divisibility constraints cost fewer terms than the Type II saving. Larger $r$ force $r^2\mid q$ and are negligible by the preceding paragraph, with all multiplicities divisor bounded. This matters because the squarefree condition in Proposition 2.3 spans both sides of a split.

## 4. Transferring the minorant

Begin by requiring just $Z$-roughness, meaning that every prime factor is at least $Z$. Square factors on this support are negligible. At this preliminary stage use the same mark intervals as in Section 2, but allow primes in $[v,w]$ and more than one prime in $J$. Expand (2) into its terms. A binomial coefficient counts unordered distinct marks, implemented by ordered labels and a factorial. Every mark is a prime $\ge Z$. Write $\rho_Z(n)$ for the roughness indicator. Ordinary inclusion-exclusion for $\rho_Z$ uses squarefree products of primes $<Z$, omitting 2 only in the divided case.

**No balanced divisor.** The possible mark patterns are up to three $G$-primes by themselves, one $C_*$-prime with up to two $G$-primes, or two $S$-primes with up to one $G$-prime. Expand $\rho_Z$ on the remaining factor. If a gap prime is marked, designate the first such label $r$ as a starting factor. Otherwise put $r=1$. For the inclusion-exclusion product $d$ split at $rd=V$.

When $rd\le V$, unaccompanied $G$-marks give a total modulus at most $V^3$ and use Proposition 2.1. For a $C_*$-mark with no $G$-mark use the same proposition at $UV=Y^{0.4999}$. For a $C_*$-mark with one or two $G$-marks put the $C_*$-prime on the first side and the other marks and $d$ on the second. For two $S$-marks put $rd$ with the first mark. The respective exponent pairs for Proposition 2.2 are bounded by $(u,2v)$ and $(b+v,b)$. They fit all three constraints as checked by the certificate. All grouped multiplicities are divisor bounded. The restriction $rd\le V$ is internal to one coefficient. Distinct $S$-marks are enforced by coprimality.

When $rd>V$, append to $r$ the shortest increasing prefix of the prime factors of $d$ that takes the product $t$ above $V$. Then $V<t\le VZ=W$. The last appended factor is distinguished from $r$ by being below $Z$. The condition that the preceding product is $\le V$ belongs to $t$ alone. The condition that all remaining factors of $d$ exceed the last one separates at logarithmic cost by finite Fourier inversion of a positive difference on a cyclic group of order $>4Y$ and $O(Y)$, with sentinel $\lfloor Y\rfloor+1$ for an empty remainder. The normalized coefficients have absolute sum $O(\log Y)$ by the geometric series. Distinctness across sides of the split can be omitted at the square-factor cost above for marked primes. All remaining variables enter the large coefficient of Proposition 2.4.

**Balanced divisors with up to two $G$-marks.** This step extends [GMPP Lemma 9.5](https://arxiv.org/pdf/2610.41356v1#page=49). For each assignment of the marks to the two sides write
$$
 q=R_1 k R_2 n,\qquad \Psi_Y(R_1k)\rho_Z(k)\rho_Z(n),
$$
with $R_i$ the products of the assigned marks. Let $r$ be the first marked prime, or 1 if none. As before repeated primes on rough support are negligible. First expand $\rho_Z(n)$ using $d_2\mid n$. For $rd_2>V$ start the prefix with $r$, using the same Type II argument. If $r\mid R_1$, the smooth cutoff depending on both sides separates by Mellin inversion, as explained below.

For $rd_2\le V$ insert $\mu^2(R_1R_2kd_2)$, which changes nothing up to the square-factor error because $k$ is rough and $d_2$ is supported below $Z$. Expand $\rho_Z(k)$ using $k=d_1 l$. For $rd_1d_2>V$ start with $r$ and use the prefix from $d_1d_2$. The primes of the prefix carry labels for membership in $d_1,d_2$. The comparison $rd_2\le V$ separates by the same positive-difference Fourier trick, comparing one side with the floor of $V$ divided by the other. The condition that the appended prefix factors precede the remaining factors is handled as above. To see the separation explicitly write $d_i=t_i e_i$ with $t=r t_1t_2$. The prefix tests use $t$ and the largest prime of $t_1t_2$, the last comparison uses that prime and the smallest prime of $e_1e_2$, and the other comparison is $rt_2\le\lfloor V/e_2\rfloor$. The remaining Type II variable is $(R_1R_2/r)e_1e_2 l(n/d_2)$, and the smooth factor depends on a product of $t_1$ times the marked starting factor if assigned to the first side, and a quantity involving only this remaining variable and its factorization. In $\mu^2(R_1R_2d_1d_2l)$ the condition internal to each side stays there, and the cross-coprimality with $l$ is handled by the truncated Möbius sum following (3). Any repeated marked prime costs the same square-factor error. These are all the cross-conditions.

Finally for $rd_1d_2\le V$ the total modulus before $l$ is
$$
 d_0=eR_1R_2d_1d_2\le 2V^2,\qquad
 e=2\text{ in the divided case},\quad e=1\text{ otherwise}.
$$
This is the benefit of starting with $r$. The size fits Proposition 2.3 because $2v\le0.2302$. The coefficient on $l$ contains exactly $\mu^2(d_0l)$. The variable $d_0l=eR_2d_2(R_1d_1l)$ is at most $4V^2\sqrt Y<Y^{0.74}$ on the smooth support, and the multiplier of a fixed $d_0$ has divisor-bounded multiplicity.

For precision about smoothing, the Mellin transform of $\Psi_Y$ on the imaginary axis is $O_j((1+\log Y)(1+|t|)^{-j})$ by the smooth transitions. Thus $\Psi_Y$ of a product can be separated at logarithmic cost in Type II. For Proposition 2.3 first partition $d_0l$ smoothly into $O(\log Y)$ ranges with a fixed bump supported inside $(1,2)$ at each scale $M_0$. A geometric partition with ratio strictly below 2 suffices. Mellin-invert $\Psi_Y(d_0l/(eR_2d_2))$, leaving a phase on the $d_0$ coefficient and the bump times $x^{it}$ at $x=d_0l/M_0$. Proposition 2.3 for fixed smooth tests implies a polynomial bound in $1+|t|$ after sacrificing half its saving. Indeed, on the Fréchet space of smooth functions supported in a fixed compact subset of $(1,2)$, take the family of linear functionals given by that proposition, with arbitrary phases on the outer $d_0$ sum, divided by $H\sqrt Y\,Y^{-\eta/400}$. Pointwise boundedness follows from the stated estimate, and the uniform boundedness principle gives a bound by finitely many derivative seminorms. Equivalently apply this argument along any sequence of parameter choices tending to infinity. Divisor multiplicities cost $Y^{o(1)}$. Rapid transform decay now justifies the integration. Apply the division correction to the original compactly supported sum. This finishes the transfer of the rough version of (2).

**Deleting the other patterns.** We must set the weight to zero on rough outputs containing a prime in $[v,w]$, or two primes in $J$. For the first event place the prime in the Type II variable. For the second use the product of the two primes, which lies strictly above $V$ and at most $W$. To avoid overcount, partition the finitely many ordered prime labels by membership in the size intervals, choose the first eligible label or pair by index, and divide by the factorial of the number of labels. All terms of (2) then have separate coefficients, with a possible $\Psi_Y$ of a subset product handled by Mellin inversion. Repeated factors are negligible by (3). Thus the full weight satisfies
$$
 \sum_q M(q) E_q \ll H\sqrt Y\,Y^{-\xi'}
 \tag{4}
$$
for some fixed $\xi'>0$, uniformly over the shift coefficients.

## 5. Evaluating the signed model and the exceptional set

Put $D_0=L^K$ with $K$ arbitrarily large and fixed. Let $\chi_h(n)=(-h/n)$ for odd $n$ and use only odd summation indices in the next formulas. Write
$$
 T_D(h)=\sum_{d\le D,\ d\ {\rm odd}}\frac{\mu(d)\chi_h(d)}{\varphi(d)},\qquad
 B_4(h)=\tfrac12\sum_{i=0}^3 c_iT_{D_0/2^i}(h),\qquad B_1(h)=T_{D_0}(h).
$$
For $j=4$ or $1$ according to the variant, the model has the form
$$
 \sum_q M(q)B_q=
 \frac{\sqrt Y I_f}{\sqrt j\log Y}\,(\mathcal M+o(1))
       \sum_h\gamma_h B_j(h)
 +O_A(H\sqrt Y/L^A).
 \tag{5}
$$
The real $o(1)$ is common to all shifts. The density $\mathcal M$ is the integral of (2), including its support conditions, under the ordered prime-size measures
$$
 \sum_{m\ge1}\frac{1}{m!}\,
    \frac{dt_1\cdots dt_{m-1}}{t_1\cdots t_m}
       \quad\text{on }t_i\in E,\ \sum t_i=1 ,
$$
where the prime atom has mass 1, at most one $t_i$ belongs to $J$, and $D$ counts subsets with size sum in $[u,1/2]$.

Here are details of (5). Freeze $f((jq-h)/Y)/(2\sqrt{jq-h})$ at $h=0$ as for (3). Formula (3) with all $q$ bounds the frequencies above $D_0$ by $O(H\sqrt Y/\sqrt{D_0})$. For smaller frequencies expand into ordered prime factors, and for fixed other primes of product $t$ use Siegel–Walfisz on the last prime in each unit class. Its size is $\asymp Y/t\gg Y^z$ on a contributing interval. The factor indicators give boundedly many subintervals and the extra smooth cutoffs have uniformly bounded variation. Partial summation gives error $\ll_A\sqrt Y/(tL^A)$ per residue after increasing the input saving. The reciprocal-prime sums for other factors are bounded on the fixed exponent ranges. One can include repeated labels while evaluating these sums and remove them by the square-factor estimate and (3). Over the polylogarithmically many residues and frequencies the error still saves any requested logarithmic power.

The common integral after summing over units is $\sqrt Y I_f(\mathcal M+o(1))/(j\log Y)$ by integration in the last prime and Mertens' theorem for the other prime reciprocals. Indeed $\int f(jv/Y)/(2\sqrt{jv})\,dv=\sqrt Y I_f/j$, and the last-prime logarithm divided by $\log Y$ equals $1-\log t/\log Y+O(1/\log Y)$. The limiting boundaries of proper subset sums have zero mass, including the two smooth transition regions. Retain that common integral until after summing the local factors. At odd primes the unit mean of $K_\ell(jq-h)$ is $-\chi_h(\ell)/(\ell-1)$ by subtracting the missing class $q=0$. All higher powers have zero mean since a lift of a root determines a unique lift of the unit $q$. At 2 the divided case gives the listed $c_i$, the ordinary case only the term at exponent zero. For the latter, over odd $q$ the mean number of roots modulo each power of 2 is 1 since exactly half the possible roots make $x^2+h$ odd. These means give $\sqrt j\, B_j(h)$ and hence (5).

### Passing to the full product

For either variant let
$$
 L_o(h)=\sum_{m\ {\rm odd}}\chi_h(m)/m,\qquad
 C_h=\prod_{\ell>2}\frac{1-\chi_h(\ell)/(\ell-1)}{1-\chi_h(\ell)/\ell}.
$$
Use the nonprincipal real character $(-4h/\cdot)$, which agrees on odd arguments and vanishes on even arguments. By the usual prime number theorem for each fixed character, $L_o(h)>0$ and $\mathfrak S_j(h)=\sqrt j\,C_h/L_o(h)$. The absolutely convergent product $C_h$ is bounded above and away from zero uniformly, and $L_o(h)\ll\log(2H)$ by periodicity. Thus $\mathfrak S_j(h)\gg 1/L$.

For each desired $A$ we can choose $K$ so that
$$
 \frac1H\sum_{h\le H}\left|T_D(h)L_o(h)-C_h\right|^2\ll_A L^{-A}
 \quad(D_0/8\le D\le D_0).
 \tag{6}
$$
This proof allows all integer shifts. To truncate $L_o$ at $D$, use [Pólya–Vinogradov for nonprincipal characters](https://w3.impa.br/~goncalves/NotesDavenport.pdf#page=46) and partial summation beyond $H^{3/4}$, with error $O(H^{-1/4}\log H)$. For $D<m,n\le H^{3/4}$, a nonsquare $mn$ gives a nonprincipal Jacobi character in $h$ with sum $O(\sqrt{mn}\log(2mn))$. The normalized total with weights $1/(mn)$ is $O(H^{-1/4}\log H)$. Square pairs contribute $\ll\log(2D)/D$ by writing $m=ra^2,n=rb^2$ with $r$ squarefree. The factor $T_D$ is $O(\log(2D))$ in absolute value by the elementary bound $\sum_{d\le D}1/\varphi(d)\ll\log(2D)$.

Multiply the two truncated series. Up to product index $D$ the coefficients are exactly those of $C_h$, whose coefficient at an odd prime power $\ell^a$ is $-\chi_h(\ell)^a/(\ell^a(\ell-1))$. The tail of this absolutely convergent series above $D$ is $O(D^{-1/2})$ by weighting its coefficients by the square root of the index. For the leftover finite product indices $D<n\le D^2$ the coefficient before $\chi_h(n)$ is $O_\epsilon(n^{-1+\epsilon})$. The same square-pair argument gives a mean square $\ll D^{-1+4\epsilon}\log(2D)$ for square products, and nonsquares cost $O_\epsilon(D^{2+4\epsilon}\log(2D)/H)$ by Pólya–Vinogradov. This proves (6) for $\epsilon=1/16$.

It follows that $B_j(h)/\mathfrak S_j(h)=1+O(1/L)$ outside $O_A(H/L^A)$ shifts, by increasing $K$. In (4)–(5) choose the conjugate phases of the individual errors for the common integral. The first absolute moment of those errors is then $O_A(H\sqrt Y/L^A)$ in total. Since $\mathfrak S_j(h)\gg1/L$, another application of Markov's inequality gives for all but $O_A(H/L^A)$ shifts the smoothed minorant count
$$
 (\mathcal M+o(1))\,\mathfrak S_j(h)\,\frac{\sqrt Y I_f}{\sqrt j\log Y}.
$$
This use of the common unexpanded integral needs no quantitative rate in the convergence of the simplex integral.

Finally $\sqrt Y I_f$ is the integral length in the $x$ variable and $\log Y=2L+O(1)$. A finite collection of smooth lower approximations supported on disjoint fixed intervals of $x/X$ inside the target interval captures an arbitrarily large fixed fraction of its length. Choose the grid in $[1,5]$ first, with mesh small compared to $\epsilon$ and to the strict margins of the table. Each cell fits a fixed $Y\asymp X^2$ with the required support. Sum the prime lower bounds on interior cells, taking the union of their fixed finite exceptional sets. This proves (1) given the mass check.

## 6. Reproducible certificate for the simplex integral

Run [scales_certificate.py](scales_certificate.py) with Python 3. [The output](scales_checks.txt) records the rational endpoints. The program uses integers throughout. The proof of enclosure is as follows.

Let $F_P(t)$ be the density at positive sum $t$ of the same ordered measures, now with weight $P(g,c,s)$, and keep separate states for zero or one label in $J$. The available weights, in code order, are
$$
 1,\quad g,\quad s,\quad c,\quad \binom g2,\quad\binom s2,
 \quad gc,\quad\binom g3,\quad\binom g2c,\quad g\binom s2,\quad gs .
$$
They count choices of marked labels, with distinct categories $G$ and $C_*$ when both occur, or $G$ and $S$. To compute $tF_P(t)$, write $t$ as the sum of its coordinates and cancel one denominator. A single label contributes its indicator at $t$, weighted by $P$. For two or more labels the removed label contributes $\int_E F_P(t-x)\,dx$ if unmarked, plus one integral for each marking category, over that category with one fewer mark. For example the extra terms for $g\binom{s}{2}$ are $\int_G F_{\binom{s}{2}}(t-x)\,dx+\int_S F_{gs}(t-x)\,dx$. This follows from the binomial identity for adding one label, and the number of choices of removed label changes $1/m!$ to $1/(m-1)!$. A removed low label consumes one unit of the state. Densities vanish for nonpositive arguments in this recursion.

For each cell $[i/N,(i+1)/N)$ the integral from a category $[a/N,d/N)$ uses earlier cells. For a lower bound sum the cells with indices $i+1-d$ through $i-a-1$. For an upper bound use $i-d$ through $i-a$. Clip negative indices to the positive support. These are respectively contained in and cover the moving integration interval. Divide by the upper or lower endpoint for $t$ and round outwards in units of $10^{-12}$. All category endpoints are grid points at $N=80000$. The prime atom is evaluated using the single-label term at $t=1$, with $E$ extending beyond 1. The other terms at that point are continuous. For singleton densities the cell enclosures apply almost everywhere. In particular a band excluding the single point $w$ may use the limiting value there when integrating. The atom at $t=1$ is included explicitly as above.

For the divisor term of (2), a split at sum $t$ leaves the complementary sum $1-t$. Choosing labels on the two sides cancels the binomial coefficient in the factorial denominators, so integrate the product of their densities on $u\le t\le1/2$. Combine only states with total count of low labels at most one. With $g=g_1+g_2$, the polynomial $1-g+\binom g2$ expands into $1-g_1-g_2+\binom{g_1}2+\binom{g_2}2+g_1g_2$. The complementary cell index is $N-1-i$ except at endpoints of measure zero. All individual densities are nonnegative, so signed interval arithmetic in this last combination and in (2) gives rigorous upper and lower enclosures.

[Separate finite checks](scales_sanity.py) test the minorant on a grid of labelled factor sizes, including ties, and the uniqueness of the two labelled prefix splits with toy sieve parameters.

**Limit of the evidence.** This certificate checks the integrals and exponent inequalities. It does not verify the analytic comparisons or establish priority. The main new steps for independent examination are the marked start of the greedy split, the balanced divisor transfer with two marked primes, and the subtraction of patterns with two low labels. Even if confirmed, the result does not give a theorem for a prescribed shift such as $p=41$, for a fixed row of Sun's problem, or for infinitely many prime values of one fixed irreducible quadratic.

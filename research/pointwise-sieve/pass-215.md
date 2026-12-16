# B215: Many signed dual frequencies and a three-prime lower at exponent .30

**R41 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B214](pass-214.md). Where indicated we use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. A narrow extension and a quantitative obstruction with the actual signs

Take the [B211](pass-211.md) test throughout $X^{.500}\le L<X^{.538}$, without a separated factor or a moving twist. There is a direct bound
$$
 |\mathcal D(b)|\ll sX^{1-.000002}\qquad
                 (L\ge T^2 X^{-.83275}).                            \tag{102}
$$
This includes every $L\ge X^{.53745}$ in this range, and at $L=X^{.500}$ covers only $T\le X^{.666375}$. The small extension comes from optimizing the cutoff in [B207](pass-207.md), not from a signed gain. Indeed take $H'=X^{.000022}T/L$; the derivative cost is $.000020$ per order, so sufficiently many integrations by parts pay the tail. B207's fourth power relative to $sX$, retaining the multiplicity cost, is
$$
 \ll X^{o(1)}\frac{(H')^3T}{Ms^2}(1+MH'/T)
 \ll X^{.000088+o(1)}\frac{T^4}{X^{1.6656}L^2}
 \ll X^{-.000012+o(1)}.
$$
Here $(D+s^2)/T\ll1$ and $1+MH'/D\ll R(1+MH'/T)$, more than paid by the original $R^{-4}$. This proves (102).

### A necessary obstruction in the unpaid region

Return to $H=X^{.0001}T/L$ and [B212](pass-212.md)'s $K=X^{.0002}D/M$. Suppose along a sequence $|\mathcal D(b)|\ge sX^{1-o(1)}$. Use all the cuts of [B214](pass-214.md) with the single primitive pair $(1,-1)$ and remove $(k,d)>X^{.040}$ by B213's cardinality check. Define
$$
 C_{r,d,k}(v)=\frac1{d s H}\Re\!\left[
 \widehat V(kM/d)\sum_{h,h',n,a;\,n',b}^{\rm retained}
 u_{n,f,a}\overline{u_{n',f,b}}\,
 e(-(h-h')Lv/f) S(k,w;d)\right].
$$
In particular $n\ne n'$, $|h-h'|>X^{.145}$, $|h+h'|>X^{.073}$ and **all** (100) exclusions apply. There must be one $R<X^{.026}$ and one common $v$ as in B211 with at least $X^{.8326}$ labels $(r,d,k)$ satisfying
$$
                 X^{-.038}\le C_{r,d,k}(v)\le X^{.00001}.            \tag{103}
$$
They can be taken on at least $X^{.6473}$ different original moduli, each with at least $X^{.1475}$ different $k$. This lower requires **positive real projections**, not just large absolute entries.

Indeed before the deletions B211 used a nonnegative square. All subsequent losses were bounded in absolute value, so for some common $R,v$,
$$
                  \sum_{r,d,k} C_{r,d,k}(v)\ge
            B_*X^{-o(1)},\qquad B_*=\frac{TR^2 s}H .
$$
The prefactor of the displayed sum in that square is exactly $1/B_*$. To bound its upper tail, first retain just the $h,h'$ restrictions and the $k$ mask. The later start, root-gcd and affine exclusions change the entries by $o(B_* X^{-.0005})$ in total absolute mass by B214's termwise CRT estimate and B212.

For the earlier entries use B214's separated expansions, now of subpower mass apart from the gcd sum. At fixed $r,d$ the complete inverse-variable estimate bounds each entry in modulus by
$$
 X^{o(1)}\left(1+\frac{E_{r,d}}{sH}\right),
 \qquad \sum_{r,d}E_{r,d}\ll X^{o(1)}R s^2H^2 .
$$
Here $E_{r,d}$ counts $ha=h'b\bmod d$ with $(h,n)\ne(h',n')$. The other collisions contribute $\ll X^{o(1)}sH/j$ when both frequencies are divisible by $j$, summable with the B214 coefficients. Each exceptional collision repeats only for common divisors of its two nonzero frequencies, at subpower cost; the total bound is B213's nonzero eliminant count. Thus the exceptional majorant even summed over $k$ costs $\ll X^{o(1)}KRsH=o(B_*X^{-.0005})$, by $KH/(sR^2)\ll X^{.0377}$ and $sH/D\ll X^{-.14}$. Consequently entries above the cap in (103) contribute negligibly, since their bounded part $X^{o(1)}$ is then absorbed by their exceptional majorant plus the later absolute changes.

Below the threshold, the positive contribution is at most $O(TK X^{-.038})\ll B_*X^{-.0003}$. Hence at least $B_*X^{-.00001-o(1)}$ labels satisfy (103). As $B_*/T\gg X^{.1476}$, dropping blocks $(r,d)$ containing fewer than $X^{.1475}$ such labels is harmless. Finally $B_*\gg X^{.8327}$ and $B_*/K\gg X^{.6474}$ by $ML\asymp X$, $T\le X^{.6851}$, and each modulus has subpower factorizations. This proves the assertions. Ruling out (103), or paying the full signed square on the remaining dyads, is open.

## B2. Genuine three-prime lower below the cube root by two margins in one rough population

On #003 take [B214](pass-214.md)'s $H=\lfloor X^{.30}\rfloor$, $R$, $z=X^{.298}$ and $M=n-k,P=n+k,Q=n+k^2$. For $y\asymp X$ let $a=\log z/\log y$ and define
$$
 \beta_j(y)=\frac1{j!}
 \int_{\substack{s_i>a\ (1\le i\le j)\\ s_j=1-\sum_{i<j}s_i}}
 \frac{ds_1\cdots ds_{j-1}}{s_1\cdots s_j}
 \quad(j=2,3),\qquad
 \beta=\beta_2+\beta_3,\qquad A=1+\beta .
$$
There is a fixed $\xi>0$ such that off $O(X^{1-\xi})$ starts $X<n\le2X$, simultaneously for all intervals $I\subseteq[H]$ and all triple-legal classes $k\equiv b\bmod r$, $r\le X^\xi$,
$$
 \boxed{\displaystyle (1-\beta(n)^2)L_0-O(HX^{-3\xi})\le N_3
       \le (1+\beta(n))L_0+O(HX^{-3\xi}),\qquad
 L_0=\frac{|I|S_3(n;r)}{r(\log n)^3}.} \tag{B}
$$
For $|I|\ge HX^{-\xi/2}$ this gives **at least $.22L_0$ genuine triples at one and the same offset per hit**, even dropping $k=1$. Indeed
$$
 \beta_2(y)=\log((1-a)/a),\qquad
 \beta_3(y)\le (1-3a)^2/(12a^2(1-2a)).
$$
For the second bound use the triangle area and $s_1s_2s_3\ge a^2(1-2a)$: the concave sum of logarithms takes its minimum at a vertex of the closed triangle. Since $a=.298+O(1/\log X)$ uniformly, the limiting upper bound for $\beta$ is below $.882939$, so $\beta<.883$ eventually and $1-.883^2=.220311$. The power error is $o(L_0)$ by [B198](pass-198.md). This is a **lower**, not [B205](pass-205.md)'s requested asymptotic, nor a statement for every start.

### One weight has both properties

Let $W(m)=(\log m)1_{P^-(m)>z}$ on the input hull. B214 proves it is an allowed companion in [B213](pass-213.md) by a decomposition of subpower cost. We now show that
$$
                         W(m)-A(m)C_R(m)
$$
is also an allowed **discrepancy** in B213. It is enough to establish the [B212](pass-212.md) translated integral bound and subpower pointwise size: those are the only properties of the discrepancy used in B213.

First work with
$$
 W_*(m)=\Lambda(m)+\log m\sum_{j=2,3}\frac1{j!}
                   \sum_{\substack{p_1\cdots p_j=m\\p_i>z}}1 ,
$$
with ordered primes. We may use this in place of $W$ in the integral. Indeed they agree except at proper prime powers and multiples of some $p^2$, $p>z$, hence at most $O(\sqrt X\log X+X/z)$ exceptions, with pointwise cost $X^{o(1)}$. The ordinary translated mean square on a length-$O(X)$ polynomial with these sparse reciprocal coefficients costs $\ll (U+X)X^{-2+o(1)}(\sqrt X\log X+X/z)$ by the harmonic sum over differences, where $U=X^{.705}$.

For $j=2,3$ the progression density of the corresponding term of $W_*$ on a unit class mod $q\le R$ is $\beta_j(y)/\varphi(q)$, up to prefix error $O(X^{1-.0297})$ on $[X/2,4X]$. To prove it split the primes into classes. On each class replace primes by $dt/(\varphi(q)\log t)$ one variable at a time, using [B150](pass-150.md)'s #003 estimate and partial summation. At fixed product $B$ of the other variables, the error is $\ll (4X/B)^{.90+o(1)}\ll (X/B) X^{-.0298+o(1)}$ since $4X/B\ge z$ on nonempty ranges. Summing or integrating $1/B$ costs logarithms, and the at most $q^3$ class choices cost $X^{3\cdot 10^{-8}}$; the displayed $.0297$ leaves slack after this loss. The $\varphi(q)^{j-1}$ legal tuples leave the claimed density by substituting $y=\prod t_i$, $s_i=\log t_i/\log y$ for $i<j$. Nonunits contain no tuples. On this hull $\beta_j$ has bounded variation and derivative $O(1/X)$ by translating and rescaling its simplex, whose denominators stay away from zero. Thus [B201](pass-201.md)'s progression formula with partial summation matches the density by $\beta_j C_R$. The normalized reciprocal sum of the difference at $|u|\le X^{.005}$ is $\ll X^{-.0297+o(1)}(1+|u|)$, sufficient in integrated square.

Above $X^{.005}$, for the prime tuples separate the smooth product cutoff by B212's log Fourier inversion (include the factor $\log m$), with additional height at most $X^{.002}$ up to negligible tails. On every dyad of length scale $K\gg z$, in a single class, the reciprocal prime polynomial is $\ll X^{o(1)}(K^{-.09}+1/|v|)$ for $X^{.005}/2\le |v|\le 3X^{2.11}$. Use [B202](pass-202.md)'s Perron shift with $-L'/L$ on $.91$ instead: the pole-removed logarithm there has derivative $O(\log X)$ by the same disk argument and Cauchy, the principal pole contributes $O(K/|v|)$ before normalization, and powers cost $K^{-1/2+o(1)}$. Partial summation removes the prime log. Thus B212's fourth-moment case applies directly, with $\mu>.295$ for the smallest scale. Up to $|v|\le X^{.10}$ the sup saving on that scale is still at least $X^{-.004}$ and the complementary ordinary mean square costs only a subpower. For $\beta_j C_R$ use B212's lone smooth calculation with bounded variation, integrating its first derivative range from $X^{.005}$ instead. These estimates absorb residue and divisor losses as there. The $\Lambda-C_R$ term is B212 itself. This proves its integral bound for the new discrepancy.

### Count both margins on exactly the same population

For the chosen test and start restrict to offsets with $Q$ **prime** and **both** $P^-(P),P^-(M)>z$. Call their number $T$ and the two subcounts requiring, respectively, $P$ prime or $M$ prime $T_+,T_-$. Then
$$
 T=A(n)^2L_0+O(HX^{-3\xi}),\qquad
 T_+=A(n)L_0+O(HX^{-3\xi}),\qquad
 T_-=A(n)L_0+O(HX^{-3\xi}).
$$
Indeed for $T$ use $W(M)W(P)\Lambda(Q)$. Replace the first $W$ by $A(M)C_R(M)$ by B213 against the easy companion $W(P)$, freeze $A(M)$ at $A(n)$ at cost $O(H/X)$ per coefficient, and replace the second $W$ against $C_R(M)$, freezing again. For either margin use $\Lambda$ on the required linear slot and $W$ on the other; **replace the prime first** by B213 with companion $W$, then replace $W$ against $C_R$. All three now use B214's same model evaluation. For all steps apply the B214 grid after shrinking $\xi$ so $30\xi$ is below each summed-error saving; $O(X^{10\xi})$ tests and Markov at $HX^{-3\xi}$ fit. Remove all starts meeting any proper power as there, so the three initial weights are nonnegative and equal to the relevant indicators times $(\log n)^3(1+O(X^{-.40}))$. Every prime in the two linear slots is larger than $z$. Consequently the intersection of these exact two subcounts is $N_3$. Now $T_++T_- -T\le N_3\le\min(T_+,T_-)$ gives (B). No independence of the two prime events is assumed.

**Mutual checks.** B2 checked the cutoff optimization, signed lower, collision tails and label counts. B1 checked the stopped weight, density and uniform vertex bound, translated moments, identical population and margins, nonnegative counts, powers and grid. Internal review only. Signed: sun_r41_b1 and sun_r41_b2.

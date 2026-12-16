# B190: Shorter signed expansion and the full reflected-sign label bound

**R36 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Both lanes use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Restore the numerical budget on a genuinely shorter expansion

On #003 keep [B189](pass-189.md)'s exact $H_c$, but take $c=.420$. Then
$$
 \boxed{\displaystyle\limsup_{\epsilon\downarrow0}\limsup_{n\to\infty}
     H_{.420}\le.00231\quad\Longrightarrow\quad
     \text{Council 185's non-gap upper } .00110.}                     \tag{79}
$$
Here $\beta<r\le.94975$, and **every nonzero term contains a middle prime**, since otherwise $w=1$ is retained and $r=s$. We have not proved the left side. This restores nearly all of B188's $.00232$ allowance while cutting away all moduli of exponent at least $.95$.

### Use the lower main term precisely where its kernel is large

In [B188 (77)](pass-188.md), $V'(x)>234$ for $.495\le x\le.5$. To see this, replace B188's quadratic minorant by
$$
      N'(x-t)\ge 4.9-14t-E(t),
$$
where $E$ starts at zero and takes successive values $.08,.25,.51,.91,1.5,2.4,4.7,38$ starting at $t=.18,.20,.22,.24,.26,.28,.30,.33$ respectively. Use B188's same mesh and one-sided endpoint rules with $t=(.495-z')_+$ on the cell $[z,z']$; the least cell margin exceeds $.003$. For $(b/a)\mathcal F$ the tail masses from these eight thresholds are at most
$$
          .108,.066,.039,.023,.013,.007,.0038,.0015
$$
respectively: use B188's $R_i$ sum starting at the integer part of $100t/a$, keeping the same final tail. Charge **increments** of $E$ to these upper bounds. The resulting derivative lower is greater than $234.8$ including the $-1$ for the $k_0$ term.

For $x=.5-bu$, $0\le u\le4$, we have
$$
 b\int_0^4 Y(.5-bu)\rho(u)\,du>.0000653.
$$
Take $L_i=1$ through $i=100$, then $L_i=\max(0,L_{i-1}-R_{i-101}/(i-1))$ up to $400$, rounding down to $10^{-12}$. These lower-bound $\rho(i/100)$ by its differential equation. Use the smaller endpoint value of the triangle and the right-end $L_i$ in each cell. With $V'>180$ elsewhere on the support and B188's $N'<5.2$, the lower part is now at most
$$
       .08(1.78107)\left(5.2(.00032)-234(.0000653)\right)<-.00194.
$$

### Charge the sieve radius on the actual pieces of the triangle

Repeat the B189 renewal calculation with $N=16000$ and $C=.420N$. Use
$$
\begin{array}{c|rrrrrrrr}
 D&.5089&.4989&.4889&.4789&.4689&.4539&.4389&.4364\\\hline
 B_D(.420)<&.182&.208&.243&.291&.363&.571&1.232&1.499
\end{array}
$$
The smallest remaining budget $D-t\ge.0164$ still permits $y\ge b$. For $m=1$ use the first five columns in order on the intervals with endpoints $.480,.491,.501,.511,.521,.531$, bounding the pre-crossing log modulus by the right endpoint. Multiply each upper by $1.98$ times the **exact** area of $Y$ on that interval. This gives less than $.000381$ in total.

For $m>1$ at the first level, use $D=.4539$ through $\log_n m\le.015$, hence a cost at most
$$
       1.665(.571)\left(.0625b+34(5.17)b^2\right)<.000336.
$$
Above this cutoff retain $D=.4389$ and use [B184 (70)](pass-184.md)'s tilt $\theta=1$ on the **whole tiny pattern**. This costs at most
$$
  1.665(1.232)e^{-12}\left(e(.0625)b+20000(5.17)b^2\right)<.0000021 .
$$
Later levels cost less than $10^{-9}$ by B189 with multiplier $1.499$. The omitted upper is thus below $.00072$. Together with the new lower credit this proves (79). Even the sufficient left side addresses only the specific middle-prime debit, not all of the three-factor exterior or every-start prime pairs.

## B2. Eight-variable polarization pays the full label sum

Keep [Council 185](handoff-185.md)'s notation and premise, $L=\log X$, $R=\exp(L^{.110})$, $W=\exp(L^{.120})$, largest dyadic $d\le R$, $H=\lfloor X^\eta\rfloor$ with $.0435<\eta\le.053$, and each fixed extractor $f=f_{d,z}$. For every fixed $B>0$ we obtain
$$
 \boxed{\displaystyle
 \sum_{\mathcal T}|\mathcal T|
 \sup_{b\bmod d,\ |A|,|u|,|v|\le1}d|T_b(A;u,v)|
                         \ll_{\eta,z,B} X R^{-B}.}                    \tag{B}
$$
This includes [B185](pass-185.md)'s retained tiles with $u=v=1_{\mathbb P}$, and for $B=2$ saves more than the required $1/(dL^{10})$. Here $T_b$ is the average over $n\in\mathcal T,k\in[H]$ of
$1_{k\equiv b\bmod d}A(n)u(n+k)f(n-k)v(n+k^2)$. We use (B) only for balanced signs on genuine hits, not to infer the existence of hits from a signed bound.

**Starting reduction.** Use the large and negligible conventions of [B186](pass-186.md). Outside [B172](pass-172.md)'s linear-output deletion with saving $W^{-1}$, even one tile violating a fixed $R^{-B}$ bound on $d|T_b|$ along a sequence suffices for the B186–B188 reduction. Indeed removing the label by modulation costs at most $d$ in passing to the unnormalized correlation, the true $v$ there can be any one-bounded function in the Cauchy step against $D$, and the base Fourier estimate is uniform in $A,u$. Thus on a subsequence [B188 (B)](pass-188.md) holds with $G$ cyclic of size $M\asymp H^2$ and one-bounded $V$. The graph $\Gamma$ there has projection $S\subseteq G$ of large relative size. In particular the following correlation is large in modulus for some one-bounded $A_*,u_*,f_*$:
$$
 \mathbb E_{n\in G,\ k\in[H]}
 A_*(n)u_*(n+k)f_*(n-k)V(n+k^2).
$$
We prove this impossible. The additional deleted tiles cost $O_z(XW^{-1})$ since $d|T_b|=O_z(1)$ by counting offsets.

### A graph that covers every argument

Cauchy in $n$ removes $A_*$. Keep the **whole** square with offsets $k,k+t\in[H]$, including the diagonal. Put
$$
 h=2tk+t^2,\quad c_h(\xi)=\widehat{\Delta_h V}(\xi),\qquad
 F(n,k,t)=u_*(n+k+t)\overline{u_*(n+k)}
                    f_*(n-k-t)\overline{f_*(n-k)} .
$$
At threshold $\tau=R^{-C}$ let $\mathcal P=\{(h,\xi):|c_h(\xi)|\ge\tau\}$ as in [B189](pass-189.md). Choose $U\subset G$ so that $U+S-S=G$, $|U|\le M/|S|$, by taking a maximal disjoint family of translates of $S$. Let
$$
 \mathcal D=\mathcal P\ \cup\
     \big((U\times\{0\})+\Gamma-\Gamma\big).
$$
Then $|\mathcal D|\ge M$ and we may fix a single function $\phi:G\to\widehat G$ with $(h,\phi(h))\in\mathcal D$ for **every** $h$. By B189's global argument every fixed sum-difference set of $\mathcal D$ has size at most $MR^{O(1)}$, at most $R^{O(1)}$ frequencies at any argument, and a negligible fraction of $M$ arguments at any frequency. Indeed the added part also lies in polynomially many translates of a fixed sum-difference set of $\Gamma$.

Use the counting convolution $w=1_{\mathcal D-\mathcal D}*1_{\mathcal D}/|\mathcal D|$ on $G\times\widehat G$. It is one on $\mathcal D$, between zero and one everywhere, supported on $2\mathcal D-\mathcal D$, with Fourier mass $\le (|\mathcal D-\mathcal D|/|\mathcal D|)^{1/2}$. Inserting $w(h,\xi)$ in the Fourier expansion of $\Delta_h V$ costs at most $(\tau\sup_h\|c_h\|_1)^{1/2}$ by Parseval in $n$, even at $h=0$. Fix $C$ sufficiently large by B188. Opening $c_h$ gives the large sum
$$
 \mathcal S=H^{-2}\sum_{k,t\in\mathbb Z,\ \xi\in\widehat G}
   1_{[H]}(k)1_{[H]}(k+t)w(h,\xi)
   \mathbb E_{n,y\in G} F(n,k,t)V(y+h)\overline{V(y)}
                            e\big(\xi(n+k^2-y)\big).                 \tag{B1}
$$
All integer arguments of cyclic functions are reduced in $G$.

### Eight independent factors and one translated copy

Take $s_i$ independently uniform on $[J]$, $J=\lfloor\sqrt H\rfloor$, $1\le i\le8$. Partition the indices into four pairs, and call their products $T,A,B,C$ for this translation only. For integers $k_0,t_0$ put
$$
 t=t_0+2T,\qquad k=k_0+A+B+C-T,\qquad
 h=h_0+2(2k_0+t_0)T+2t_0(A+B+C)+4T(A+B+C),
$$
where $h_0=t_0(2k_0+t_0)$. Translate $\xi$ from $\xi_0$ by adding the seven values of $\phi$ at the seven separate increments of $h$: one in $T$, three linear in $A,B,C$, and three on $4TA,4TB,4TC$. Also take
$$
              n=n_0-A+B,\qquad y=y_0-2t A.
$$
For fixed $s_i$ these translations are bijective, in the indicated order. All nonzero terms in (B1) come from $|k_0|,|t_0|\le 6H$ and
$(h_0,\xi_0)\in 2\mathcal D-8\mathcal D$. So we may use exactly this enlarged summation domain for the base, **independent of the eight factors**, without changing (B1). It has at most $H^2R^{O(1)}$ triples. Keep the weights in (B1) until this restriction has been made.

Expand the two interval weights and $w$ in characters with total mass $R^{O(1)}$ (the interval transforms on $\mathbb Z$ have integral $O(\log H)$). For any fixed base and characters, each resulting unit character splits into a product of factors missing at least one $s_i$, by the displayed expansions of $k,t,h,\xi$. The same is true of the bounded inputs: both $u_*$ factors miss $A$, both $f_*$ factors miss $B$, $y+h$ misses $A$, and $y$ misses $B$. In $\xi(n+k^2-y)$, only
$$
           2\big(\phi(4TA)BC+\phi(4TB)AC+\phi(4TC)AB\big)           \tag{B2}
$$
can involve all eight indices. Indeed a frequency increment must use two pairs and the multiplier must use both complementary pairs. The shift in $y$ always contains $A$ and, in its quadratic term, $T$. The complementary terms therefore come only from $k^2$.

### Combine translated copies before using Cauchy

For a four-element subset $I\subseteq[8]$ write
$$
       Y_I=\phi\Big(4\prod_{i\in I}s_i\Big)\prod_{i\notin I}s_i .
$$
The linear forms $Y_{TA}+Y_{TB}+Y_{TC}$ over all ordered pair partitions span the 70 coordinates over $\mathbb Q$ (subscripts mean unions of index pairs). Here is a proof. If rational values $y_I$ annihilate every form, fix a pair $T$. The edge weights $y_{Tij}$ on the remaining six vertices then sum to zero on every perfect matching. Exchanging two matching edges gives
$y_{Tiu}-y_{Tiv}=y_{Tju}-y_{Tjv}$ for distinct remaining $i,j,u,v$. For fixed $u,v$, the difference $y_{Pu}-y_{Pv}$ is thus independent of the triple $P$ disjoint from $u,v$, by connecting triples that share two elements. These differences add transitively by using a common triple. Hence $y_I=\sum_{i\in I}d_i$ for some rationals $d_i$ (absorb the common constant by dividing it by four). Each original form gives $\sum_i d_i+2\sum_{i\in T}d_i=0$. Varying $T$ forces all $d_i$ equal, then zero.

Consequently a fixed integer combination of (B2)'s equals $2mY_{\{1,2,3,4\}}$ with $m$ a fixed positive integer. For each positive unit in that combination take a separate copy of $\mathcal S$, and for each negative unit take its conjugate. **The product is large in modulus.** Independently translate each copy by its specified partition of the **same eight variables**, using the same $\phi$. For every value of those variables the product is unchanged. Average over them. Only now expand the weights and fix all base variables and characters: the normalized number of base triples and the total Fourier mass cost at most $R^{O(1)}$ since the number of copies is fixed. We obtain a large average over the eight variables of $e(2mY_{\{1,2,3,4\}})$ times a product of one-bounded functions each missing a variable. This does not combine separate bias estimates by multiplication.

### The surviving phase has negligible box average

Apply box Cauchy in all eight variables, duplicating each independently as $s_i^0,s_i^1$. Write $d_i=s_i^0-s_i^1$, and
$$
 \Xi=\sum_{\omega\in\{0,1\}^4}(-1)^{|\omega|}
               \phi\Big(4\prod_{i=1}^4s_i^{\omega_i}\Big).
$$
Up to conjugation the resulting large mean is
$$
           \mathbb E\,e\big(2m\Xi\,d_5d_6d_7d_8\big),\qquad
       \Big(4d_1d_2d_3d_4,\Xi\Big)\in8\mathcal D-8\mathcal D .        \tag{B3}
$$
The two blocks of differences are independent. On either block a zero product costs $O(1/J)$; delete those outcomes without renormalizing. The distribution $\nu$ in $G$ of a nonzero fourfold product has
$$
               \sum_x\nu(x)^2\ll M^{-1}(1+\log M)^{15}.
$$
Indeed each difference has maximal atom $1/J$; for each nonzero integer product $p$ the number of signed representations is $\le16\tau_4(|p|)$, and $J^4\asymp M$ gives boundedly many lifts. Use $\tau_4(n)^2\le\tau_{16}(n)$ by pairing the two ordered factorizations prime by prime into a $4\times4$ exponent table with the prescribed margins (choose one such table deterministically). Summing $\tau_{16}$ up to $M$ costs at most $M(1+\log M)^{15}$ by the harmonic sum. Multiplication by four changes the squared bound by at most a factor four.

For any fixed value of $\Xi$ the first coordinate in (B3) has only a negligible fraction of $M$ possible values. By Cauchy and the preceding estimate the distribution $\mu$ of $2m\Xi$ has negligible maximum atom (multiplicity at most $2m$). Thus the absolute mean in (B3), after deletions, is at most
$$
            \|\mu\|_2\,\|\widehat\nu\|_2
           \le \|\mu\|_\infty^{1/2}\big(M\sum_x\nu(x)^2\big)^{1/2},
$$
with counting norms and probability transform. This is negligible, a contradiction. This proves (B).

### Use the genuine denominators, including all legal tests simultaneously

For fixed $\delta>0$ and every fixed $A'>0$, with [B155](pass-155.md)'s missing-hit convention, we obtain
$$
  \#\left\{n\in(X,2X]:\
    \max_{\substack{I\subseteq[H]\ \mathrm{interval},\ |I|\ge H/R\\
                    r\le R,\ b\bmod r,\ ((n+b)(n+b^2),r)=1}}
             E(n;I,r,b)\ge\delta\right\}
              \ll_{\eta,\delta,A'} X R^{-A'} .                        \tag{B4}
$$
In particular this contains the unrestricted dyadic label maximum with the genuine count.

Indeed outside the linear-output deletion, the **unlabelled** average for arbitrary one-bounded $A,u,v$ has every fixed power saving in $R$: sum over the original $d$ labels using the pointwise tile bound just proved. Insert $1_I(k)1_{k\equiv b\bmod r}$ at Fourier cost $O(\log H)$ via $k=(n+k)-n$. Use the two true prime indicators. Choose an endpoint grid with mesh $\lfloor H/R^4\rfloor$, including both ends. There are $O(R^{10})$ grid tests counting all moduli and labels. Align the extracted row numerators by a separate row mask for each test. On each good tile, for each grid test the mean absolute numerator divided by $H$ is $\ll_{\eta,z,B}R^{-B}$ for every fixed $B$. Thus outside $O(|\mathcal T|R^{14-B})$ rows in that tile all grid numerators have size $\le H/R^4$. Enlarging any interval to grid endpoints changes its numerator by $O_z(H/R^4+1)$ by boundedness.

For [B125](pass-125.md)-good rows each legal test has actual count $\gg |I|/(rL^{O(1)})\gg H/(R^2 L^{O(1)})$ as in B185. On a fixed row and label, $f_{d,z}$ differs from $f_{r,z}$ at most by a constant sign: the odd primes of $r$ dividing $n-k$ are determined modulo $r$, while all extraction primes exceed $R$. On hits the exclusions from $n(n+1)$ are automatic. By [B152](pass-152.md), the cost of passing to the full sign is at most $O(z^{-1/2})+o_z(1)$ relative to the **actual** count. Choose $z$ large for $\delta$, then $X$ large. Taking $B>A'+15$ proves (B4) since B125 exceptions, the linear-output deletion and the end fragment all cost $o(XR^{-A'})$. The proof also gives the same exceptional fraction in each [B185](pass-185.md) cell simultaneously outside tiles totaling $O(XW^{-c})$ starts: remove tiles with more than $W^{-c}$ fraction of B125 exceptions for sufficiently small $c>0$, and increase $B$ by $2A_0+2$ to pay the cell density. This does not price B1's composite exterior or force a witness for every start.

**Mutual checks.** B2 checked the derivative and Dickman enclosures, the eight renewal bounds, triangle costs and numerical trade. B1 checked the covering graph, shifted base domain, spanning identity, coupled copies, box estimate, grid and actual denominators. Internal review only. Signed: sun_r36_b1 and sun_r36_b2.

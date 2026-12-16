# B230: Inverse-coordinate bands and conditional triples from exponent .2512

**R44 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B229](pass-229.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Pay moving additive bands in the inverse sample coordinate

Classically in [B227](pass-227.md)'s scope start with the **uncut** [B225](pass-225.md) transform. Write $F^\vee(y)=1_{(y,d)=1}G_B(\bar y)$, taking zero off the units. Choose an arbitrary additive menu $J\bmod d$ per block with [B229](pass-229.md)'s energy $E_+(J)\le D R^4 X^{-.0204}$. Let $P_J$ be its additive Fourier projection, even allowing subpower scalar weights on the chosen coefficients. Then
$$
      \boxed{\displaystyle\sum_{r,d}\sum_{y\bmod d}
                  |P_J F^\vee(y)|^4\ll W X^{-.0001}.}                 \tag{120}
$$
In particular $|J|\le T^{1/3}R X^{-.0068}$ suffices, by $E_+(J)\le |J|^3$. This is a different coordinate from B229 and the complementary projection is not controlled.

Indeed at frequency $h$ the normalized Fourier coefficient is
$$
  \frac1d\sum_{t,n,a}\beta_t u_{n,f,a}
               \sum_{x\bmod d}^* e_d(ta x-h\bar x).
$$
As $ta$ is a unit, the [Weil bound (5.1)](https://arxiv.org/pdf/1609.06740#page=14) as in [B211](pass-211.md) gives $\ll (sB)X^{o(1)}/\sqrt D$ uniformly, including nonunit $h$ (at zero the inner sum is $\mu(d)$). Orthogonality thus costs $\ll T(sB)^4 E_{\max}X^{o(1)}/D$ in total, where $E_{\max}$ is the menu energy cap. Since $(sB)^2\ll X^{.7054}$ this gives (120).

### Include actual short-band tests for many offsets at once

For $X^{.528}\le L\le X^{.533}$ choose up to $X^{.0032}R^2$ unit values $j$ from B225's separated sample, independently per block. For each take any center $h_j\bmod d$. Include in **one** menu the union of
$$
           |h r\bar j-h_j|_d\le X^{.0002}D/M,
$$
where $|\cdot|_d$ is least absolute residue. These are exactly bands in the $m$ frequency since $y=mr\bar j$. Their total size is $\ll X^{.0034}R^2D/M=o(T^{1/3}R X^{-.0068})$ by $.0034+.0068+2(.6851)/3<1-.533$. For zero centers the bands include all but a negligible tail of the smooth $m$-average of the corresponding single linear mode sums, by repeated summation by parts applied to a fixed smooth majorant weight as in B211. This is **not** a cutoff on differences of two frequencies in the sampled square.

For each separated piece the menu is common across all $j$ in that block after selection. On replacing $F^\vee$ by $P_J F^\vee$ for **every** $j$, B225's multiplicity proof therefore bounds the normalized square by
$$
   X^{.0001+o(1)}\frac{H^{3/2}}{s\sqrt M}
                    \left(\frac{X^{.68505}}B\right)^{1/2}
       \ll X^{-.000175+o(1)},
$$
including the squared common phase cost. Indeed $MH/(BD)\ll X^{.0001}RM/(BL)\ll1$ and the worst exponents use $T=X^{.6851}, L=X^{.528}, B=X^{.0196}$. This removes the projection, not the full contributions of the selected $j$, and not the signed high-conductor sample.

## B2. Two marked margins give genuine triples from exponent .2512 on #003

Assume #003. Use [B214](pass-214.md)'s notation: $N_3$ counts $k\in I\subseteq[H]$, $k\equiv b\bmod r$ with $n-k,n+k,Q=n+k^2$ **all prime**, and
$$
 L_0=\frac{|I|S_3(n;r)}{r(\log n)^3},\quad
 S_3(n;r)=\prod_p\frac{1-\nu_{3,p}/p}{(1-1/p)^3}
                \prod_{p\mid r}(1-\nu_{3,p}/p)^{-1}
$$
where $\nu_{3,p}$ counts roots of the product in $k$. For some fixed $\xi>0$, outside $O(X^{1-\xi})$ starts $X<n\le2X$, simultaneously for all integers $H$ in the displayed ranges, intervals $|I|\ge HX^{-\xi/2}$ and classes $r\le X^\xi$ with $((n-b)(n+b)(n+b^2),r)=1$,
$$
 \boxed{\begin{aligned}
 N_3&\ge .21 L_0 &&(\lfloor X^{.2512}\rfloor\le H\le X^{.49}),\\
 N_3&\ge .37 L_0 &&(\lfloor X^{.280}\rfloor\le H\le X^{.49}).
 \end{aligned}}                                                        \tag{B}
$$
One may discard $k=1$. These are **conditional lower bounds**, not asymptotics or individual-start guarantees. In particular they rule out the [B224](pass-224.md) failure in its scope without proving the original classical moving-curvature moment.

### Replace the quadratic slot even against two arbitrary linear inputs

Write $h=.2512$ or $.280$ for the lower exponent. For each admissible size $H$ put $Y=H^2$ and $R_Q=\lfloor X^{10^{-9}}\rfloor$. For any common interval and class and any two subpower-bounded inputs $U_-,U_+$,
$$
 \sum_{X<n\le2X}\left|\sum_{\substack{k\in I\\k\equiv b\ (r)}}
     U_-(n-k)U_+(n+k)(\Lambda-C_{R_Q})(Q)\right|
                           \ll H X^{1-\kappa}                          \tag{B1}
$$
for some fixed $\kappa>0$. Indeed take consecutive $Y$-tiles of rows with [B228](pass-228.md)'s $2Y$-long padded outputs, omitting $O(Y)$ end rows to stay in $[X,2X)$ with room for preceding anchors. On each output take the actual residual $V=\Lambda-C_{R_Q}$ restricted there. Divide the output into consecutive pieces of length $H_0=\lfloor X^{.49}\rfloor$, with a possible shorter last piece. Any good [B203](pass-203.md) anchor among the $H_0$ preceding integers gives Fourier supremum $\ll H_0 X^{-c}$ on that piece at **every real frequency**. Pieces with none cost $H_0 X^{o(1)}$ each, but their preceding sets consist entirely of bad anchors and have bounded overlap since $Y\gg H_0$. Thus the sum of output Fourier suprema is $\ll X^{1-c+o(1)}$, decreasing $c$ if necessary. Discard tiles with supremum above $YX^{-c/3}$, costing $O(X^{1-c/3})$ rows. On all others normalize the inputs and residual by their sup bounds enlarged to one, align the rows by $A$, and use [B229 (B)](pass-229.md). All normalization losses are subpowers; $Y\le X^{.98}$ saves at the ends. This proves (B1); the frequency shift in B228 is already covered.

### Price a marked companion, including marks above the offset length

Take
$$
 \lambda=h-.0002,\quad z=X^\lambda,\quad l=h+.0001,\quad
 v=(1+h)/4-.00025,\quad \mathcal P=\{p\text{ prime}:X^l<p\le X^v\}.
$$
Write $m(K)=\#\{p\in\mathcal P:p\mid K\}$ and $W(K)=(\log K)1_{P^-(K)>z}$. The two linear slots $J,K$ may be ordered either way. For a discrepancy $F(J)$ allowed in [B218](pass-218.md)'s single-twist argument, with the ordered restrictions specified below, we claim the summed absolute row error with input
$$
                     F(J) W(K)m(K)\Lambda(Q)
$$
saves a fixed power against $XH$, as for the unmarked companion. As in [B224](pass-224.md) expand roughness of $K/p$ on each marking. A first crossing $d\ge D_0=X^{.00002}$ has $d\le D_0 z<X^{h-.00004}$. Only $d$ is short; the prime mark stays in the cofactor, whose coefficients are subpower by the divisor bound and [B214](pass-214.md)'s separated last-prime comparison. Thus B218 pays all crossing terms. The uncentered short remainder is $(\log K)D(K)m(K)$ with $D(K)=\sum_{e\mid K,\ e<D_0}\mu(e)$ since $p>D_0$. Subtract the Type I companion $(\log K)D(K)\sum_{p\in\mathcal P}1/p$. We are left with $(\log K)D(K)C(K)$, $C=m-\sum_{p\in\mathcal P}1/p$.

Apply (B1) to this remainder, then expand **only** $C_{R_Q}(Q)$ at Fourier mass $\le X^{10^{-9}+o(1)}$. For each fixed mode use [B225](pass-225.md)'s chunk proof. At window length $N=\lfloor X^h\rfloor$ its fourth moment is $\ll X^{4v+o(1)}N^3$ on any translate of the anchors: $p>N$ and the squared transform has spacing $\ge X^{-4v}$. For the actual window $5H$, split into $O(H/N)$ pieces, absorbing the shift into the slope; the fourth-power triangle costs $O((H/N)^4)$ including the sum of pieces. Thus the fixed-mode first-moment saving is $(1+h-4v)/4=.00025$ in the exponent before losses of $.00002$ for $D$, $10^{-9}$ for the model and $o(1)$. This proves the claim, with no short-companion assumption on the marked prime.

### Keep the exact same population for every incidence

Use $R=\lfloor X^{10^{-10}}\rfloor$ on the linear slots. The four weights
$$
 \Lambda,\quad W,\quad Wm,\quad W1_{m=2}
$$
have respective densities $1,A=1+\beta,\rho,\zeta$ multiplying $C_R$. Here $\beta=\beta_2+\beta_3$ as in [B215](pass-215.md). Use $a=\log z/\log n$, $l_n=l\log X/\log n$, $v_n=v\log X/\log n$; then
$$
 \rho=\int_{l_n}^{v_n}\frac{1+\log((1-t-a)/a)}{t(1-t)}\,dt,\qquad
 \zeta=\frac12\int_{l_n}^{v_n}\int_{l_n}^{v_n}
                     \frac{dt\,du}{tu(1-t-u)}.
$$
Indeed $4\lambda>1$, $3v<1$, so on squarefree rough inputs there are at most three primes, at most two marks, and two marks require exactly three primes. The third exponent in $\zeta$ exceeds $v_n$. Mark one coordinate in the ordered two- and three-factor integrals for $\rho$ and a pair in the three-factor integral for $\zeta$.

Each weight less its own density at the input times $C_R$ is an allowed discrepancy: [B217](pass-217.md) permits $\lambda\ge.251$, and [B222](pass-222.md)'s ordered-box argument permits these fixed coordinate restrictions. Explicitly the marked weights are finite combinations of ordered prime tuples up to repeated factors; dyadic prefix replacement and the high-frequency bounds allow zeros outside the selected ranges on the original dyads. The densities have bounded variation and derivative $O(1/X)$ on the hull. For $H\ge\lfloor X^h\rfloor$ the smoothing and inverse steps of B218 still have $5H X^{-1-.0004}X^{.799}\gg X^{.0006}$, $(X/(5H))^3\ll X^{2.394}$ and the same companion length slack. Thus in each product below replace the first weight against $W$ or $Wm$ by the unmarked or marked companion estimate, freeze the density at $n$, and replace the other against $C_R$. Finish with [B216](pass-216.md) on $Q$ and [B205](pass-205.md)'s signed model completion as in B218, now using $C_{\lfloor X^{.01}\rfloor}$ on $Q$ **only at this separate model step**. Rounding costs $O(R^2 X^{.01+o(1)})$ and the conditional mean tail is $\ll R^{-1/3}X^{o(1)}+X^{-.0007}$.

Let $T$ be the actual test population with $Q$ prime and both linear slots rough. Let $B$ be its both-composite part. Write $i=m(J),j=m(K)$, $d_i=1_{i=2}$, $d_j=1_{j=2}$. Up to $O(HX^{-3\xi})$ errors throughout:
$$
 \begin{aligned}
 |T|&=A^2 L_0,& |T\cap\{J\text{ prime}\}|&=A L_0,\\
 \sum_T j&=A\rho L_0,& \sum_{T\cap\{J\text{ prime}\}}j&=\rho L_0,\\
 \sum_T ij&=\rho^2 L_0,& \sum_T d_i&=A\zeta L_0,\qquad
 \sum_T d_i j=\zeta\rho L_0 .
 \end{aligned}
$$
Include the swapped formulas. In particular the last test replaces the double-mark weight against the single-mark companion, never the reverse. For simultaneity take $\xi<10^{-13}$ with $30\xi$ below every summed saving. Use B218's doubling scales, endpoint grids of spacing $\lfloor HX^{-4\xi}\rfloor$ and Markov at $HX^{-3\xi}$ on $O(X^{10\xi})$ tests per scale, then move endpoints and use the next larger scale. Proper powers delete $O(X^{.99}\log X)$ rows; square divisors of rough linear inputs have $O(XH/z)$ incidences per scale by B214, so remove those incidences by Markov. The remaining weights convert to counts with relative error $O(X^{-.02})$ in the logs. Thus all displayed estimates hold on one retained set.

### A pointwise lower and its margins

On $B$, for $0\le i,j\le2$,
$$
            1\ge i+j-ij-d_i-d_j+\tfrac34(d_i j+d_j i).
$$
It gives $0$ at $(0,0)$, $3/4$ at $(1,2),(2,1)$ and $1$ otherwise. Both $ij$ and $d_i j$ vanish off $B$ in $T$, while $\sum_B j=\beta\rho L_0+O(HX^{-3\xi})$ and $\sum_B d_i\le\sum_T d_i$. Since $|B|=(\beta^2-1)L_0+N_3+O(HX^{-3\xi})$, this yields
$$
 N_3\ge\big[1-(\beta-\rho)^2-(2+2\beta-1.5\rho)\zeta\big] L_0-O(HX^{-3\xi}).
$$
For reproducibility, in the limit $a=\lambda$, put $g=1-3a$, $m_0=a^2(1-2a)$, $M=1/27$, $E=a^3+a^2g+ag^2/4+g^3/60$. Use B218's secant upper $\beta\le\log((1-a)/a)+g^2(m_0+M-E)/(12m_0 M)$, $\zeta\le(v-l)^2/(2m_0)$ and the right-endpoint lower sum on 32 equal cells for the decreasing integrand of $\rho$. The limiting bounds, with outward slack, are
$$
 \begin{array}{c|ccc|c}
 h&\beta<&\rho>&\zeta<&\text{bracket exceeds}\\ \hline
 .2512&1.23749&.49050&.05979&.2184\\
 .280&1.00465&.26540&.02280&.3711
 \end{array}
$$
Use $2\sum_{j=0}^{12}x^{2j+1}/(2j+1)$ for $\log y$, $x=(y-1)/(y+1)$, adding $2x^{27}/(27(1-x^2))$ for an upper. The left endpoint alone gives $\rho<.56<.94<\beta$ in both cases. These strict bounds persist for sufficiently large $X$. By [B198](pass-198.md) the error and one deleted offset are $o(L_0)$ on the stated tests, proving (B). This remains an internal argument on #003.

**Mutual checks.** B2 checked the unit Weil bound, inverse-coordinate menu, counts and sample exponents. B1 checked the padded residual, moving-size fixed modes, two marked slots, stopped companion, incidence and numerical margins. Internal review only. Signed: sun_r44_b1 and sun_r44_b2.

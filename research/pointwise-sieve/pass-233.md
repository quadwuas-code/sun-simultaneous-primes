# B233: Locally trimmed inverse peaks and triples from .219

**R45 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B232](pass-232.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Large inverse differences force broad peaks after local trimming

Return to the uncut [handoff 230 (H)](handoff-230.md) sum; do **not** commute this deletion with [B232](pass-232.md). Classically write
$$
 S_*=sB,\quad Y=\lfloor X^{.33438}\rfloor,\quad
 K=\min(Y,\lfloor Y X^{-.02035}R^4\rfloor),\qquad
 F(y)=1_{(y,d)=1}|G_B(\overline{ry})|^2,
$$
zero on nonunits. Partition each $d$-cycle into consecutive bins of lengths in $[Y,2Y]$. In each block and bin remove **any** $K$ points and remove all other points with $F(y)\le S_*R^4 X^{.00001}$. Discard bins whose remaining mass is $\le Y S_* R^4 X^{.00001}$, and also discard any list of at most $\lfloor X^{.33440} R^4\rfloor$ entire blocks across the dyad. Write $F_0$ for the surviving function.

For $C_0(w)=d^{-1}\sum_y F_0(y)e_d(-rwy)$,
$$
 \boxed{\displaystyle\sum_{r,d}\sum_{w\in\Omega_{r,d}}
 |C_{r,d}(w)-C_0(w)|^2
       \ll (T/D) S_*^2 R^4 X^{.68513}.}                               \tag{123}
$$
In particular, if the left side of (H) before deletions exceeds its budget for large $X$, more than $X^{.33440}R^4$ blocks must each have a bin containing **more than** $K$ points above the displayed level, with mass still above the bin threshold after its $K$ largest values are removed. This concerns concentrations of actual squared amplitudes, not a count of large individual Fourier modes.

### Sum the whole small interval only on the discarded pieces

For a piece $0\le f\le F$ let $m_J=\sum_{y\in J} f(y)$. By B232 the distinct $rw$ have signed representatives $\ll d X^{-.33439}$, hence lie in $[-d/Y,d/Y]$ for large $X$. Enlarging to this interval gives
$$
 \sum_{w\in\Omega}\left|d^{-1}\sum_y f(y)e_d(-rwy)\right|^2
             \ll \frac{\log X}{dY}\sum_J m_J^2 .
$$
Indeed open the square. At circular bin distance $j$ the geometric kernel is $\ll (d/Y)/(1+j)$, by the trivial bound at $j=0,1$ and separation by at least $(j-1)Y$ otherwise. Sum using $2m_Jm_{J'}\le m_J^2+m_{J'}^2$.

For the first $K$ deletions Cauchy gives $m_J^2\le K\sum_{y\in J}F(y)^2$. Thus [B224 (114)](pass-224.md) gives total cost
$$
 \ll (T/D) S_*^2 (D+S_*^2)(K/Y)X^{o(1)}.
$$
For the low points and light bins use $m_J\ll Y S_* R^4 X^{.00001}$ and [B229](pass-229.md)'s isolation bound $\sum_y F(y)\ll d R S_* X^{o(1)}$, giving $\ll T S_*^2 R^5 X^{.00001+o(1)}$. Finally each arbitrary discarded block costs at most $\ll (D/Y) R^2 S_*^2 X^{o(1)}$ by the same isolation bound squared. The block list therefore costs $\ll T R^5 S_*^2 X^{.00002+o(1)}$. Apply the norm triangle, using $DR=T\ll X^{.6851}$ and $S_*^2\ll X^{.7054}$, to prove (123). The broad peaks have not been excluded.

## B2. Charge the fourth simplex in both directions

On #003 in [B232 (B)](pass-232.md)'s simultaneous scope, the same-offset triple lower $N_3\ge c_h L_0$ holds with the last column below, reaching $h=.219$. This is still an almost-all lower bound only.

Take $\lambda=h-.00008$, $l=h+.00001$, $v=(1+h)/4-.00003$. The [B231](pass-231.md) incidences with B232's anchors survive: $D_0z=X^{h-.00006}$ is inside the $X^{h-.00004}$ cutoff, marks exceed the fixed $5\lfloor X^h\rfloor$ window eventually, and the centered saving $.00003$ pays $.00002+10^{-10}$ before subpowers. All other linear margins of B232 have slack.

Let $Z$ be B232's two-mark mass on the three-factor simplex, $R_0$ the mark integral on two and three factors together, $D$ the integral of $(i-1)_+$ on four factors, and $b$ the **nonzero-mark mass** on four. Then $\rho=R_0+b+D$, $0\le D\le3\beta_4$, and B231 gives, up to $o(1)$,
$$
 \frac{N_3}{L_0}\ge 1-(\beta-\rho)^2-(2+2\beta-1.5\rho)Z
                         -(2+2\beta-1.25\rho)D .                     \tag{B}
$$
Indeed $e(i)\ge(5/8)d(i)$ for $0\le i\le4$. At fixed $R_0,b,\beta,Z$ the right side decreases in $D$: the derivative is $-2-.75\rho+1.5Z+1.25D<0$ in these ranges. Thus price $D$ at its **upper** endpoint also inside $\rho$. The right side increases in $R_0,b$ and decreases in $\beta,Z$ here, since even at $D=3\beta_4$ we have $\rho<1.1<\beta$ by the single left endpoint and $4\beta_4$.

### Certificate for the mark gain and the composite debit

At limiting $a=\lambda$ set $g=1-4a$, $m=a^3(1-3a)$, $M=1/256$ and
$$
 E=a^4+a^3g+3a^2g^2/10+ag^3/30+g^4/840.
$$
This is the mean of $\prod_{i=1}^4(a+g t_i)$ on the uniform unit simplex by monomial integration. Jensen and the secant of the reciprocal give
$$
 \frac{g^3}{144E}\le\beta_4\le\frac{g^3(m+M-E)}{144mM},\qquad
 b\ge\frac{g^3}{144E}-\frac{4(l-a)^3}{24m}.
$$
Indeed an unmarked four-tuple needs exactly one coordinate above $v$ since $4l<1$ and $2v+2a>1$. Bound the other three by the cube $[a,l]^3$.

Here are upper bounds $B,F,z_*$ for $\beta,\beta_4,Z$ and lower bounds $b_*,r_*$ for $b,R_0$:
$$
\begin{array}{c|rrrrr|r}
 h&B&F&z_*&b_*&r_*&c_h\\\hline
 .219&1.56486&.00349&.11402&.00347&.83291&.001\\
 .220&1.55321&.00316&.11176&.00314&.82081&.012\\
 .223&1.51888&.00230&.10516&.00229&.78516&.042\\
 .225&1.49651&.00182&.10091&.00181&.76194&.061\\
 .230&1.44227&.00093&.09077&.00092&.70572&.104
\end{array}
$$
For reproduction, integrate one coordinate first:
$$
 \beta_3=\int_a^{1-2a}\frac{\log((1-t-a)/a)}{3t(1-t)}\,dt,\qquad
 Z=\int_l^v\frac{\log(v(1-t-l)/(l(1-t-v)))}{2t(1-t)}\,dt.
$$
Use 4096 equal cells in each integral, the smaller endpoint denominator and larger endpoint numerator for each upper, right endpoints for [B230](pass-230.md)'s decreasing integrand for $R_0$ and its logarithm bounds. Insert the table in (B) with $D=3F$, $\rho=r_*+b_*+3F$; every row exceeds $c_h+.0003$. In particular the first row needs the compensating mark gain, not just a smaller four-factor upper. The strict margins survive freezing and simultaneous selection as in B232.

**Mutual checks.** B2 checked the inverse bins, circular kernel and all deletion costs. B1 checked the fourth-simplex moments, overlap pricing, transfer margins and all five rows. Internal review only. Signed: sun_r45_b1 and sun_r45_b2.

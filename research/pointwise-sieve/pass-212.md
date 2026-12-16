# B212: Affine resonance removal and the full translated box at .30

**R41 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B211](pass-211.md). Where indicated we use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Remove two kinds of rational resonances from the signed square

In [B211 (99)](pass-211.md) retain all restrictions and additionally require
$$
 |u h-u'h'|>X^{.073}\qquad (1\le |u|,|u'|\le X^{.071}).
$$
Write $S(k,w;d)=\sum_{m\bmod d}^* e_d(km+w\bar m)$. Replace $K_d(w)$ there by the restricted sum
$$
 \frac M d\sum_{0<|k|\le K}^{\dagger}\widehat V(kM/d) S(k,w;d),
 \qquad K=X^{.0002}D/M.
$$
The dagger requires **every** test
$$
 \boxed{\displaystyle jkw\not\equiv z_0+z_1h+z_2h'\pmod d\quad
       (1\le j\le X^{.116},\quad |z_i|\le X^{.116}).}                 \tag{100}
$$
Then (99) still holds, with the same error. In particular no collection of those short affine relations, even selected separately on each completed term, accounts for the required signal. The remaining upper is open.

For the first deletion rerun B211 **before** opening the two $G$'s. At fixed $h,u,u'$ the number of $h'$ removed is $O(1+X^{.073}/|u'|)$. Thus the row and column degrees cost $X^{.144+o(1)}$, and B211's near-diagonal estimate with $.144$ replacing $.141$ still costs $O(X^{-.0035+o(1)})$. The later absolute deletions are unaffected.

Poisson gives the completed kernel with every integer $k$; the tail past $K$ is negligible by smoothness. The zero term costs $\ll X^{o(1)} H^2 X^{.143}/(R^2D)$ in the normalized square by the Ramanujan bound and B211's gcd cutoff. Write $z=z_0+z_1h+z_2h'$. When $z=0$ the forbidden relation is impossible: $d/(w,d)\gg X^{.4973}$ must divide $jk$, with $0<|jk|\ll X^{.3393}$.

For $z\ne0$ the relation forces $d$ to divide the product over signs of
$$
 jk(hn-h'n'\ \pm h\sqrt{-n}\ \pm h'\sqrt{-n'})-rz.
$$
Vanishing would give $h^2 n=(h')^2 n'$, whence $|hn-h'n'|=|hn(1-h/h')|\ge X/H$. This is impossible since $|rz|\ll X^{.328}$ and $h\ne h'$. Thus for fixed starts, $r,h,h',k,j,z_i$ only subpower choices of $d$ and lifts occur. By [Weil (5.1)](https://arxiv.org/pdf/1609.06740#page=14), $|S(k,w;d)|\ll X^{o(1)}\sqrt{D(k,z)}$, since $(k,d)\mid z$. Now $z$ is fixed independently of $k$ and $\sum_{0<|k|\le K}(k,z)^{1/2}\ll K X^{o(1)}$ by divisor summation. No coprimality of $k$ was imposed.

Consequently the absolute loss from all failed dagger tests in the normalized square is
$$
 \ll X^{.464+o(1)}\frac{H^2 K}{R^2 D^{3/2}}
 \ll X^{.4642+o(1)}\frac{H^2}{M\sqrt T}
 \ll X^{-.0079+o(1)},
$$
using $H^2/(M\sqrt T)\ll X^{.0002}T^{3/2}/(XL)$. This proves the reduction without taking absolute values termwise on the retained frequencies.

## B2. Pay the entire translated Mellin box past width $X^{.70}$

Take [B211](pass-211.md)'s $R$, $F=\Lambda-C_R$, $U=X^{.705}$ and a fixed smooth $\psi$ compactly supported in $(1/2,4)$. On #003 uniformly for $q\le R$, $a\bmod q$ and $|T|\le X^{2.11}$,
$$
 \boxed{\displaystyle \int_{T-U}^{T+U}
 \left|\sum_{m\equiv a\ (q)} \psi(m/X)F(m)m^{-1-iu}\right|^2du
 \ll_\psi X^{-.0001}.} \tag{B}
$$
This is a common-twist estimate, **not** the needed inverse theorem at $H=X^{.30}$.

### A fourth moment on the longer side

For $A(v)=\sum_{j\asymp N}a_j j^{-1-iv}$ with $|a_j|\le X^{o(1)}$, $N\ll X$, on a subset $E$ of **any** translate of $[-U,U]$ with $\sup_E |A|\le V$,
$$
 \int_E|A|^4\ll X^{o(1)}
          (V^2+N^{-.4}+U N^{-1.6}).
$$
Indeed on each band $W\le |A|<2W$ select a maximal one-separated set and absorb the translate into the coefficients. [Guth–Maynard Theorem 1.1](https://arxiv.org/pdf/2405.20552#page=1) applied at unnormalized threshold $NW X^{-o(1)}$ bounds its cardinality by
$X^{o(1)}(W^{-2}+N^{-.4}W^{-4}+UN^{-1.6}W^{-4})$.
Intervals of radius one around these points cover the band. Sum dyadically down to $W\asymp X^{-1}$ and pay the rest trivially. For support spanning boundedly many dyads, at each selected point pick one dyad above a fixed multiple of $W$, then count per dyad. The cap $V$ is only used on the whole product.

Follow [B202](pass-202.md) through $|u|\le X^{.03}$ and its six-factor decomposition, residue splitting and Fourier shift on the remaining prime terms. There $X^{.03}/2\le |v|\le 3X^{2.11}$, and B202 (B1) holds down to factor length $K=X^{.001}$ by the identical $.91$ shift (height $X^5$ still suffices). Thus each such factor has sup bound
$X^{o(1)}(K^{-.09}+1/|v|)$
where $K$ denotes its actual length: for the extracted class gcd $g$ in B202 retain the reciprocal factor $1/g$, so $(K/g)^{-.09}/g\le K^{-.09}$. The estimates below precede the $q^{12}$ squared cost.

* If any factor has $X^{.001}\le K\le X^{.295}$ use its sup saving of $X^{-.000089}$ in norm and the ordinary mean square on the cofactor of length $\gg U$ as in [B206](pass-206.md).
* Otherwise, if two or more scales are $>X^{.295}$, take the smallest of those as $M=X^\mu$ and the rest together as $N\asymp X/M$, so $.295<\mu\le.5+o(1)$. All grouped coefficients are divisor-bounded up to logs. On $|v|\le X^{.10}$ use the sup saving on $M$ and ordinary mean square on $N$ on this shorter interval. Above $X^{.10}$ all large factors save their lengths to the power $-.09$ up to $X^{o(1)}$. Ignoring at most five tiny scales, the grouped polynomial at $N$ has $V\le X^{-.09(1-\mu-.005)+o(1)}$. Apply the displayed fourth moment to it, and the ordinary fourth moment $\ll X^{o(1)}(1+U/M^2)$ to the smaller factor by squaring its polynomial. The product of these bounds is $\ll X^{-.009}$: writing $b=(.705-2\mu)_+$,
$$
 \min\{.18(1-\mu-.005),\ .4(1-\mu),\ 1.6(1-\mu)-.705\}-b\ge .011-o(1).
$$
  Cauchy gives the required squared norm.

### One smooth factor: difference before estimating curvature

Otherwise just one large factor remains, smooth of length $N\gg X^{.995}$. This calculation also covers each divisor term of $C_R$ directly on $m\asymp X$. In both cases take a single progression of step $l\le R^2$ and reciprocal coefficients $a_m$ with sup plus total variation $\le X^{o(1)}/N$ before imposing that progression. Below $X^{.95}$ use B202's first derivative estimate and integrate from $X^{.03}/2$. For a box centered at $V_0$ meeting the higher range, $X^{.95}/2\le |V_0|\le 4X^{2.11}$. Expand B202's short-log-interval Plancherel majorant: the squared norm is at most a constant times
$$
 U\sum_{m,m'}a_m\overline{a_{m'}}(m'/m)^{iV_0}
          (1-U|\log(m'/m)|)_+ ,
$$
with both indices on the progression. Write $h=m'-m$, so $|h|\ll N/U$. Terms with $|h|\le NX^{-.02}/U$ cost $X^{-.02+o(1)}$ even without the progression. Otherwise the phase along the progression has second derivative of size $\asymp l^2|V_0h|/N^3$. By B202's second derivative bound on all subintervals and partial summation (the triangular kernel is monotone for fixed $h$), the unweighted sum divided by $N$ is bounded by a constant times
$$
 \sqrt{|V_0h|/N^3}+\sqrt{N/|V_0h|}\ll X^{-.10}.
$$
Restoring the coefficients and summing the shifts costs $O(X^{-.10+o(1)})$. This pays the lone factor even when the original curvature exceeds one. Restore logarithms, the $q^{12}$ cost or $R^2$ for the model, and sum by the norm triangle inequality to obtain (B).

**Mutual checks.** B2 checked the sparse pair deletion before root expansion, completion, eliminant, zero target and nonunit-frequency cost. B1 checked translated value ranges, moment inputs, lone smooth factor and power budget. Internal review only. Signed: sun_r41_b1 and sun_r41_b2.

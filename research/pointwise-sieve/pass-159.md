# B159: Separate the coherent prime term and localize the selector test

**R30 Persistent. Team B 45/100 (+0) on the two-prime target.** The continuous-offset pairing on larger cores is negligible. The other pairing still needs an estimate. A bad selector forces local additive structure with only a logarithmic loss. This does not exclude such selectors.

## B1. The coherent offset pairing through the half-level range

Use [B155](pass-155.md)'s $F,G^\dagger$, marked error $E$ and initial external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22) only, not #384 or a local replay. Keep **all** starts. Write
$$
 \mathfrak D=\bigcup_{n^{.292}<q\le n^{.499}}\bigcup_{a\bmod q}^*
       \{\alpha=a/q+v/n^2,\quad |v|\le n^{.002}\},
 \qquad \mathcal G^\dagger(v)=
     \int_{t>0} w(t/n)e(v(n+t^2)/n^2)\frac{dt}{\log(n+t)} .
$$
Here $g_q(a)$ is [B151](pass-151.md)'s exact mean of $e(aQ/q)$ over unit $P\bmod q$, $P=n+k$, $Q=n+k^2$. We obtain
$$
 \boxed{\displaystyle
  \int_{\mathfrak D}F\overline{G^\dagger}\,d\alpha=
  \int_{\mathfrak D}E\,
    \overline{(G^\dagger-g_q(a)\mathcal G^\dagger(v))}\,d\alpha
                      +o(W_A).}                                      \tag{22}
$$
This removes the **coherent** pairing only. In contrast to [B158 (20)](pass-158.md), the right-hand integral is not estimated here. B155's continuous-singleton terms against the actual rows already give $o(W_A)$ by the [B153 (11)](pass-153.md) difference at the two endpoints (both below the half level). It remains to price $E$ against the continuous term. The smooth support gives $\mathcal G^\dagger(v)\ll_j n(1+|v|)^{-j}$ by integration by parts for every fixed $j$, absorbing the $O(\sqrt{1+|v|}+L)$ absolute Mellin cost from [B152 (9)](pass-152.md), $L=\log n$. Thus the following bounds on multiplicative polynomials at a fixed height carry a common $n^{-1+o(1)}$ factor after integration.

### Compute the character coupling before using the large sieve

At fixed $q$ mark $d=(y,q)$, $s=q/d$, as in B153. The principal error in $E$ has coefficient $\mu(s)/\varphi(s)$ and $\sum_a^* \overline{g_q(a)}=\rho(q)\ll n^{o(1)}$ by B153. Its total cost is at most
$$
             n^{.75+o(1)}\sum_{ds\le n^{.499}}d^{-7/8}s^{-1}
                                \le n^{.813+o(1)}.
$$
For a nonprincipal $\chi\bmod s$ the coefficient of the unit phase expansion is $\tau_s(\overline\chi)\chi(a)/\varphi(s)$, using $\chi$ on the remaining product. Write $s=fe$ with $f$ its primitive conductor. The ordinary Gauss sum vanishes unless $e$ is squarefree and coprime to $f$, by inclusion-exclusion and complete periods. In that case it has modulus $\sqrt f$.

In the coupling with $\overline{g_q(a)}$ we may take $(d,s)=1$. Indeed sum over $a$ using CRT. At a common prime $p$, put $p^j\Vert s$ so $p^{j+1}\Vert q$. The $p$ lifts of the numerator force $p\mid Q$ and leave a primitive additive phase modulo $p^j$ in $Q/p$ with unit coefficient. On each reduced root modulo $p$, the lifts of $P$ make $Q/p$ uniform modulo $p^j$ by [B013](pass-013.md)'s simple lifting. Thus this complete mean vanishes, including the case of no roots.

In the coprime case the $d$ component gives a Ramanujan sum $c_d(Q)$, as does $e$ for its component. Their reduced means cost $n^{o(1)}$ together by B153. The primitive part introduces another Gauss factor $\sqrt f$ and the complete mean of $\overline{\chi^*}(Q)$ over units $P\bmod f$, up to a unit phase, where $\chi^*$ induces $\chi$. Thus the net coupling is bounded by
$$
 \left|\frac{\tau_s(\overline\chi)}{\varphi(s)}
                 \sum_{a\bmod q}^* \chi(a)\overline{g_q(a)}\right|
             \ll n^{o(1)}e^{-1}h^{-1/2},                              \tag{23}
$$
with the following split $f=g h$.

At odd $p\mid n$ dividing $f$, the local mean vanishes unless the primitive character there is quadratic of conductor $p$. Indeed modulo $p$ this is the mean on unit squares; at higher powers the derivative $2(P-n)$ is a unit, so summing over the last digit gives zero. Put these surviving primes in $g$. Thus $g\mid n$, there is just one possible local character there, and there are at most $n^{o(1)}$ choices for $g$.

For odd $p\nmid n$ at conductor $p$ the unrestricted sum over $k=P-n$ has modulus at most $\sqrt p$: count preimages of $k^2$ by $1+(\cdot/p)$, then use the Jacobi sum of the quadratic character with the nontrivial local character. For distinct-from-principal product this is the product of their Gauss sums divided by the product-character Gauss sum (group the double sum by the sum of arguments); for principal product its modulus is one by the ratio substitution. Excluding $P=0$ costs at most one. For $p^j$ with $j\ge2$, put $r=\lfloor j/2\rfloor$ and average the translations $k\mapsto k+p^{j-r}z$. On the unit support the multiplier is an additive phase in $2kz/Q\bmod p^r$ with primitive coefficient, since the primitive character restricts to a primitive additive character on $1+p^{j-r}\mathbb Z$ in these coordinates. Only $p^r\mid2k$ survives. For even $j$ this suffices. For odd $j=2r+1$ and odd $p$, substitute $k=p^r u$; the remaining phase from $1+p^{2r}u^2/n$ has a nonzero quadratic coefficient modulo $p$, giving another $p^{-1/2}$ in the normalized sum by quadratic orthogonality. At two the lost absolute factor is harmless. Multiplication over these primes proves the $h^{-1/2}$ in (23).

### Split the four-prime polynomial only after fixing the exceptional conductor

For $h\asymp H\le n^{.10}$ use [B152 (9)](pass-152.md) on every remaining product. Summing $H^2$ primitive choices up to constants and using (23) gives at most
$$
      n^{.75+o(1)}H^{3/2}
             \sum_{d\le n^{.499}}d^{-7/8}\sum_{e\le n^{.499}} e^{-1}
                       \le n^{.963+o(1)}.
$$
A tied block of scale exponent $>1.5$ with multiplicity counted can be paid separately at **any** $H$: its trivial bound saves at least $n^{.5625}$ in the denominator relative to B152. Use (23) and $H\ll n^{.499}/d$ in the preceding sum, now summing $d^{-7/8-3/2}$, for a bound $\ll n^{.936+o(1)}$.

Otherwise take $H\ge n^{.10}$, and fix $d,e,g$ and the product box. Let $x=\log_n d$. Choose the largest remaining block by exponent counting multiplicity, and put all others together. Each group is nonempty: at most two marks occur on this support, and a single remaining block would exceed exponent $1.5$. Their product scales $M,N$ satisfy
$$
 MN\asymp n^2/d,\qquad
 \min(M,N)\ge n^{.5-x+o(1)},\qquad
 \max(M,N)\ge n^{1-x/2+o(1)}.
$$
Indeed the chosen block has exponent at least $(2-x)/4$ and at most $1.5$. Both polynomials have coefficients $n^{o(1)}$ by the divisor bound. The fixed $g$ twist and the coprimality restrictions at $d,e$ enter those coefficients; primes of $h$ are already removed by its character. Applying Cauchy and the [B156](pass-156.md) primitive large sieve to the two groups bounds the absolute sum after (23), before integration, by
$$
 \ll \frac{n^{o(1)} MN}{e\sqrt H}
            \sqrt{(1+H^2/M)(1+H^2/N)}
 \ll \frac{n^{2-.0005+o(1)}}{de},
$$
since $H\le n^{.499-x}$, the larger scale exceeds $H^2$, and $H/\min(M,N)\le n^{-.001+o(1)}$. Sum harmonically and include $n^{-1+o(1)}$ to conclude (22). The small power margin is for this pairing, not an improvement to the all-start two-prime theorem.

## B2. Refine the selector boxes by common-step tiles

Under [B158 (B)](pass-158.md)'s same #003 hypotheses, keep a signed witness set $Y$ with $\alpha\ge R^{-9/4}$ and $c=1_Y-\alpha$ on the start-class index interval $[N]$, zero on the rest of $\mathbb Z$. Put $V=\lfloor K/100\rfloor$, $K=\lfloor H/r\rfloor$, $J=\lfloor R^{11/4}\rfloor$. For each $t=rh$, $1\le h<J$, define
$$
 D_t=\operatorname{lcm}(2t-1,2t,2t+1),\qquad T_t=\lfloor V/(100D_t)\rfloor.
$$
Let $\rho_*$ be the supremum of the normalized $U^7$ norms of $c$ on all translated progressions of step $D_t$ and length $100T_t$, over these $t$. We obtain
$$
 \boxed{\quad \rho_*\gg \delta^2\alpha\left(\frac r{\varphi(r)L}\right)^4 .\quad}       \tag{B}
$$
This is a **local** obstruction, losing only log powers relative to the label density, not the global norm in B158. The progressions have at least $H/R^{13}$ terms eventually, since $D_t\ll R^{11.25}$. The centering is the original $\alpha$, not the progression's own density. This distinction and the allowed zero extension matter near endpoints.

In B158 use the same directions but now every $u_i$ runs on $[V]$, including the fifth. The argument through (B2) applies without any loss for this shorter fifth direction. We claim
$$
            |S|^2\ll\alpha/J+(\alpha+\rho_*)\rho_* .                 \tag{B1}
$$
Work separately on each of B158 (B2)'s three nonnegative averages $\mathbb E G,\ \mathbb E|\mathbb E_yG|^2,\ \mathbb E|A|^4$. For the first two the coefficients of the duplicated variables in the row index are $a_i-2tb_i$, $i\le5$, and also $-2t$ for the two $y$ copies in the second. For the last average they are $a_i$ for $i\le5$, and $-2t$ in the four copies of $u_6$. All are nonzero divisors of $D_t$ up to sign.

For coefficient $b$, partition the variable's interval into tiles of step $D_t/|b|$ and length in $[T_t,2T_t]$, by splitting each residue progression into nearly equal parts. Each residue has ample length by definition of $T_t$. Force all copies of that variable onto the **same** tile, averaging tiles in proportion to length. This only increases the averages: fixing every other variable and expanding powers, the product splits into two or four identical real factors, one for each copy, since the vertices occur in matched pairs and $c$ is real. Thus Jensen applies to its second or fourth power. This works successively in all duplicated variables. In $\mathbb E G$ alone just fix the unpaired $y$.

Use centered integer representatives for the base $x$ as in B158, cutting that range too into tiles of step $D_t$ and lengths in $[T_t,2T_t]$ (there are no wrapped contributions). Within each choice of tiles, every shifted index lies on a common progression of length $100T_t$ and step $D_t$: orient each tile so its contribution increases by $D_t$ per step. In progression coordinates extend $c,w$ by zero to a cycle of length $1000T_t$. Enlarge the average over the base tile to that cycle at constant cost by nonnegativity of $G$, of the squared $y$ average or of the fourth power defining the respective averages. The cyclic expressions agree on the original tile. This does not require any consistency of the tilings **between** the three averages.

Now every increment density and the convolution density in B158's calculation cost $O(1)$, not $O(R^4)$. On the new cycle $\|c\|_{U^7}\le\rho_*$, and $\|w\|_{U^6}\ll\alpha+\rho_*$ as the intersection with $[N]$ is an interval in progression coordinates. Consequently the bounds on those three averages are respectively $O((\alpha+\rho_*)^{32}),O((\alpha+\rho_*)^{64}),O(\rho_*^{128})$. This proves (B1).

For fixed $\delta$, the signed bias on $Y$ forces at least one of B157's signed or unsigned centered discrepancies to be $\gg\delta\alpha(r/(\varphi(r)L))^2$: otherwise compare the signed lower on $Y$ to the whole-class signed and unsigned means there. Since $\alpha J\gg R^{1/2}$, (B1) gives (B). The required maximal mean remains open.

**Mutual checks.** B2 checked the common marked-prime cancellation, conductor split, powers of two, three size regimes and two-group margin. B1 checked the progression lengths, Jensen on duplicated variables, zero extensions, cyclic reembedding and comparison of both centered discrepancies. Internal checks only. Signed: sun_r30_b1 and sun_r30_b2.

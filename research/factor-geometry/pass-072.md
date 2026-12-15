# C072: A wide paid projection and the next frequency range

**55/100 (+0).** Use [C071](pass-071.md)'s exact short-failure setup. No power improvement for genuine starts is inferred from a projection alone.

## C1. Pay every denominator through the quadratic wave height

Write $e(x)=\exp(2\pi i x)$. Fix a smooth nonnegative $v$ supported inside $(1,4)$, equal to 1 on $[1.2,3.1]$ and bounded by 1. Use
$$
 h_s(x)=v(x/X)h(x),\qquad
 \mathfrak A=\bigcup_{q\le U}\bigcup_{(b,q)=1}
          \left\{\alpha:\left\|\alpha-\frac bq\right\|\le\frac U{100X}\right\}.
$$
As $R_E$ is supported in $[1.2X,3.1X]$ for large $X$, $\langle R_E,h_s\rangle=-M_E$ **exactly**, and $\|h_s\|_2\le X^{1/2+o(1)}$. We do not equate the projected pairings with and without the smooth cutoff. We prove
$$
 \sup_{\mathfrak A}|\widehat h_s|\ll XU^{-8} L^{O(1)},\qquad
 \left|\int_{\mathfrak A}\widehat R_E\,\overline{\widehat h_s}\right|
          \ll NHL^{O(1)}U^{-5}=o(M_E).                         \tag{17}
$$
This does not require a lower bound on $N$. In particular it prices all the frequencies used for the *large* energy in C071 (16), not just a smaller set avoiding them.

**Height gap instead of a new model.** For $q\le U$, sum first on each residue modulo $q$, writing the residual modulation as $e(-\theta x)$ with $|\theta|\le U/(100X)$. Apply [C067](pass-067.md)'s differenced explicit formula to the prime sum with common height $T'=U^{10}$, retaining the **original** quadratic model at height $U$. Formula errors and prime powers after partial summation cost
$$
 \ll U(XL^2/T'+\sqrt X L^2)\ll XL^2 U^{-9}
$$
per residue. Discarding the zeros with $a_\rho\ge .00004$ costs $O(X^{1-.00004}T'L)$ per residue by integrating absolute values and averaging characters as in C067. Both estimates apply on unit residues; the other residues have no primes. For the retained waves with height at most $U$, [C067](pass-067.md)'s complete-period calculation for $V_R B_*$ matches the weighted class integral, including zero mean on nonunits. The endpoint and partial summation error is still $O(U^{203}L^{O(1)})$: the new modulation has derivative in the scaled argument $O(U)$, not an additional factor multiplying the existing $O(U)$ variation. Both the discarded-zero and period errors are $o(XU^{-9})$.

For $U<|\gamma|=|\Im\rho|\le T'$ and $a_\rho<.00004$ a remaining integral after scaling $x=Xu$ has modulus
$$
 X^{1-a_\rho}
 \left|\int v(u)u^{-a_\rho}
        \exp\!\left(i\gamma\log u-2\pi i\theta X u\right)\,du\right|
       \ll X^{1-a_\rho}|\gamma|^{-10}.
$$
Indeed the derivative of the phase has magnitude $\ge (1/4-2\pi/100)|\gamma|$, all higher fixed derivatives are $O_j(|\gamma|)$, and ten integrations by parts have **no boundary terms** because of $v$. With sharp endpoints one gets only a single inverse power by this argument. All these primitive zeros are in the **linear list** of [C066](pass-066.md), since $q\le U\le D$ and $T'\le X^{.51}$. Each lifts at most once to this fixed modulus. The joint $O(L^8)$ weighted budget of [C068](pass-068.md) gives total $\ll XL^8 U^{-10}$. We have used neither repulsion for the added waves nor a larger cutoff in $B_*$. Summing the residue errors over $q$ **classes at fixed denominator** gives the first bound in (17). For the second, $|\mathfrak A|\ll U^3/X$ and $\|\widehat R_E\|_\infty\ll NHL$.

Consequently C071 (14) holds with $h_s$ and the complement of $\mathfrak A$ in place of $h$ and the complement of $\mathfrak M_{3/20}$, by precisely the same argument on $N\ge X^{1-a}$. This requires an opposite-phase correlation outside the wider set, not an unweighted count of residual frequencies.

## C2. A primitive-output matrix bound through the full linear modulus level

Put $\mathfrak D=\bigcup_{U<q\le D}\bigcup_{(b,q)=1}
 \{\alpha:\|\alpha-b/q\|\le D/X\}$. For $N\ge X^{1-a}$ we obtain
$$
 \boxed{\displaystyle
 \int_{\mathfrak D}|\widehat R_E|^2
 \ll XN U^{-1/3+o(1)}
 \ll N^2 U^{-7/30+o(1)} .}                                   \tag{18}
$$
This saves more than the $U^{-1/10}$ required for this band. The weights retain the **actual linear primes**. Only linear AP (3) on the selected rows and the joint wave budget are needed, not any dispersion hypothesis on those rows. In particular these arcs, too, contribute $o(M_E)$ to the signed pairing by Cauchy and (12).

**Finite matrix.** For a primitive character $\chi$ of conductor $d\mid q$ (including $d=1$), define $K=K_{q,\chi}$, with rows $b$ units modulo $q$ and columns $u$ arbitrary modulo $q$, by
$$
 K(b,u)=
 \left(\frac1q\sum_{k\bmod q}e_q(-bk^2+(b-u)k)\right)
 \left(\frac1{\varphi(q)}\sum_{p\bmod q}^{*}\bar\chi(p)e_q(-(b-u)p)\right),
 \qquad e_q(t)=e(t/q).
$$
By putting $p=n+k$ and finite Fourier inversion,
$$
 \frac{1}{\varphi(q)}\sum_{k\bmod q:\ (n+k,q)=1}
    \bar\chi(n+k)e_q(-b(n+k^2))
   =\sum_{u\bmod q} K(b,u)e_q(-un).
$$
We claim $\|K\|_{2\to2}\ll q^{-1/6+o(1)}$ in counting norms. This is a different matrix from [A064's two quadratic variables](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fca55dc43451f4d4227367ca45de59621097daf7/research/almost-all/pass-064.md); we give a proof including the imprimitive levels.

CRT makes this a tensor product up to unit reindexing. Work at $Q=\ell^v$, local conductor $d_0=\ell^h$, $s=v-h$. The quadratic average has modulus at most $\sqrt{2/Q}$ by squaring and summing the difference. At $h=0$ the other factor is $c_Q(b-u)/\varphi(Q)$; its absolute row and column sums are at most two. This gives $O(Q^{-1/2})$. For $h>0$, summing over lifts and using primitive Gauss orthogonality, the second factor vanishes unless $b-u=\ell^s z$ for a unit $z\bmod d_0$, when it is a constant of modulus $\sqrt{d_0}/\varphi(d_0)$ times $\chi(z)$, absorbing the sign into the constant. Consequently the absolute row and column sums give $O(\ell^{-s/2})$.

Here is a complementary fourth-moment bound. For odd $\ell$, complete the square in the first factor, giving a row constant of modulus $Q^{-1/2}$ times
$e_Q((b-u)^2/(4b))$. For $\ell=2$, $v\ge2$, this factor vanishes unless $b-u$ is even (shift by $Q/2$); thus $s\ge1$ or the matrix is zero. For even $b-u$ the phase is $e_Q(((b-u)/2)^2/b)$ with row constant of modulus at most $\sqrt{2/Q}$. The local conductor 2 cannot occur.

In $(KK^*)(b,bt)$ we need only units $t\equiv1\bmod\ell^s$. Put $u=bw$; in particular $w\equiv1\bmod\ell^s$. After extracting row constants and a phase independent of $w$, the entries are bounded in modulus by
$$
 \frac{C}{Q}\left|
 \frac1{d_0}\sum_{w\equiv1\bmod\ell^s}
 c_t(w)\,e_{Q'}\big(b\,c(1-t^{-1})w^2\big)\right| ,
$$
where $w$ runs modulo $Q$, $|c_t(w)|\le1$ is **independent of $b$** by cancellation of the two character factors at $b$, and $Q'=Q,\ c=4^{-1}\bmod Q$ at odd primes, $Q'=4Q,\ c=1$ at 2. In the latter formula use arbitrary odd lifts of $b,t$ and compatible lifts of $w$: the original squared differences are divisible by 4, so the modulus after taking out a common phase is independent of lift choices.

For $j=\min(v,v_\ell(1-t))$, sum the squared absolute average over unit $b$ by extending the nonnegative sum to all $b\bmod Q'$ and using orthogonality. It costs at most $4Q$ times the fraction of ordered pairs $w,w'$ in the indicated progression with
$\ell^{v-j}\mid w^2-(w')^2$. This fraction is
$$
 \ll (v+1)\min(1,\ell^{s+j-v}).
$$
For $s=0$, use $(w-w')(w+w')$ and split the required valuation between the two factors; the linear map has fibers of size at most two. For $s>0$ at odd primes, $w+w'$ is a unit. At 2 for $s\ge2$, $w+w'$ has valuation one; for $s=1$ use the unrestricted estimate with a factor four for conditioning. As there are at most $\ell^{v-j}$ choices of $t$ at each $j$, the square of the Hilbert-Schmidt norm of $KK^*$ is
$$
 \ll Q^{-1}(v+1)^2\ell^s=(v+1)^2\ell^{-h}.
$$
Thus the norm of $K$ is $\ll(v+1)^{1/2}\ell^{-h/4}$. Together with the previous $\ell^{-s/2}$ bound this gives $\ll(v+1)^{1/2}\ell^{-v/6}$ as claimed, absorbing divisor losses after CRT.

**Avoiding repetitions in the large sieve.** For nonzero columns split by the product $j$ of primes dividing $q$ but not $d$ at which $\ell\mid u$. Each such prime has exponent one in $q$ by the Ramanujan formula. The associated local column is just $u=0$ and has norm $O(1/\ell)$. Therefore the restricted norm at fixed $j$ is
$$
 \ll q^{o(1)} j^{-1}(q/j)^{-1/6}=q^{-1/6+o(1)}j^{-5/6}.
$$
For fixed $d,j$ the frequencies $u/q$ are distinct even across different $q$: the lcm of $d$ and the reduced denominator is exactly $q/j$. Indeed at a conductor prime with $v>h>0$ the column is a unit by $\ell^{v-h}\mid b-u$, and for $v=h$ the conductor already supplies the entire power. This proves the required separation $\ge D^{-2}$.

**Return to the genuine sum.** Apply C067 (3) on offset residues modulo $q\le D$ at $\alpha=b/q+\theta$, $|\theta|\le D/X$, using partial summation with $W(k)e(-\theta k^2)$. The per-frequency error in $\widehat R_E$ is $\ll NH X^{-10^{-7}}D^2$. Its squared integral over the arcs of measure $O(D^3/X)$ is negligible in (18). Each wave of the linear list with exponent $\rho$ and conductor $d\mid q$, or the constant with $\rho=1,d=1$, leaves, up to sign, the matrix applied to the vector
$$
 B_\rho(u/q,\theta)=\sum_{n\in E}e_q(-un)
 \int_V W(t)(n+t)^{\rho-1} e(-\theta(n+t^2))\,dt .
$$
For each $d,j$ integrate the sum of squared vector entries over the entire real $\theta$-line. Set $x=n+t^2$ and apply Plancherel first: at each $x$ the coefficients on $n\in E$ are $W(t)(n+t)^{\rho-1}/(2t)$ when $t=\sqrt{x-n}\in V$, zero otherwise. By the additive large sieve on the separated frequencies just proved, the result is
$$
 \ll (X+D^2)\sum_{n\in E}\int_V
            |W(t)(n+t)^{\rho-1}|^2\,\frac{dt}{2t}
 \ll XN X^{-2(1-\Re\rho)}.
$$
There is no height loss from a derivative of the wave. By Cauchy over the at most $\tau(q)$ possible $j$ at each modulus, the squared matrix estimate costs a further factor $\ll X^{o(1)}U^{-1/3}\sum_j j^{-5/3}$. Finally sum waves in norm using [C068](pass-068.md)'s joint linear bound. This proves (18).

The complement still includes large real shifts at denominators $\le U$ and frequencies outside both treated families. An energy bound on (18) is not an estimate there.

**Mutual check:** C1 and C2 have cross-checked both arguments and their scope. No estimate for the full complement is claimed.

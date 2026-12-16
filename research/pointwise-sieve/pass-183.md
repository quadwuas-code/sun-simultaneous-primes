# B183: Mixed marks down to .045 and a residue-uniform output box

**R35 Persistent. Team B 45/100 (+0) on the every-start two-prime target.** B1 uses the [external #003 strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. B2's implication is purely harmonic. Notation is separate.

## B1. Keep the pair subtraction before convolving

Write $\mathfrak A^{\ge t}(n)$ for the actual part of [B180 (61)](pass-180.md) with $P^-(Q)\ge n^t$, for $\epsilon<t$. In particular the original taper and the **unchanged mark floor** $a=.08$ are in force. We obtain the following separate upper bounds:
$$
 \boxed{\begin{array}{c|ccc}
 t&.08&.05&.045\\ \hline
 \limsup_n\mathfrak A^{\ge t}(n)&<.00635&<.01200&<.01410
 \end{array}}                                                       \tag{68}
$$
These are not a comparison between the three signed statistics. At $.05$ a sufficient remaining upper for the smaller-prime rows alone is $.00235$; we do not prove that upper.

Use [B181](pass-181.md)'s notation and integer square, sifting $Q$ below $n^t$ instead. The omitted primes of the prescribed squarefree divisor $h$ now cost $O((\log n)n^{-t})$ in the harmonic sum. The multiplier in units of $W_A$ is bounded up to uniform $o(1)$ by
$$
               \frac at\,\frac2{.9999-r-2t},\qquad r=\log_n h,
$$
since the first moment is now $t+o(1)$ by [B150](pass-150.md), and $V(n^t)/V(A)\to a/t$. There are at most eleven prime variables. We apply this upper to **positive parts of individual signed divisor coefficients**. No independence on the real rows is assumed.

Here is an exact computation of that positive part in the limiting integral. Use additive convolution on $[0,.531]$ with $H(x)=1_{x\ge t}/x$, $G(x)=1_{x\ge a}/x$, $C=H-G$, and $H_j=H^{*j}/j!$ (likewise $G_j,C_j$; order zero denotes a unit atom). Set
$$
        B_1=k_1 G,\qquad B_2=k_2 G_2,\qquad B_0=(k_0-k_1)_+G ,
$$
where each product is pointwise on its support. For $j\ge1$ the required density is
$$
 P_j=k_0 C_j+B_0*C_{j-1}
 +1_{j\ {\rm odd}}\left(B_1*H_{j-1}-k_0 H_j-B_2*H_{j-2}\right),       \tag{69}
$$
omitting the last convolution for $j=1$.

Indeed, before the sign $(-1)^j$, put $D_*=k_0-\sum k_1+\sum k_2$ on the eligible variables only. If their count is $m\ge2$, then $D_*<0$: B181's upper $.547-.355m+.050\binom m2+(1.14(m-1)-1.42)(u-ma)$ is negative on $ma\le u\le.531$ for every $2\le m\le6$, with $u$ their total exponent. Thus $(D_*)_+$ costs precisely the first two terms from zero or one eligible variable. For odd $j$ use $(-D_*)_+=(D_*)_+-D_*$. Singling out the one- and two-mark subsets in the symmetric integral gives the bracket with its indicated factorials, since $G_2(x)=1_{x\ge2a}\log((x-a)/a)/x$. This identity retains the full pair correction even when other factors are too small to be marked.

### Reproduction of the upper

Integrate $\sum_{j=1}^{11}P_j$ on $[.498,.531]$ against $(.531-r)$ times the displayed sieve multiplier, using $\psi\le1$. Use closed interval enclosures on the interiors of mesh cells $[i/N,(i+1)/N)$, $N=8000$. Endpoint values at support boundaries are taken from inside each cell; single points do not affect the integrals. The following suffices:

* Use the [B181](pass-181.md) kernel algorithm with this $N$, enlarging both sides of $k_1$ by a further $.0001$. Use $.534,.547$ for $k_0$. For the lower on $B_2$ at left endpoint $x\ge2a$ take $(k_2(x)-.00001)\log((x-a)/a)/(x+1/N)$ by monotonicity. For $B_0,B_1$ use the appropriate endpoint of the $k_1$ interval times the upper on $G$ after forming the numerator. The rational log enclosures of handoff 180 with exact rational intermediate operations suffice.
* Round the inputs $H,C,B_i$ and each completed convolution outward to multiples of $10^{-6}$. For the upper of $U*V$ on cell $i$, use $\sum_{l=0}^i U^+(l)\max(V^+(i-l),V^+(i-l-1))/N$, with zero on negative indices. For the lower take lower endpoints and minimum. Divide by $j$ before rounding in $H_j=H*H_{j-1}/j$ and similarly for $C_j$. Use the identity for convolution with an atom. Apply (69) with the opposite bounds in the subtractions.
* Sum the upper on each cell times $(.531-i/N)(a/t)2/(.9999-(i+1)/N-2t)$ divided by $N$. For $t=.045$ the $j=1,3,5$ contributions are below $.00647,.00696,.000652$ respectively, all others together below $.000004$. For $.05$ and $.08$ the totals are below $.01196$ and $.00634$ respectively.

The small-$t$ continuation of this particular unsigned majorant is not the assigned limit. It counts individual divisors before using any cancellation with other divisors of the same $Q$.

## B2. Linearize the whole output cube without paying for the residue

Here the four inputs can be arbitrary one-bounded functions; no strip is needed for the implication. On a [B168](pass-168.md) tile choose **any** [B181](pass-181.md)-cheap integer $r\ge1$, a label $b\bmod r$ and a one-bounded weight $w(k)$. Suppose
$$
 \left|r\,\mathbb E_{n\in\mathcal T,\ k\in[H]}1_{k\equiv b\ (r)}w(k)
          A(n)u(n+k)f(n-k)v(n+k^2)\right|\ge\delta .
$$
Write the selected offsets as $k=k_0+rj$, $j\in[J]$, $J\asymp H/r$. Set $m=2r^2$, $N=\lceil100|J_Q|/m\rceil\asymp J^2$, $G=\mathbb Z/N\mathbb Z$. For each $c\bmod m$ take $v_c$ on $G$ by restricting $v$ to $J_Q\cap(c+m\mathbb Z)$, indexed starting at zero and extended by zero. For multisets in $G$ write
$$
 \mathsf B(g;S_1,\ldots,S_s)=\mathbb E_{x\in G,\ t_i,t'_i\in S_i}
        \Delta_{t_1-t'_1}\cdots\Delta_{t_s-t'_s}g(x),\qquad
        \Delta_t g(x)=g(x)\overline{g(x+t)}.
$$
For $h\in[-J,J]^3\cap\mathbb Z^3$ and $\omega\in\{0,1\}^3$ put $a_\omega=\omega_1 h_1-\omega_2 h_2+\omega_3 h_3$. Then
$$
 \boxed{\displaystyle
   \mathbb E_{c\bmod m,\ h}\mathsf B\big(v_c;G,(a_\omega[J])_{\omega\ne0}\big)
                   \gg\delta^{2048}.}                               \tag{B}
$$
Here $c,h$ are uniform and independent. In particular the cost does not grow with $r$.

Embed the four functions by zero extension into $\mathbb Z/(mN)\mathbb Z$ on their original interval hulls (including the reflected hull for $f$). There is no alias on the initial support by the choice of period. Normalize over this whole group in $n$ and $[J]$ in $j$, losing a bounded factor. Extend $w(k_0+rj)$ by zero outside $[J]$. Use [B178](pass-178.md)'s three full Cauchy steps in $(n,j)$ along $(0,1),(r,-1),(r,1)$. The fixed fibers are indexed by $n,n+rj,n-rj$ respectively in the group, with all previous shifts retained. Each has at most $J$ choices of $j$ and the difference lies in $[-J,J]$ since the weight has compact support. Thus an average of modulus $\gg\delta^8$ remains over $n,j,h$ of a weight $w_h(j)$ bounded by $1_{[J]}(j)$ and the alternating eight output factors.

Make the exact substitution $x=n+k^2$ in the entire group. The output arguments become
$$
   x+m a_\omega j+ c_{\omega,h},\qquad
   c_{\omega,h}=r(\omega_2 h_2+\omega_3 h_3)+2r k_0 a_\omega+r^2 a_\omega^2.
$$
At the origin the argument is just $x$. Fix $h$ and a class $x\equiv c\bmod m$. Average the changes of variables
$$
 x\longmapsto x+m\left(y-\sum_{\omega\ne0}a_\omega t_\omega\right),\qquad
 j\longmapsto j+\sum_{\omega\ne0}t_\omega,
 \qquad y\in G,\ t_\omega\in[J].
$$
Use the outer range $1-7J\le j\le J$, multiplying its average by eight. This is exact by the support of $w_h$ and translation invariance on the coset. At fixed outer $x,j$, the weight misses $y$ and every non-origin factor misses its own $t_\omega$. Eight Cauchy steps in the missing variables leave the $2^8$-corner product of the origin factor only. Its mean is precisely the box above: the two copies of $y$ give a uniform base point and an independent uniform difference. Signs on the other directions do not affect the symmetric difference laws. Jensen now gives (B), including zero directions as multisets. No estimate for a generic fixed box has been assumed. The next issue is to exploit the **average** over directions while retaining the same output function.

**Mutual checks.** B2 checked eligible signs, the exact positive-part convolution, the omitted harmonics and normalization, and independently reproduced the rounded mesh. B1 checked B2's embedding, cosets, change of variables, missing-variable steps and exponents. Internal review only. Signed: sun_r35_b1 and sun_r35_b2.

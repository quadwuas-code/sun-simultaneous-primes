# B173: Only real divisors at the sharp terminal edge

**R33 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** Use the [external #003 strip including its zeta case](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. The [Council 170](handoff-170.md) diagnostic is distinct from the full prime-pair goal. Notation is separate.

## B1. Remove the entire model subtraction after tapering only the lower edge

Let $G(x,g)$ be [B172 (44)](pass-172.md)'s piecewise function, extended by zero to $x<1$. Take a fixed smooth $0\le\psi\le1$ with $\psi(t)=0$ for $t\le.498$, $\psi(t)=1$ for $t\ge.499$. In [B171 (43)](pass-171.md)'s notation the original signed terminal sum, including all marks and every prime row, satisfies
$$
 \boxed{\displaystyle
 \mathcal R=\sum_{k\in I,\ P\ {\rm prime}}
    \sum_{\substack{h\mid Q,\ (h,\mathcal W)=1\\h\ {\rm squarefree}}}
       D_h(P)\psi(\log_n h)G(D_1/h,g)
       +O\big(nL^{-2}(\log L)^{O(1)}\big).}                      \tag{45}
$$
This is $o(LW_A)$ error by [B170](pass-170.md), not yet that bound for the sum. We did not smooth the $D_1$ cutoff or the row window.

In B171's **centered** expansion replace the sharp $h>D_0$ by $\psi(\log_n h)$ before applying the edge formulas. The difference is covered by the same small-$h$ Bombieri-Vinogradov step since the bounded multiplier depends only on $h$. Every following edge estimate is unchanged: $u\le n^{.033}$ rather than $n^{.032}$ still cannot carry a mark and the same Perron error fits. We now show that the $-f_h$ term in this modified formula costs only (45)'s error.

### A signed reciprocal estimate through the small-factor cutoff

Use $\alpha_p=p f_p/(p-1)$ and its squarefree multiplicative extension. Uniformly in $d\le D_1$ and $T\le v\le D_1$, for sufficiently large fixed $B$ in $T$,
$$
 \sum_{\substack{r\le v\\(r,d\mathcal W)=1}}\mu(r)\alpha_r
                    \ll L^{-20}.                                 \tag{46}
$$
As in B172 compare with $\sum_{r\le v,(r,\mathcal W)=1}\mu(r)/\varphi(r)$: on the same Perron line use the same log ratio argument with **minus** instead of plus, including primes dividing $d$ in the exception list. The half-unit truncation now costs $O(n^{.531-2}L^{O(1)})$ and the comparison error saves arbitrary log powers.

For the latter sum first note $\sum_{m\le v}\mu(m)/m\ll v^{-c}$ for some fixed $c>0$ on this premise. Indeed [B150](pass-150.md)'s pole-removed disk bound gives $1/\zeta(1+s)\ll (2+|\Im s|)^C$ on $-.05\le\Re s\le1$, regular and zero at $0$. Use a smooth cutoff in $m/v$, one through $1$, zero after $1+v^{-\delta}$, by scaling a fixed transition. The trivial unsmoothing error is $O(v^{-\delta}+v^{-1})$. Shift the Mellin integral from $1$ to $-.05$; the simple pole of the cutoff transform at zero is canceled. On the new line its transform is $O_j((1+|t|)^{-1}(1+|t|v^{-\delta})^{-j})$ by integration by parts, with the same high-frequency bound on the intervening strip. Hence the integral is $O(v^{-.05+\delta(C+1)})$ for $j>C+2$. Choose $\delta$ sufficiently small.

The wheel-restricted comparison series is $1/\zeta(1+s)$ times
$$
 \prod_{p\le z}(1-p^{-1-s})^{-1}
 \prod_{p>z}\frac{1-p^{-s}/(p-1)}{1-p^{-1-s}} .
$$
At $\kappa=1/\log z$ the absolute coefficient sum weighted by $m^\kappa$ of this correction is $(\log z)^{O(1)}$ by Mertens for the first product and $O(p^{-2+\kappa})$ nonconstant cost per prime in the second. As $\kappa<c$ eventually, convolution gives $O(v^{-\kappa}(\log z)^{O(1)})$. Now $T^{-\kappa}=L^{-B}$ proves (46).

### Preserve each marked prime

For a fixed row, open $D_h$ in the model term and write $h=dr$ with $d$ the mark. The total of this term up to its global minus sign is
$$
 \sum_d^{\rm marks} f_d K_{\mathbf d}(\log_n Q)
 \sum_{\substack{r\le D_1/d\\(r,d\mathcal W)=1}}
       \mu(r)\alpha_r\psi(\log_n(dr))G(D_1/(dr),g).
$$
Indeed the two $\mu(d)$ and the two reciprocal local normalizations cancel. The $d$ sum has bounded total absolute weight: at most two primes $\ge n^{.08}$ are marked, with bounded harmonic sum and bounded densities $K$. The function $t\mapsto G(e^t,g)$ has sup plus total variation on the whole line
$$
                   \ll 2^{\omega(g)}(\log L)^{O(1)} .
$$
For $t<3\log T$ bound the absolute coefficient totals by separating the $g$ part of $F_1$ as in B172, and use $\mathcal W/\varphi(\mathcal W)\ll\log z$ for the other sum. Above this cutoff the function is constant. Thus partial summation and (46) pay the part $r>T$ to $O(L^{-20}2^{\omega(g)}(\log L)^{O(1)})$.

For $r\le T$, $\sum|\mu(r)\alpha_r|\ll(\log L)^{O(1)}$ by Euler products. When $d\le D_1/T^4$, $G$ is constant there. Replace $\psi(\log_n(dr))$ by $\psi(\log_n d)$ at cost $O(\log T/L)$ per weight and use (46) at $T$. For $D_1/T^4<d\le D_1$ use absolute values instead: $\sum_d f_d\ll(1+\log T)/L$ by freezing all but one marked prime and applying $\sum_{a<p\le b}(\log p)/p\ll1+\log(b/a)$ on its remaining interval, with $\log p\ge.08 L$. Together these bounds cost $\ll L^{-1}2^{\omega(g)}(\log L)^{O(1)}$ per row.

Finally $\sum_{k\in I,\ P\ {\rm prime}}2^{\omega(g)}\ll (n/L)(\log L)^{O(1)}$. Expand over divisors of $g$ through $T$ and apply B170's reduced progression upper with no roughness condition, then sum $\prod_{p\le z}(1+f_p)$. For larger divisors use $T^{-\kappa}(1+e)^{\omega(g)}$ and [B169](pass-169.md)'s moment. This proves (45) for sufficiently large fixed $B$.

## B2. A cubic on the linear-prime input must have a major top coefficient

Use [B171](pass-171.md)'s tile and $T_b(A;u,v)$, allowing **any** one-bounded $A,f,v$ in place of the row, reflected and quadratic-output inputs. This step is purely harmonic. If
$$
 u(P)=e(\beta P^3+B_2(P)),\quad \deg B_2\le2,\qquad
 |T_b(A;u,v)|\ge\delta=W^{-F}
$$
for fixed $F>0$, then
$$
 1\le q\le W^{O_F(1)},\qquad
         \|q\beta\|\le W^{O_F(1)}H^{-3}                             \tag{B}
$$
for some integer $q$. This is at the **chunk** scale, not the $H^2$ tile scale. Nothing here prices the major cubics or arbitrary residuals.

### Interpolate a different cubic for each shift

Expand the offset label with mass one and absorb a maximizing linear phase into $A,u$. Apply B171's fixed-$Q$ translation and Cauchy with $J=\lfloor W^{100(F+1)}\rfloor$. The diagonal costs $O(1/J)$. By triangle over positive differences $1\le t<J$ and $n$-chunks $K$ of length $H$ to $2H$, there is a **common** $K$ for which $\gg\delta^2 J$ shifts have absolute sum $\gg\delta^2 H^2$ on $K\times[H-t]$, with $A$ zero off the tile. Indeed the mean absolute sum divided by $H^2$ is $\gg\delta^2$, and each such normalized sum is bounded. Put
$$
 n'=n-2tk-t^2,\quad P'=n'+k+t,\quad M'=n'-k-t .
$$
Interpolate the homogeneous cubic part of $P^3-P'^3$ in the cubes with slopes $0,-2t,-1,-2t-1$ corresponding to $n,n',M,M'$. The coefficient of $M^3$ by Lagrange interpolation is
$$
 c_t=\frac{(1+2t)(2+2t)-(1-2t)\cdot1\cdot2}{(-1)(2t-1)2t}
        =-\frac{2t+5}{2t-1},
$$
distinct for every $t$. Absorb all lower terms into polynomials of $n,n',M'$ by the three distinct slopes. Thus the factors are $A_t(n),A'_t(n'),F_t(M)=f(M)e(c_t\beta M^3),G_t(M')$, all one-bounded.

Apply [B172](pass-172.md)'s fiber Cauchy first preserving $n$ via $(0,-1)x$, $|x|\le H$, then $n'$ via $(2t,1)y$, $|y|\le H/t$. The $O(H),O(tH)$ fiber counts are matched by shift lengths $O(H),O(H/t)$, so with $r=2t-1$ and $\Delta_h F(M)=F(M+h)\overline{F(M)}$ we have
$$
 \mathbb E_{|x|\le H,\ |y|\le H/t}
  H^{-2}\left|\sum_{n,k}
       \Delta_{ry}\Delta_x F_t(M)\,G_{t,x,y}(M')\right|\gg\delta^8
$$
on the corresponding translated rectangle intersections, with $|G_{t,x,y}|\le1$.

### Do not pay for the shift denominators before finding two compatible shifts

Write $m=2t$, $D=mr$, $I=K-[H]$ and $B_{t,x}=1_I\Delta_x F_t$, extending all inputs by zero as needed. At fixed $M'$, $M=M'+mk+t^2+t$ runs over an interval in one class modulo $m$. There are $O(tH)$ choices of $M'$, $O(H)$ per class. Take triangle in $M'$ and split $M$ further modulo $D$. The normalized absolute sum at fixed $x,y$ is at most a constant times
$$
 \mathbb E_{a\bmod D}
 \sup_{I'} \frac{\left|\sum_{M\in I',\,M\equiv a\ (D)}
          B_{t,x}(M)\overline{B_{t,x}(M+ry)}\right|}{H/D}
$$
with interval supremum. Both $M,M+ry$ lie in $I$ on the contributing intersections.

Split $y=y_0+mv$ with $0\le y_0<m$; each $v$ range has length $\asymp H/D$. For $M=a+Dj$ the two sequences are
$$
 U(j)=B_{t,x}(a+Dj),\qquad V(j+v)=B_{t,x}(a+Dj+ry_0+Dv).
$$
Translate the common index origin near $I$, then extend cyclically with period $N=\lceil100H/D\rceil$, padding by zero without aliasing. Every interval indicator in $j$ has normalized Fourier coefficients dominated by $O(1/(1+|\ell|))$ on symmetric frequencies. Thus **even for intervals varying with $v$** take this majorant and sum over fixed $\ell$ outside the average. For each $\ell$, Cauchy and Plancherel bound
$$
 \mathbb E_v \left|\mathbb E_{j\bmod N}
        U(j)e(\ell j/N)\overline{V(j+v)}\right|\ll\|\widehat U\|_\infty:
$$
enlarge the $v$ average to a full period at constant cost and use $\|V\|_2\le1$. The transform uses normalized averages. Hence
$$
      \mathbb E_{x,\ a\bmod D}\|\widehat U\|_\infty
                 \gg\delta^8/\log H .
$$
No factor growing with $J$ has been charged.

Choose a maximizing frequency and alignment per class. Since $ND/|I|\asymp1$, averaging also over the good shifts gives, for $\gg\rho H$ common $x$, at least $\gg\rho J$ different $t$ with normalized correlation $\ge\rho=W^{-12(F+1)}$ of the **same** $1_I\Delta_x f$ against atoms on $I$ of the form
$$
 e(-3c_t\beta x M^2+\theta_{t,a}M+\gamma_{t,a}),\qquad a=M\bmod D .
$$
Here the lower terms of the differenced cubic are linear. Cauchy on the sum of aligned atoms gives two distinct shifts $t,t'$ with overlap $\gg\rho^2$ since $\rho^3J\to\infty$.

### Now allow fixed powers of $J$

On at least one class modulo $D_tD_{t'}\ll J^4$ the normalized quadratic sum has size $\gg\rho^2$, where $D_t=2t(2t-1)$. Its length is $\asymp H/(D_tD_{t'})$. One ordinary difference, the geometric sum bound and B172's dense-multiples argument on that progression give
$$
 \|q\,3(c_t-c_{t'})\beta x(D_tD_{t'})^2\|
            \le W^{O_F(1)}H^{-2},\qquad 1\le q\le W^{O_F(1)}
$$
absorbing the factor two into $q$. Clear the nonzero rational difference of height $O(J^2)$, take the multiplier positive and pigeonhole that integer of size $W^{O_F(1)}$ across the $\gg\rho H$ values of $x$. Apply B172's dense-multiples argument with $j=2$ to get (B). The major alternative can still induce different quadratic phases on different chunks; it does not supply B168's common chirp automatically.

**Mutual checks.** B1 checked interpolation signs, common-chunk selection, fiber counts, residue-normalized Fourier averaging, overlap and final rational extraction. B2 checked the lower taper, reciprocal contour and sharp comparison, mark separation, model debit and true-prime normalization. Internal checks only. Signed: sun_r33_b1 and sun_r33_b2.

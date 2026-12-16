# B203: Many simultaneous frequency clusters and adaptive quadratic tests

**R39 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B202](pass-202.md). We use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. One common cut, many minor-arc clusters

Under [B201](pass-201.md)'s failure hypothesis keep the same $S,T,s$ and the coefficients $B_{t,h}$ before determinant deletions. Put $M=\lceil 10X\rceil$. There is **one** $0\le v<1$ such that, for at least $X^{.925}$ distinct $0\le j<M$,
$$
 \boxed{\displaystyle
 \left|\sum_{\substack{j+v\le Mh/t<j+1\\
                 X^{-.020}\sqrt s/T\le |B_{t,h}|\le X^{.020}\sqrt s/T}}
 B_{t,h}\right|\ge s X^{-.5001}.}                                  \tag{91}
$$
Every one of these bins can be required disjoint from all arcs $\|\alpha-a/d\|\le X^{-.54}/d$ for $d\le X^{.46}$. Each signed cluster needs at least $X^{.3125}$ distinct denominators. This is a necessary consequence of failure, not an estimate ruling the clusters out.

In the last large squared norm **on $I$** of B201, delete coefficients outside (91)'s size range. By [B202](pass-202.md)'s fourth moment and counting at most $O(T^2)$ frequencies, the removed squared coefficient mass is at most $s X^{-.040+o(1)}$. The large sieve thus bounds the removed squared norm by $sX^{1+.3702-.040+o(1)}=o(X^{1-.002}s^2)$. Hence the retained squared norm is still $\ge Xs^2 X^{-o(1)}$.

For each retained fraction write $Mh/t=j+z$, $0\le z<1$. Use the exact identity
$$
 e(mz/M)=1+\int_0^1 (2\pi i m/M)e(mv/M)\,1_{v\le z}\,dv.
$$
If $D_j(v)$ denotes the signed sum inside (91), orthogonality over the full period $M$ bounds the $\ell^2(I)$ norm of $\sum_j D_j(v)e(mj/M)$ by $\sqrt M\|D(v)\|_2$. Since $m/M$ is bounded, the integral triangle inequality including the constant term $D(0)$ gives one $v$ with $\sum_j|D_j(v)|^2\ge s^2 X^{-o(1)}$. No distinct optimizing cutoff at each bin has been used.

By spacing, a bin contains at most $O(T^2/X)$ fractions. Hölder inside each bin and B202 give
$$
 \sum_j|D_j(v)|^4\ll X^{o(1)} (T^2/X)^3 s^2/T^2.
$$
Dropping bins below threshold costs $O(s^2 X^{-.0002})$ in squares, so Cauchy requires at least $s^2 X^3 T^{-4} X^{-o(1)}\ge X^{.9252-o(1)}$ remaining bins. The forbidden arcs touch at most $O(\sum_{d\le X^{.46}}(d+X^{.46}))=O(X^{.92})$ bins. Finally each denominator can occur only once per bin, and division by the size cap requires at least $T\sqrt s X^{-.5201}\ge X^{.3126-o(1)}$ terms, as asserted.

## B2. From one common twist to adaptive quadratic phases

Keep [B202](pass-202.md)'s strip, $H,U,F$, fixing $R=\lfloor X^{10^{-9}}\rfloor$ and $Y=5H$. For some fixed $c>0$ outside $O(X^{1-c})$ integer anchors $x\in[X,2X)$,
$$
 \boxed{\displaystyle
 \sup_{\deg g\le2,\ I\subseteq(x,x+Y]\ \mathrm{interval}}
       \left|\sum_{m\in I} F(m)e(g(m))\right|\le YX^{-c}.}             \tag{B}
$$
The polynomial is an arbitrary real one, independently chosen at each anchor. This is a power version of the arithmetic input in [B196](pass-196.md) **with a different model**.

First fix any $|T|\le X^{1.54}$. Simultaneously over the intervals and classes $a\bmod q$, $q\le R$, the sum of $F(m)m^{iT}$ in the test is bounded by $YX^{-.00005}$ off $O(X^{1-.0001})$ anchors, uniformly in $T$ but allowing that exceptional set to depend on $T$. Indeed use [B150 (B1)](pass-150.md)'s smooth log kernel on each class with $\delta=Y X^{-1-.001}$, taking $\rho=1$ on $[.9,3]$. By Plancherel in $\log x$ the integrated squared norm of this normalized kernel sum is $\ll X^{-.0004}$ by B202 at translate $-T$, since $\delta U\gg X^{.001}$ makes the Fourier tail harmless. As in [B152](pass-152.md), integrate over each test interval to undo smoothing with uniform error $O(X^{o(1)}(1+\delta X+\delta Y))$. The summed maxima over anchors on any one class cost $\ll XYX^{-.0002}$ by Cauchy and overlap at most $Y+1$. Sum over at most $R^2$ classes and apply Markov.

If (B) fails for sufficiently small fixed $c$, retain anchors with the indicated large full correlation and fix their witnessing phases and intervals. Use [MRSTT Lemma 4.4 and Theorem 4.2(i),(iii),(iv)](https://arxiv.org/pdf/2411.05770v2#page=39) with decomposition parameter $.05$, inverse parameter $X^{-2c}$, degree-two circle and test $e(t)$. Pigeonhole one of the polylogarithmically many components of $F$, retaining at least $X^{1-2c}$ anchors with correlation $\ge YX^{-2c}$ for that component. The extra model is Type I by B201's divisor expansion, cutting the cofactor at $4X$; subpower coefficients meet the moment bounds. Integer anchors extend to whole unit cells. The short-length alternatives are excluded: before inverse losses the Type I length is $O(X^{1/3+.025})$, Type II upper $O(X^{1/3})$ and Type $\mathrm I_2$ barrier $O(X^{1/3+.05/3})$. The Type II lower is $X^{.005}$.

Thus on $\gg X^{1-O(c)}$ retained anchors there is **one common** $|T|\ll X^{1.53+O(c)}$ such that $e(g(m))m^{-iT}$ has total variation $\ll X^{O(c)}$ along a step $q\ll X^{O(c)}$. For Types I and $\mathrm I_2$ take $T=0$: the small smooth norm of a nonzero integer multiple of $g$ gives this variation along that multiple by [MRSTT Remark 6.5](https://arxiv.org/pdf/2411.05770v2#page=69). Apply partial summation now to the **full** witnessing correlation, not the pigeonholed component. It gives a progression sum of $F(m)m^{iT}$ of size $\gg Y X^{-O(c)}$ on each of those anchors. All inverse constants are fixed before choosing $c$, so we may ensure $q\le R$, $|T|\le X^{1.54}$ and losses smaller than the previous fixed savings. This contradicts the single-twist estimate. No union over a continuum of twists is used.

**Mutual checks.** B2 checked the common cut, exponent losses, fourth moment, minor arcs and distinct-denominator cost. B1 checked the common twist transfer, Plancherel scaling, short-length alternatives and inverse-theorem quantifiers. Internal review only. Signed: sun_r39_b1 and sun_r39_b2.

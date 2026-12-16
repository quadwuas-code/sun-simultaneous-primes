# A237: A log-free local zero count and cancellation on small primitive slopes

## A1. A classical same-character count, with no hidden multiplier

In [A196](pass-196.md)'s coordinates $d=L(1-\Re\rho)$ and $\tau=L(\gamma-\Im\rho)$ take **any fixed** $J,R>0$. For all sufficiently large $Y$ depending on them,
$$
 \boxed{\displaystyle
 \sum_{\substack{\rho:\ d\le J,\ |\tau|\le R}}
          e^{-.05d}<e^{56}.}                                        \tag{1}
$$
Count multiplicities for $L(s,\chi)$ alone, under the conductor and high-ordinate restrictions of [A190](pass-190.md). Neither a match nor a count of competitors is required. Thus each retained unit bin $j\le d<j+1$ costs at most $e^{56+.05(j+1)}$. This is not a bound uniform up to growing $J,R$.

### A local kernel controls a global square

For each selected zero $i$ we have
$$
 \sum_j\frac{1+d_j}{(1+d_j)^2+(\tau_j-\tau_i)^2}\le1.
$$
Indeed use [A213](pass-213.md)'s unsmoothed disk inequality as in [A226](pass-226.md), at $b=\tau_i$, $a=1$, $c_0=\sqrt{.5015}$; its budget is $.003+\sqrt{.5015}+o(1)$. This first applies to any bounded selection uniformly. Each term is at least $1/((1+J)^2+4R^2)$, so taking an oversized fixed selection if necessary bounds the cardinality in terms of $J,R$ alone. Apply it now to the entire list.

Take [A236](pass-236.md)'s $D_1,D_2,H_D,W$ and $s=1+1/L$. Pair the vector $\chi(n)H_{D_1}(n)n^{-s/2}$ with the rows
$$
         e^{-.025d_i}H_{D_2}(n)n^{s/2-\rho_i}W(\log n/L)
$$
by ordinary matrix multiplication. By (1a) there the squared outputs dominate $\tfrac14\sum_i e^{-.05d_i}$. For the Gram matrix of the rows put $z=1+d_i+d_j+i(\tau_i-\tau_j)$. Its $ij$ entry equals
$$
 e^{-.025(d_i+d_j)}L Q_{D_2}(1)
 \int W(v)^2e^{zv}\,dv+o_{J,R}(1).
$$
Indeed expand the squared divisor sum. On each progression of multiples of $[d,e]$ replace $n^{-1}W(\log n/L)^2 e^{z\log n/L}$ by its integral divided by $[d,e]$, at cost $O_{J,R}(Y^{-.0015})$ by total variation. There are at most $D_2^2=Y^{.001}$ pairs. No large height derivative enters this replacement.

The second derivative of $W^2$ has variation mass $4/.0005+4/.001=12000$, counting jumps of the first derivative. Two integrations therefore bound the absolute integral including the prefactor $e^{-.025(d_i+d_j)}$ by
$$
 \frac{12000 e^{.025}}{|z|^2}
 \le 12000 e^{.025}\frac{1+d_j}{(1+d_j)^2+(\tau_i-\tau_j)^2}.
$$
Thus every absolute Gram row sum is at most $12000e^{.025}e^{15}/.0005+o_{J,R}(1)$ by [A236 (1)](pass-236.md). Multiply this operator bound by the input energy below $e^{22}$ and by four: the result is below $e^{56}$, proving (1). No unspecified density constant pays this estimate, and neither #003 nor #384 is used. The flat far interaction still needs pricing.

## A2. Small primitive denominators give reciprocal-phase cancellation

In [A236 (2)](pass-236.md) the part with $a\le PX^{-.05}$ costs
$$
                \boxed{\ll X^{-.002+o(1)}TP^2G.}                       \tag{2}
$$
This is classical; no hypothesis on the distribution of the window modulations is used. Fix $a,d,g,i,i'$. Since
$$
        |a(k'+\alpha_{i'})-d(k+\alpha_i)|\le |\kappa|D/g=o(1),
$$
the integer determinant is fixed if present. Thus $k=k_0+al$, $k'=k'_0+dl$ for integers $l$. Enlarge to the two sign intervals $|k+\alpha_i|\asymp P$, each of length $O(N)$ in $l$, $N=P/a\ge X^{.05}$. A236's near-integer phase becomes
$$
 f(l)=\frac{gx}{V^2c_i c_{i'}(l+(k_0+\alpha_i)/a)},\qquad
 |f(l)|\asymp Z=Gx/V^2,\quad X^{.0929}\ll Z\ll X^{.12991}.
$$
For $1\le h\le H_0=\lfloor X^{.002}\rfloor$ put $\lambda=hZ/N^3\ll X^{-.01809}$. On the whole interval $|(hf)'''|\asymp\lambda$ with constant sign. The normalized exponential sum of $e(hf)$, divided by $N$, has modulus
$$
       \ll \lambda^{1/6}+N^{-1/2}\lambda^{-1/6}\ll X^{-.003}.
$$
Indeed difference through $L_0=\lfloor\lambda^{-1/3}\rfloor\ll N$ and use the second derivative test at shift $s\ge1$ with curvature $\asymp s\lambda$. Van der Corput's inequality bounds the normalized square by $O(1/L_0+\sqrt{L_0\lambda}+1/(N\sqrt{L_0\lambda}))$, as required.

The nonnegative kernel $|H_0^{-1}\sum_{j=1}^{H_0}e(jf)|^2$ is $\gg1$ on $\|f\|\le X^{-.004}$. Its constant coefficient is $1/H_0$ and the absolute coefficient sum is one. Hence $O(N X^{-.002})$ indices remain. Each $a$ allows $O(a)$ numerators, $O(PG/a)$ multiples and $O(T)$ window pairs per ratio since $|\theta-d/a|\le D/(ga)=o(1/T)$. Sum over $a$ to get (2), including the logarithmic loss. Larger denominators still need a different argument.

**Mutual checks.** A2 checked the shifted local budget, gap averaging, complex Gram bound and numerical count. A1 checked the primitive line, reciprocal derivatives, differencing range, kernel and summed costs. Internal only. Signed: sun_r46_a1 and sun_r46_a2.

**Milestone 50/100 (+0).** A1 bounds the retained damped zero count explicitly. A2 pays the small-denominator portion of the classical near-hit test. Neither proves simultaneous primes at every start.

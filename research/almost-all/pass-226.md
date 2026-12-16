# A226: Far-wave means and a recentered detector count

## A1. Far short waves against an arbitrary long wave

Keep [Council 225](handoff-225.md)'s exact hypothetical match, $\Delta\le48$, and [A196](pass-196.md)'s actual strip and two $.0005$ floors. Within fixed cutoffs $d\le J,|\tau|\le R_*$ count multiplicities and set $D=\min d\le\Delta$. Write $v=1+(\tau/150)^2$, $v_0=1+(10^4/150)^2$, $f_0=8+(25/8)\log v_0$. Let $F$ consist of the **omitted** far entries
$$
 |\tau|>10^4,\qquad d>\Delta+f_0+(25/16)\log(v/v_0).
$$
For any long wave $(d',t)$, $d'\ge D$, writing $E_y$ for the uniform mean over $x\in\mathcal D_y$, we get
$$
 \sum_F\left|E_y e^{(-d+D+i\tau)x+(-d'+D+it)(y-x)}\right|
 <.00081e^{-.65(d'-D)}.                                      \tag{1}
$$
This controls interactions even when $t$ is itself far or omitted; it is **not** a pointwise short-slot estimate.

Indeed $x\ge.325$, $y-x\ge.65$ for large $Y$, and the strip width is at least $.002$. The trivial estimate and the exact exponential antiderivative give, besides the long factor, $e^{-.325(d-D)}\min(1,1000/|\tau-t|)$ (use $1$ at coincidence). Split each wing from $10^4$ outwards into bins of length $800$, indexed by $m\ge0$, with signed midpoints $b$. By [A213](pass-213.md) unsmoothed as in [A219](pass-219.md), with $a=400,c_0=\sqrt{1.1}$, each bin satisfies
$$
 \sum K_b\le.003+\sqrt{1.1}/400+o(1),\qquad
 K_b=\frac{400+d}{(400+d)^2+(\tau-b)^2}.
$$
Put $z=400+\Delta+f_0+(25/16)\log(v/v_0)$. The inverse kernel is at most $400+d+160000/(400+d)$; multiplying by the exponential permits replacing $400+d$ by $z$ since the product decreases. At $v=v_0$, $z+160000/z<815$ uniformly, and its logarithmic derivative with respect to $\log(v/v_0)$ is at most $(25/16)/434$. Since $.325(25/16)-(25/16)/434>1/2$, the bin sum of $e^{-.325(d-D)}$ is at most
$$
 (.003+\sqrt{1.1}/400+o(1))815e^{-.325 f_0}\frac{1.000113}{1+.08m}
 <\frac{.0000673}{1+.08m}
$$
using $\sqrt{v_0/v}\le1.000113\cdot10^4/|\tau|$.

Sort the bin suprema of the antiderivative factor in decreasing order. The midpoint distances from $t$ in positions $2m,2m+1$ (zero-based) are at least $800m$ by spacing, hence use $1$ for $m=0,1$ and $5/(3m)$ thereafter. Pair these bounds with the sorted bin mass bounds by rearrangement. The multiplier is at most
$$
 4+\frac{10}3\sum_{m\ge2}\frac{13}{m(m+13)}
 =4+\frac{10}3(H_{13}-13/14)<12,
$$
where $H_{13}=\sum_{j=1}^{13}1/j$. This proves (1), uniformly in the fixed cutoffs for sufficiently large $Y$ depending on them. No matching zero is asserted.

## A2. Remove the high-occupancy cells above a growing mean

Use [A216](pass-216.md)'s original shifted rows with [A220](pass-220.md)'s unit-bounded prime marks common across $v$. Work classically, no #003 or #384. Change the [A210](pass-210.md) window and band parameters to
$$
 T=X^{.116},\quad H=X^{.2016},\quad \nu=.00001,\quad W=HX^\nu,
 \quad \delta=W/U,\quad d_0=X^{.00495}.
$$
The old upper limit on $H$ in A210 is not invoked. Retain the same fixed bend allowance, packets, translates and prime cutoffs. For one pair of modulation indices in [A224](pass-224.md)'s smooth cells, let $N$ be [A212](pass-212.md)'s normalized center count of distinct-prime labels with the genuine packet slope restrictions. Then, for a large fixed $C$,
$$
 \boxed{\displaystyle \int_{N>2C d_0} N^2\,d\mu\ll X^{-.02005},
       \qquad \mathcal Q_1\ll L^2 X^{-.02498}.}                     \tag{2}
$$
The second assertion is for the whole zero-detector norm in A216 with its stated component derivative bounds at the new $H$. Neither assertion yet prices the remaining oscillatory sum.

For $1\le J\le M$, $F=KJ$, keep sample length $\lambda=W/F$ and ratio length $1/H$, mass $dr/H$ per entry. Thus $\lambda T\ll X^{-.00239+o(1)}$, $F/W^2\ll X^{-.02822+o(1)}$, and $F/(UH)=o(\delta)$. The phase in [A212 (2)](pass-212.md) still has second derivative of modulus comparable to $F$. Fixed enlargements have bounded window overlap. With $P=UY/B$ the two packet slopes have size $\asymp P$, $X^{.1716}\ll P\le UE$, $E=T_0/B=X^{-.025+o(1)}$, and $F/(VP)=o(1/H)$.

For the first estimate subtract the first label per prime pair. It costs $O(1)$ after normalization since $H=o(U)$. Repeating A212's integer difference count, the remaining labels require
$$
 \|m xh/(V^2r^2)\|\le c\delta,\qquad 1\le m\le4J,
$$
on the entire cell after increasing $c$: variation in the ratio costs $O(F/(UH))$, in the sample $O(\lambda F/U)$. Only this majorant is thickened. For each such $m$ the possible nonzero integer determinant at the center is unique. A212's line count costs $\ll X^{o(1)}U(1+UE/H)$ there. Dividing by $U^2/H$ gives at most $X^{o(1)}(E+H/U)=X^{-.025+o(1)}$. Hence
$$
 N\le C_0+X^{-.025+o(1)}R(xh/(V^2r^2)),\qquad
 R(z)=\sum_{m\le4J,\ m\ge1}1_{\|mz\|\le c\delta}.
$$
By [A218 (2a)](pass-218.md)'s covariance calculation, the period variance is $\ll X^{o(1)}J\delta$; integration in $h$ transfers it to these cells because $x/V^2\gg1$. Now $X^{-.025+o(1)}J\delta\le X^{.00494334+o(1)}=o(d_0)$, **not** necessarily $o(1)$. Subtracting the period mean before squaring yields
$$
 \int (N-Cd_0)_+^2d\mu\ll X^{-.050+o(1)}J\delta
 \ll X^{-.02005666+o(1)}.
$$
This pays the entire high-cell square before any curvature-bin loss.

For the second estimate, [A220 (2a)](pass-220.md)'s exact carrier cancellation and support exclusions are unchanged. In the zero detector harmonic move the bends into the amplitude at derivative cost $O_l(X^{.204l+o(1)})$ since $K/T=X^{.204}$, $K<(K/T)^2$ and $H<K/T$. Use $W_0=X^{.2041}$, $\delta_0=W_0/U=o(1)$ in that argument. Integration by parts leaves $|\kappa p'-\kappa'p|\ll\delta_0$, including equal primes. Since $P\gg T$ and $PX^\nu/U=o(1)$, the same first-hit and determinant count gives $\ll X^{o(1)}TP^2$ hits across the slope and window pairs per block of $P$ consecutive dual integers. Multiplying by $O(X^\nu/\delta_0)$ blocks, $U\delta_0/P$ from Poisson and $X^{o(1)}/(TU^2)$ per integral gives $\ll X^{\nu+o(1)}P/U$ per modulation pair. A216's pointwise linearization error remains $\ll LX^{-.10}$ since $H<K$ and the kernel thickness is $o(1/T)$ in the scaled argument. Its square fits, proving (2).

**Mutual checks.** A2 checked the actual strip edges, unsmoothed local budget, rearrangement and numerical margins. A1 checked the revised derivative and support scales, growing-mean clipping and zero-harmonic count. Internal only. Signed: sun_r44_a1 and sun_r44_a2.

**Milestone 50/100 (+0).** A1 controls a far short wave sum against one long wave under the hypothetical match. A2 controls high cells and the constant detector mode classically at the new scales. Neither is an every-start result.

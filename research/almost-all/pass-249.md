# A249: Leading credits in the far layers and incidence beyond the assigned scale

## A1. Debit the leading kernels again inside the far layers

Test [A248 (1)](pass-248.md) with cap $21.5$, the same hypothetical match, $\Delta\le48$, and at most three outer competitors with multiplicity. Put $z=e^{-.325(21.5)}$. For either slot against a fixed leading partner of deficit below $75$ on a translated two-uniform law with both lengths at least $h=10^{-6}$, the far coefficient multiplying $z$ or $z^2$ and the partner's majorant is at most
$$
             \boxed{30.75,\qquad 28.65\ \text{in the compact boxes}.} \tag{1}
$$
These bounds are before any gain from $\Delta-D$.

### A credit at the small end of the layer integral

In [A243](pass-243.md) use half octaves $x_j=2^{j/2}$, $R_j=1000x_j$, $a_j=600x_j^{1/3}$, $m_j=400x_j^{2/3}$, $C_j=C(R_j;a_j,m_j)$. With $r=2/(329h)$ and $J=\lfloor2\log_2 r\rfloor=25$, the unrestricted fixed-partner coefficient is bounded by
$$
 2000(1+2h)^2\left((\log 2)/2\sum_{0\le j<J}C_j+
           (1.5+\log(r/x_J))C_J\right)<31.90.
$$
For $j=0,\ldots,11$ the layer radius $R\in[R_j,R_{j+1})$ comes from the difference factor alone since $x_{12}<r$. Its probability is $1/x_j-1/x_{j+1}$. Discard the slope restriction on this layer and integrate A243's budget on the interval of radius $R+m_j$ **centered at the partner**, covering all far entries within $R$. Thus from the integrated budget subtract the leading kernels, which are not in the far sum. This is independent of subtracting them from the near budget.

Write $a=a_j$, $m=m_j$, $B=R_j+m$. A leading entry of deficit at most $75$ and distance at most $t$ from the partner contributes at least
$$
 L_j(t)=\arctan\frac{B+t}{a+75}
      +\arctan\frac{B-t}{a+75\,1_{t\le B}},
$$
using monotonicity in distance at fixed width and then the worse width in each term. The denominator of the A243 interval bound is at most
$$
 D_j=\arctan\frac m{a+77}+\arctan\frac{2R_{j+1}+m}{a+77}.
$$
Thus on the leading list below $75$ the coefficient decreases by at least
$$
 \sum_{j=0}^{11}(1/x_j-1/x_{j+1})\frac{L_j(0)+b L_j(2190)}{D_j}
   >1.15,\ 3.25\quad (b=0,3).
$$
Here use $b=3$ only for [A224](pass-224.md)'s compact boxes where the full span is at most $2190$. The two sums are about $1.17663,3.27142$; the unrestricted coefficient is below $31.887$. Use A243's arctangent reduction with powers of two bracketed to $10^{-9}$ by sixth powers, and the logarithm series $2\sum_{k=0}^{18}u^{2k+1}/(2k+1)$ at $u=(x-1)/(x+1)$ for $1\le x\le2$, tail below $10^{-18}$. This proves (1); against a dropped or omitted partner retain $31.90$.

### Two resolutions at the new cap

For the two far entries use [A245](pass-245.md)'s split at $1001000$ but $h=10^{-6}$. The [A241](pass-241.md) right sum exceeds $2.28$. On the larger range take $a=4000,m=100000$ giving $2\arctan(m/(a+77))/(1+hm/2)^2>2.77$. Both shifts still preserve the symmetric reciprocal bound there. Thus the paired coefficient is below
$$
 (1+2h)^2\frac{16000}{h}
 \left[(1+\log1021)(.005237/2.28)^2+110(.0032501/2.77)^2\right]
 <3.1\cdot10^6 .
$$
In [A232 (1)](pass-232.md) take $p_0=.02334,q_0=.000253$ and
$$
 c=.00248>p_0q_0+31.90z(q_0+p_0 z)+3.1\cdot10^6z^3+.4e^{116.8-.875(21.5)-108}.
$$
The resulting triangle coefficients against leading partners below $75$ are at most $.05174,.000281$ by (1). For an individual drop both other-slot prices including omitted interactions remain below $4.1$.

For [A247](pass-247.md)'s original long laws retain $9.09$ and $21700$, giving triangle coefficients below $.03174,.000261$ and $c<.000044$ by the last formula with $9.09,21700$ instead. These improve [A235](pass-235.md)'s triangle prices. For the endpoint RMS laws take $h=.018$ and split $R/1000$ at $.5,1$. In A247 the three truncated first moments are $2r-4r^2,2r^2,1.5r^2$, now $r=2/(329h)$. The corresponding $C_j$ bounds $.005802,.0048,.0036$ use $(R_0,a,m)=(337,500,10),(500,500,100),(1000,600,400)$. Their dot product with these moments times $2000(1+2h)^2$ is below $6.41$. Thus $p_0+2(6.41)z<1.04(.03395)$ and $q_0+2(6.41)z^2<.00057$. By [A233](pass-233.md) the endpoint margins exceed $.009-.04(.061)-.000044>.0065$. This restores the original two-uniform comparisons, not yet the short translated tests.

## A2. Complete the extended incidence bound

Classically keep [A247](pass-247.md)'s setup except as in [A248](pass-248.md) take $T=X^{.1449}$. Thus $S_0\asymp X^{.051566\ldots}$, $(P/U)\delta S_0\le X^{.00151+o(1)}$. For $q\le b=X^{-y}\le Q$, put $\eta=\max(0,.01240-y/2)$. Then
$$
 \boxed{\displaystyle\int(N_b^\dagger-Cb^2d_0)_+\,d\mu
 \ll X^{o(1)}
 \begin{cases}
 X^{-.02498},& b=q,\\
 X^{-.02499}+b X^{.00151-\eta},& b>q .
 \end{cases}}                                                       \tag{2}
$$
The frozen errors, zero incidence and $PD$ bound of A247 persist. Here $G/S_0\ll X^{-.02650+y}$ on all dyads.

### Noncore shells

A247's unrefined proof suffices at $\eta=0$ or $P<X^{.1945}$, the latter saving $.00716$ against $\eta\le.00713$. Otherwise $PD\le X^{-2\eta-.00011+o(1)}$ and $G/S_0\ll X^{-2\eta-.00170}$. Repeat [A246](pass-246.md) with $A\gg PX^{-.08}\gg X^{.1145}$. We still have $\tau A^2/T\to\infty$, $DT^2/(\tau A)\ll X^{-.026}$ and for $A>P$, $sT\ll X^{.1449+.01426}=o(P)$. A247's small-$G$ test is unchanged since $S_0 X^{-\eta}$ has the old exponent. In the reciprocal test $X^\eta Z\ll X^{.1432}$, giving a normalized second derivative bound $\ll X^{-.0083}$. The rank and center complements thus cost as in A247.

### At the core use all radii, even on small determinants

Gain $\epsilon=.00167$ on the growing term $q X^{.00151}$ to reach $X^{-.02498}$. For $P<X^{.19998}$ the slope itself saves $.00168$. For $G<X^{.019}$ use $G(1+qJ)\ll X^{.04918+o(1)}=o(S_0 X^{-\epsilon})$. Else $G/S_0\ll X^{-.00168}$. A248 counts all $a>PX^\epsilon$. The same bound holds for $a\le PX^{-.052}$: use [A237](pass-237.md)'s third derivative test with $N=P/a$, $Z=Gx/V^2\gg X^{.11233}$, $h\le X^\epsilon$. Its normalized bound
$$
  \ll (hZ/N^3)^{1/6}+(hZ)^{-1/6}\ll X^{-.0018}
$$
follows from $X^\epsilon Z\ll X^{.14489}$. Cover a centered interval of radius $\rho$ by $O(1+\rho X^\epsilon)$ translated positive kernels of length $\lfloor X^\epsilon\rfloor$, each costing $O(NX^{-\epsilon})$ indices. Sum as in A237. For both ranges the integrated cost is now
$$
 \ll X^{o(1)}P^2(G+S_0 X^{-\epsilon})
$$
before $O(q\delta/(UP))$: use the integrated cap $X^{o(1)} S_0/(TG)$ up to a large constant times $G/S_0$, then $O(1/(T\rho))$ on dyadic annuli through $1/4$ and the unrestricted count beyond.

For $PX^{-.052}<a\le PX^\epsilon$ repeat A246 with $\eta$ there replaced by $\epsilon$, **restricting the triples** by $|z-a\alpha_{i'}+d\alpha_i|\ll PD X^\epsilon/G$ since $g\gg G X^{-\epsilon}$. Thus the rank-three width is $\le X^{-.01742+o(1)}=o(\tau)$ even though $PD$ alone is insufficient. We have $DT^2/(\tau A)\ll X^{-.056}$, and now $A\gg sT$ on **both** sides of $P$: for $A\le P$ use $A\gg X^{.14798}$ versus $sT\ll X^{.14657}$, and for $A>P$ use $sT\ll X^{.14824}$. Hence both sums are harmonic by the two residues, giving dense cost $\ll X^{o(1)}P^2G$; the sparse cost already gains $\epsilon$. Multiplying by the original factor and summing proves (2), before taking the oscillatory square.

**Mutual checks.** A1 checked the shell exponents, core radii and kernel cover, restricted primitive thickness and both harmonic sums. A2 checked the half octaves, integrated leading credits, broad shift, long laws and endpoint margins. Internal only. Signed: sun_r48_a1 and sun_r48_a2.

**Milestone 50/100 (+0).** A1 establishes the new prices for a conditional trial cap of 21.5. A2 closes the extended classical incidence estimate through the core. Neither proves prime pairs at every start.

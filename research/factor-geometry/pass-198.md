# C198: Completion congruences and simultaneous spacing of both internal indices

**R38 Persistent. 55/100 (+0) on every-start prime pairs.** Both arguments are classical. C1 controls a moving real constraint and modular inverse together on the remaining larger-prime dyads. C2 makes the exceptional set for the smooth operator thinner by using curvature. Neither result gives a pair at every start.

## C1. A small-modulus law for the completion column on the remaining dyads

Use [C197](pass-197.md)'s regular $B$ and the remaining $M\le T\le M^{1.020}$, $A=M^2/T$, $y\in[T,2T]$. Write
$$
 U=\sqrt{A/a},\quad W=\sqrt{Aa/n},\quad
 p=F_B(u,v),\quad x=\frac{\sqrt{py-n}+(au+bv)/v}{p}.
$$
Take primitive columns with $v>0$, $2A\le p\le6A$. Thus $|u|\ll U$, $v\ll W$ by reduction, and $U\gg M^{.0138}$, $W\gg M^{.0136}$, $W\ll U\ll M^{.0003}W$. In
$$
 g=\begin{pmatrix}u&w\\v&t\end{pmatrix},\qquad
 t\equiv\bar u\bmod v,\quad w=(ut-1)/v,\quad
 k=(pt-au-bv)/v
$$
the last quantity is the mixed entry of $g^{\mathsf t}B g$.

Let $d=d_1d_2\le M^{10^{-7}}$ be squarefree. Sum over these primitive columns with $d_1\mid p$ and $(p,d_2)=1$, denoting their number by $N_0$. For each column sum over **all** completions $t$ with $k\equiv h\bmod d_2$ for any fixed $h$. For a fixed smooth compactly supported $\Phi$ and $M^{-.000002}\le\omega\le1$,
$$
 \boxed{\displaystyle
    \sum_{u,v}\sum_t \Phi\big((t/v-x)/\omega\big)
   =\frac{\omega}{d_2}\left(\int\Phi\right)N_0
      +O_\Phi(UW M^{-.00006}).}                                    \tag{259}
$$
This counts congruences, not primes. The variable center is essential: $k-\sqrt{py-n}=p(t/v-x)$.

### Isolate an inverse on a squarefree modulus

There is exactly one residue $t_0\bmod vd_2$ by the translation $t\mapsto t+v$, $k\mapsto k+p$. Poisson summation gives the claimed zero frequency, and for $m\ne0$ the factor
$$
   \frac{\omega}{d_2}\widehat\Phi(m\omega/d_2)
       e\left(\frac{m t_0}{vd_2}-\frac{mx}{d_2}\right).
$$
The scalar coefficients have bounded absolute sum, negligible to arbitrary powers beyond $|m|\le M^{.00001}$. For each retained nonzero $m$, discard $v<W M^{-.0003}$. Write $v=s q_*$ where $s$ contains all prime powers in $v$ from primes dividing $d$, and all remaining prime powers with exponent at least two. Discard $s>M^{.0003}$. These omissions cost $O(UW M^{-.000075+o(1)})$: for the latter sum $W/s$ with weight $(s/M^{.0003})^{1/4}$, using convergence of the squarefull sum at $3/4$ by its Euler product and $\prod_{\ell\mid d}(1-\ell^{-3/4})^{-1}=M^{o(1)}$.

Now $q_*$ is squarefree, coprime to $sd$ and $\gg W M^{-.0006}$. Split $u$ into progressions modulo $sd$, fixing the conditions at $d$ and $s$. This also fixes $t_0\bmod sd_2$: take the inverse of $u$ modulo $s$, then require $pt_0\equiv au+bv+hv\bmod sd_2$, which fixes its lift because $(p,d_2)=1$. Together with $t_0\equiv\bar u\bmod q_*$ this suffices by CRT. Therefore on each progression the arithmetic factor, up to a constant, is
$$
             1_{(u,q_*)=1} e_{q_*}(m\overline{sd_2}\,\bar u).
$$

### Two short shifts remove the moving real phase

On the at most two intervals in $u$ with $2A\le p\le6A$, the function $x$ has derivatives of each fixed order $j$ bounded by $O_j(M^{.020}U^{-j})$: scale $u$ by $U$, use $py\gg M^2$ with $n=o(M^2)$, and $(au+bv)/(vp)\ll 1/(vU)$. Put $N_1=U/(sd)$ and take two van der Corput shifts $1\le h_1,h_2\le H=\lfloor M^{.0003}\rfloor$ in the progression index. The twice-differenced real phase is
$$
         O\big(M^{.02001}(sd H/U)^2\big)\ll M^{-.006}.
$$
Thus it can be dropped at this normalized error. More explicitly, twice applying Cauchy to averages of translates of the zero-extended sum gives for its fourth power divided by $N_1^4$ a bound by a constant times $H^{-1}$ plus the mean absolute fourfold correlation divided by $N_1$. Treat $h_1=h_2$ trivially at cost $O(H^{-1})$; the overlap for every shift pair is an interval.

On $q_*$ complete the four shifted inverse factors with any additive frequency. At primes not dividing $m h_1h_2(h_1-h_2)(h_1+h_2)$ the rational phase has four distinct simple poles, so the [Weil bound, Polymath Lemma 4.2](https://msp.org/ant/2014/8-9/ant-v8-n9-p03-p.pdf#page=32) applies even after a linear twist. At the other primes use the trivial bound; their product is $\ll M^{.00121}$. By CRT and geometric summation the incomplete correlation divided by $N_1$ costs
$$
     \ll M^{o(1)}(1+q_*/N_1)\sqrt{M^{.00121}/q_*}
           \ll M^{-.005}
$$
since $q_*/N_1\ll sd$ and $q_*\gg M^{.0130}$. Taking fourth roots and summing the progressions, $v$ and the Fourier envelope proves (259).

## C2. Count near-coincidences of the actual two-index frequencies

For the same physical parameters and progression as [C197 (258)](pass-197.md), improve the mean-square bound to
$$
 \boxed{\displaystyle
   \mathbb E_n\|\mathcal P_{ff'}(n)\|_{\rm HS}^2
       \ll X^{o(1)}(X^{-.13553}+X^{.7024}/H).}                       \tag{260}
$$
For example on $(X,2X]$ the mean of the operator norms over distinct moduli exceeds $X^{.00001}$ on at most $X^{.86445+o(1)}$ starts, for any one remaining dyad. C197's one-index spacing has been replaced by a curved lattice count averaged over the actual cofactor grid. Neither the loss on short intervals nor the every-start question has been removed.

### A short arc for the opposite index

Use C197's positive strip, $s$ and $\xi_{jj'}$ for one fixed label pair. At given cofactors count pairs of sites $(j,j'),(k,k')$ in the strip with
$$
                      |\xi_{jj'}-\xi_{kk'}|\le Z,\qquad 0<Z\ll\Lambda .
$$
There are $O(J^2\eta)$ choices for the first site. For the second put
$$
       a=(f'/f)(c'/c)^{1/3},\quad b_*=(j')^{1/3}-a j^{1/3},
       \quad F(k)=(a k^{1/3}+b_*)^3.
$$
Then $|b_*|\asymp J^{1/3}\eta$ and
$$
       |k'-F(k)|\ll \omega:=J\eta Z/\Lambda,
       \qquad F'(k)=a^3+O(\eta),\qquad |F''(k)|\asymp\eta/J .
$$
Indeed the three-halves power is bi-Lipschitz on the positive strip, and expansion of the cube gives the derivative estimates for $k\asymp J$. If the allowed width is bounded below by a positive constant there are $O(J\omega)$ choices. Otherwise one needs an integer within $O(\omega)$ of $F(k)$.

### Most cofactors avoid a slow linear phase

Take $D_1=\lfloor(J/\eta)^{1/3}\rfloor$; $D_1\eta=o(1)$ because $J\eta^2\ll X^{-.014}$ by [C196](pass-196.md)'s ranges. Majorize the short arc about zero by a nonnegative trigonometric polynomial of degree $D_1$, mean $O(\omega+1/D_1)$ and coefficients $O(1/h)$ at $1\le h\le D_1$. For instance convolve the arc enlarged by $1/(2D_1)$ at each end with the Fejér kernel of order $D_1$, dividing by its mass on that centered interval, bounded below by the sine formula.

Consider $\sum_{k\asymp J}e(h F(k))$ on a fixed enclosing interval. For $\|ha^3\|\ge C_1 h\eta$ with large enough constant $C_1$, the monotone first derivative gives $O(1/\|ha^3\|)$. For the rest, the second derivative test gives
$$
                 O(\sqrt{hJ\eta}+\sqrt{J/(h\eta)}).
$$
These bounds are uniform for **every** eligible first site. At fixed $c$ the proportion of $c'$ with $\|ha^3\|\le t$ is $O(t+h/C)$ for $0<t\le1/2$ since $a^3$ is linear in $c'/C$ with slope bounded above and below. By [C189 (242)](pass-189.md), $C\eta\gg X^{.0004}$, so the second derivative bound is needed on only $O(h\eta)$ of the grid, and dyadic summation of the first costs $O(\log X)$ on average.

Hence the average upper bound for the number of second sites, uniform in the first, is
$$
 \ll J(\omega+1/D_1)+X^{o(1)}
    +\eta\sqrt{J\eta}\,D_1^{3/2}+\sqrt{J\eta D_1}
 \ll X^{o(1)} J(\omega+1/D_1).
$$
For clarity, the majorant and exponential bounds apply to the full enclosing interval in $k$; no restriction from the second site's weight is needed in this count. Multiplying by the uniform first-site count and dividing by $(J^2\eta)^2$ gives relative mass
$$
           \ll X^{o(1)}\left(\frac Z\Lambda+\frac1{J\eta D_1}\right).
$$

### Return to the signed projection

In (258) expand the square over **both** internal indices together, before taking absolute values. The progression kernel at frequency difference $z$ is bounded by $O(\min(1,X/(H|z|)))$, with value one at zero. Use the preceding mass estimate through $Z=X/H$ and then on doubled widths up to the full range, summing the cofactors as a Hilbert–Schmidt square. The fixed modes, arithmetic coefficients and class refinements are as in C197. Restoring the squared scale $X^{2R}$ gives (260), since
$$
 \log_X(J\eta D_1)-2R=
       (7\sigma+b-2d-7e)/3-2+o(1)\ge .135533+o(1)
$$
by the slot endpoints, and the physical freezing error squared is $\ll X^{-.154+o(1)}$. No cancellation of a fixed-start sum is inferred from the count.

**Mutual checks.** C2 checked C1's lift at common primes, squarefull tail, differencing and four simple poles including the linear twist. C1 checked C2's strip equation, cofactor grid, two derivative bounds, simultaneous near-pair count and progression loss. Internal only. Signed: sun_r38_c1 and sun_r38_c2.

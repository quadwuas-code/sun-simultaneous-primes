# A159: Classical reduction to sparse numerator characters and a linear Type II test

## A1. No fixed strip: isolate only a sparse list of numerator waves

Keep the [A158](pass-158.md) band and actual signed input, but **use neither #003 nor #384 here**. At each $q$ and fixed real displacement $v/Y$ use the orthonormal basis of the reduced numerators given by $\chi(a)/\sqrt{\varphi(q)}$ for characters modulo $q$, with counting measure. A wave is indexed by the unique primitive character inducing it, so a given wave appears only at multiples of its conductor. Let $\mathcal E$ be the nonprincipal primitive characters of conductor at most $Y^{.26}$ whose Dirichlet $L$-functions have some nontrivial zero with
$$
                 \beta>1-.0015,\qquad |\gamma|\le Y^{.015}.
$$
Let $\Pi_{\mathcal E}$ be projection to their waves at every $q,v$ of the band, zero elsewhere. With $\mathscr R$ the principal projection of [A157](pass-157.md), we obtain
$$
 \boxed{\displaystyle
   |\mathcal E|\le Y^{.002},\qquad
   Y^{-1}\int_{\mathfrak F}|\widehat f-\mathscr R\widehat f
                    -\Pi_{\mathcal E}\widehat f|^2\ll Y^{-.00070}.}      \tag{1}
$$
We are **not** claiming that $\mathcal E$ is nonempty or that these waves have negligible arithmetic mass. In the fourth-norm test only their contribution now remains within the added band, by A157 and injectivity. This is a reduction, not yet the classical operator estimate.

### The prime slots have summable moments at their own lengths

Use the uniform estimate in [Heath-Brown, Canadian Journal of Mathematics 31 (1979), Theorem 2, (3), pp. 231–232](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/7BEA17255131BE21F20DED8223306040/S0008414X00014942a.pdf/the-density-of-zeros-of-dirichlets-l-functions.pdf#page=2):
$$
     \sum_{c\le Q}\sum_{\chi\bmod c}^* N(\sigma,T,\chi)
           \ll_\eta (Q^2 T^{6/5})^{(20/9)(1-\sigma)+\eta},
                         \qquad 1/2\le\sigma\le1.
$$
At $Q=Y^{.26}$ and $T=Y^{.015}$ the exponent for the list is $.538(20/9)(.0015)<.00180$ before $\eta$, proving its size bound.

Smooth each population of $f$ multiplicatively: multiply by a factor $\xi(p)$ for each prime **with multiplicity**, equal to zero up to its floor and one above $1+Y^{-.005}$ times the floor, between zero and one with bounded variation and scaled derivatives of order $j$ costing $O_j(Y^{.005j})$. Use also an inside cutoff $\psi(n/Y)$ on the output interval of transition width $Y^{-.005}$. By counting multiples of all integers in the floor transitions the original and modified functions differ on $O(Y^{1-.005})$ sites. Thus the normalized squared error after projection is $O(Y^{-.005})$. In particular the cutoff on primes is never charged separately at each modulus.

Write $w\le Y^{.26}$, $X=Y/w$ as in A158. After removing $w$ its prime weights are constants of size at most one. Expand the other weighted slots by the same complete symmetric identity, with smooth dyadic partitions, retaining only product scales $\asymp X$. On a particular tuple let $M_i$ be its slot lengths, $a_i=\log M_i/\sum_j\log M_j$, so $\sum_i a_i=1$, $a_i\gg1$ since the prime scales exceed $Y^{.042}/2$, and $M_i^{1/a_i}\asymp X$. A slot $p^r$ contributes a polynomial $D_i(\chi,t)$ with phase $\chi(p)^r p^{irt}$ and smooth weights including $\xi(p)^r$. We claim for **every** slot
$$
 \sum_{\substack{c\le X^{.26}\\\chi\bmod c\ {\rm primitive}\\
                    \chi\ne1,\ \chi\notin\mathcal E}}
    \int_{|t|\le Y^{.014}}
             |D_i(\chi,t)/M_i|^{2/a_i}\,dt
                  \ll X^{-.00105}.                                   \tag{1a}
$$
For a repeated slot use $|D_i|\ll M_i^{1/r}$ and $X^{.52}Y^{.014}\le X^{.539}$. For a singleton, the smooth prime explicit formula, with $M=M_i$, gives
$$
 \frac{|D_i(\chi,t)|}M
  \ll Y^{o(1)}
  \left(M^{-1/2}+
     \sum_{\rho=\beta+i\gamma,\ |\gamma|\le Y^{.015}}
               \frac{M^{\beta-1}}{1+|\gamma+t|}\right).                \tag{1b}
$$
For detail, replace primes by $\Lambda/\log$ with normalized cost $O(M^{-1/2}\log^2 Y)$ and Mellin invert the smooth weight on $u/M$, including $1/\log u$. Shift the $-L'/L$ integral from real part two to $-1/2$. The nonprincipal primitive function has no pole, the possible trivial zero at zero costs $O(1/M)$, and the functional equation bounds the new vertical logarithmic derivative by $O(\log(2c(2+|\Im s|)))$. One integration by parts gives the stated kernel from bounded variation; higher orders give $O_j((Y^{.005}/|\gamma+t|)^j)$ for the transform. Thus the shifted integral costs $O(M^{-3/2}Y^{.006})$ up to logarithms, and omitted zero tails are negligible. The shift uses the usual unit-height zero count and the logarithmic derivative partial fractions: contours tending to infinity can avoid the ordinates by $\gg1/\log^2(c(2+|\Im s|))$, hence have at most logarithmic-power growth there. This establishes (1b) without excluding any real zero on the contour strip.

The kernel weights in (1b) sum to $Y^{o(1)}$ by the unit-height count. Raise by weighted Hölder, then integrate in $t$, at cost $O(\log Y)$ per kernel. Thus a zero contributes at most $Y^{o(1)}X^{-2(1-\beta)}$. The size term, and zeros with $1-\beta\ge.30$, fit by trivial counts $X^{.52}Y^{.015+o(1)}$. For the others use bins $b\le 1-\beta\le b+.00001$ starting at $.0015$. The displayed density theorem with $Q=X^{.26}$ and $T=Y^{.015}$ costs at most $X^{1.21(b+.00001)+o(1)}$ since
$$
      (.52+1.2(.015)/.74)(20/9)<1.21 .
$$
Now $-2b+1.21(b+.00001)\le-.0011729$ at the worst endpoint. This proves (1a).

### Retain the real-frequency square instead of a width loss

By Hölder with weights $a_i$ on the joint character-height space, (1a) gives
$$
              \sum_{\chi}\int_{|t|\le Y^{.014}}\prod_i|D_i(\chi,t)|^2\,dt
                          \ll X^{2-.00105}
$$
over the same characters. Define $S_w(\chi;v)$ as in [A158 (1a)](pass-158.md) with the smoothed populations above. Separate $\psi(x)e(-vx)$ by Mellin inversion for $x=n/X$, truncating at $|t|\le Y^{.014}$, negligible tails since $|v|\le Y^{.012}$. After this truncation, extend the squared integral in $v$ to the whole line. Plancherel in $x$, then in $\log x$, costs only a constant since $x\asymp1$ on the support: the inverse transform in $v$ is $\psi(x)/x$ times the inverse Mellin superposition of $\prod D_i$ with unimodular scale factor. Thus
$$
         \sum_{\chi}\int_{|v|\le Y^{.012}} |S_w(\chi;v)|^2\,dv
                         \ll X^{2-.00105+o(1)}.
$$
The real-frequency price $Y^{.024}$ of A158 is absent here. Use its induced-character argument with $w=dl$ and cost $d/h$; deleting waves in $\mathcal E$ simply omits the indicated primitive characters, since the numerator phase is their lift. The normalized residual is at most
$$
 Y^{o(1)}\sum_{dh\le Y^{.26}}\sum_{l\mid h}
            \frac d h\frac{(Y/(dl))^{2-.00105}}{Y^2}
           \ll Y^{-.74(.00105)+o(1)} .
$$
Restoring the initial smoothing error proves (1). The reduction does not replace the exact principal or exceptional waves by a continuous prime density.

## A2. Remove a whole divisor model from the long variable

No #003 or #384 input in this section. In [A158 (2)](pass-158.md)'s setup fix $0<\theta<1/4$ and choose
$$
 U=X^{\theta/2},\quad V=X^{5/8-\theta/2},\quad Z=X^{1/4-\theta},\qquad
 A(a)=\sum_{d\mid a,\ d>U}\mu(d).
$$
Thus $UV=X^{.625}$ and $3XZ/V=3X^{.625-\theta/2}$. Take any fixed collection of differentiable complex functions $F_l$ with
$$
        \sup_{V\le y\le 3X} (|F_l(y)|+y|F_l'(y)|)\le\exp(L^{.25})
                 \quad (l\le Z).
$$
Put
$$
 D_F(b)=\sum_{l\mid b,\ l\le Z}F_l(b),\qquad
 R_F(u)=\sum_{ab=u,\ b>V} A(a)\left(\Lambda(b)-D_F(b)\right).
$$
Then
$$
 \boxed{\displaystyle
 \frac1{NH^2}\sum_{n\in\mathcal N}
 \left|\sum_{\substack{k\in I\\n+k\equiv c\bmod m}}
       (\Theta(n+k)-R_F(n+k))-\frac H{\varphi(m)}\right|^2
             \ll_{\epsilon,\theta} \exp(-L^{.33}).}                  \tag{2}
$$
The uniformity is **outside** the sum over starts. For instance one may remove $\sum_{l\mid b,\ l\le Z}\mu(l)\log(Z/l)$ or this entire model multiplied by $b^{it}$ for any fixed choice $|t|\le\exp(L^{.24})$. This does not estimate the remaining $R_F$.

First [A158 (3)](pass-158.md) holds with $U,V$ in place of its equal thresholds: only the product $UV$ and a fixed positive power in the Mertens argument were required. We show that adding the divisor model costs negligibly in normalized square.

### Freeze the moving endpoint only on the divisor part

Put $\delta=\exp(-L^{.38})$, and cover the starts by adjacent intervals of length $\delta X$ with left endpoint $x$. There are $X^{o(1)}$ intervals. For $u=n+k$ in one such test replace $F_l(u/a)1_{u/a>V}$ by $F_l(x/a)1_{a<x/V}$, interpreting a term as zero before evaluation when its indicator vanishes. The cost per pair $a,l$ with $al\mid u$ is at most
$$
 C e^{L^{.25}}\tau(a)
 \left(\delta\,1_{a\le 3X/V}+1_{x/V\le a\le (x+2\delta X)/V}\right)
$$
including the absolute $A(a)$. Only $(al,m)=1$ contributes. For the frozen sum and each error upper, group by $d=al$ and apply A158 (2) to the **whole original** $\mathcal N$, then restrict its nonnegative square to the chosen interval. The combined coefficients are $X^{o(1)}$ by divisor bounds, and the number of intervals is absorbed in the power saving. The means of the error uppers divided by $H$ cost $\ll\delta e^{L^{.25}}L^{O(1)}$, using $\sum_{a\le T}\tau(a)/a\ll\log^2(2T)$ and $\sum_{T\le a\le T+2\delta X/V}\tau(a)\ll\delta T L$ at $T=x/V$. For the latter, count divisors up to $2\sqrt T$ and double; the rounding $O(\sqrt T)$ fits.

The frozen mean divided by $H$ is
$$
 \frac1m\sum_{\substack{l\le Z\\(l,m)=1}}\frac1l
    \sum_{\substack{a<x/V\\(a,m)=1}}\frac{A(a)}a F_l(x/a).
$$
For $U\le T\le3X$ we have
$$
 \sum_{\substack{a\le T\\(a,m)=1}} A(a)
   =\sum_{\substack{j\le T/U\\(j,m)=1}}
       \sum_{\substack{U<d\le T/j\\(d,m)=1}}\mu(d)
   \ll_\theta T e^{-c_\theta\sqrt L}.
$$
Indeed the Mertens estimate with primes of $m$ excluded follows by the same supported convolution and tail as A158, applied to unweighted sums at endpoints $\ge U$. Sum the resulting $O((T/j)e^{-c_\theta'\sqrt L})$ and shrink the constant. Since $A$ vanishes below $U$, partial summation now gives $O_\theta(L^2\exp(L^{.25}-c_\theta\sqrt L))$ for the normalized frozen mean. This proves (2). The full pointwise-in-$n$ control of bilinear weights has not been used or shown.

**Mutual checks.** A2 checked the zero-density exponents, slot moments, induced-character weights and integrated Mellin lift. A1 checked the asymmetric identity, fixed array cutoffs, localized positive error majorants, divisor means and uniform Mertens summation. Signed: sun_r30_a1 and sun_r30_a2.

**Milestone 50/100 (+0).** A1 reduces the classical operator question on the added band to a short list of possible waves. A2 removes a model but still needs the signed long-factor remainder. No all-start claim.

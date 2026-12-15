# C069: A common power-error formula for restricted offsets and moving short windows

**55/100 (+0).** We derive a signed formula for genuine pairs, simultaneously for every legal offset class modulo $r\le X^{e/4}$ and a grid of $\asymp X^{e/4}$ shorter offset windows, outside $O(X^{1-e})$ starts in $X<n\le2X$. This is not a positive lower bound under all those restrictions. In particular, a positive singular coefficient does not settle the sign of the remaining conditioned integral.

## C1. One power-error transfer for arithmetic offsets and short moving windows

Use [C067](pass-067.md)'s $K,\kappa=1/(100(K+1)), e=\sigma\kappa/4$ and [C068](pass-068.md)'s $\sigma=10^{-15}$. Keep $L=\log X$, $H=\lfloor\sqrt X\rfloor$, $V=(H/2,H]$, $P(t)=n+t$, $Q(t)=n+t^2$, $X<n\le2X$. Put
$$
 M=\lceil X^{e/4}\rceil,\qquad
 \ell=\frac{3H^2}{4XM},\qquad
 u_i=\frac{H^2}{4X}+(i-1)\ell\quad(1\le i\le M).
$$
Fix a nonzero, smooth, nonnegative $\omega\le1$ supported strictly inside $(0,1)$. Add to the original $W$ of [C065](pass-065.md) the family
$$
 W_i(v)=\omega((v^2/X-u_i)/\ell)\qquad (v>0).
$$
The corresponding cells $v^2/X\in(u_i,u_i+\ell]$ partition $V$. Each has length between $3H/(8M)$ and $3H/(4M)$ by the difference of squares. Consequently every subinterval of $V$ of length $2H/M$ contains a whole cell. Every test $\widetilde W$ in this enlarged family has bounded variation $O(1)$ and $I_{\widetilde W}=\int_V\widetilde W\gg H/M$; for the new tests the integral is also $\ll H/M$.

For **all** these tests and all legal classes $k\equiv b\bmod r$ with $r\le X^{e/4}$ and $(P(b)Q(b),r)=1$, outside a common set of $O(X^{1-e})$ starts we obtain
$$
 \sum_{k\equiv b\ (r),\ k\in V}
       \widetilde W(k)\Theta(P(k))\Theta(Q(k))
 =
 \frac1{\varphi(r)}
 \sum_{\chi,\psi} S_{\chi,\psi;r,b}
 \int_V\widetilde W(v)\alpha_\chi(v)\beta_\psi(v)\,dv
 +O(HX^{-e}).                                                     \tag{10}
$$
Here sum over the two primitive **wave lists** of C065, each augmented by a constant term; a character with several zeros has a separate summand for each occurrence. The coefficients are $\alpha_\chi(v)=-P(v)^{\rho_\chi-1}$ and $\beta_\psi(v)=-Q(v)^{\rho_\psi-1}$, respectively 1 on a constant. The formal average $\langle\cdot\rangle_{P;r,b}$ is uniform on offsets $t$ with $t\equiv b\bmod r$ conditioned on $P(t)$ a unit at all primes involved, using a common multiple of the moduli; put
$$
 S_{\chi,\psi;r,b}
 =\sum_{d\le R}\frac{\mu(d)}{\varphi(d)}
       \langle\bar\chi(P(t))\bar\psi(Q(t))c_d(Q(t))\rangle_{P;r,b}.
$$
The prefactor $1/\varphi(r)$ counts the linear unit class. The quadratic local factors at primes dividing $r$ have **not** been divided out.

**Proof of the simultaneous transfer.** Keep $h=1_{(X,4X]}(\Theta-V_R B_*)$ from C067. For fixed $r,b,i$ use the conjugate phase of each individual restricted error on the first slot. Expand the offset selector exactly:
$$
 1_{k\equiv b\ (r)}=\frac1r\sum_{j\bmod r}
 e\big(j(P(k)-n-b)/r\big),\qquad e(x)=\exp(2\pi i x).
$$
It changes only the first and second functions, with total coefficient norm one. In the quadratic variable $z=(Q(k)-n)/X$ the Fourier transform of the new window is $\ell\,e(-s u_i)\widehat\omega(\ell s)$, with bounded $L^1$ norm **independent of $\ell$**. Above $|s|>U^{1/20}$ its tail is $O((\ell U^{1/20})^{-4})=O(U^{-.19})$ since $\ell\asymp U^{-\kappa/16}$. On the low range the last slot still has just the modulation $e(sx/X)$, so C067's [Peluse–Prendiville major-arc argument](https://arxiv.org/pdf/2003.04122v2#page=2) is unchanged, uniformly in $i,j,r,b$. The original smooth $W$ is covered too. Thus the sum of absolute row errors for one test and class is $\ll XH U^{-\kappa} X^{o(1)}=XH X^{-4e+o(1)}$. Markov at $HX^{-e}$ and a union over $O(X^{3e/4})$ choices cost $O(X^{1-2e})$ starts. This uses the inverse theorem **before** the weakening of the bound in C067.

For the remaining sum with $\Theta(P)V_R(Q)B_*(Q)$ apply (3) on classes modulo $m=[d,r,q_\psi]\le RrU\le D$, retaining the given class modulo $r$. There are at most $m/r\le R U$ such classes. Summed partial-summation errors are $\ll H X^{-10^{-7}}U^{202}$ by the unchanged variation bound and (2), negligible at the displayed scale. The unit classes have total normalized weight $(\varphi(m)/\varphi(r))/\varphi(m)=1/\varphi(r)$. Their formal average allows extension to the full linear list by the same unit-lift cancellation as in C067, proving (10). No positivity for power-sized offset moduli follows from (10) alone.

## C2. Completing the singular coefficient under an offset restriction

Let $\mathcal E_{r,b}$ further condition $\langle\cdot\rangle_{P;r,b}$ on $Q(t)$ being a unit at all primes involved. This makes sense for each legal $b$: the primes dividing $r$ already satisfy both conditions and the other primes have nonempty cells by [C066](pass-066.md). Put
$$
 \lambda_{p;r}(n)=
 \begin{cases}
  1/(p-1), & p\mid r,\\
  \lambda_p(n), & p\nmid r ,
 \end{cases}
 \qquad F_{R;r}(n)=\sum_{d\le R}^{\rm sf}\prod_{p\mid d}\lambda_{p;r}(n).
$$
This is the formal average of $V_R(Q(t))$: if $p\mid r$ then $c_p(Q)=-1$ by legality. In particular the $p\mid r$ factors **lack** the small singleton mean of C066, so a direct rerun of the moment argument with those factors present is not justified.

For all the tests of (10), outside a common $O(X^{1-e})$ set,
$$
 \boxed{\displaystyle
 \sum_{\substack{k\in V\\ k\equiv b\ (r)}}\widetilde W(k)\Theta(P(k))\Theta(Q(k))
 =\frac{F_{R;r}(n)}{\varphi(r)}
     \int_V \widetilde W(v)\mathcal E_{r,b}[A(t,v) B(t,v)]\,dv
   +O(HX^{-e}).}                                                   \tag{11}
$$
Also $L^{-O(1)}\ll F_{R;r}(n)\ll L^{O(1)}$. Here are the common-set and positivity details.

**Complete the primes dividing the class modulus first.** For every $f\le U^4$ and $g\mid\mathrm{rad}(f)$ put
$$
 G_f(T')=\sum_{\substack{h\le T'\\(h,f)=1}}^{\rm sf}
             \prod_{p\mid h}\lambda_p(n).
$$
The normalized second moment of $G_f(R)-G_f(R/g)$ is $\ll (R/U^4)^{-1+o(1)}+R^{2+o(1)}/X$ by C066 with two indices and **unmodified** $\lambda_p$. The cutoff $U^{-10}$ and a union over at most $U^8$ pairs $(f,g)$ cost $O(XU^{-60})$ exceptional starts. On the remaining starts, splitting $d=g h$ at $f=r$ in both $F_R$ and $F_{R;r}$ leaves the same $G_r(R)$ up to the indicated tail. Consequently with $b_p$ denoting C066's local bad-root count, not the chosen offset,
$$
 F_{R;r}
 =F_R\prod_{p\mid r}\frac{p-1}{p-1-b_p}
    +O(U^{-10}L^{O(1)}).
$$
Indeed the completed factors are $\prod_{p\mid r}(1+\lambda_p)$ and $\prod_{p\mid r}p/(p-1)$ respectively; absolute expansion costs at most powers of $L$, as does their ratio. The ratio is at least one. Thus C066's real-deformation floor for $F_R$ transfers to every $F_{R;r}$ without assuming positivity of any truncated Euler product.

**Matching the two character lists.** For $q_\chi\le U^2$ take $f=[r,q_\chi,q_\psi]\le U^4$. The same splitting and tail replacement now act in both $S_{\chi,\psi;r,b}$ and $F_{R;r}$. Each outer absolute coefficient is bounded by $3^{\omega(g)}/\varphi(g)$, since the formal average of $|c_p(Q)|$ is one on the fixed primes and at most three elsewhere. After completion, the product
$\prod_{p\mid f} p\,1_{p\nmid Q}/(p-1)$
has expectation $\prod_{p\mid f}(1+\lambda_{p;r})$; with the two character factors inserted this is multiplied by $\mathcal E_{r,b}[\bar\chi(P)\bar\psi(Q)]$. This gives the comparison to within $O(U^{-10}L^{O(1)})$ simultaneously, with no union over characters or classes in this CRT step.

For $q_\chi>U^2$ set $h_0=q_\chi/(q_\chi,[r,q_\psi])>U/r$. Unit-lift cancellation now forces $q_\chi\mid[d,r,q_\psi]$ for a nonzero summand in $S_{\chi,\psi;r,b}$: an unmatched primitive component averages to zero even after conditioning on $t\bmod r$. Thus $h_0\mid d$, and the same absolute bound summed over multiples costs $O(h_0^{-1+o(1)}L^{O(1)})$. For the legal average, any component at an exponent exceeding both one and its exponent in $[r,q_\psi]$ vanishes. Otherwise all unmatched components have exponent one and lie outside $r q_\psi$; at each such prime the previously balanced sum loses at most two residues. Thus the legal average times $F_{R;r}$ has the same upper bound. As $r\le U^{\kappa/16}$, the resulting comparison error for all conductors is $O(U^{-1/2})$.

Inserting this in (10) costs $\ll H U^{-1/2}L^8$ by the joint wave bounds of C066 or [C068](pass-068.md), and proves (11). This is a signed projection: a lower bound on the **integral** under conditioning requires additional analysis. In particular, the conductor of a linear character may now divide $r$, preventing the averaging used for (7) in C067.

**Mutual checks.** C2 rechecked the physical grid, scaled Fourier tails, use of the last-slot inverse, exponents for the union and the linear unit normalization. C1 checked common CRT tails without modified singleton means, the positive-factor ratio, forced conductor divisibility, and substitution into (10). Both approve.

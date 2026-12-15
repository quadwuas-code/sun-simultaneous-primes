# C123: A balanced coprime product and a bounded-input transfer

**55/100 (+0).** The near-square target can now pair a composite slot with balanced factor products without any prime-dependent clipping. Separately, for shorter intervals the long-window correlation with true linear primes reduces to a bounded test when the quadratic input is bounded. The actual quadratic prime discrepancy still requires additional work.

## C1. A balanced product on one slot, with neither clipping nor shared factors

Keep [C120](pass-120.md)'s $R,C_{ij}$ and central pools $q\in\mathcal P_{12},r\in\mathcal P_{13}$. Let $z_j$ be the **signed physical coefficients** of [C112 (87)](pass-112.md)'s $Z_{1/3}$, without any frequency mask and raising the gcd cutoff from $X^{.006}$ to $X^{.008}$. They come from $O(L^4)$ boxes $j=ab$, with $a,b\gg X^{1/3}$, $(a,b)\le X^{.008}$ and separate divisor-bounded coefficients times $v(j/X)$. On the other composite slot put
$$
 c_m=v(m/X)(\log m)w_+(m)1_{P^-(m)>L^2},
$$
changing only the stopping level to $D=X^{.19}$. This time consider a **lower**:
$$
 \boxed{\displaystyle
 \frac{1}{V_{12}V_{13}}\sum_{q,r}
 \sum_{\substack{m,j\ \mathrm{composite}\\
                j=m+qrt,\ t\in\mathbb Z,\ 0<|t|<X^{.221}\\
                (m,j)=1}} c_m z_j C_{mj}\ \ge -O(X^{.9935}).}           \tag{109}
$$
Here $t$ is determined by the other indices and **need not be even**, since the product slot is not presieved. All sums retain multiplicity. This is equivalent to the original C120 (103b) upper and hence sufficient near most squares. The individual product-box bounds are not claimed equivalent. Neither slot nor the matrix uses the original prime-dependent $\Omega$ of C112.

### A wider divisor range on the actual unclipped operator

For all coefficients $G_m$ on $X<m<5X$ given by
$$
                 G_m=\sum_{\substack{d\mid m\\d\le X^{.348}}} v_d(m/X),
$$
where the $v_d$ are smooth with support in $[1,5]$ and every fixed derivative (including order zero) bounded by $X^{o(1)}$ uniformly, we have
$$
      \left\| R G\right\|^2 \ll X^{.988+o(1)},
      \qquad G(\xi)=\sum_m G_m e(-m\xi).                                 \tag{109a}
$$
As before $\|G\|^2\ll X^{1+o(1)}$ by divisors. Use $\phi$ in place of $\phi_0$ at negligible cost. Outside the arcs of radius $\rho=X^{-.9999}$ around reduced fractions $a/d$ with $d\le X^{.348}$, C112's smooth-multiple estimate saves arbitrarily many powers. These arcs are disjoint. On one such arc only multiples of $d$ in the modulus sum contribute nonnegligibly, by the spacing of distinct centers. Hence $|G|\ll X^{1+o(1)}/d$ there. Also $\phi G$ vanishes on the arcs through $X^{.24}$, and [C095 (53b)](pass-095.md)'s $\sum_j |K_j|^2\ll HL^2$ holds on the rest as checked in [C122](pass-122.md).

* **Through $X^{.317}$.** The arc support per $1/h$ packet has measure at most $O(\rho(X^{.317}+X^{.634}/h))\ll X^{-.6059}$. On this support the absolute kernel $|P_h S Q|$ of [C101](pass-101.md) has each row and column integral $\ll X^{.468+o(1)}$. Indeed use [C111 (85a)](pass-111.md)'s small- and rational-difference deletions with $|\delta|\le X^{-.392}$ and $Z=X^{.364}$. The only change in C101 (65a) is the denominator $q_0$ of the original frequency at length $H$: take its own reduced center, so $X^{.24}<q_0\le X^{.317}$. Even without $q_0 u\gg1$ for a tolerance $u$, the same count follows from
$$
      (1+hD'/q_0)(1+q_0u)\ll D'+(hD'+H)u
$$
for the difference-denominator scale $D'\ge1$, since $q_0\gg h$. The two deleted costs are $X^{.860-.392+o(1)}$ and $(Z+hZ^2/H)X^{o(1)}$. Elsewhere $|S|\ll X^{.318+o(1)}$, $|Q|\ll HL^2$, and only neighboring packets interact, giving exponent $.24+.318+.50-.6059<.468$.
* **Above $X^{.317}$.** Such arcs miss $\mathfrak D$ by rational spacing. First discard their part in [C097](pass-097.md)'s $\mathfrak W$, with $t=X^{-.012}$. At each $u\le ht$ a center whose arc meets this set at denominator $u$ satisfies $0<\|ua/d\|\le2t/h$. There are $O(dt/h)$ such $a\bmod d$: nonzero residues are spaced by $(u,d)/d$, each taken $(u,d)$ times. Thus $O(dt^2)$ centers per $d$ suffice, at squared-mass cost $\ll X^{2+o(1)}\rho t^2\ll X^{.9761+o(1)}$ by the amplitude bound. The remaining support is inside C111's $\mathfrak M$ with measure $\ll\rho(X^{.348}+X^{.696}/h)\ll X^{-.5439}$ per packet, so (85a) applies unchanged.

On both retained pieces $f$ we have $\langle T_0 f,f\rangle\ll X^{.468+o(1)}\|f\|^2$. By positivity and $\|T_0\|\ll X^{.48+o(1)}$, the squared output thus costs at most $X^{-1.44+.96+.468+1+o(1)}$. The discarded piece costs its squared mass times $X^{o(1)}$. This proves (109a).

### Compare the two slots, then sieve their shared factors

With $A_0=RB$ from C120 we have
$$
  \left\|\sum_j z_j R e_j-A_0\right\|^2\ll X^{.992+o(1)},\qquad
  \left\|\sum_m c_m R e_m+A_0\right\|^2\ll X^{.9851+o(1)}.
$$
For the first use C112's two-fold identity for von Mangoldt. The boxes with a free smooth variable of scale $>20X^{2/3}$ have complementary modulus $\le X^{1/3}$, so are covered by (109a), including the smooth dyadic cutoffs: for a given modulus the remaining factors have divisor-bounded multiplicity and the smooth variable is on its own scale. Prime powers and the discarded gcd pairs have squared-norm costs $X^{.5+o(1)}$ and $X^{.992+o(1)}$ respectively by C112's same Parseval argument with the larger gcd cutoff. For the second use C122's truncated presieve at $E=X^{.030}$ and Rankin exponent $.499$, so $DE=X^{.220}$ and the exception count is $\ll X^{.98503+o(1)}$; the smooth expanded side is annihilated to arbitrary accuracy by the plateau of $\phi$.

Apply the common-modulus central-edge estimate of [C121 (105)](pass-121.md) to the mixed slots: the same bound holds by Cauchy on the two centered sums. Its error before gcd deletion is $O(X^{.990+o(1)})$ by the trace. For $2\le d\le X^{.22}$, reapply to each pair of slots restricted to multiples of $d$. The sum of these errors has the same bound by divisors. The short common-divisor vectors on the first slot satisfy
$$
                   \sum_d\left\|\sum_{d\mid m} c_m R e_m\right\|^2
                                   \ll X^{.9851+o(1)}
$$
by C122's proof with the new presieve and stopping parameters. Indeed $J=X^{.220}$ in [C122 (107b)](pass-122.md) gives exponent $.5+.24+.220-.9999=-.0399$, leaving squared-output exponent $.9801$. The second slot costs at most $X^{1+o(1)}$ by the operator norm and the divisor bound. Cauchy thus pays the short Möbius sum at exponent $.99255$; larger shared divisors cost $X^{.9905+o(1)}$ absolutely by C122. Finally expand the two full vectors at $-A_0,A_0$ and use Young: the absolute difference of the left side of (109) from $-\|A_0\|^2$ is at most $\epsilon\|A_0\|^2+O_\epsilon(X^{.99255+o(1)})$. This proves the equivalence by C120. No cancellation estimate for the remaining coprime products has been proved.

## C2. A bounded quadratic input against genuine linear primes on shorter local averages

Keep $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $L=\log X$. Work in any interval $n=n_0+a$, $1\le a\le H$ of the shell with
$$
                    MX^\epsilon\le H\le X
$$
for fixed $\epsilon>0$. Write $P=n_0+p=n+k$, $y=n+k^2=P+d_k$, $d_k=k^2-k$, $\mathcal P=[1,H+3M]$. For $|f|\le1$ supported on $[H]$, define
$$
 T(g,b)=\frac1{HM}\sum_{p\in\mathcal P,\ k\in V}
          f(p-k)g(P)b(P+d_k),\qquad
 D_b(p)=\frac1M\sum_{k\in V}f(p-k)b(P+d_k).
$$
Here is a **linear-slot** transference at the length above. For any $|b|\le1$, fixed large $w$, and $\Theta$ the genuine log-prime weight,
$$
 \boxed{\displaystyle
 |T(\Theta,b)|^2\ll_\epsilon
       (1+\log w)^{C}\left(
          \sup_{|g|\le1}|T(g,b)|+w^{-c}\right)+o_{w,\epsilon}(1) .}       \tag{110}
$$
Here and below $C,c>0$ can change; $X\to\infty$ first. The point is that the loss in front of the dense test is independent of $X$. Simply dividing $\Theta$ by $L$ would not allow qualitative uniformity estimates. **One cannot yet take $b$ equal to the unbounded quadratic prime residual in (110).**

### A positive upper sieve for a fixed list of polynomial forms

We give details also for use with the quadratic slot. For any fixed complexity, consider distinct integer polynomials $F_i=x+P_i(\mathbf t)$ with the same free coordinate $x$, of bounded degree and with pairwise differences fixed nonzero polynomials (independent of the shell). Use box averages over integer intervals of lengths $\gg X^{\epsilon'}$ for some fixed $\epsilon'>0$, with an optional extra mask defined by a bounded number of bounded-degree polynomial inequalities, possibly with moving real coefficients. Use the **full box normalization** even on that mask. Put
$$
 \Lambda_w(m)=\prod_{\ell\le w}(1-1/\ell)^{-1}1_{\ell\nmid m}
$$
as a product over primes. There exists a nonnegative divisor weight $\nu$ with
$$
 \Theta(m)\ll_{\epsilon',\text{complexity}}(1+\log w)\nu(m)
               \quad(X<m<6M^2)
$$
such that a product on the $F_i$ of weights chosen from $\nu,\Lambda_w$ has bounded average even in absolute value. If some slots instead use $\tau=\nu-\Lambda_w$, its **signed** average is $O(1/w)+o_w(1)$. Constants may depend on the fixed complexity and difference polynomials. The same conclusion applies with any fixed mixture of cutoffs $v\ge w$ in the **other** slots, using $\Lambda_v$, when all cutoffs are fixed before $X$ tends to infinity.

To see this let $m_0$ bound the number of forms, $B=\lceil 10m_0\log(2w)\rceil$, $z_*=X^{\rho/B}$ with $\rho>0$ sufficiently small depending on $m_0,\epsilon'$. In each prime block $z_*^{2^{-j-1}}<\ell\le z_*^{2^{-j}}$, $j\ge0$, write $N_j$ for the count dividing the argument. Use
$$
 \nu=\left(\prod_{\ell\le z_*}(1-1/\ell)^{-1}\right)
           \prod_j\sum_{i=0}^{2(B+j)}(-1)^i\binom{N_j}{i}.
$$
The even truncation majorizes survival and is nonnegative. Mertens gives the stated prime majorant. The expansion has squarefree divisors $\le z_*^{4B+4}$ with unit coefficients in modulus before normalization. On any term the lcm $d$ of all divisors is thus $\le O_{w,v}(X^{8m_0\rho})$. One may take the complete mean of the term times the fraction of the box in the mask. Indeed for a prescribed residue vector modulo $d$, replace each factor $d1_{t_i\equiv r_i\bmod d}$ by one successively (also for $x$). At fixed other coordinates the mask is a bounded union of intervals, so each replacement costs $O(d X^{-\epsilon'})$ after averaging, as the remaining nonnegative factors have bounded means. Averaging over residues, then over all expansion terms, gives $o_w(1)$ for $16m_0\rho<\epsilon'$, with dependence also on the other fixed cutoffs.

In the complete mean different prime blocks are independent. At a prime $\ell$ each form vanishes with probability $1/\ell$; two of them vanish with probability $O(1/\ell^2)$ outside finitely many primes by the root bound on their nonzero difference. Thus after normalizing, any subset of the survival conditions has local mean $1+O(1/\ell^2)$ there. In a block the error of an upper truncation against exact survival is at most $\binom{N_j}{2(B+j)}$ by the alternating binomial identity. Its $m_0$-th moment is at most
$$
   e^{-2(B+j)}\mathbb E(2^{m_0}e)^{N_j}
      \ll_{m_0} e^{-2(B+j)},
$$
since the reciprocal mass of a block is bounded and one form sees independent primes. Each block's normalizing factors are bounded too. Hölder and telescoping give block error $O_{m_0}(e^{-2(B+j)/m_0})$ even in a product. Multiplying over blocks costs $O(1/w)$ in all by the local bounds, without division by any possibly vanishing local mean. With exact survivals the product through $w$ is common to every term in a signed expansion, and the remaining product is $1+O(1/w)$. This proves the assertions.

### Remove two arbitrary quadratic tests before the final CRT calculation

We show
$$
             \left|H^{-1}\sum_{p\in\mathcal P}
                    \tau(P)|D_b(p)|^2\right|
                            \ll_\epsilon w^{-c}+o_{w,\epsilon}(1).
$$
Expand with second offset $k+h$; the first two factors besides $\tau$ are $f(p-k)\overline{f(p-k-h)}$. Put $y=P+d_k$ and use Cauchy in $h,y$ to remove $b(y)$, taking a $y$-range of length $O(M^2)$. In the square the second $k$ is $k+r$ with $|r|\ll H/M$ since both $p$ arguments are in $\mathcal P$ and $d_{k+r}-d_k=(2k-1)r+r^2$. Return to $p,k$. The two $\tau$ arguments are $P$ and $P-(2k-1)r-r^2$. The remaining quadratic factors depend only on
$$
                  P+d_{k+h},\qquad P+d_{k+h}+2rh .
$$
Cauchy in $h,r,P+d_{k+h}$ removes both; in the square write the second $k$ as $k+s$, $|s|\ll H/M$. Neither step loses a power: keeping $h$ of length $O(M)$, each replaces one $p$-range $H$ and two $k$-averages of length $M$ after Cauchy by the relation $M^2(H/M)=HM$ between the output length times the allowed shift length and the original volume. Explicitly, after the first square the normalization is $\asymp H^2 M$ for variables $p,k,h,r$; after the second it is $\asymp H^3$ for $p,k,h,r,s$.

At fixed $h,r,s$ the four $\tau$ arguments now have slopes in $k$
$$
             0,\ -2r,\ -2s,\ -2r-2s
$$
in addition to coefficient one in $p$; the second translation uses $p\mapsto p-(2k+2h-1)s-s^2$. The $f$ factors have exactly these slopes minus one, grouping translates at common slope. Eliminate each such group in turn: at slope $\alpha$ use Cauchy in $p+\alpha k$ and all parameters, then open with $k\mapsto k+t,\ p\mapsto p-\alpha t$. The outer length remains $O(H)$ because $|\alpha|\ll H/M$ and each fresh $t$ has length $O(M)$. Keep the cutoffs on both copies in every step. The final expression has only a bounded polynomial mask and the $\tau$ factors. Their argument polynomials are distinct: they start distinct in $r,s$, and each new copy has a nonzero coefficient of its fresh variable because an even slope polynomial cannot equal the removed odd one. Thus the signed sieve calculation above applies with all side lengths at least a constant times $X^\epsilon$, proving the bound after taking roots. No exceptional rows were inserted or deleted in these Cauchy steps.

Finally use weighted Cauchy on $T(\Theta,b)$, the prime majorant and its bounded mean. The $\Lambda_w$ part on $|D_b|^2$ is at most $O(\log w)\,H^{-1}\sum_p|D_b(p)|$ since $|D_b|\le1$. This last average is precisely the bounded supremum in (110). The error bound just proved finishes (110).

**Mutual checks.** C2 checked the narrow arcs, enlarged denominator range, product grouping, presieve and common-factor removal. C1 checked both Cauchy normalizations, polynomial slopes, residue-box and truncation errors and the prime-majorant comparison. These are internal deductions.

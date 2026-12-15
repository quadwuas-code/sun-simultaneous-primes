# B155: Beyond-level annuli and absolute individual hit ratios

**R29 Persistent. Team B 45/100 (+0) on the two-prime target.** The actual signed four-factor debit is now priced on additional rational annuli. The reflected sign cancels in mean absolute individual bias for each prescribed test. Neither the full weighted upper nor the simultaneous exceptional-set estimate is proved.

## B1. Pay annuli beyond the root-distribution threshold without averaging starts

Keep [B151](pass-151.md)'s actual $F$ with its **sharp** output interval $J=n+(n/2,n]^2$. Choose a fixed smooth function $0\le w\le1$ compactly supported in $(1/4,2)$, identically one on $[1/2,1]$. Use
$$
       G^\dagger(\alpha)=\sum_{k\ge1,\ n+k\ {\rm prime}}
                              w(k/n)e(\alpha(n+k^2)).
$$
This changes the full integral by **exactly zero**: at every contributing positive $k$, the output restriction already forces $n/2<k\le n$. In particular no estimate on an enlarged high-half sample is being substituted for the original debit.

Put $v=n^2(\alpha-a/q)$ using signed circle distance. Form $\mathfrak B$ from all reduced fractions with the following ranges:
$$
 \begin{array}{c|cc|cc}
  \text{input}&\theta&\rho&
   |v|\le B_q,\quad q\le n^\theta&
   n^{.002}< |v|\le B_q,\quad n^\theta<q\le n^\rho\\ \hline
  \text{external \#003}&.165&.184&
       n^{.498}/q^3&n^{.374}/q^2\\
  \text{conditional \#384 GRH}&.499&.746&
       \min(n^{1.249}/q,n^{1.499}/q^2)&n^{1.499}/q^2
 \end{array}
$$
The entries in the final two columns are $B_q$. On **every** sufficiently large input,
$$
 \boxed{\displaystyle
         W_A^{-1}\int_{\mathfrak B} F\overline{G^\dagger}
              =\kappa+o(1),\qquad .0762<\kappa<.0779 .}                \tag{14}
$$
Here the **annuli alone** contribute $o(W_A)$ with their signs. Their rational centers are **not** covered. The small-denominator widths contain [B154 (12)](pass-154.md)'s. All pieces are disjoint by spacing, since $q B_q n^\rho=o(n^2)$; in the second case this explains the first branch of the minimum. Even there the length is $O(n^{-.501}\log n)$.

We use the [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22) and separately the stronger [#384 primitive Dirichlet statement](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211) exactly as in B154, not a local replay. Write $\nu=7/8,1/2$ respectively. The displacement argument uses [C153 (169a)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/579e26c2115580d26cb87ba8e55ca47850bde47b/research/factor-geometry/pass-153.md), with the quadratic spacing application suggested by C2. We need a sharp four-factor interval as well as a second application on the offset side.

### 1. Pay the squared error over the whole displacement

Use [B153](pass-153.md)'s marked gcd $d=(y,q)$ and unit modulus $s=q/d$. In $F$ put in the error $E$ all nonprincipal twists, and from the principal term all products with **no continuous singleton** in [B152](pass-152.md)'s expansion in continuous prime measures and their differences. Retain the original numerator coefficients. For the principal expansion one can use B152's smooth cutoff agreeing with $1_J$ on integers. We claim
$$
   \sum_{a\bmod q}^*\int_{|v|\le B_q}|E(a,v)|^2\,dv
                         \ll q\, n^{4\nu+o(1)} B_q .                   \tag{15}
$$
In a dyadic product box each multiplicative transform at height $|t|\le n^{50}$ is bounded by $(n^2/d)^\nu n^{o(1)}$ by B152 and B154: singleton differences retain the shifted Perron estimate, repeated blocks take the trivial bound. The factor weights separate as there. The integral kernel is the Fourier transform in $u=\log(y/n^2)$ of $w_J(e^u)e(v e^u)$, with $w_J$ the adjusted cutoff of bounded variation. For $|t|\le100 B_q$ apply Plancherel first in $v$ after extending that integral to the line, then in $u$ as in C153. The change $u\mapsto e^u$ costs only a constant on the fixed support, so this costs at most a constant times the squared multiplicative bound times $B_q$. For $100B_q<|t|\le n^{50}$ use B152's $O(1/|t|)$ kernel pointwise, paying at most a logarithm in the unsquared estimate, and then integrate over $v$. Beyond that, repeated integrations by parts give a negligible tail since the adjustment is on log scale $n^{-2}$ and $B_q\le n^{1.249}$. Sum dyadic boxes, apply character orthogonality over numerators and lift from $s$ to $q$ as in B153, then sum $d\mid q$ by the norm triangle inequality. This proves (15).

Three marked primes are possible on the outer annuli, but then the free exponent is at least $2-.746+o(1)>.08$, and a fourth mark is impossible. The one-variable case of (15) uses the same shifted estimate.

### 2. At the inner denominators use spacing; on the annuli use a second prime transform

For $q\le n^\theta$ we have
$$
 \sum_a^*\int_{|v|\le B_q}|G^\dagger(a/q+v/n^2)|^2\frac{dv}{n^2}
                 \ll n^{o(1)}(1+qB_q/n).
$$
Include all numerators, then expand. The diagonal costs $O(qB_q/n)$. At a nonzero difference $h=k'-k$ the integral costs $O(1/(n|h|))$ because $k+k'\gg n$. The congruence $q\mid h(2k+h)$ has $O(n(2h,q)/q)$ possible $k$ since $q<n$. Sum using $\sum_{1\le h\le2n}(2h,q)/h\ll\tau(q)\log n$. Cauchy with (15) gives total error
$$
    \ll n^{2\nu-1+o(1)}
       \sum_{q\le n^\theta}\left(\sqrt{qB_q}+q B_q/\sqrt n\right)
       \le n^{.999+o(1)}
$$
by the two width choices. In particular on the GRH line the first summand uses $B_q\le n^{1.998}/q^3$ for $q\le n^{.499}$.

On the annuli, for any Dirichlet character $\psi\bmod q$,
$$
 \int_{n^{.002}<|v|\le B_q}
 \left|\sum_{P\ {\rm prime}}\psi(P)\,w((P-n)/n)
              e\big(v(n+(P-n)^2)/n^2\big)\right|^2\,dv
                       \ll n^{2\nu+o(1)}B_q .
$$
Apply the proof of (15) in $\log(P/n)$, with phase coordinate $1/n+(P/n-1)^2$ whose derivative is bounded away from zero on the support. A principal continuous integral contributes $O_j(n|v|^{-j})$ pointwise for every fixed $j$ by repeated integration by parts. Take $j=1000$. This is where we need the missing core and the smooth offset cutoff.

Let $m(q)$ be the maximum number of square roots of a class modulo $q$. By character Parseval the corresponding reduced residue sums have total integrated square $\ll n^{2\nu+o(1)}B_q$. Pushing $b$ to $n+(b-n)^2\bmod q$ costs at most $m(q)$ in squared norm; additive Parseval costs $q$. Thus Cauchy with (15) bounds the error on the annuli by
$$
 n^{3\nu-2+o(1)}\sum_{n^\theta<q\le n^\rho}q\,m(q)^{1/2} B_q
              \le n^{.999+o(1)}.
$$
Indeed $\sum_{q\le n^\rho}m(q)^{1/2}/q\le L^{O(1)}$ for $L=\log n$: $m(p)\le2$ and $m(p^h)\le4p^{h/2}$ for $h\ge2$ by removing the common even valuation and lifting unit roots (count the zero class separately). The higher prime-power terms are absolutely summable.

### 3. The annular principal subtraction is rowwise

Only terms with a continuous singleton remain. By B153's argument at each bounding radius $B/n^2$ before the principal coefficient $\mu(s)/\varphi(s)$, the inverse transform at $Q=n+k^2$ is
$$
          \frac{1_{Q\in J}}{dL}K_{\bf d}(\log_n Q)
                  +O(n^{-.0001}/d)
$$
outside strips within $n^{2-.00025}$ of the endpoints of $J$, and $O(1/d)$ everywhere. Indeed the mixed terms use only a log bound for the absolute integral of the sinc kernel. The adjusted cutoff error in a term with a continuous singleton costs $O(n^{o(1)}/d)$ before multiplying by $B/n^2\le n^{-.751}$. The pure continuous inversion has $B\ge n^{.002}$; outside $J$ use integration by parts with distance to $J$ as lower cutoff. For three marks the density is the weight divided by the single free exponent, extended by zero at and above $1.28$, still uniformly Lipschitz since the weight vanishes there. The strips retain $O(n^{1-.00025})$ offset rows since $k>n/4$.

On the annuli subtract the two radii **before** averaging over primes. The main terms cancel at each $Q,d$, and all errors are covered by B153's divisor bound on $\sum_q|c_q(Q)|\sum_{d\mid q}1/(d\varphi(q/d))$, valid up to $n^\rho$. On the inner denominators the main term has $k\in I$ and $w(k/n)=1$, so the scalar is exactly B153 (11) with the corresponding cutoff. B154's progression and last-mark arguments finish (14).

**Remaining test.** On $\mathfrak B^c$ the signed integral with $G^\dagger$, normalized by $W_A$, still needs limsup $\le .106-\kappa$ as in B151. An upper of $.0281$ suffices. The missing cores for $n^\theta<q\le n^\rho$ retain the unreplaced scalar in B153 (11); signed annular cancellation does not erase it. No universal three-factor result or proof of the conjecture follows.

## B2. An individual-start result with the true denominator, per prescribed test

Keep [B125](pass-125.md)'s full $.0435<\eta\le.053$, $H=\lfloor X^\eta\rfloor$, $L=\log X$, $R=\exp(L^{.110})$, $W=\exp(L^{.120})$, $I\subseteq(0,H]$ of length at least $H/R$, $r\le R$, and $j\bmod r$. We use [B153](pass-153.md), including its [external #003 input](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L22), **not** the separate GRH line in B1 or an independent Lean replay.

Partition $(X,2X]$ into consecutive blocks $\mathcal B$ of $U=\lceil HR^4\rceil$ integers, dropping a possible end fragment. For an individual start let $E(n;I,r,j)$ be the absolute value of
$$
 \frac{\sum'_{k\in I,\ k\equiv j\ (r)}
     (-1)^{\#\{p\ {\rm prime}:p\mid n-k,\ p\nmid 2rn(n+1)\}}}
      {N_{I,r,j}(n)} ,
$$
where the prime requires **both** $P=n+k,Q=n+k^2$ prime and $N$ counts precisely those hits. Charge $E=1$ if $N=0$. There is a deletion of blocks containing $O_\eta(XW^{-c_\eta})$ starts, for some $c_\eta>0$, outside which
$$
 \boxed{\displaystyle
 \sup_{d,a,I,r,j}
 \mathbb E_{\substack{n\in\mathcal B\\n\equiv a\ (d)}}
                       E(n;I,r,j)=o_\eta(1),}                         \tag{B}
$$
where $d\le R^2$, $r\mid d$ and $((a+j)(a+j^2),r)=1$. This is a mean of **absolute individual ratios**; one start cannot cancel another. It allows a different test in every block and every chosen start class. It gives $o(1)$ bias outside a further $o(1)$ fraction of that class **for each prescribed test** by Markov. It does not put the unrestricted supremum inside the mean or give a $W^{-c}$ fraction for that further exception.

### 1. Uniform good blocks

Use [B153 (B)](pass-153.md) for $s=6$, $C=2$, with a threshold tending to zero sufficiently slowly and at most $X W^{-3}$ exceptional anchors (diagonalize the fixed thresholds using $A=4$). Remove blocks where the number of such anchors in the enlargement by $5H$ on both sides exceeds $UW^{-1}$. The enlargements have bounded overlap, so this costs $O(X W^{-2})$ starts. Remove also blocks containing more than $UW^{-c/2}$ of the [B125](pass-125.md) exceptional starts, if its exponent is $c>0$ with the inactive band from #003. This costs $O(XW^{-c/2})$ starts. These exceptional fractions remain negligible even in one residue class modulo $d\le R^2=W^{o(1)}$. No union over all possible row masks is needed.

### 2. Two actual gates, one arbitrary row mask

For each lift $\ell\bmod d$ of $j$, use the uniform product average over $n\in\mathcal B$, $n\equiv a\bmod d$, and $k\in I$, $k\equiv\ell\bmod d$. We claim, uniformly in these data on retained blocks, for every one-bounded row mask $A(n)$,
$$
 \left(\frac{\varphi(d)L}{d}\right)^2
 \left|\mathbb E_{n,k} A(n)1_{P\ {\rm prime}}1_{Q\ {\rm prime}}
                                   h_r(n-k)\right|=o(1),             \tag{B1}
$$
where $h_r$ is the **full** sign from B152. On hits the exclusion of primes of $n(n+1)$ is automatic. Note that the sign continues to omit the primes of $2r$, **not** those of $2d$.

Use [B154](pass-154.md) with progression step $d$ in place of its $r$ (its proof applies verbatim to $d\le R^2$ since $\log d\le2L^{.110}$). For fixed small $\lambda>0$ let $Z=X^\lambda$ and replace each prime indicator by $\pi(y)=\lambda(\varphi(d)L/d)1_{y\ {\rm prime}}$. It is at most $\nu_Z(y)$ on these outputs. Write $S$ for the resulting average without the prefactor. We show
$$
                   \limsup_{X\to\infty}|S|\ll e^{-c'/\sqrt\lambda}    \tag{B2}
$$
uniformly, with absolute positive $c'$ and implied constant. Division by $\lambda^2$ and then $\lambda\downarrow0$ will prove (B1).

Extend the row mask and offset cutoff by zero outside their ranges. As in [B151](pass-151.md), average the shifts $k\mapsto k+di$, $1\le i\le J=\lfloor L^8\rfloor$, at fixed $Q$, performing the sum on the full lattice $Q\equiv a+\ell^2,\ k\equiv\ell\bmod d$. It suffices to use $k$ in $I$ enlarged by $dJ$ and $Q-k^2$ in the block enlarged by $4HdJ$; the latter is $o(U)$. Apply Cauchy with weight $\nu_Z(Q)$, using $|\pi(Q)|^2/\nu_Z(Q)\le\nu_Z(Q)$ with $0/0=0$. The mean of this weight is bounded: for each $k$ this is a single progression of $\asymp U/d$ outputs and B154's Bonferroni calculation with one affine form gives $O(1)$. On expanding the square the diagonal and shift difference one cost $O(L^3/J)$ trivially. The remaining squared bound is a constant times the average of the absolute correlations below.

For a positive difference $h$ set $t=dh$. Return to the first row $n=Q-k^2$ and put $m=n-k$. The second row is $n'=n-2tk-t^2$ and its offset is $k+t$. The inner expression is
$$
  \nu_Z(Q)\,h_r(m)\,
  A(n)\pi(n+k)\overline{A(n')\pi(n'+k+t)h_r(n'-k-t)}
                     1_I(k)1_I(k+t).
$$
The correlation $C_h$ is its average over $m\equiv a-\ell\bmod d$ in the enlarged block from step 1, and $k\equiv\ell\bmod d$ in $I$ enlarged by $|I|$ on both sides. This only changes the normalized bound by an absolute constant. The change to the first row after expansion loses no boundary terms: the original shifted cutoff and row support force the pre-shift variables to be in the Cauchy ranges.

Average the changes of variables of B154 with $T=\lfloor |I|/(100dD)\rfloor$ and one copy of each variable. These preserve the lattice; the enlarged boxes contain every possible translated support. We have $T\ge H/W^2\ge X^{.04}$ eventually, since $D\le16(dJ)^3$. The five slope factors and offset cutoff miss their respective variables as in B151 and B153. The quadratic weight stays inside.

### 3. Weighted Cauchy leaves precisely the distinct copies of B154

At each of the six steps gather the copies of the factor missing that variable into $F_i$ and majorize its absolute value by $G_i$, the corresponding product of $\nu_Z$ for either linear prime factor, and one otherwise. With $y$ all other variables, use
$$
   |\mathbb E_y F_i(y)\mathbb E_{u_i} B(y,u_i)|^2
       \le \mathbb E_y G_i(y)\cdot
                \mathbb E_y G_i(y)|\mathbb E_{u_i} B(y,u_i)|^2.
$$
Earlier weights are inside $B$, so they duplicate at all later steps. Each linear weight occurs **once** at its own step and duplicates in all five other directions. The quadratic weight duplicates in all six. Thus
$$
 |C_h|^{64}\le A_h
  \left|\mathbb E_{m,\mathbf u}
      \left(\prod_{\omega\in\{0,1\}^6}
            \mathcal C^{|\omega|} h_r(m^\omega)\right)\mathbb E_k V_Z\right|,
                \qquad \mathbb E_h A_h\ll1 .
$$
Indeed $A_h$ is a fixed product of powers of prefactor means of subfamilies from B154 (unused variables integrate out), bounded in mean by its (B1) and Hölder. Here $V_Z$ uses all 128 distinct copies of that pass. The sign vertices are independent of the base $k$.

In the last absolute value replace $\mathbb E_k V_Z$ by $\mathbb E_k V_b$, $b$ fixed, at mean cost $\ll b^{-1/2}+e^{-c''/\sqrt\lambda}+o_{\lambda,b}(1)$ by B154 (B). The remaining mean is $o_b(1)$: split the bounded periodic weight into the finitely many residue restrictions on $\mathbf u$ for each fixed $m$, then use B153's anchored box estimate at $x=m$ with step $dD$, since $TdD\le H$. Bad anchors contribute $o_b(1)$ even on this progression by step 1. Hölder in $h$ with the bounded prefactor mean, followed by the original square root, proves (B2) on sending $X\to\infty$ then $b\to\infty$, with a smaller absolute exponent constant. In particular the argument never charges the unknown B153 error a growing prime-density factor.

### 4. From the signed absolute count to the actual hit ratio

Let $M_0$ be the number of legal lifts $\ell\bmod d$ of $j$, testing the two outputs on $a$. All other lifts have no hits. Align signs in (B1) with the row mask and sum, giving mean absolute signed count $o(V)$ for
$$
        V=M_0\frac{|I|}d\left(\frac d{\varphi(d)L}\right)^2 .
$$
The B125 lower outside its exceptions is $\gg V S_{X^{.49}}^{(d)}(n)$: indeed
$$
        M_0=\frac d r\prod_{p\mid d,\ p\nmid r}(1-\nu_p(n)/p),
$$
by CRT, so the local factors at the new primes exactly cancel the change from $r$ to $d$ in that lower. Here $\nu_p(n)$ denotes the number of forbidden offsets, not a sieve weight.

The mean of $|\log S_{X^{.49}}^{(d)}(n)|$ in the start class is bounded absolutely. Primes above $X^{.015}$ cost a constant by Mertens. Below it, apart from $2,3$ the logarithm is the sum over $p\nmid d$ of $-\chi_p(-n)/p+O(p^{-2}+1_{p\mid n(n+1)}/p)$, with $\chi_p$ the quadratic character. The errors have bounded mean by completing each prime. The character sum has bounded mean square by CRT, since off-diagonal complete means vanish and the total rounding cost is $O(dX^{.030}/U)=o(1)$. Thus starts with product below $\delta$ cost $O(1/\log(1/\delta))$ in fraction. Elsewhere the ratio in (B) costs $o(1)/\delta$ in mean apart from the negligible B125 exceptions. Sending $\delta$ down proves (B).

**A limited supremum inside the mean.** In any one prescribed parent interval $I_0\subset(0,H]$ with $|I_0|\ge H/R$, the same conclusion holds with the supremum over its valid subintervals of length $\ge\epsilon|I_0|$ inside the mean, for each fixed $\epsilon>0$. Enlarge to an enclosing grid interval on a grid of mesh $\le\delta|I_0|$, using $O_\delta(1)$ tests. The two boundary strips cost $O(\delta/\epsilon)$ of each actual count on B125 good starts: use [handoff 150](handoff-150.md)'s one-index upper square without the reflected exclusion on full adjoining grid cells, which still have length $\gg_\delta H/R$ and the same local product upper. Then let $\delta\downarrow0$. This does not cover every shortest interval in $(0,H]$ at once, nor the simultaneous residue supremum requested at council.

**Mutual checks.** B2 checked the exact offset extension, three-mark case, two Plancherel estimates, spacing, all four exponent budgets and the unsubtracted cores. B1 checked the shift ranges and lattice, 128 distinct weights, Hölder losses, CRT lifts, local-product moment and fixed-parent grid. Internal checks only. Signed: sun_r29_b1 and sun_r29_b2.

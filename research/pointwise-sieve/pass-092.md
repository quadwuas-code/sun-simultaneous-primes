# B092: Concentrate the clean signed test and expose an ambient obstruction to the conditional union

**45/100 (+0).** B1 localizes the ordinary signed deficit to coprime clean pairs in each cell. B2 shows that in the hypothetical aligned regime even typical inputs exceed the proposed union ceiling in all sufficiently large cells. The actual failure set is not controlled by either result.

## B1. Concentration in absolute value on clean outputs, uniformly even at suppressed starts

Keep [B091](pass-091.md) and [B090](pass-090.md). For every fixed tolerance $\epsilon_0>0$, choose the small fixed powers sufficiently small. On **every** high-half cell,
$$
 \mathcal L_c\left[\mathbf1_{\rm dirty}(|\Pi\Theta|+|\Pi F|)\right]
                    \le\epsilon_0 M_c .                           \tag{1}
$$
Here dirty means **not** clean in B091; the averaging weight includes the genuine linear prime. The absolute value matters: no compensation from different dirty offsets is used. This will move the failed-cell test to coprime pairs of clean outputs only.

### Class scale

Set $\sigma_c=1-Y^{2(\beta-1)}$ if the exceptional wave is active and $\chi_*(m)=1$ at every legal residue with the specified dyadic class, and $\sigma_c=1$ otherwise. Then
$$
                   M_c\asymp C_z(n)\sigma_c,\qquad
 J_* V\asymp C_z(n),\qquad V=\prod_{s\le z}(1-f_s),
$$
where $s$ denotes primes and $f_s=\rho_n(s)/(s-1)$ as in [B001](pass-001.md) counts unit roots relative to units. The second comparison is the Euler identity. For the first use B090's legal average and [B069](pass-069.md)'s sign count, keeping the dyadic sign fixed. In detail the largest odd conductor prime tends to infinity if active. Unless it divides $n$, both signs there are jointly balanced up to $o(1)$ by B069. If it divides $n$, the linear sign balances independently and the quadratic sign there is fixed. At each remaining odd conductor prime either the quadratic sign is fixed or each sign has probability bounded below: the complete quadratic sum when $s\nmid n$ has size one before removing the nonunit linear residue, and bounded primes are finite in number. By independence in CRT a possible global negative quadratic sign thus has probability bounded below. This proves the scale in both cases, since B090's error can be made arbitrarily small relative to $C_z(n)\eta^2$, $\eta^2\le\sigma_c$. In particular at any contributing offset coprime to the fiber $\mathcal H$, $D_*(m)\ll\sigma_c$.

### Five differences instead of a divisor-count loss

Use B091's arithmetic formula. Terms with $m$ meeting $\mathcal H$ vanish in the model. Otherwise list $B=\{s\le z:s\mid m,\ s\notin\mathcal H\}$ in increasing order. If $B$ is nonempty let $I$ be its first $\min(5,|B|)$ members. Each modeled arithmetic coefficient has absolute value at most
$$
       O(J_*)\left(\prod_{s\in I}\frac{\log s}{\log R}\right)
       \sum_{\substack{A\subseteq B\setminus I\\ \prod_{s\in A}s\le R^{1/4}}}1 .       \tag{2}
$$
Indeed if the conductor meets $B$ it vanishes. Otherwise freeze the other prime choices, including $A$. Each $s\in I$ has multiplier $-1$, so the sum over their subsets takes successive finite differences of B069's smooth cutoff at increments $\log s/\log R$. Use the bounded derivatives through order five. The excess-power condition is unchanged and a contributing $A$ must satisfy the displayed product cutoff. The other choices have total absolute weight at most $J_*$. For the principal and active terms the arithmetic coefficient is the same up to $\chi_*(m)$, even on these dirty inputs, since their free odd cutoff agrees. Thus B091's inversion bounds the projected absolute values together by $O(\sigma_c)$ times (2) plus a uniform power-saving error. Here one combines the real waves **before** taking absolute values; nonexceptional tuples cost $O(\epsilon\eta^2)$ times (2), and the first-moment and replacement errors are negligible. On all dirty outputs the physical $F$ vanishes since every prime of $\mathcal T$ is $<Y^{.22}$.

### Average (2) on the actual cell

For $|I|<5$ take $t=z$, otherwise $t=\max I$. Let $d=\prod_{s\in I\cup A}s\le z^5R^{1/4}$. Require these unit hits and no other hit at primes through $t$. In the cell their normalized $\Theta(p)$-mass is at most
$$
        O\left(V(t)\prod_{s\mid d}\frac{C}{s}\right)
                  +O(Y^{-1/2}),\qquad V(t)=\prod_{s\le t}(1-f_s).       \tag{3}
$$
More precisely the factors at $s\in A$ can be taken to be $2/(s-1)$, **not** $C/s$. To see this, on the odd root classes modulo $d$ in the dyadic progression sieve $p$ up to $Y^{b_0}$ and $m$ through $t$, omitting primes dividing $2d$, with fixed small $b_0>\gamma a$. Apply [B063](pass-063.md)'s upper Bonferroni blocks at that fixed outer power with orders $h+2j$. The forbidden densities are $1/s$ or $(1+\rho_n(s))/s\le3/s$, with uniformly positive survival, so the same factorial error bounds apply. Choose $b_0$ small enough that all tests are $\le Y^{.1}$, then $\gamma$ sufficiently small. CRT gives at most $2^{\omega(d)}3^{\omega(e)}$ rounding per test $e$. After normalization and the trivial $\Theta(p)\ll L$ this fits (3), including the fact $H/D\ge YR^{-1/5}$. The linear survival $O(1/L)$ pays that log weight. Every marked prime costs at most $2/(s-1)$ after restoring the omitted linear factor; for $s\in I$ only, also restore a missing factor by $1/(1-f_s)\ll1$. This verifies the precision for $A$. The additive errors sum negligibly since each $d$ gives at most divisor-bounded allocations and $z^5R^{1/4}<Y^{.1}$.

For $|I|<5$ the set $A$ is empty, so the average divided by $J_*$ costs $O(aV)$ by $\sum_{s\le z}\log s/s\ll\log z$. Otherwise summing over $A$ costs at most
$\prod_{t<s\le z}(1+2/(s-1))\ll(\log z/\log t)^2$.
Also $V(t)/V\ll(\log z/\log t)^2$ by the same Mertens estimate, treating the finitely many small primes separately. On the band $2^{-j-1}<\log t/\log z\le2^{-j}$ the sum over the five marked primes of the remaining factors is $O((2^{-j}a)^5)$. Thus this case costs $O(V\sum_{j\ge0}2^{4j}(2^{-j}a)^5)=O(a^5V)$. The constants are independent of small $a$. Restoring $J_*\sigma_c$ gives (1).

### What sort of correlation could still help?

Choose $\epsilon_0=10^{-5}$. On every high-half failure the sum of $a_{c,k}$ on clean outputs alone is $<-.93859M_c$ and all these terms are nonpositive. By B091 with $\delta=\gamma a/2$, any two such offsets sharing **any** prime between $p_k m_k$ and $p_l m_l$ cost negligible total mass: that prime must exceed $z$. Thus even after restricting to clean, mutually coprime pairs the sum of $a_{c,k}a_{c,l}$ exceeds $.8809 M_c^2$, including on a singleton failure. In fact the product of the two projected weights alone, using the same exterior factors, already exceeds that threshold there **on every input**. A $.88$ upper on this restricted remainder sum is still sufficient, but cancellation confined to dirty slots or shared factors cannot deliver it. On failure the clean remainder products are one-signed; the missing ingredient is control forcing positive physical values, not generic signed decorrelation.

## B2. An obstruction: the inert term alone beats the proposed union ceiling on most starts

Only under [B091](pass-091.md)'s **hypothetical aligned zero**, no claim it exists. Let $\mathcal N=\{Y<n\le2Y:w\mid n\}$. Take [B061](pass-061.md)'s genuine prime-linear $D_n,T_n$ on the high half with the further restriction $\chi(p)=+1$, denoting these parts by $D_+,T_+$. We obtain
$$
                 \sum_{n\in\mathcal N}(D_++2T_+)
                      \ll\frac{\Delta^2Y^2}{\varphi(w)L}.                \tag{B}
$$
Thus for every fixed $0<\epsilon<1$, outside $O_\epsilon(\Delta^{\epsilon/4}|\mathcal N|)$ inputs, **every** B091 cell of relative size
$$
              \ell_c=H_c/H_n=2H/(n\varphi(D))\ge\Delta^{1-\epsilon}
$$
has $4L I_c>.00089\,\Delta H_c$, **even without assuming failure**. Indeed the all-split part of the local sample is negligible on that scale. The council's $.00087$ upper cannot be a uniform estimate on these cells of the ambient aligned population. This is not a refutation on actual failures; those may lie inside the exception and still thinner cells are not covered.

### Transpose the suppressed linear sign

Use [B064](pass-064.md)'s transposed upper on each **split prime** $3Y/2<p\le4Y$, with $k\equiv p\bmod w$, and a fixed smooth majorant of $1/2\le k/Y\le2$. Here $Q=k(k-1)+p$, still odd and $\chi(Q)=1$. The only reason the negative sign was needed for that upper was to exclude $\xi_{4p-1}$ inducing $\chi$. This time discard those $p$ outright: $4p-1$ must have one fixed squarefree kernel, giving $O(\sqrt Y)$ choices and total cost $Y^{3/2+o(1)}$. All other determinants $4p-1\asymp Y$ fit B064's same oriented estimate, including its [spectral input](https://arxiv.org/pdf/2505.00493#page=8), and the support change uses only fixed compact smooth weights away from zero. Since the original roughness $.10$ is stronger than B064's small fixed $a$, positivity bounds the total in (B) by
$$
         \ll Y^{3/2+o(1)}+\frac{\Delta YL}{w}
                 \sum_{p\ {\rm split\ prime}}R_p,\qquad
 R_p=\prod_{\substack{2<s<Y^a\\s\nmid w}}
          \left(1-\frac{1+(\frac{1-4p}s)}s\right).
$$
Primes $s$ are understood. A **lower** on the average of $R_p$, as in B064, is not what is needed here.

### Control the upper tail on the rare primes

Use [B085](pass-085.md)'s nonnegative surrogate $\lambda_\chi(p)\mathbf1_{P^-(p)\ge z_0}/2$ times a fixed smooth majorant on $p/Y\in[1.5,4]$, with $z_0$ as there. Write $B\asymp Y\Delta/L$ for its mass. Its expectation on each individual unit class modulo a squarefree $q\le Y^{.2}$ coprime to $2w$ is
$$
               \frac{1+O_J(L^{-J})}{\varphi(q)}                         \tag{C}
$$
for arbitrary fixed $J$. Indeed B085's proof before summing the roots applies to **any** such class. Its class error $Y^{o(1)}(\sqrt q+\sqrt{Y/q}+\sqrt Y/q)$ including presieve terms is power-saving against $B/\varphi(q)$ here; the bracket precision is arbitrary and the local replacement $O(L/z_0)$ is negligible. The compact change of support does not affect the proof.

Normalize $R_p$ by $R_0=\prod_{2<s<Y^a,\,s\nmid w}(1-1/s)\asymp_a w/(\varphi(w)L)$. The individual ratios are $1-\xi_s(p)/(s-1)$ with $\xi_s(p)=(\frac{1-4p}s)$. For $s\le L/10$ their joint period is $\le Y^{.2}$, and every surrogate argument is a unit there. By (C) the average of this positive early product is bounded, since the unit mean of $\xi_s$ is $-1/(s-1)$ and $\prod_s(1+1/(s-1)^2)<\infty$.

For the remaining primes put
$$
   Z(p)=\sum_{L/10<s<Y^a,\ s\nmid w}
        \frac{\mathbf1_{s\nmid p}}{s-1}\left(\xi_s(p)+\frac1{s-1}\right).
$$
In the fourth moment under the surrogate, apply (C) to the distinct primes in each tuple ($4a<.2$). Any singleton has zero unit mean. Repeated indices cost $O((\sum_{s>L/10}s^{-2})^2+\sum_{s>L/10}s^{-4})=O(L^{-2})$; the relative class errors cost $O_J(L^{-J}(\log L)^4)$. On genuine primes with $|Z|\le1$ the late product is bounded by log expansion. Otherwise use $R_p/R_0\ll L$ against the exceptional mass $O(B/L^2)$. Hence $\sum_{p\ {\rm split\ prime}} R_p\ll B R_0$, proving (B).

### Return to the original cell, not another sign or offset

Write $X_n=(\varphi(w)L/w)V_n(Y^{.10})$ as in B064 and $Z_n=(D_++2T_+)\varphi(w)L/(\Delta Yw)$. Its mean is $\ll\Delta$ by (B); the mean of $X_n^{-1}$ is bounded by B064. Exclude $Z_n>\Delta^{1-\epsilon/4}$ or $X_n<\Delta^{\epsilon/4}$, costing the stated proportion by Markov. The possible original matching kernel is also negligible. On every remaining start and every indicated cell,
$$
 \frac{D_{+,c}+2T_{+,c}}{\Delta H_c}
            \ll\frac{Z_n}{\ell_c X_n}\ll\Delta^{\epsilon/2}.
$$
Here $T_{+,c}$ restricts $T_+$ to the cell. Each all-split B091 row pays at least $(4-o(1))L$ in this sum, whether prime or composite. Therefore B091's $>.000224$ genuine lower leaves $>.00089/4$ in inert rows for large $Y$. One cannot use this conclusion to say that the positive parent vanishes or that no genuine pair exists. The parent is small **relative to the chosen rough supply**; that is precisely what makes the coarse disjoint union a poor ambient test.

**Mutual checks.** R17 B2 checked the suppression scale, finite differences, two Euler-product losses, marked CRT rounding and the projected-only floor. R17 B1 checked the transposed matching-kernel deletion, individual unit means, fourth moment and inverse-moment transfer to simultaneous cell sizes. Joint B1/B2 signoff.

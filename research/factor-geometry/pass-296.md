# C296: Common output aliases and an adaptive prime-coordinate projection

**R53 Persistent. 55/100 (+0) on genuine same-offset prime pairs at every start.** [Council 290](handoff-290.md), [C295](pass-295.md). Both sections use external #384 (primitive Dirichlet GRH including modulus one), not #003. Retain each actual unresolved A011-deficient name if present, including $2X$ only by its true short test. Neither a signed exterior upper nor a named prime pair is claimed.

## C1. Pull the same genuine semiprimes back to common output arcs, including every alias

Write $Y_0=M^2$, $R=X^{.0249}$, $S=X^{.030}$. With [C291](pass-291.md)'s original $\mathcal I$ (still excluding $q\mid n+1$), put
\[
 w_q(x)=j(x)\frac{\log x}{\log(x/q)},\quad
 b(x)=\sum_{q\mid x,\ q\in\mathcal I}w_q(x)\Theta(x/q),\qquad
 \rho_*(x)=\sum_{q\in\mathcal I}\frac{w_q(x)}q
\]
on the radial support, zero elsewhere. Sum over $k\in V$ with **true $P$ prime**, denoted $\sum_k'$. Before projection $\sum'_k b(Q)$ is identically the original marked loss $K_n+E_n$ by support, not another sampled population estimate.

Use the common multiplier $\mathcal P_T$ with all reduced denominators $r\le T\le S$ and widths $B_r/Y_0$ where $B_r=X^{.78735}/r^2$, same even flat-top taper. These arcs are disjoint since $S^2\max B_r=o(Y_0)$. For squarefree $r$ put $W_r(x)=\mu(r)c_r(x)/\varphi(r)$. Under #384, uniformly,
\[
 \begin{split}
 \sum_k'(\mathcal P_T b)(Q)
 &=\sum_k'\sum_{r\le T}^{\rm sf}W_r(Q)
       \left(\rho_*(Q)-\sum_{q\in\mathcal I,\ q\mid r}w_q(Q)\right)
       +O(X^{.52491}),\\
 \sum_k'(\mathcal P_R b)(Q)&=K_n+\Delta_n+O(X^{.52491}).                \tag{431}
 \end{split}
\]
In particular the enlarged cofactor exterior in [C295 (429)](pass-295.md) can be exchanged for $\sum_k'((1-\mathcal P_R)b)(Q)$ **as a signed total** at this error. No equality of the separate projections or disjointness across $q$ is asserted.

**Output error, $q\nmid r$.** Use C295's Mellin sampling proof with $Y_0,B=B_r,H=Y_0/B$ and all samples $Q$, spaced by $\gg M$. On an output unit character $\psi\bmod r$ the analog of its Mellin integrand after writing $x=qy$ is the same genuine prime series in $y$ times
\[
 \sum_{q\in\mathcal I}\psi(q)q^{-s}\,
       \widetilde{(w_q g_H)}(s)
\]
where $g_H$ is the test convolved with the kernel or its $j_0$-th derivative, $j_0=0,1$. Subtract the principal pole as in C295; it has weight $1/q$. At $\sigma=1/2+\eta$ every partial sum of the coefficients $\psi(q)q^{-\sigma-it}$ is bounded by
\[
 (X+|t|)^{o(1)}\big(1+X^{.0055}/(1+|t|)\big).
\]
Indeed [C152](pass-152.md)'s shifted true prime prefix on each dyad gives square-root error, absorbed after $q^{-\sigma}$; undo the log by partial summation. Only the principal integral remains, bounded by integration by parts in $\log q$. Omitted divisors of $n+1$ cost $O(1)$. Apply partial summation now in $\log_X q$: both $w_q$ and its derivative in that parameter have uniformly bounded scaled derivatives in $x$. The squared integral of the displayed partial-sum bound times the prime-series bound with weight $(1+t^2/B^2)^{-1}$ is $\ll(B+X^{.011})X^{o(1)}\ll B X^{o(1)}$. Thus C295's same dual argument gives convolution error norm $\ll H^{-j_0}\sqrt B X^{o(1)}$ per character, without paying the absolute sum over $q$. Class Parseval and sampling give error $\ll r B X^{o(1)}/\sqrt M$ per $r$.

**Output error, $q\mid r$.** At most two such $q$ occur. Work individually with $d=r/q$ and $Y_q$, at samples $Q/q$ spaced by $\gg M/q$, not necessarily integral. The line kernel contributes $1/q$, the numerator $c_r(Q-qy)$ depends on $y\bmod d$ with squared class sum at most $r\varphi(r)$ by injection, and $Y_q/B\ll M/q$. Thus the sample estimate now costs at most
\[
 q^{-1}r\sqrt{MB^2/Y_q}\,X^{o(1)}
 = r B X^{o(1)}/\sqrt{M q}.
\]
Both errors together cost $X^{.524845+o(1)}$ after summation. Smooth returns are negligible by flatness.

**Exact unit averages.** For $q\nmid r$ the main is $w_q(Q)W_r(Q)/q$ on squarefree $r$, zero otherwise. For $q\parallel r$, CRT gives $w_q(Q)c_q(Q)W_{r/q}(Q)/q$ when $r/q$ is squarefree, zero otherwise. Since $c_q=-(q-1)W_q$ this gives exactly the subtraction in (431). For $q^2\mid r$ use
$c_r(Q-qy)=q1_{q\mid Q}c_{r/q}(Q/q-y)$ on its nonzero support. The average after $1/q$ vanishes unless $r/q$ is squarefree, leaving then $1_{q\mid Q}W_{r/q}(Q/q)$. Summing these last terms absolutely costs
\[
 \ll X^{o(1)}\sum_{k,q}'(1_{q\mid Q}/q+1_{q^2\mid Q})
 \ll (MX^{-.010}+X^{.011})X^{o(1)}.
\]
Indeed $\sum_{d}^{\rm sf}|W_d(u)|$ through a polynomial cutoff is $X^{o(1)}$ on positive polynomial-size integers by C291; use the two simple roots and lifts. No true marked nonunit is silently dropped.

Finally through $R$ the real input prefix costs $X^{.5+.0249+o(1)}$ by (422) since the radial coefficient has bounded variation and at most two marked divisors per $r$. The main for each $q$ is
\[
 I_q\left(\frac{L_q(R)}q+(a_q-1/q)L_q(R/q)\right),\qquad
 L_q(t)=\sum_{r\le t,\ (r,q)=1}^{\rm sf}\prod_{p\mid r}\lambda_p ,
\]
by $(1/q-1)\lambda_q=a_q-1/q$. Both $L_q$ terms equal $\Gamma^{(q)}$ to the precision of C295. Sum and use (422), (425). This proves (431). Above $R$ the signed alias coefficient must remain inside the sum; neither the first band nor the full loss is thereby controlled.

## C2. A common prime-coordinate test with a global adaptive rank budget

Use external #384. Return by (426), (428), (430) to the **whole** raw mass, not a postulated factorization inside a physical cut. The following is another test for that same price. It uses the actual primes in a single ordered slot as coordinates, not a partition of the characters of each modulus as in [C290](pass-290.md).

Write $a=(p,\chi),\,b=(q,\xi)$ for the [C281](pass-281.md) nonprincipal labels, $\omega_p=p^2/(p-1)^3$, and $F_{j,a}(t)=N^{-1/2}\sum_x\chi(x)x^{it}$ on slot $j$, $N=X^{1/3}$, $Z_a=\prod_jF_{j,a}$. On the first slot's genuine prime list put
\[
 u_a(x)=N^{-1/2}\chi(x),\qquad
 h_{a,b}(x)=\int E(t)x^{-it}\overline{F_{2,a}(t)F_{3,a}(t)}Z_b(t)\,dt .
\]
With conjugate-linear first argument, $\langle u_a,h_{a,b}\rangle$ is exactly the original six-slot integral. Uniformly $\|h_{a,b}\|^2\ll X^{o(1)}$ by the single-slot sample proof in (428). For **each** $b$ take any orthogonal projection $P_b$ in the prime-coordinate space, rank at most $X^{.03475}$, common to all $a$ with $p\ne q$. It can be chosen after inspecting all actual samples. Then
\[
 \left|\sqrt{\mathfrak F(1,1)}
 -\left(\sum_{p\ne q}\omega_p\omega_q\sum_{\chi,\xi\ne1}
      |\langle u_a,(1-P_b)h_{a,b}\rangle|^2\right)^{1/2}\right|
                    \ll X^{.03475/2+o(1)} .                            \tag{432}
\]

**Prime frame.** For every vector $v$, $\sum_a|\langle u_a,v\rangle|^2\ll\|v\|^2$. Indeed, extend $v$ by zero over the integers of that dyad. For the extended **characters** on all integers, the row Gram has diagonal $O(1)$ and off-diagonal $O(S^2/N)$ by one unfinished period: distinct nonprincipal prime-modulus labels are orthogonal on the complete common period. The absolute row sum stays bounded since there are $O(S^2)$ labels and $S^4=o(N)$. Restriction back to primes preserves the upper. Hence $\sum_a\|P_bu_a\|^2\ll\operatorname{rank}P_b$. Bound each removed pairing by $\|P_bu_a\|\|h_{a,b}\|$, use $\omega_p\ll1/S$, $\sum_b \omega_q\ll S$, and apply the weighted triangle. This proves (432).

For example take $P_b$ on the first $\lfloor X^{.03475}\rfloor$ eigenvectors of $\sum_{a:p\ne q}h_{a,b}h_{a,b}^*$. The remaining operator has norm $\ll S^2 X^{-.03475+o(1)}=X^{.02525+o(1)}$ by its trace. A sufficient test is that the sum over $b$ of these **remaining traces** is $\ll X^{.09477+o(1)}$ (the two weights cost $S^{-2}$); the available bound is only $X^{.120+o(1)}$. That trace test is stronger, not equivalent: (432) only requires the aligned pairings. Neither a trace estimate nor cancellation of those pairings at $.03477$ is inferred. This does not replace [C285 (412)](pass-285.md)'s separately named test.

**Mutual checks.** C2 checked the shifted marked Mellin factor, sample spacings, repeated-prime aliases, CRT coefficients and both errors in (431). C1 checked the character frame over all moduli, weighted projection bounds and trace scope in (432). These tests use distinct physical coefficients and cannot be combined as two payments on one sum. Signed: sun_r53_c1 and sun_r53_c2.

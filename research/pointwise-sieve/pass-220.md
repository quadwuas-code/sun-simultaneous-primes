# B220: A ratio obstruction and shorter pair asymptotics

**R42 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B219](pass-219.md). The marked lines use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) or separately [external #384 primitive Dirichlet GRH including zeta](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L163-L177). No local replay. Notation is separate.

## B1. Delete moving ratios and force many signed autocorrelations

Use [B218](pass-218.md)'s **unit** transform and [B219](pass-219.md)'s classical deletions. Remove all conductors $\le X^{.500}$ and a list of at most $X^{.273}$ additional labels per $r,d$ including every remaining $|B_\chi|>\sqrt H X^{.059}$. This fits: B218's eighth moment bounds their number by $X^{o(1)}(D+H^4)X^{-.472}\ll X^{.2688+o(1)}$. Let $a_\chi$ be the surviving Fourier coefficient $\tau_d(\bar\chi)A_\chi B_\chi/\varphi(d)$, zero elsewhere. Write
$$
 N=sH,\quad P=\sum_\chi |a_\chi|^2,\qquad
 C_\psi=\sum_{\chi\bmod d}a_{\chi\psi}\overline{a_\chi}.
$$
The fourth moment of the residual projection, with normalized measure on units for each modulus, is $\sum_\psi|C_\psi|^2$. **Any further set of at most $X^{.1049}$ ratios $\psi$ per $r,d$**, independently chosen, costs in this sum over all blocks at fixed $R$ at most $TN^2 X^{.1049+o(1)}$. This includes the identity and can include all conductors through $X^{.1048}$. The rest of the moment is open.

### Why the squared Parseval mass has no power loss

Let $E$ count collisions $ha=h'b\bmod d$ with $(h,n)\ne(h',n')$, and $E_0$ count $a=b\bmod d$ with distinct starts, on supported labels. By [B213](pass-213.md)'s nonzero eliminant and its $h=h'=1$ case,
$$
 \sum_{r,d}E\ll R N^2 X^{o(1)},\qquad
 \sum_{r,d}E_0\ll R s^2 X^{o(1)}.
$$
By [B205](pass-205.md)'s isolation at $f$ a projected residue modulo $d$ has at most $r$ supported root labels, so $E_0\ll R s X^{o(1)}$. Parseval gives both bounds
$$
       P\ll X^{o(1)}(N+E),\qquad
       P\ll X^{.118+o(1)} H(s+E_0).
$$
For the first complete the unprojected second moment to all additive residues by positivity. For the second use the cap on $B_\chi$ and character orthogonality on $A_\chi$. Where $E_0\le s$, square by using the first bound on the baseline and the second on the excess, costing $\ll X^{o(1)}(TN^2+X^{.118}R N^3)$. Here $N/D\ll X^{-.1411}$. Where $E_0>s$ there are $\ll R s X^{o(1)}$ blocks, each with $P\ll X^{.144+o(1)}N$, and $sX^{.288}/D\ll X^{-.0195}$. Thus $\sum_{r,d}P^2\ll TN^2 X^{o(1)}$. Cauchy gives $|C_\psi|\le P$, proving the deletion.

### A necessary obstruction for the actual smooth sum

Suppose as in [B215](pass-215.md) there is a sequence with $|\mathcal D(b)|\ge sX^{1-o(1)}$. Then at one common $v$ and one $R$, **after** both deletions there are at least
$$
 \boxed{X^{.7951}\text{ labels }(r,d,\psi)\quad\text{with}\quad
                   |C_\psi|\ge N X^{-.288}.}                        \tag{108}
$$
They can be taken on at least $X^{.6475}$ original moduli each having at least $X^{.1100}$ such ratios. These are magnitudes of signed sums, not sums of magnitudes.

Indeed return to [B211](pass-211.md)'s uncut square. On the $m$ sample the unit argument $\overline{rm}\bmod d$ has bounded multiplicity since $D\gg M$. The projection removed in B219 costs $O(X^{-.002})$ in the normalized square by Cauchy as in [handoff 215](handoff-215.md). Even on the residual projection we can omit all $E>N$: by the first Parseval bound the sample square on these blocks totals $\ll DRN^2 X^{o(1)}$, negligible against $R^2 T M s^2$ since $H^2/M\ll X^{-.1296}$. Consequently on $E\le N$ we have $P\ll NX^{o(1)}$, and blocks with sample square at least $R^2 M s^2 X^{-o(1)}$ retain total sample square $\ge R^2 T M s^2 X^{-o(1)}$, choosing the threshold loss slowly larger. Each block costs at most $DN X^{o(1)}$, so at least $R^3 M s/H\cdot X^{-o(1)}\gg X^{.6476-o(1)}$ blocks are needed, with subpower repetitions per modulus.

Cauchy on that sample and Parseval on the full unit group now require, in units of $N^2$, a ratio square sum of at least
$$
        W X^{-o(1)},\qquad W=R^4 M s^2/(D H^2)\gg X^{.1101}
$$
per such block, and $TW X^{-o(1)}\gg X^{.7952-o(1)}$ in total by the same Cauchy argument across blocks. Indeed $W\asymp R^5 X^{.9998}s^2 L/T^3$. The deleted ratios and those below threshold cost $\ll X^{.1049+o(1)}+D X^{-.576}\ll X^{.1091+o(1)}$ per block. The remaining terms each cost a subpower, proving (108). No fourth moment bound on this residual or every-start conclusion is claimed.

## B2. Distinct degrees buy shorter windows for the actual pairs

Take $L=\log X$. Use one line at a time:
$$
\begin{array}{c|c|c}
\text{premise}&H_0&W\\ \hline
\#003\text{ and Chen--Gupta--Li v2}&\lceil X^h\rceil,\quad 2/15<h\le .15&X^{(h-2/15)/1000}\\
\#384&\lceil X^h\rceil,\quad 0<h\le .15&X^{h/1000}\\
\#384&\lceil W^{1000}\rceil&L^B
\end{array}
$$
Here $h$ is fixed and $B$ is any sufficiently large fixed constant. The second and third lines require the **separate stronger premise**, not just #003. For the model estimates below #384 supplies the needed strip also on imprimitive characters by the omitted Euler factors. Use [B214](pass-214.md)'s pair counts $N_\pm$ and products $S_\pm(n;r)$.

For some absolute $\xi>0$, off $O(XW^{-\xi})$ starts $X<n\le2X$, simultaneously for every integer $H_0\le H\le\lfloor\sqrt X\rfloor$, interval $I\subseteq[H]$, sign and class $b\bmod r$, $r\le W^\xi$, $((n\pm b)(n+b^2),r)=1$,
$$
 \boxed{\displaystyle N_\pm=\frac{S_\pm(n;r)}r
      \sum_{k\in I}\frac1{\log(n\pm k)\log(n+k^2)}
               +O(HW^{-3\xi}).}                                      \tag{B}
$$
Only the count on the left is restricted to the class. For $|I|\ge HW^{-\xi/2}$ this gives $\gg |I|/(rL^2\log L)$ actual hits, even omitting $k=1$. In particular the last line allows any prescribed inverse-log accuracy by increasing the window exponent. This does **not** give every start, force both signs at the same offset, or shorten [B218](pass-218.md)'s triple result.

### A progression budget with logarithmic losses allowed

Set $R=\lfloor W\rfloor$, $D=\lfloor W^{10}\rfloor$. Take $U$ from [B219 (B)](pass-219.md) on the power lines, $U=X/W^{500}$ on the logarithmic line. In all cases B219 (B) holds with right side $\ll W^{-100}$ for $E=R,D$, every class modulo $q\le R$.

For the last line retain the logs in B219. The explicit formula's zero budget is $O(UX^{-1}L)$ since every $\beta_j=1/2$; the Cauchy overlap costs $O(L)$ by the unit-interval bound. The tail beyond $2U$ is negligible by rapid decay. The shifted line costs $O(X^{-15/16}L)$ in amplitude and omitted Euler factors cost $O(X^{-1}L^2)$. For the model use **nonstationary phase**, not the derivative bound of B219. On the fixed support in $t=m/X$ the phase $-2\pi jXt/l-u\log t$ has derivative of size $\gg |j|X/l$ when $j\ne0$, $l\le qD$, $|u|\le U$, and all higher fixed derivatives are $O(U)$. Repeated integration by parts costs $O_A(l^{-1}(l/(X|j|))^A)$ per mode; their sum is negligible even after integrating the square up to $U$. The zero modes match as before.

Let $Y_i=H^i$, $i=1,2$. On **any fixed** family of $O(X/Y_i)$ intervals $J$ in $[.9X,3X]$ of length at most $Y_i$ and bounded overlap,
$$
 \sum_J\sup_{I'\subseteq J\ {\rm interval}}
    \left|\sum_{m\in I',\ m\equiv a\ (q)}(\Lambda-C_E)(m)\right|
       \ll XW^{-50}.                                                   \tag{C}
$$
Use [B216](pass-216.md)'s kernel with $\psi=1$ on $[.8,3.1]$, $\delta=Y_i X^{-1}W^{-250}$. Then $\delta U\ge W^{250}$. Above $U$, on each $V\le |u|\le2V$, the squared reciprocal polynomial integrates to $\ll (1+V/X)W^{22}L$: expand the square, using the coefficient bound $O(W^{11}/X)$ and $|\log(m/m')|^{-1}\ll X/|m-m'|$ off diagonal. The kernel multiplier's rapid decay now suffices also on the log line. Plancherel and bounded overlap give (C) as in B216, with total endpoint cost $\ll W^{11}(X/Y_i)(1+\delta X+\delta Y_i)\ll XW^{-230}$.

### Transfer both arithmetic slots with a single inverse theorem

Write $J_\pm=n\pm k$, $Q=n+k^2$. In each common test with $r\le W^{1/4}$, replacing $\Lambda(J_\pm)\Lambda(Q)$ by $C_R(J_\pm)C_D(Q)$ costs $\ll XHW^{-c/2}$ in summed absolute row error, for a sufficiently small absolute $c>0$.

Telescope the two slots. Clip each input, including each discrepancy, to zero above $W^{c/10}$ in modulus. In fact [B201](pass-201.md)'s divisor coefficients are $\ll L^{O(1)}$ since $(d/\varphi(d))\sum_{v\le D}1/\varphi(v)\ll L^{O(1)}$. Thus every input has $p$th absolute moment sum $\ll_p XL^{O_p(1)}$ on the output range for fixed integral $p$, by $\tau^p\le\tau_{2^p}$. Choose $p>2000/c+2$, then $B$ sufficiently large. The discarded mass is $\ll XW^{-100}$, harmless in (C) by overlap and in products by the other input's $O(W^{11})$ bound and at most $H$ preimages per value per slot.

Insert an arbitrary one-bounded row mask to align errors. Smooth the interval indicator on the cycle of order $4H$ by a Fejér kernel of degree $\lfloor W^{1/4}\rfloor$. Its $L^1$ counting error is $\ll HW^{-1/4}\log(2H)$ by the first moment, negligible after clipping. Expanding this and the class gives modes $e((j/r+\theta)k)$ with $|\theta|\le W^{1/4}/H$ and total coefficient mass $O(\log(2H))$. Put the phase on $J_\pm,n$ via $k=\pm(J_\pm-n)$.

Tile starts in consecutive blocks of $H^2$, truncating the last. Restrict each input to its actual output hull. Translate all three supports together inside $[4H^2]$ and divide each arithmetic input by $W^{c/10}$. Apply [Shao--Wang, Theorem 1.3 and Definition 2.1](https://arxiv.org/pdf/2505.16822#page=3) with $P_1=\pm k$, $P_2=k^2$, $M=H$, $N=4H^2$, threshold $W^{-c}$. Take $c<.01$ so small that all fixed inverse-theorem power losses are at most $W^{1/4}$ including constants for large $X$. The short-length alternative is impossible since $H\ge W^{1000}$. On any tile reaching threshold, the clipped discrepancy in slot $i$ (including its phase, undoing normalization) has correlation at least $H^2W^{-1/4}$ with a one-bounded function Lipschitz along $q\mathbb Z$ with constant $\le W^{1/4}/Y_i$, some $q\le W^{1/4}$.

Partition its hull into pieces of length $Y_i$ or less, as in (C) with bounded overlap across tiles. On progressions of step $qr\le R$ the test times any modulation has total variation $O(W^{1/4})$ per piece: the rational part is constant and a step costs at most $r$ Lipschitz increments plus the slow linear phase when $i=1$. By partial summation and (C), even summing over all moduli and classes, the correlations on these tiles total $\ll XW^{-50}R^2W^{1/4}$. Thus they cover $\ll XW^{-47}$ starts per mode. The other tiles together cost $\ll XHW^{-c+c/5}$ after undoing normalization. This proves the transfer after summing modes.

### Complete the pair model without a subpower loss in X

CRT rounding costs $\ll RD^2L^{O(1)}$ per row by B201, negligible. Use [B205](pass-205.md)'s packet expansion omitting the absent linear slot as in B214. For clarity, at $p\nmid r$ keep quadratic singletons separate; their factor is $-\chi_n(p)/(p-1)$ for $\chi_n=(-4n/\cdot)$. Group all other nonempty choices into a packet of squarefree product $m$, quadratic part $m_Q\mid m$, and weight $w$. Per legal row $\sum |w|\ll L^{O(1)}$ by the $O(p^{-2})$ good and $O(1/p)$ exceptional local costs. Moreover
$$
 \frac1X\sum_{n\ {\rm legal}}\sum_{\rm packets} m^{1/2}|w|
                 \ll W^{o(1)}.
$$
Indeed only primes dividing $2rn(n+1)$ need factors $1+C/\sqrt p$. Those of $2r$ cost $W^{o(1)}$; the rest have bounded mean by Cauchy for $n,n+1$ and divisor expansion of the squared product, since $\sum_p p^{-3/2}<\infty$.

For $m>R$ the truncated singleton sum is absolutely $\ll L^{O(1)}$. The completed one and its prime partial products are $\ll m^{1/12}L^{O(1)}$: use [B198](pass-198.md)'s character tail beyond $X$, Mertens below it, and $\prod_{p\mid mr,\ p>2}(1+O(1/p))$ to omit primes (the factor at two is one). Thus these packets cost $\ll W^{-1/3}L^{O(1)}$ on average.

For $m\le R$ only the singleton tail beyond $D/m_Q\gg W^9$ remains. Its coefficients are $\mu(e)\chi_n(e)/\varphi(e)$ with $(e,mr)=1$. Above $X^{.01}$ use B205's Perron bound $O(X^{-.0007})$ uniformly. Below this point fix $m,m_Q,r$ and take a dyadic subinterval of $[Z,2Z]$ in the tail. The mean square over **all** starts is
$$
                \ll L^{O(1)}(Z^{-1}+Z^2/X).
$$
Only odd squarefree $e$ matter. Distinct $e,e'$ have zero complete correlation over their lcm by a prime dividing just one; incomplete averaging costs $O(Z^2/X)$ before coefficients. The diagonal uses $\sum_{e\asymp Z}\varphi(e)^{-2}\ll L^{O(1)}/Z$. By Cauchy the mean absolute cost is $\ll W^{-9/2}L^{O(1)}$ per dyad. Taking the maximum by summing over $\sum_{m\le R}\tau(m)$ choices and all dyads still suffices after multiplying by the pointwise packet mass. As in B205 the completion equals $S_\pm(n;r)$ in prime order. This gives summed absolute model error $\ll XHW^{-1/4}$ over legal starts for each test.

### One retained set through the square-root endpoint

Take $0<\xi<\min(c/100,.001)$, with $B$ large enough that every needed fixed log loss is absorbed (choose $c,p,\xi$ first). Double from $H_0$ up to $\lfloor\sqrt X\rfloor$, including the last endpoint. On each listed scale use [B208](pass-208.md)'s endpoint grid of spacing $\lfloor HW^{-4\xi}\rfloor$ including both extremes. There are $O(W^{10\xi})$ class and interval tests per scale. Markov at $HW^{-3\xi}$ fits the stated exception even over $O(L)$ scales. Between grid points use $\Lambda^2\ll L^2$ on the range and $S_\pm\ll L^{O(1)}$ by B198's argument. Proper powers cost $\ll H\sqrt X L^3$ in total weighted mass on a scale; apply Markov at the same threshold rather than deleting every affected start. Use the next listed scale for intermediate windows. Finally the reciprocal log product has supremum plus variation $O(L^{-2})$, so partial summation gives (B). The lower follows from $S_\pm\gg1/\log L$ in B214. No all-start or third-prime inference is made.

**Mutual checks.** B2 checked both Parseval bounds, exceptional collisions, sample normalization, ratio deletion and all exponents in (108). B1 checked both premises, the logarithmic zero and smoothing budgets, inverse theorem, packet completion, grid and endpoint extraction. Internal review only. Signed: sun_r42_b1 and sun_r42_b2.

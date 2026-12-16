# B259: Restore the actual .502 debit on sparse matching rows and pay six-small-factor sites

**R49 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B258](pass-258.md), [Council 250](handoff-250.md). Both sections are classical. B1 reaches the original .502 cutoff without the stronger progression predicate on specifically sparse matching profiles. B2 pays another disjoint physical site class under the original stronger predicate. These are distinct covered samples. No prescribed-start witness or bound for the full mixed sum is established.

## B1. Pay the literal $.502$ cutoff on sufficiently sparse matching profiles without the strong AP test

Keep the actual original power-short high subcells $I$ of [XR020 section 1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-020.md): lengths $H_I$ in $[X^{.90},2X^{.90}]$, original significant taper, odd class for $P=n+k$ modulo $D\le L^J$ dyadic, true $\Theta(P)$, $Q=n+k^2$ rough through $z_h=X^{.0464}$, same $LV_D$ and cutoff $D_{.502}$ of [B251](pass-251.md). There is a fixed $\delta>0$ such that the following holds for every sufficiently large $X$, every real $n=mr^2$ with $m\le X^\delta$, and each such subcell. Assume [B024 section B2](pass-024.md)'s $\mathcal H_{.18}$: either the actual harmonic ratio $R_n=L(1,\chi)\log n/M_\chi(n)$ is at most $.18/1.18$, or the matching quadratic character has a real zero with $(1-\beta)\log n\le .18$. Keep these as alternative input conditions, not equivalent finite inequalities. Then
\[
                          \mathcal L_I[D_{.502}]>.054 LV_D.             \tag{155}
\]
On the smaller profile class $\mathcal H_{.12}$ there is the separate bound $>.68LV_D$ after choosing the fixed $\delta$ to cover both. Neither uses the stronger $.6485$ AP-good predicate. We do not assert that the zero branch occurs, that arbitrary rows have this harmonic profile, or that (155) certifies any named hit.

**Price every true negative mark by integer sifting, not a prime progression.** In any subsequential B023 limit of eligible subpower kernels, [B258 (154)](pass-258.md) implies $0\le h(t)\le Kt$ for the stated parameter $K=.18$ or $.12$, whether the ratio or matching real zero is the input. Fix a real squarefree mark $d\le X^{.502}$ whose primes exceed $z_h$, with $v=\log_X d$. A genuine site has $k$ in one of $\prod_{p\mid d}(p-1)f_p$ classes mod $d$ in which $P$ is a unit, and in the original odd dyadic class. Product density after the $d$ congruence is $\prod_{p\mid d}(1-1/p)f_p\le f_d$. In each such class apply the integer upper Selberg square, as in [XR012 section 1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md), through $X^{.09}$ for $P$ and through $z_h$ for $Q$. Use radius $X^{(.899-v)/2}$ and omit primes of $d$; all actual rough, true-linear-prime sites survive. This upper counts integers in a residue progression, not primes estimated by an AP asymptotic. Take $2$ out of the sieve because the original fixed dyadic class makes both labels odd. The local avoidance at each other prime through $z_h$ is exactly $(1-1/p)(1-f_p)$, and beyond it is $1-1/p$. The omitted factors of $d$ cost $1+o(1)$ uniformly by roughness and the bounded number of prime factors.

The log of the auxiliary independent product has expectation at most
\[
            \left(.09+\int_0^{.0464} h(t)\,dt+o(1)\right)L
                 \le (.09+K(.0464)^2/2+o(1))L < .0903L .
\]
To justify the integral start at a fixed small exponent, apply the prime-measure convergence there and bound the segment towards zero by the uniform two-root log-Mertens estimate before sending that exponent to zero. Omitting primes only decreases the expectation. The radius is at least $X^{.1985}$, so the truncated Selberg normalizer retains more than $.54$ of its full product by Markov. Grouped CRT rounding over all marks and square terms is $X^{.899+o(1)}$ before log factors: the combined odd modulus is $d[b,c]\le X^{.899}$, and all grouped coefficient and root multiplicities are divisor bounded. One can also sum the $X^{.899+o(1)}/d$ rounding budget over $d$. The dyadic class and partial summation with the actual significant taper cost logs only; dividing by $H_I\ge X^{.90}$ still gives a power saving. In the main term, the missing prime $2$ doubles the ordinary linear survival product, canceled by the exterior factor $\varphi(D)/D=1/2$. Now bound the actual $\Theta(P)$ by $L+O(1)$. The resulting upper for the normalized incidence of a mark, before the jointly negligible rounding, is
\[
                       11.6\,f_d V(z_h)
     \qquad \left(e^{-\gamma}/(.09\cdot .54)<11.56\right).
\]
No estimate of true quadratic primes has been used for this upper.

**Sum only the odd divisor orders.** The unit costs no mark and has lower $2L(.97997-o(1))V(z_h)$ by [B252 (144)](pass-252.md) on the same subcell. Drop all positive nonunit terms. The actual negative marks' harmonic mass is bounded by
\[
 \sum_{\substack{d\le X^{.502}\\P^-(d)>z_h,\ \mu(d)=-1}}f_d
 \ \le\ \sinh\!\left(\sum_{z_h<p\le X^{.502}} f_p\right)
 \ \le\ \sinh\big(K(.502-.0464)+o(1)\big) .
\]
The first inequality bounds each distinct odd subset sum by its power divided by its factorial; relaxing the actual product cutoff here can only increase the negative charge. For each such contribution use $0<\log(Q/d)\le2L+O(1)$, then sum the just obtained upper. In units of $LV(z_h)$ the resulting lower before negligible errors is
\[
        2\big(.97997-11.6\sinh(K(.502-.0464))\big).
\]
At $K=.18$ the $\sinh$ argument is $.082008$, its value is $<.082100$ and the displayed lower is $\ge .05522$; at $K=.12$ it is $.054672$, giving lower $>.69090$. Positive Taylor terms with the remaining geometric tail give these decimals directly. Since $V(z_h)\ge V_D$, the strict constants in (155) follow. If the quoted fixed $\delta$ did not exist, select violating $m=X^{o(1)}$ rows, extract the same small-kernel profile with these margins, and contradict the derivation. No effective $\delta$ is specified.

**Use the original far remainder, not a shifted surrogate.** On an actual original low-true-debit subcell $T_I\le.020LV_D$ of one of these rows, high proper prime powers are negligible as in B251. The literal far debit for $d>X^{.502}$ is therefore $<-.034 LV_D$ ($K=.18$), or $<-.66LV_D$ in the separate $.12$ class. The original $\ge.19$ taper mass of such subcells on a strict row still comes from the actual true high debit and XR020's partition, not from a new row mask. Reweight only the high endpoint of XR016's correction; the signed loss contribution is adverse by more than $.0064(LV_D/Z_c)B_n$ in the $.18$ comparison with the old positive long $B_n$. This covers a real $.502$ necessary sign even on an otherwise AP-omitted sparse row. It does not upper-bound the rest of the signed sum, remove all exceptions, or justify combining alternative cutoffs. The earlier sparse actual witness case of C019 is not counted as new here.

## B2. Add a genuine six-small-factor site deletion to the same paid union

Use [B258 section B2](pass-258.md)'s literal \(.502\) low-true-debit subcells, with the original stronger AP-good fixed/ordinary hypotheses, actual \(\Theta(P)\), \(X^{.0464}\)-roughness and taper, and true \(L V_D\) units. Let \(K=X^{.502}\), \(S=\{p\mid Q:p\le K\}\), and \(R\) be the unchanged physical \(>.502\) Möbius-logarithmic exterior. In this section \(\mathcal W_6\) is the following **site** subset:
* \(Q\) is squarefree with exactly six primes in \(S\). Its three smallest primes are at most \(X^{.04750}\).
* The other three primes in \(S\) form a good mark \(w\) as defined in B253/B254. The product of all six marked primes is at most \(X^{.64760}\).

This is not a cap on the total factor count of \(Q\), and neither a hypothetical probability of a hit nor a surrogate divisor enters its definition.

### A third finite difference on the actual three least primes

Let \(A\) be the three logs of the smallest factors in \(S\), \(B\) the three other logs, \(N=\log Q\), and \(C=.502L\). At each \(J\subseteq B\) put \(s=\sum_{x\in J}x\), and write
\[
 H(s)=\sum_{\substack{I\subseteq A\\\sum_{a\in I}a\le C-s}}
                        (-1)^{|I|}\left(N-s-\sum_{a\in I}a\right).
\]
The exact identity is \(R=-\sum_{J\subseteq B}(-1)^{|J|}H(s)\). If adding the whole set \(A\) fits, every choice fits and the third finite difference of the affine weight is zero. If even the empty choice fails (\(s>C\)), there is no term. Thus any nonzero term has
\[
                     .3595L\le C-\sum_{a\in A}a<s\le C .
\]
There is no admitted three-element subset of \(A\) in this boundary case. If any pair of \(A\) is admitted then all its singletons are admitted, since twice the minimum log exceeds the maximum. With \(i\) admitted singles and \(j\) admitted pairs, the coefficient of \(N-s\) is \(1-i+j\). Its absolute value is at most two, and equality means \(i=3,\ j=0\). In that case \(H(s)=-2(N-s)+\sum_{a\in A}a\), so \(|H(s)|\le2(N-s)\). Otherwise its absolute value is at most \(N-s+3\sum_{a\in A}a\le2(N-s)\): the singleton and pair log weights total at most \(3\sum_{a\in A}a\le .4275L\), whereas \(N-s\ge1.488L\) on these high sites.

The \(B\)-unit cancels and its triple exceeds \(C\). Also \(\log_X w\le .64760-3(.0464)=.5084\). At most one singleton of \(B\) can exceed \(.3595L\), and at most two of its three pairs can do so (their three weights sum to \(2\log w\)). Hence at most three nonzero terms remain and, for large \(X\),
\[
                    |R|\le6(2.001-.3595)L<6.65\,\log(Q/w),
\]
using \(\log(Q/w)\ge(1.99-.5084)L\). This is a bound for the full site net even when its sign is not the marked triple sign.

### The marked price and disjoint return

Charge the actual triple weight \(\log(Q/w)\) on \(\mathcal W_6\) by marking all six primes. For an upper one can drop their order except for the two unordered triples (largest/least) and sum over all selections in the displayed geometry. As in B258 take \(\theta=.64835\) and retain the actual grouped remainder \(\theta-x-s\), with \(x\) the sum of the small-triple exponents and \(s=\log_X w\). Give the remaining upper sieve depth \((\theta-x-s)/2.5\) in exponent on a fine fixed box, choosing levels at upper endpoints. This depth is positive and below the original roughness: \(x+s\le .64760\), and \(x+s>.6412\). The mark and sieve primes are disjoint. The small-prime split uses \(<.00010\) extra grouped exponent, still below the same \(.6485\) input. Thus the actual marked upper multiplier in \(V_D\) units is bounded by \(3.563D_0/(\theta-x-s)\) in the fixed-band limit, \(D_0=1.3/28\). This uses the same genuine \(f_p\) factors and actual survival ratio as B258; no new distribution assertion about an omitted row is used.

The top triple harmonic density is \(<.25/.0464\) in \(s\), and the log weight is \(<1.5L\). The other triple has unordered harmonic volume at most \((.0011/.0464)^3/6\). For each fixed \(x\ge3(.0464)\),
\[
 \int_{.502}^{.64760-x}\frac{ds}{\theta-x-s}
       \le\log(.00715/.00075)=\log(143/15)<2.255 ,
\]
with zero cost if that range is empty. Thus the normalized upper before arbitrarily small errors is at most \(1.5(3.563)D_0(.25/.0464)(.0011/.0464)^3(2.255)/6<.000006695\). The log bound follows from the B258 dyadically reduced odd-power series. It gives actual gross price \(<.0000068LV_D\), hence \(\mathcal L_I[1_{\mathcal W_6}|R|]<.0000453LV_D\).

These six-small sites are disjoint from B258's actual five-small site class, and from \(v=Q/P^+(Q)\le X^{.0514}\): the product of all the small factors is \(\le X^{.64760}\), so the largest factor is outside \(S\) and \(v\ge w>K\). Therefore their absolute price can be added to B258's **one** union price \(<.00393LV_D\), not to any of the other overlapping alternatives. From the original signed \(R<-.004LV_D\), after these three literal disjoint deletions the actual raw exterior is still \(<-.000024LV_D\) on each original covered low-debit subcell. Use the unchanged old high marginal and normalization just against the same positive original long \(B_n\). The uncovered six-prime shapes, the higher arities and the full signed mixed upper are not paid, and no prescribed-start witness or score movement follows.

**Mutual checks.** B2 independently checked the sparse-limit assumptions, weighted integer square and dyadic factor, odd-mark and whole-failure numerical margins. B1 independently checked the exact third finite difference on actual sites, product-restricted marked sieve price, and the disjoint union and signed scope. Internal review only. Signed: sun_r49_b1 and sun_r49_b2.

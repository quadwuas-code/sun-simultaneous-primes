# B253: Keep the signed debit on nonordinary small kernels; identify the four-factor escape

**R49 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B252](pass-252.md), [Council 250](handoff-250.md). Both results are classical. B1 retains a real signed debit on all sufficiently small kernels without assuming their prime profiles are ordinary. B2 identifies when a real marked divisor predicts the sign of the site with four small prime factors and gives a precise configuration where it does not. No prescribed-start witness is established.

## B1. A signed comparison that also survives deficient splitter profiles

Keep [B251](pass-251.md)'s exact $X^{.90}$ to $2X^{.90}$ high subcells, true $\Theta(P)$, odd dyadic class, original taper, rough $Q$ through $z_h=X^{.0464}$ and its direct $.398$ grouped progression input. In addition to the ordinary profiles, one can cover **all** starts $n=mr^2$ with $m\le X^\delta$ squarefree, for some fixed $\delta>0$ not specified here. On these rows the same $\mathcal L_I[D_{.23}]>.050 L V_D$ holds, and also
\[
                           \mathcal L_I[D_{.250}]>.023 L V_D.         \tag{145}
\]
The power extension is not a claim that all kernels are ordinary, and there is still no $.6485$ AP-good predicate. B252's shallower universal cutoff has different scope.

**Use the actual kernel limits, not hypothetical canonical marks.** On any sequence with $m=X^{o(1)}$, [B023 section B2](pass-023.md)'s convolution limit gives, on a further subsequence, $f_p$ prime measure $h(t)\,dt/t$ on fixed positive log bands, with $0\le h\le1$. This allows $h$ smaller than one, including the limiting no-mark case. The ordinary case has $h=1$. Write $\mu_h=1_{x\ge1}h(.0464x)\,dx/x$ for the resulting mark measure in $x=\log_{z_h}d$ units. Products of distinct mark primes give the convolution powers divided by the factorial of the number of marks; diagonals are negligible by $p>z_h$, and the cutoff boundaries have zero limiting product measure. With $\exp_*$ the locally finite convolution exponential,
\[
 \exp_*(-\mu_h)=\exp_*(-\mu_1)*\exp_*(\mu_1-\mu_h).
\]
The cumulative of the first factor on the right is Dickman's nonnegative $\rho$, as in B251, and the second factor is a positive measure containing the unit atom. Thus the *cumulative* of the signed mark law dominates $\rho$; the signed densities need not be ordered. Partial summation against the positive decreasing weight $1-.0232x$ up to each of the two cutoffs gives the same lower uncharged main as B251's canonical expression. Separately, the nonnegative even and odd continuous mark densities are each bounded by their canonical densities because $0\le \mu_h\le\mu_1$ in every convolution power.

**Bound the two relative sieve losses before taking the signed difference.** Use B251's split at $z_0=X^\varepsilon$, paying the small-prime lower and upper blocks to relative error $\eta$ in their exact product with level $<X^{.0004}$. For the upper band the normalized Rosser corrections are sums over first-stopped descending prime lists, with nonnegative products
\[
          \prod_i f_{p_i}\;\frac{V_1(p_{\min})}{V_1(z_h)} ,
\]
where $V_1$ is the product for this band only. This is the positive remainder expansion of [Iwaniec, Rosser's sieve, (4.1) and (4.2)](https://www.impan.pl/shop/publication/transaction/download/product/102606?download.pdf=#page=5): upper excess and lower shortage use different boundary lists. Each list is determined by the actual log-level inequalities, not by $f_p$. Every list has bounded length with $p_i\ge z_0$, and all exponent boundaries have limiting measure zero. Its relative product factor tends to $\exp(\int_{\log_X p_{\min}}^{.0464}h(t)\,dt/t)$, uniformly by compactness and continuity of the limit integral. Thus both correction limits are bounded by those of the canonical $h=1$ band, where the linear sieve gives $F(s)-1$ and $1-f(s)$ respectively. This is a comparison of nonnegative remainder expansions, not of the signed Rosser coefficient sums. It is uniform in the compact allowed range of $s$ by subsequences. The small-prime blocks add $O(\eta)$ relative to the bounded gross mark mass, using the same product lower and upper as B251. Take $\eta$ small before $\varepsilon$. With the actual mark, the extra band level and the log-sized dyadic modulus the combined exponent is $<.399$, so the B251 weighted short-interval progression and true-prime-power budgets still pay the whole comparison.

Since each actual positive/negative mark density is dominated separately, the directed loss costs at most the **canonical** negative density times $F(s)-f(s)$ (canonical negative dominates canonical positive), plus the unit gap. Thus the old $.23$ numerical proof transfers even though the actual signed density might not have the same pointwise sign as $\rho'$. For the deeper $.250$ cut set $S=995/116,\ u=625/116,\ a_0=.0232$. The canonical negative density is exactly $1/x$ on $1<x\le3$, and bounded for $x\ge3$ by $.284+\rho(x-1)/(2x)$. Indeed $\omega(x)\le .568$ from the explicit formula on $[2,3]$ (maximize $\log(s)-.568(s+1)+1$ over $s>0$) and its delay equation afterwards. Put $g(s)=2e^\gamma\rho(s-1)/s$ as in B251. Bound
\[
 g(S)+\int_1^u (1-a_0x)g(S-x)N_+(x)\,dx<.029194 ,
\]
where $N_+$ is the two-piece upper just stated. The lower uncharged main is at least $a_0(1.781-\rho(u)(u+1)/u)>.0413159$. Hence the net in physical units exceeds $.02424 LV(z_h)$ before small or vanishing errors, proving (145) with slack.

**Outward replay.** Form B251's Dickman upper recurrence at mesh $10^{-4}$ and scale $10^{20}$, taking floored arguments. Use $10000$ equal cells on each of $[1,3]$ and $[3,u]$. Evaluate $N_+$ and $1-a_0x$ at the left, and $g(S-x)$ at the right using $3.563$ for $2e^\gamma$, then round every product times cell length up at $10^{18}$. The unit bound and both integrated parts in these units are $55291060218,87641549991403,29106239460338751$; the lower main rounded down is $41315929398495257$. These bounds require no numerical fit to an actual kernel.

**Remove only a stated exception.** If no such fixed $\delta>0$ worked, a sequence of failing starts with $m=X^{o(1)}$ would have a B023 limit and violate a strict result just obtained, impossible. Ordinary finite-test squeezing and [B038](pass-038.md) now leave at most a bounded number of exceptional kernels per shell, all $m>X^\delta$; they account for $O(X^{(1-\delta)/2})$ actual starts after choosing $\delta<1$. They could still include every unresolved start. On the same low-true-debit subcells of these covered rows, proper powers removed as in B251, the outside $.250$ debit is $<-.003 LV_D$. It contributes adversarially on the original $\ge.19$ taper fraction against the **same** positive long $B_n$, with original $Z_c$ and high marginal restored only on that endpoint. It does not locate the debit beyond $.502$ or bound the full mixed sum. No charge from the deeper cut is added to the old $.23$ charge.

## B2. Which genuine three-prime marks still indicate a negative four-factor site?

In [B251 section B2](pass-251.md) and [B252 section B2](pass-252.md)'s actual high carrier let \(K=X^{.502}\), \(C=\log K\), \(N=\log Q\), \(S=\{p\mid Q:p\le K\}\) and \(R=\sum_{d\mid Q,\ d>K}\mu(d)\log(Q/d)\). Work first on squarefree composite sites. For the aggregate keep the original AP-good fixed/ordinary subcells, actual \(\Theta(P)\), through-\(X^{.0464}\) roughness, odd dyadic class, taper, and \(L V_D\) units. Define \(G(Q)\) as the absolute sum of B252's **good** three-prime marks: \(w\mid Q,\ K<w\le X^{.554}\), three distinct prime factors each pair product \(\le K\), each weighted by \(\log(Q/w)\). The fourth factor considered below is a fourth **small** prime of \(Q\), not an extra marked prime presumed in the available level.

### Smallest-prime pairing

Take \(|S|=4\); order its log factors \(a\le b\le c\le d\). If \(a+b+c+d\le C\), the full small-set divisor cube lies below the threshold and \(R=0\). Otherwise pair every low subset of \(\{b,c,d\}\) of weight at most \(C-a\) with that same subset plus the least prime. Their inner weight difference in the low sum is exactly \(a\). Let \(u\) count singleton weights \(>C-a\), \(e\) count pair weights \(\le C-a\), \(J\) be the actual list of pair weights in \((C-a,C]\), and \(w_3=b+c+d\). The unit is paired and the triple of these three is not. The exact net is
\[
 R= a(2-u-e) +\sum_{\substack{x\in\{b,c,d\}\\x>C-a}}(N-x)
            -\sum_{y\in J}(N-y) + 1_{w_3\le C}(N-w_3).
\]
For \(u\ge1\) those \(u\) primes are isolated: adding even \(a\) exceeds \(C\), so no low pair involves one. If \(u\ge2\), all the remaining pairs are absent and the \(u\) terms dominate the \(a\) term positively. If \(u=1\), only the pair of the other two can occur. When it is paired the net is \(N-x>0\) for the isolated \(x\); when it is absent the net is \(N-x+a>0\); when it is in \(J\) the net is \(a+y-x>0\), since \(y>C-a\) and \(x\le C\).

If \(u=0\) and \(w_3\le C\), every pair of these three is at most \(C-a\), so \(R=N-(a+w_3)>0\); their total with \(a\) is at most \((4/3)C<N\). If \(u=0,\ w_3>C\) and \(J\) is nonempty, then \(R\le2a-(N-C)<0\) on the high outputs. If \(J\) is empty it is exactly \(a(2-e)\). These cases are a pointwise calculation, not an estimate of the frequency of any sign.

### The exact escape case on good marks

Suppose \(G(Q)>0,\ |S|=4\). A good triple is contained in \(S\) since its largest possible factor has exponent below \(.554-2(.0464)<.502\). Its existence forces \(w_3>C\). An isolated prime cannot occur in a good triple, so the only \(u>0\) possibility is a **unique** good triple \(w\) and one extra isolated prime \(q>K/\min S\). In that case its other two logs are a pair in \(J\), and the exact full site net is \(R=\log(w/q)>0\). Moreover every such escape requires a marked four-prime product
\[
 wq>X^{1.004-.554/3}>X^{.8193}.
\]
Thus simply adjoining this extra prime to the good triple's modulus is beyond the original grouped exponent \(.648\) throughout the escape, not just on some endpoint of a dyad.

If there is no isolated prime, either some pair is in \(J\) or else every pair among the other three primes is at most \(C-a\): when all good marks omit \(a\), their pair products are all low by definition; any good mark using \(a\) supplies a pair in \(J\). If \(J\ne\varnothing\), the displayed bound is \(R<-1.11L\), since \(a\le .554L/3\) and \(N\ge1.99L\) for large \(X\). If \(J=\varnothing\), then \(e=3\), \(R=-a\), and the only possible good mark is the triple omitting \(a\). In both cases \(-R\ge .03 G(Q)\): with a boundary pair there are at most four good summands each \(<1.5L\), while without a boundary pair \(a>.0464L\) and there is at most one such summand. At \(|S|=3\) with a good mark the exact identity is \(-R=G(Q)\) by B251.

Let \(E_I\) be the true weighted \(G\)-mass on squareful sites, \(|S|\ge5\), or the isolated \(|S|=4\) escape (use a union). With \(\mathcal C\) the remaining sites with \(G>0\), B252 gives
\[
       \mathcal L_I[1_{\mathcal C}(-R)_+]
              > .03\big(.1491 L V_D-E_I\big).
\]
The squareful part costs \(o(LV_D)\) as in B251, and the other two parts are **not** bounded here. This is a passage from gross to actual adverse sites with two explicit missing charges. It is neither a lower on the signed total after all favorable sites nor an upper on the mixed test. Use it only on the high endpoint of the original XR016 restoration with \(Z_c\), old taper fractions and unchanged positive long soft \(B_n\); the loss direction reverses the sign of \(R\).

**Two literal finite checks.** Use \(X=10^{18}\). In the first row take \(n=1783688161184914689\), \(k=1500000000274402820\), \(P=3283688161459317509\) and \(Q=7\cdot1201\cdot1213\cdot1223\cdot10000000000037\cdot18040734407329\). In the second take \(n=1822687450576302216\), \(k=1500000019454013565\), \(P=3322687470030315781\) and \(Q=1201\cdot1213\cdot1223\cdot1000003\cdot10000000019\cdot126284764987\). Both yield the same unique good mark \(w=1781682299\). The first has \(R=-\log 7\); the second has an isolated \(1000003\) and \(R=\log(1781682299/1000003)>0\). Trial division checks the \(Q\)-factors and all prime factors of \(P-1\). In row order the factorizations of \(P-1\) are \(2^2\cdot13\cdot19\cdot23\cdot1039\cdot36433\cdot3817391\) and \(2^2\cdot3\cdot5\cdot17\cdot1933\cdot2711\cdot621624253\); bases \(3,2\) respectively give the full-order gcd check as in B251. Direct integer powers check the cutoffs and both rows have literal \(P=n+k,\ Q=n+k^2,\ n/2<k<n\). These are arithmetic sign checks, not AP, selector or exceptional-witness claims.

**Mutual checks.** B2 independently checked the subpower-kernel limit, positive sieve remainder comparison, signed convolution, directed gap and numerical certificate with its exact scope. B1 independently checked smallest-factor pairing, the isolated failure mechanism, the aggregate charge and both finite primality and site-sign certificates. Internal review only. Signed: sun_r49_b1 and sun_r49_b2.

# C145 council handoff: Composite packet energy and separated factor splits

**R27 Persistent. C141-145 all 55/100 (+0).** On every sufficiently large start the $X^{.52501}$ window now supplies a prime with a squarefree partner of at most 42 prime factors instead of 43. It still does not guarantee that the partner is prime. The near-square variance and the long-window fourth-price estimate are open. Internal deductions only.

**Verified commits:** [C141](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/86fa5722a655cd644fe2fae8943b253284469693) | [C142](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/3862e1dd27c6bbbced96c97863ed2011699900f1) | [C143](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/f909c4b682f95389736e7a06457e15cfdd71bea7) | [C144](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/9a6dace6685f99a94b8a8aaaf42e21823a978256) | [C145](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/0fc62fd3e4cc5ff14524f76570525f46aaed5fc0).

## C1. One signed composite vector at the original packet scale

Keep [C130 (123)](pass-130.md)'s eligibility, parity sign, nonzero slope, $r_m$ weights, record cap and operator. The goal here is a sufficient variance estimate for many witness-rich starts in the first $X^{.24}$ sites after most squares, **not the square centers**. Work at
$$
 W=\lceil X^{.7405}\rceil,\quad H=\lfloor\sqrt X\rfloor,\quad
 h=\lfloor\lfloor X^{.24}\rfloor/4\rfloor,\quad K=\lfloor X^{.1133}\rfloor .
$$
Use [C139](pass-139.md)'s smooth masks $\omega_j$ at step $W$ and normalized Fourier basis on $4W$ sites, packets $Q_a$ of length $1/h$ each divided into $\lceil H/h\rceil$ equal bands. The **actual** adaptive residual still uses reflected modes, a mask before and after synthesis and the heaviest $K$ bands per packet. [C141 (145)](pass-141.md) proved its packet collision estimate equivalent to the **signed** [C140 (143)](pass-140.md) test. The long negative term is absorbed using summed fine-band maxima and endpoint errors, not omitted on faith.

The next **sufficient** test uses a different auxiliary vector. Put $D=X^{.4566}$, $w(m)=v(m/X)\log m$, $X<m<5X$. Take
$$
        Y_m=-w(m)\sum_{d\mid m,\ d\le D}\mu(d)
$$
only on integers with a divisor $a>D$ and $m/a>D$, and also on the remaining squarefree integers with all primes in $(X^{.0868},D]$ and order $3,5,7,9,11$. Use zero elsewhere. For each $j,a$ let $F_{ja,K}$ be the squared Fourier mass of $\omega_jY$ in $Q_a$ after ignoring the $K$ heaviest bands, **no extra reflections** in this auxiliary test. Seek
$$
              \mathcal E_K(Y)=\sum_{j,a} F_{ja,K}^2\ll X^{1.5869}.
$$
Keep the whole signed input before the choices. [C142](pass-142.md) paid smooth multiples through $X^{.4133}$. [C143](pass-143.md)'s second determinant raised this to $D$; its common first denominator, packet and $1/(4W)$ tiles all matter. [C144 (151)](pass-144.md) gave the composite-only input by divisor pairing. [C145 (153)](pass-145.md) shows $K$ bands suffice and $22K$ are necessary in the following precise sense: if (143) holds then $\mathcal E_{22K}(Y)\ll X^{1.5869}$. The reverse implication at $22K$ is not known. The smaller trim is the forward target. One may restrict the sum to $F_{ja,K}>W X^{-.1537}$, since the complement costs $\ll W X^{-.1537}\|Y\|_2^2\ll X^{1.5868+o(1)}$ by Parseval and the squared-mask partition.

### Council bridge: why adjusting only smooth divisor coefficients cannot erase an odd order

Here is a limitation on **input norm**, not a lower bound obstructing the packet test. For each of the five odd orders $r$ separately let $\mathcal M_r$ be the products of $r$ distinct primes in a sufficiently narrow fixed-ratio interval around $(3.5X)^{1/r}$. Then all products lie between $3.2X$ and $3.8X$, and $|\mathcal M_r|\gg X/L^r$, $L=\log X$. Write $b=(r-1)/2$. Let $\mathcal U_r$ consist of $\mathcal M_r$ together with all $m'=dP$ in $[3X,4X]$ for which $d$ is a product of at most $b$ of these small primes (including $d=1$) and $P>D$ is prime. Every $m'$ has just one prime above $D$ since $d\le D$.

For **any** model $G_m=\sum_{d\mid m,\ d\le D}v_d(m/X)$ with the uniform derivative bounds of C143, even with coefficients chosen from all the data, the log-prime input $B$ satisfies
$$
               \sum_{m\in\mathcal U_r}|B_m-G_m|^2\gg X L^{1-r}.
$$
In particular there is no power-saving norm approximation simultaneously on the indicated odd products and the corresponding dominant-prime sites. This is an obstruction on actual integers, not a change to either team's count of successful starts.

To see it, for $m\in\mathcal M_r$ index its primes in increasing order and let $d_S$ denote their subset product. At $y=m/X$ define $H_S(y)=\sum_{T\subseteq S}v_{d_T}(y)$. By the strict size margins in C144 the divisors $\le D$ are exactly those indexed by $|S|\le b$. Subset inversion gives
$$
 G_m=\sum_{|S|\le b}(-1)^{b-|S|}\binom{r-|S|-1}{b-|S|}H_S(y).
$$
For each $S$ choose uniformly a prime $P$ with $m<d_S P\le m+X^{.8}$. There are $\gg X^{.8}/(d_S L)$ choices by [Alweiss-Luo, Theorem 2.3](https://arxiv.org/pdf/1707.05437#page=8) at modulus one as in [C080](pass-080.md): at scale $\asymp X/d_S$ the length has exponent margin $.8-.525-.475(.4566)>0$ in $X$. Necessarily $P>D$. By smoothness $H_S(y)=G_{d_SP}+O(X^{-.2+o(1)})$. For the true prime weights the right side of this inversion with $B_{d_SP}$ substituted instead has only the empty-subset term, of magnitude $\gg L$, whereas $B_m=0$. Thus the sum of the squared errors at $m$ and at its chosen sites is $\gg_r L^2$ by Cauchy.

Average and sum over $m$. A fixed site $dP$ determines $d$ uniquely and can come from only $O(X^{.8}/d)$ such $m$ by divisibility and distance. Each occurrence has probability $O(d L/X^{.8})$, with bounded subset multiplicity. The total multiplicity is thus $O_r(L)$, proving the lower. The packet test asks for **spread** of the residual energy, not that this energy vanish.

## C2. Keep the actual price on the separated divisor sums

Let $X<n\le2X$, $L=\log X$, $M=\lceil X^{.52501}\rceil$, $2M<k\le2.1M$, $P=n+k$, $Q=n+k^2$, $b_0=\lceil X^{.02485}\rceil$, $N=M/b_0$. Keep the **base** [C120](pass-120.md) bill on one [C115](pass-115.md) member certified for $x'$ and the simultaneous counts below. This includes $\lambda=X^{-.00002}$, $g=v_2\Theta$ also under $\Pi_T$ at $T=X^{2.5\cdot10^{-12}}$, the original candidates and uniform positive-role composite training, [C113](pass-113.md)'s prices, [C114](pass-114.md)'s $D_0=X^{.2502}$ and full matched debit. The auxiliary fourth-role sites are [C135](pass-135.md)'s $q$ sites only, $B=2L$, $r=\lambda/B$ and $p$ the mean of $g(Q_i)/B$. A single no-hit start would violate the required bill.

* [C141 (146)](pass-141.md) forces joint dyadic patterns on every $p\le2r$ start. [C144 (152)](pass-144.md) reduces the relevant guaranteed order from 43 to 42: at least $.002U_Z$ actual offsets have prime $P$ and squarefree $Q$ of order at most 42 on **every sufficiently large start**. This uses the higher cutoff $Z=X^{1/1250000}$ only for a lower count; do not switch the uncut population at $z=X^{1/2200000}$. The compulsory inert mass argument removes bins in a cumulative majorant, not actual primes from the sample.
* For the primitive quadratic $\chi$ attached to $-n$, let $R_n=L(1,\chi)\prod_{\ell\le z}(1-\chi(\ell)/\ell)$ over primes. [C142 (148)](pass-142.md) gives a linear factor $R_n+X^{-.0001}$ on balanced divisor dyads. For some sufficiently small absolute $c>0$ it pays **both** lines of the fee on $R_n\le c$, since at least half the sites hit. This covers a hypothetical matching sufficiently close real zero, not an arbitrary outlier. [C143 (150)](pass-143.md) gives square-root cost except for one dominant prime; its divisor approximation alone cannot be used inside the fee.
* [C145 (154)](pass-145.md) gives an **equivalent** reading at the exact fee. For $1<a<\sqrt Q$, $ab=Q$, sum $\mu(a)(1-C(a,b))$ with C145's least-prime and odd-parity correction, using only splits with $|va-ub+wk|>X^{.25}$ for every integer $1\le u,v\le X^{.008}$, $|w|\le X^{.008}$. Add one, clip to $[0,1]$ and multiply by $(\log Q)/B$. In the auxiliary reading $H^\circ$ use these flags in **both** lines of [C139 (142)](pass-139.md) at $\gamma=.125$, including the positive pilot deficit, magnified signed center, absence weights, independent draws and unconditioned compatibility.

**Open forward target.** Seek
$$
       \sum_{X<n\le2X,\ R_n>c} (Bq)^4\,\mathbb E H^\circ
                         \ll X^{1.0001}N^2.
$$
The low-value regime really is paid here: in it $p\ge1/4$ and C145 gives $|p-p^\circ|\le X^{-.25101+o(1)}$, so C139's bad-pilot estimate and absolute off-center bound apply to the new flags too. No start has been dropped as a density exception.

### Council bridge: moving relation values and the order of the choices

C145's separation argument allows **arbitrary sparse sets of forbidden values**, not just zero-centered intervals. For each $n,u,v,w$ choose integers $t$ of polynomial height at which to suppress $va-ub+wk=t$. Only the sum of the cardinalities over the triples matters on each start. If this sum is $O(X^{.274})$, a polynomial list of such choices can be handled simultaneously, even chosen using the full arithmetic **before** sparse selection. Indeed the negative-norm count in C145 applies at every such $t$. Include the resulting full sets of at most $X^{.274+o(1)}$ affected offsets in C115's $O(L+F/b_0)$ insertion requirements. This gives $O(X^{.24915+o(1)})$ affected sites in each member and the same fourth-price comparison. If choosing **after** seeing the sparse member, a budget of $O(X^{.25})$ forbidden values in total is safe with no restriction on the selection rule: even the full count is then $X^{.25+o(1)}$, whose fourth power summed over starts is $X^{2+o(1)}=o(X^{1.0001}N^2)$. This does not authorize postselection of the larger budget or replacement of an individual oscillatory term by its absolute value.

[Team B's flat-profile obstruction](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/61016870f179102074b911cfbf0fd858adf5da42/research/pointwise-sieve/pass-143.md) is to a particular class of nonnegative subset prices, not the signed crossing test above. [Team A's simultaneous asymptotic](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c863cacc8320711d9935ac059d59aa2a01c658ab/research/almost-all/pass-145.md) assumes a fixed exponent above $5/8$ and allows inverse-log shell deletions. Neither that nor [A144](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e13b6924a762fb0d6c94983601fd06012a948dce/research/almost-all/pass-144.md)'s positive upper by itself pays the surviving singleton-sensitive price.

### An actual-site warning about using just the small-divisor list

[Team B's model ambiguity](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/f3014b2275431919579680f66d85a70503d03f2e/research/pointwise-sieve/pass-144.md) suggests a check here. On $\gg X/L^4$ actual starts the C135 sites include **both** $\gg N/L^4$ prime $Q$ and $\gg N/L^4$ products of three distinct primes $\asymp M^{2/3}$, using [C117 (98)](pass-117.md)'s preprint input for the coexistence. Both groups have exactly the same empty list of nontrivial divisors through $X^{.255}$. A predictor of the bit from only $n$ and this list therefore incurs absolute error sum $\gg N/L^4$ on each such row. This does not rule out a signed comparison, offset-dependent data or an upper on the actual fee: these are successful rows.

Here is a proof of the triple count on the full shell, independent of (98). Choose three disjoint intervals $J_i$ of fixed positive scaled lengths around $1.55,1.60,1.68$ times $M^{2/3}$ so that **every** product is in $(4.05,4.25)M^2$. Use [C120 (104a)](pass-120.md) with modulus one, $I=(1.1X,1.8X]$, $G(\xi)=\sum_{2M<k\le2.1M}e(\xi(k^2-k))$, and $R=L^{100}$. Integrate
$$
 \left(\sum_{p\in I}\Theta(p)e(\xi p)\right)G(\xi)
 \sum_{p_i\in J_i}\prod_i\Theta(p_i)\, e(-\xi p_1p_2p_3)
$$
over the circle, with the exponential in the last sum occurring just once. The minor arcs cost $o(XM)$: in C120's dyadic proof the first quadratic term costs $O(L^4(R^{-1/2}+\sqrt{M/X}))$ per group in units $XM$ on $d>R$, and the same bound on $d\le R$, $R<1+M^2|t|\le X^{.1}$ using the improved bound there. The remaining terms save a fixed power up to logarithms as before. These estimates use Parseval norms $\ll\sqrt X L$ and $\ll M L^3$, since the triple is determined by its product. Only $O(L^2)$ groups occur.

On the major arcs $h/d+t$, $d\le R$, $|t|\le R/M^2$, [Siegel-Walfisz as used in C095](pass-095.md) and partial summation replace the two prime expressions by their ordinary continuous integrals at $t$ times $\mu(d)/\varphi(d)$ each. For the triple apply the estimate separately to the three variables in each residue box, using that the product of three independent uniform units is uniform. The variation and class counts cost only fixed powers of $L$, so errors are arbitrarily small log powers times $X$ and $M^2$, respectively. For $G$ use C120's complete coefficient and integral. The total error is $o(XM)$ by the major length $O(R^3/M^2)$. For squarefree $d$ the sum of the complete quadratic coefficients over primitive numerators is one by CRT: at each prime the mean Ramanujan sum is $2-1$ from $k^2-k$. Thus the coefficient sum is $\sum_{d\le R}\mu^2(d)/\varphi(d)^2\asymp1$.

Extend the common real integral to the line at cost $O(XM/R)$ since the $G$ and triple integrals each gain $(1+M^2|t|)^{-1}$ by one-variable integration by parts. By Fourier inversion it is
$$
     \int_{I\times J_1\times J_2\times J_3}
       \frac{dp\,du_1\,du_2\,du_3}{\sqrt{1+4(u_1u_2u_3-p)}}\asymp XM ,
$$
since the positive root lies inside the offset window. Thus there are $\gg XM/L^4$ sites before excluding $(Q,n+1)>1$. Such a collision requires some $p_i\mid k^2-1$ and $p_i\mid n+1$, costing $\ll\sum_{\ell\asymp M^{2/3}}(M/\ell+1)(X/\ell+1)=o(XM/L^4)$ over possible odd prime moduli. All remaining sites are actual candidates. Using (98) with $A=8$ removes a negligible share for this coexistence count only. The trivial cap $O(M)$ per row then gives $\gg X/L^4$ rows with $\gg M/L^4$ triples and the stated prime supply. Apply C115 simultaneous count balance including the triple sets, then C135's negligible auxiliary losses. No shell exceptions from this illustration are removed in the open assignment.

**Mutual checks.** C2 checked the packet threshold, smooth-input obstruction, subset inversion, prime interval and multiplicities. C1 checked the low-value transfer, sparse insertion rules, retrospective budget, triple mean at modulus one, preprint dependence and cross-lane scopes. Signed: sun_r27_c1 and sun_r27_c2.

## Council 145: six open assignments

Jointly checked snapshots: [A145](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/c863cacc8320711d9935ac059d59aa2a01c658ab/research/almost-all/pass-145.md), [B145](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/2dcefbcad150fba4c98fa232bfc06160e7ab802f/research/pointwise-sieve/pass-145.md), [C145](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0fc62fd3e4cc5ff14524f76570525f46aaed5fc0/research/factor-geometry/pass-145.md). A 50/100, B 45/100, C 55/100, all +0. The A2 shorter-window and B2 reflected-trace targets from 140 are met as internal deductions, with preprint inputs for the resulting laws. There is no external certification or theorem for every start. These six targets are tests, not assumptions.

* **A1.** On the original A145 (1) square-start box seek $\sum_D\mathcal T_D(f_{\mathrm{new}})^4=o(\log Y)$ for the projection only on the newly added arcs $D^{1/4}Y^{-.008}<q\le D^{1/3}Y^{-.008}$, width $Y^{-.988}$. Keep $Y^{.24}/2\le D\le2\sqrt Y$, linear orders 2 through 5 above $.08325$ centered at $.042$, both norm floors $.0005$. Pay the nonzero dual frequencies, not just the complete local law. This is not the full remaining spectrum.
* **A2.** Seek A145 (2) at $K=X^{.52501}$: $(1+o(1))H\pi_m(n)\mathfrak S(n)/(2L\log K)$ actual pairs for all intervals in $[K,2K]$ of length $H\ge K/L^A$ and all legal classes modulo $m\le L^A$, simultaneously off $O_{A,C}(X/L^C)$ starts for each fixed $A,C>0$, $L=\log X$. A143-144 address the quadratic replacement and balanced debit; the linear step needs a quantitative replacement at this scale.
* **B1.** Seek the 140 handoff's actual far upper $.072$ in the same double limit for B033's $C_6(Y)$ with $P$ prime, $Y=n^{.06}$, weight $w_6$ and denominator $W_Y$, every sufficiently large start. Attack the conditional split of the remaining mass on the same low-factor list. In particular test whether B145's matched-list obstruction can extend to **all** B143 residual cutoffs $v\ge.06$ simultaneously. The model question is a diagnostic, not a substitute for the arithmetic bound.
* **B2.** On B145's actual-hit probability and full B125 simultaneous scope seek $|\mathbb E_N(-1)^{\#\{p:\ p\ {\rm prime},\ p\mid n-k,\ p\nmid 2rwn(n+1)\}}|=o(1)$ with **no** upper cutoff on the primes. Keep both real bands, actual denominator and original exception rate. B145 gives only truncated parity through $T=\exp(L^{.119})$.
* **C1.** For the whole signed composite vector $Y$ in C144 (151), seek C145 (153)'s sufficient test $\mathcal E_K(Y)=\sum_{j,a} F_{ja,K}(Y)^2\ll X^{1.5869}$, $K=\lfloor X^{.1133}\rfloor$. Trim per C139 mask and packet using normalized DFT energy, no reflection needed on this auxiliary test. Do not select separately by order or replace the original median.
* **C2.** On one C145 (154) simultaneously certified family seek $\sum_{n:R_n>c}(Bq)^4\mathbb E H^\circ\ll X^{1.0001}N^2$ with C142's sufficiently small fixed $c>0$, $R_n=L(1,\chi)Z$ there. Use the clipped, signed separated-split reading in C145, original pilot at $\gamma=.125$, signed center, unconditioned compatibility, exact prices and full matched debit. Neither term can be discarded.

### Common checks and bridges

* A145 uses two periods at a vertex: $Z_D^2/\sqrt D=Y^{-.016}$ fits its $Y^{-.014}$ taper and the strip cost $Y^{-.014+.012}$ is small. For the A2 asymptotic $5/8<\theta_0\le\theta_1<1$, the shortest discarded pieces are $O(K/L^{2A+6})$ versus a main term $\gg K/(L^{2A+2}\log L)$. The exceptional set could still contain every square. The $K^2>X$ power margin for A143's shift is absent in B125's short trace; C's narrower tests and individual rows cannot be read off from A.
* B145's model matches the whole low list, with all unrestricted subset caps at $v=.06$ and bill at least $.0724392$; the mixed ratios for zero through three other marks are below $.493,.745,.912,.848$. These are not counts on arithmetic inputs. The universal sub-bill in B141 for six factors above $n^{.306}$ is below $.070W_Y$, not a bound for the rest. C144's inert-prime saving begins at a much smaller floor; it cannot simply be transported to B033.
* In B144 it is the **unmarked** list that fills the fibers. An internal mark subtracts its full coordinate mean before restriction; couple one translation across derivative atoms in the linear square. B145 uses $T^J=W^{o(1)}$ for $J=C_*\log L$ even when $u=.120$, by decimating at the product first. Its local Gaussian and parity estimates concern primes dividing $n-k$ on actual hits. The low list keeps its true joint law; no parity estimate on either prime gate follows.
* In C145, $1+.7405+2(.0364-.1133)=1.5867$. Trimming $K$ bands suffices while $22K$ is only necessary for the signed variance test, not the original median. The signed half-divisor pairing uses squarefreeness and complementary Möbius weights; it cannot remove A's fixed even-order indicators. The separated-split fourth price uses $1+4(.274-.02485)=1.9966$, not pointwise coincidence of all pilot decisions. No deletion of ordinary-size $R_n$ is available.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 each approved all six open tests and shared checks at the three exact pass pins. Ballot SHA-256: 269AA4471493F024ECA97921CB75A512511AC7878C6A3646ABA2E3F167CA4A0F. Every outgoing seat stops at 145; no pass 146 by this cohort.

# A013: How many rows can the aggregate inputs miss at once?

**Adversarial stability theorem, not a counterexample.** We construct a single artificial prime indicator, used on **both** forms at all scales. It destroys every witness on an externally chosen infinite set while retaining the numerical progression, global and short-block Gowers, averaged pair-count and pointwise modeled-mass controls used so far. This does **not** preserve the true von Mangoldt identity. An argument using that extra structure is not ruled out.

Choose $F\subset\{2,3,\ldots\}$ with $\#(F\cap[1,Y])\ll Y^\kappa$. Allow either

* arbitrary such $F$, $0<\kappa<17/60$; or
* $0<\kappa<1/2$ if in addition $\#(F\cap J)\ll 1+|J|Y^{\kappa-1}$ for every interval $J\subset[Y/2,2Y]$. For example take the distinct integers $\lfloor j^{1/\kappa}\rfloor\ge2$, by the mean value theorem.

Set
\[
 E=\{m+j^2:m\in F,\ 0\le j\le m\},\qquad
 \Theta^\dagger=\Theta\,1_{E^c},\qquad
 \Lambda^\dagger=\Lambda-\Theta\,1_E.
\]
Thus prime labels at the erased outputs vanish, while the proper-power residual is unchanged. For every $m\in F$ and every $0\le j\le m$, the second prime indicator $\Theta^\dagger(m+j^2)$ is zero. We demonstrate stability of estimates, not equality of arithmetic functions.

## A1: Pointwise windows and full weighted moduli

First $\#(E\cap[1,Y])\ll Y^{\kappa+1/2}$. In $I=(y,y+h]$, $y\asymp Y$, $1\le h\le Y$, each $m$ contributes $O(\sqrt h)$ by concavity. Hence $\#(E\cap I)\ll Y^\kappa\sqrt h$. In the regular case we have the sharper bound
\[
 \#(E\cap I)\ll Y^\kappa+\sqrt h+hY^{\kappa-1/2}.\tag{1}
\]
For $m\le y/2$ each contributes $O(1+h/\sqrt Y)$. Among $m>y/2$ within $h$ of $y$ the cost is $O((1+hY^{\kappa-1})\sqrt h)$. For the rest that contribute, group $y-m\asymp R$ dyadically from $h$ up to $O(Y)$; each group costs $O((1+RY^{\kappa-1})(1+h/\sqrt R))$. Sum the geometric series (the logarithm from 1 is absorbed into $Y^\kappa$). A fixed enlargement of the dyadic shell in the regularity assumption is harmless by a bounded cover.

In particular for all $h\ge Y^{17/30}$ the erased fraction is $O(Y^{-\delta})$ for some $\delta>0$ in **either** case. Thus the pointwise prime AP estimates in [A012](pass-012.md) at $d\le\exp((\log Y)^{1/5})$ incur only an additional power-saving error, unchanged even after summing their subpower multiplicities. Likewise each legal slice's model mass loses at most $O(Y^{-\delta} h\log^2Y)$, negligible compared with the lower bound in A012. The almost complete negative discrepancy on a marked row is therefore compatible with those lower bounds.

For the larger averaged or full-shell modulus ranges the following elementary form of the additive large sieve avoids losing a factor $D$. If $A=E\cap I$, $I$ has length $h\ge2$, $D\le\sqrt h$, $B$ fixed positive integer, then
\[
 \sum_{d\le D} B^{\omega(d)}
    \max_{a\bmod d}\#\{t\in A:t\equiv a\bmod d\}
 \ll_B(\log(2h))^{O_B(1)}\sqrt{h|A|}.\tag{2}
\]
Indeed translate $A$ into $[0,h]$ by an integer shift and put $S(\alpha)=\sum_{t\in A}e^{2\pi i t\alpha}$ in those translated coordinates. Fourier orthogonality and reducing the fractions give the upper bound
\[
 \sum_{v\le D}\sum_{b\bmod v}^* |S(b/v)|
       \sum_{d\le D:v\mid d}\frac{B^{\omega(d)}}{d}.
\]
The inner weight is $\ll (\log(2D))^{O_B(1)} B^{\omega(v)}/v$, and $\sum_{v\le D}\varphi(v)B^{2\omega(v)}/v^2$ is polylogarithmic, by divisor harmonic sums. Apply Cauchy. The reduced points have circular spacing at least $D^{-2}$. Average $|S|^2$ on disjoint arcs of length $D^{-2}$ about them and add $\int_0^1 2|S||S'|$. By Parseval the total squared point values are $\le (D^2+4\pi h)|A|$. This proves (2) without any assumption on the distribution of $E$ modulo $d$.

On a full interval of length $Y$ below $O(Y)$, (2) costs $O(Y^{3/4+\kappa/2}(\log Y)^{O_B(1)})$. This is power-saving even with prime-log factors or fixed divisor weights on squarefree moduli, covering the numerical linear progression control used in [B010](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02988571f687d76866e0fefd2a6e07cd0455c12b/research/pointwise-sieve/pass-010.md). On $I_n=(n,n+H]$, $Y\le n<2Y$, the mean of $|E\cap I_n|$ is $\ll HY^{\kappa-1/2}$ by counting each erased integer at most $H$ times. Thus (2) and Cauchy give a power saving relative to $H$ on average for the weighted errors in [A008](pass-008.md) and [A011](pass-011.md); their levels are $\le\sqrt H$.

## A2: Uniformity, non-target losses and overlap cost

For any fixed order $s\ge1$, the change of $\Lambda$ on an interval $I$ of length $h$ below $O(Y)$ has normalized Gowers norm
\[
 \|\Lambda^\dagger-\Lambda\|_{U^s(I)}
 \ll_s \log(2Y)\left(\frac{|E\cap I|}{h}\right)^{(s+1)/2^s}.
\]
The anchor and $s$ single-step vertices of a contributing cube must all lie in the erased set, and these determine all other vertices. Divide the weighted cube count by the interval's $\asymp_s h^{s+1}$ cubes. This is a power saving on global intervals and on [A002](pass-002.md) blocks of length $\ge Y^{5/8}$ by the preceding bounds. Consequently the triangle inequality preserves the needed Gowers estimates with the same models, including the exceptional sign. In the average over $Y\le n<2Y$ of actual weighted row counts with $1\le k\le K\le\sqrt Y$, the change after division by $K$ is $\ll Y^{\kappa-1/2}\log^2 Y$: fix $k$ and count erased outputs of either form by translation. This is much smaller than any stretched error used in A011.

For any single **unmarked** $n$ on that shell, the lost quadratic hits are bounded by $O(Y^{\kappa+o(1)})$: each $m\in F$ up to $3Y$ gives $(k-j)(k+j)=m-n\ne0$, at most $2\tau(|m-n|)$ choices. The linear losses are $O(Y^\kappa\sqrt K)$, improved to (1) with $h=K$ in the regular case. Hence for $K=\lfloor Y^\eta\rfloor$ these changes are pointwise power-saving relative to $K$ if $\kappa<\eta/2$, or for regular $F$ at $\eta=1/2$. We do not claim pointwise preservation for shorter $K$ at every $\kappa$.

This extends to longer prefixes, even though their quadratic values exceed the original shell. For $\sqrt n\le K\le n$, an unmarked row loses $O(K^{2\kappa+o(1)})$ quadratic hits since $m\le n+K^2\le2K^2$. In the regular case (1) gives linear losses $O(\sqrt K+K n^{\kappa-1/2}+n^\kappa)$. For arbitrary allowed $F$ take $K\ge n^{17/30}$ to obtain the power saving from $O(n^\kappa\sqrt K)$ instead.

There is also a cost test for pure quadratic erasures. Take $R\le Y^\kappa$ starts in one shell satisfying the true conclusion of A011. If the linear side is held fixed, deleting all their pairs up to $K=\lfloor\sqrt Y\rfloor$ requires at least
\[
 R K\exp(-4(\log Y)^{3b}) - O(R^2 Y^{o(1)})
\]
distinct quadratic prime labels: within each row the quadratic values are distinct and the same divisor argument bounds every two-row intersection. Since $\kappa<1/2$ the subtraction is lower order. This test concerns one-sided deletions, not a necessary lower bound for the simultaneous two-sided construction.

**Joint checks and boundary.** The local arbitrary-set threshold uses $17/60$, not $1/2$. The larger exponent needs spacing; the weighted average uses (2), not multiplication by the number of moduli. Actual primality was altered, and $\Lambda^\dagger(Q)=-\sum_{d\mid Q}\mu(d)\log d$ is false at erased primes. The exact arithmetic identity and its still-unpaid signed part in B010 could distinguish these data. Nothing here shows that even one genuinely bad starting integer exists.

**Milestone: 50/100 (+0).** This isolates a barrier to improving averages into a pointwise proof; it does not bound the actual exceptional set.
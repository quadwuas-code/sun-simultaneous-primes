# C054: A complete short switch in a conditional regime, and real deficient inputs

**55/100 (+0)**. Improved genuine divisibility on parts of the $.69$ shape. The P2 conclusions below require an unusually close real zero. There is no claim that such a zero occurs and no proof of simultaneous primality. The changes to the methods of [GMMP](https://arxiv.org/pdf/2610.41356v1) are internal deductions, not their stated theorems.

## C1. Stronger levels on the individual short-prime cells

On [C052](pass-052.md)'s $.69$ shape, outside the same stretched-size exceptional set, $A_w=1$ and $t=Y^{\beta-1}\ge .97$ already give $P_2(.20)>.007W_A$. This includes $w\mid n$ but does not require it. Indeed $A_w=1$ means $\chi_w(x^2+n)=1$ for every admissible $x$. An odd $\ell\mid w$ with $\ell\nmid n$ would have nonpositive local average $-1/(\ell-r_\ell)$ by [C040](pass-040.md), of magnitude one only when $\ell=3$, $n\equiv-1\bmod3$. Hence any $q$ meeting $w$ has $g_n(q)=0$ (even $q$ automatic); through each available level the C052 discrepancy vanishes to its stated precision. Example: $w=4d$ with $d$ odd dividing $n$, $n\equiv1\bmod4$, gives $A_w=1$ although $w\nmid n$.

Partition $\log_Y q_1$ into 25 half-open cells $[a,b)$, $a=i/100$, $b=(i+1)/100$ for $i=20,\ldots,44$, and one final cell from $.45$ to the moving top ($.62+o(1)$). Intersect all cells with the actual shape. On the last cell retain $\delta=.0094$ via C050–052. Else use
$$
 \delta=\min(a,.5-b)/5-.0004 ;
$$
the genuine oriented level $Y^\delta$ reaches $Y^{.0476}$ on both central cells around $.25$. **These strip estimates are unconditional with the corresponding C052 Page correction**, not dependent on the displayed case.

In [C049](pass-049.md)'s direct Type II take $R_0=X^\rho$, $\rho=2\delta+.0001$; width $U/X^{2\delta+.0002}$, conductor cutoff $X^\sigma N$, $\sigma=2\delta+.0003$, $\epsilon=.00001$, $q\le X^\lambda$, $\lambda=\delta/2+.00001$. Then $\mathcal L=qR_0\le X^{a/2-.00089}$ is power-smaller than the short prime scale $N\gg X^{a/2}$, with $N\ll X^{b/2}$; width $\gg H$. The first diagonal, mixed and model-model norms of C049 still apply ($\mathcal L^2\ll H$, $R_0^{1/2}\ll N$). The [C047](pass-047.md) large conductor test has $N^2/H\ll X^{b-.5}\ll X^{-\rho}$. The two dual exponents $2\epsilon+2\lambda+2\sigma+b-.5$ and $2\epsilon+2\lambda+\sigma+b-.5$ are respectively below $0$ and $-\rho$, each with at least $.0013$ spare, implying also the two integration-by-parts tests. Thus $R_0^{-1/4}$ absorbs $Y^\delta$. In C049 arithmetic $v\le\mathcal L\ll Y^{a-.0017}$, so after its $v^{-1/2+o(1)}$ weighting the second term $(v/Y^a)^{1/2}$ saves a power. The C051 prefix length is $\le Y^{.391}$ as $2\rho\le.1906$. Hence C052 applies at each new level.

On each cell sieve $p$ with cutoff and radius $Y^{\delta/2}$. Its true debit in $W_A$ units in the indicated $A_w=1$ case is $\le .16 M_{\rm cell}(1-t^2)/(.56145\delta)+o(1)$ by the same normalizer. The sum of $.16 M_{\rm cell}/(.56145\delta)$ is $<2.420$: use 1000 equal subcells $[l,r]$ per cell (final endpoint $.62$), adding $(r-l)\log((2-l-.69)/.69)/[l(2-r)]$ for $M_{\rm cell}$, obtaining $2.41973030$ to rounding. Thus
$$
 P_2(.20)\ge(.15810-2.420\cdot.0591-o(1))W_A/2>.007W_A .
$$

## C2. Actual abundance on multiples, and a conditional intersection with short-offset failures

Take integer $Y$, $L=\log Y$, and [C052](pass-052.md)'s possible primitive Page character of conductor $w$, zero $\beta$, $t=Y^{\beta-1}$. These are implications **if such a character occurs**, not assertions of its existence. Put $\mathcal N=\{Y<n\le 2Y:w\mid n\}$. For $w\le\exp(L^{.30})$:

* If $t\ge .99$, outside $O(Y\exp(-L^{.33}))$ inputs of $\mathcal N$, the actual count $P_2(.20)$ is $>.01809W_A$.
* If $1-t\le L^{-4}$, all but $o(|\mathcal N|)$ inputs of $\mathcal N$ have $>.018 W_A$ such rows with **exactly two** prime factors of $Q$.
* Let $b$ be [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/df6b439f9e0c2bf96434e118c069a9c195538072/research/almost-all/pass-011.md)'s small exponent (its choice $6b<.05$ gives $3b<.30$). Under the still stronger condition $1-t\le\exp(-5L^{3b})$, all but $o(|\mathcal N|)$ inputs in $\mathcal N$ are **in** A011's actual deficient set $E_A$ and have this high-half semiprime abundance. Use the common domain, dropping the right endpoint if needed.

**Paying a complete short switch.** For $w\mid n$ every allowable $x^2+n$ modulo $w$ is a unit square, hence $A_w=1$. All indices $q$ sharing a prime with $w$ are ineligible. C052 on the original $.69$ switch therefore pays the entire signed error through $Y^{.0094}$ to arbitrary log precision and gives
$$
 T_1=J(n)(H_1-H_\beta)+O_A(Y/L^A)
 \le \big(.20205(1-t^2)+o(1)\big)X'J(n).
$$
Indeed $Q\asymp Y^2$ on the scalar region so $Q^{\beta-1}=t^2+o(1)$ uniformly, and C052's integral calculation gives $H_1\le .20205 X'$ eventually.

Use [C035](pass-035.md)'s actual moving square with **both** radius and cutoff $R=Y^{.0047}$. Its entire grouped support is paid. The normalizer times $V_g(R)$ is at least $.56145-o(1)$ by the same canonical comparison; $V_g(R)/V_g(n^{.20})\sim .20/.0047$ by C045. Hence on the ordinary inputs of [C050](pass-050.md),
$$
 T_p/W_A\le \frac{.20205\cdot.08}{.0047\cdot.56145}(1-t^2)+o(1)
 \le .121897+o(1)
$$
when $t\ge.99$. Thus $2P_2(.20)>.03620W_A$ eventually by C050's credit. The ordinary kernel and C033 power-sized exceptions fit the C052 allowance, which is $o(Y/w)$. No unpriced longer signed sum is used.

**Why the additional rows are mostly semiprimes under the second condition.** Count even the prime $Q$ **without** requiring $p$ prime. Put $N=Y^2$. On this high half $k=\lfloor\sqrt Q\rfloor$ since $n<2k$, and $N/4<Q\le 5N$. Write $a=k\bmod w$. Necessarily $(a,w)=1$, $Q\equiv a^2\bmod w$ and $\{\sqrt Q/w\}\in[a/w,(a+1)/w)$. Each prime fixes at most one pair $(n,k)$.

For any unit $a$ and $0<|h|\le w$, with $e(x)=\exp(2\pi ix)$, one has
$$
 \sum_{\substack{N/4<j\le5N\\j\equiv a^2\bmod w}}\Lambda(j)e(h\sqrt j/w)
 \ll N^{.96}.
$$
Here are details. Set $U=N^{1/6}$ and write
$\Lambda=\mu_{\le U}*\log-\mu_{\le U}*\Lambda_{\le U}*1+\Lambda_{\le U}+(\mu_{>U}*1)*\Lambda_{>U}$,
by $\mu*1=\mathbf1_{\{1\}}$. Factor $j=ml$ into dyadic sizes $M,Z$, $MZ\asymp N$, and let $P=|h|\sqrt N/w=N^{1/2+o(1)}$. For fixed $m$, the usual second-derivative bound in one residue class on $l\asymp Z$ is $O(\sqrt P+Z/(w\sqrt P))$; a log weight costs one more logarithm by partial summation. Indeed the second derivative after scaling the progression is comparable in magnitude to $Pw^2/Z^2$. For clarity, the estimate for a phase with second derivative of magnitude comparable to $\lambda<1/16$ on a length-$D$ interval follows by removing the pieces where the monotone first derivative is within $\sqrt\lambda$ of an integer. There are $O(D\lambda+1)$ pieces of length $O(1/\sqrt\lambda)$, and on each complementary piece the first derivative bound is $O(1/\sqrt\lambda)$ by summation by parts against the reciprocal of $e(f(j+1)-f(j))-1$. For larger $\lambda$ use the trivial bound. The first two convolutions have $M\le N^{1/3}$ with divisor-bounded coefficients, so summing suffices.

In the last convolution take $M\ge Z\gg U$, both coefficients divisor-bounded. Apply Cauchy on $m$ and expand in $l,l'$. Equal indices cost $\ll MZ$ before the outside factor $M$, ignoring subpowers. Each distinct pair leaves an interval in at most one residue class of $m$, with the same derivative estimate at length $M$ and parameter comparable to $P|l-l'|/Z$. Summing by differences gives a squared bound
$$
 N^{o(1)} M\big(MZ+Z^2\sqrt P+MZ^2/\sqrt P\big)\ll N^{2-1/6+o(1)} .
$$
This proves the exponential sum bound after summing the blocks.

The indicator interval in $\{\sqrt Q/w\}$ is majorized by a constant times the order-$w$ Fejér kernel centered at its midpoint divided by $w$ (its central half-width $1/(2w)$ has height $\gg w$). The constant Fourier coefficient is $O(1/w)$ and the absolute coefficient sum is $O(1)$. In the zero frequency use [C040](pass-040.md)'s Page estimate, equivalently [Drappeau–Fiorilli (1.4)](https://arxiv.org/pdf/2003.02201#page=2), on the square class, where the character equals $+1$. Its $\Lambda$-mass is
$$
 \ll N(1-t^2)/\varphi(w)+N\exp(-c_0\sqrt L).
$$
Here $1-x^{\beta-1}\ll1-t^2$ throughout $[N/4,5N]$. Summing all classes and dividing by $\gg L$ for primes, the number of prime-$Q$ rows is
$$
 \ll \frac{Y^2}{wL}\big(1-t^2+\exp(-c_2\sqrt L)\big)
$$
for some $c_2>0$ since $w\le\exp(L^{.30})$. For $1-t\le L^{-4}$ this is $o((Y/w)\,Y/L^3)$. Use $W_A\gg Y/L^3$ and Markov at $.00009W_A$ to obtain the second assertion.

**Actual short-offset deficiency.** For $1\le k\le H=\lfloor\sqrt Y\rfloor$ and $w\mid n$, prime $Q$ again requires $(k,w)=1$ and $Q\equiv k^2\bmod w$. Now $Y<Q\le3Y$, where $1-Q^{\beta-1}\ll1-t$. At each such $k$ the Page estimate on this square class bounds even the number of prime $Q$ alone by
$$
 \ll \frac{Y(1-t)}{\varphi(w)L} + Y\exp(-c_3\sqrt L).
$$
There are $O(H\varphi(w)/w)$ allowable $k$, by complete periods. Markov at $H\exp(-4L^{3b})$ therefore bounds the fraction of $\mathcal N$ **not** deficient by
$$
 \ll \exp(4L^{3b})\big((1-t)/L+w\exp(-c_3\sqrt L)\big)=o(1)
$$
under the third condition. This conditional count does not contradict A011: there is no reason the multiples should outnumber its exceptional allowance. It does not bound failure on the rest of $E_A$ or exclude any individual failure. Even a positive lower bound for semiprimes is not a lower bound for two primes.

Joint C1/C2 signoff.

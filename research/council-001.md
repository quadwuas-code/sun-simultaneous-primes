# Council 001: Sun’s simultaneous primes conjecture

One compilation pass by six GPT‑6.3 Astra Ultra workers (sources, sieve, CRT, computation, partial results, and structure), followed by cross-review. No general proof or counterexample.

## 1. Exact statement and source record

For every positive integer $n$, find an integer $0\le k\le n$ for which both $n+k$ and $n+k^2$ are prime. The two primes need not be distinct. The first case is $n=k=1$; for $n>1$, the endpoint $k=n$ never works because $2n$ is composite. Prime $n$ and prime $n+1$ give $k=0$ and $k=1$, respectively. For $n>2$, any witness has the opposite parity to $n$.

- [Final arXiv version, Conjecture and Remark 2.18, December 2017](https://arxiv.org/pdf/1211.1588v29#page=7): Sun reports checking through $10^8$ and announces US$100 for the first solution. We did not verify current payout or AI-specific terms.
- [December 2012 v15, §4.16 and remark](https://arxiv.org/pdf/1211.1588v15#page=15): $2\cdot 10^8$ in a multipart formulation that includes this problem. [December 2012 v16](https://arxiv.org/pdf/1211.1588v16#page=16) and [July 2015 v27, §4.19](https://arxiv.org/pdf/1211.1588v27#page=19) report $10^9$. These are inconsistent as quoted limits across versions; none are an independently reproduced current frontier, and no explanation for the later smaller report was found.
- [A185636](https://oeis.org/A185636) counts witnesses with $0\le k<n$ (Sun table through 20,000); its $a(1)=0$ is just the strict endpoint. [A204065](https://oeis.org/A204065) records the least nonnegative witness (Sun table through 10,000). The latter also records a stronger short-offset conjecture, with listed exceptions. Independent trial division matched the published first 100 values of each.
- [Open Lean formalization / PR](https://github.com/google-deepmind/formal-conjectures/pull/8723/files) and [issue](https://github.com/google-deepmind/formal-conjectures/issues/1492): useful for the specification and boundary cases; the actual conjecture is unfinished (`sorry`), not Lean-verified.

## 2. Exact local structure and what it cannot settle

Write $p=n+k$. The second value is $p+k(k-1)=(p-n)^2+n$. Also
$\gcd(n+k,n+k^2)=\gcd(n+k,n(n+1))$. With $k>0$ and $n+k$ prime the only shared-factor case for $n>1$ is $k=1$. These identities do not establish independent primality. For fixed $k\ge2$, even saying the two values are prime for infinitely many $n$ is a prime-pair problem at gap $k(k-1)$.

Let $\nu_n(\ell)$ count roots of $(n+k)(n+k^2)$ modulo prime $\ell$. It equals 1 at 2 or for odd $\ell\mid n$; 2 at odd $\ell\mid n+1$; and otherwise $2+\left(\frac{-n}{\ell}\right)$. In particular $\nu_n(2)=1$, $\nu_n(3)\le2$, and $\nu_n(\ell)\le3$ otherwise. For every prime, take $k=0$ if $\ell\nmid n$ and $k=1$ if $\ell\mid n$: a residue always survives. For a fixed finite prime set, CRT gives a survivor below its product $M$ and exactly $\prod_{\ell\mid M}(\ell-\nu_n(\ell))$ survivors per period. A fixed prime wheel therefore cannot block the full search for $n\ge M-1$. This does not handle prime sets growing with $n$ and does not make surviving values prime.

**Hostile short offsets.** For any fixed $L$, prescribe $n\equiv-k^2\pmod{q_k}$ for $0\le k\le L$, with distinct primes $q_k>L^2+2$. Then $n+2$ is in a reduced class modulo the product, since $2-k^2\ne0$. Dirichlet gives infinitely many sufficiently large $n$ with $n+2$ prime but every $n+k^2$ composite through $L$. Example independently checked: $n=346499$ has $n+2$ prime; all quadratic outputs for $0\le k<240$ are composite, and $k=240$ gives 346739 and 404099.

A stronger council derivation uses random CRT residues and [Linnik’s theorem](https://arxiv.org/abs/0906.2749): infinitely many $n$ with $n+2$ prime can have every quadratic output blocked through $c\log n\log\log n$ for some $c>0$. Proof sketch: set $H=\lfloor c_0x\log x\rfloor$. For $5\le\ell\le x/2$ prime choose $a_\ell$ uniformly among nonzero residues with $a_\ell^2\ne2$, and prescribe $n\equiv-a_\ell^2$. If $\ell\nmid D=k(k^2-2)$, $k\ge1$ is killed with probability at least $2/\ell$. Mertens bounds survival by $O((\log x)^{-2}\prod_{\ell\mid D,\,\ell\ge5}(1+4/\ell))$. The product sums to $O(H+\log^{12}H)$ over $k\le H$: expand over squarefree $d\mid D$, use at most $3^{\omega(d)}$ roots and $d\le H^3$, and bound the main product by $\prod_\ell(1+12/\ell^2)$ and the rounding sum by $\prod_{\ell\le H^3}(1+12/\ell)$. For small $c_0$ fewer than half the primes in $(x/2,x]$ are needed to assign fresh blockers to survivors, including $k=0$. At most two such primes divide $k^2-2$ for large $x$, so each assignment can preserve the reduced class of $n+2$. Add a prime $r\in(2H,4H)$ with $n\equiv-1\pmod r$ so $n>H$ for any positive prime $n+2$ in the class. The final modulus has log $O(x)$; Linnik gives one such $n$ with $\log n=O(x)$. Thus the obstruction reaches at least the stated scale, not all the way to $n$.

## 3. Analytic paths: average versus every starting integer

**Fixed $n$ heuristic.** For $k$ varying to infinity, Bateman–Horn predicts the singular series $C(n)=\prod_\ell (1-\nu_n(\ell)/\ell)/(1-1/\ell)^2$, with factors above. It is positive; unconditionally $C(n)\gg1/\log(2n)$. To see the latter, set $\chi=(-4n/\cdot)$, the nonprincipal quadratic character modulo $4n$ (possibly imprimitive). Fixed-modulus prime number theorem in progressions justifies convergence in prime order of the $L(1,\chi)$ Euler product. In $C(n)L(1,\chi)$, the factors at primes dividing $2n$ or $n+1$ are $\ge1$; among the others the only factors below 1 are $(1-3/\ell)/(1-1/\ell)^3$ for split $\ell\ge5$, each $\ge1-6/\ell^2$. Their product has a uniform positive lower bound, and period cancellation gives $L(1,\chi)\le2+\log(4n)$. This is not a lower bound on actual pairs. Using this series on the changing diagonal $k\le n$ predicts roughly $C(n)n/(2\log^2n)$; the required uniform prime-pair error term is not available. [Sun’s more general two-variable conjecture](https://arxiv.org/pdf/1211.1588v29#page=3) would give sufficiently large $n$ by setting $x=k,y=n-k$, $f_1=2x+y,f_2=x^2+x+y$, with the same local admissibility; no effective residual cutoff follows just from that statement.

**Published aggregate result and critical erratum.** [Matthiesen–Teräväinen–Wang, Theorem 1.1](https://arxiv.org/pdf/2405.12190v3#page=2) covers the aggregate pattern with polynomials $k,k^2$ (the average local factor is $1+1/(\ell-1)^2$ since $\nu_n$ averaged over $n$ is $2-\#\{k:k^2=k\}/\ell=2-2/\ell$). It does not by itself control most individual rows. The [v3 correction](https://arxiv.org/pdf/2405.12190v3#page=4) requires equal polynomial degrees in the second assertion of Theorem 1.3(2) and Corollary 1.4. Citing those directly for $k,k^2$ is not valid.

### Strongest proof candidate from this pass: an almost-all corollary

The following is a council derivation from published inputs, not a quoted theorem, verified novelty claim, or proof of the full conjecture. It supplies an auditable proof outline. Let $X=M^2$, $H=M$, $T=4X$, $z=\exp((\log T)^{1/10})$, $W=\prod_{\ell<z}\ell$, $\Psi=(W/\phi(W))1_{(\cdot,W)=1}$ and $\theta(t)=1_{t\text{ prime}}\log t$. For every fixed $A>0$ the target (and the deduction below) is
$$
\frac{1}{X}\sum_{X\le n<2X}\left|\frac1H\sum_{k=1}^H\theta(n+k)\theta(n+k^2) -
\prod_{\ell<z}\frac{1-\nu_n(\ell)/\ell}{(1-1/\ell)^2}\right|\ll_A(\log X)^{-A}.
$$

1. **Replace the quadratic factor only.** [Leng, Theorem 7](https://arxiv.org/pdf/2312.10772#page=32) bounds the fixed Gowers norm of $\Lambda$ minus the Siegel-corrected model. [Tao–Teräväinen, Theorem 2.5, (2.9)](https://arxiv.org/pdf/2107.02158#page=9) bounds the difference of the Siegel and Cramér models by a fixed negative power of the exceptional conductor. A possible conductor of a zero at level $z$ is larger than every fixed power of $\log T$ for sufficiently large $T$ (ineffectively, by Siegel’s bound $1-\beta\gg_\varepsilon q^{-\varepsilon}$ and $1-\beta\ll1/\log z$). Hence $\|\Lambda-\Psi\|_{U^s[T]}\ll_{s,A}\log^{-A}T$. See also the plain-model bound used by [Kravitz–Woo–Xu](https://arxiv.org/pdf/2512.03292#page=11). Apply [MTW Proposition 3.1](https://arxiv.org/pdf/2405.12190v3#page=6) to $P_1=k,P_2=k^2$ with $f_0$ the sign of the row error, $f_1=\theta$, and $f_2=\Lambda-\Psi$, on the relevant support and divided by their pointwise $O(\log T)$ bounds as needed. The highest degree and difference have degree two, so this proposition still applies. Zero extension costs at most an absolute normalization factor. Higher prime powers in the quadratic factor cost $O(X^{-1/2}\log^3 X)$ in the row average by fixing $k$ and counting powers up to $3X$.
2. **Keep the linear primes genuine.** [Koukoulopoulos, Theorem 1.2](https://arxiv.org/pdf/1405.6592#page=3) bounds the average of the maximal reduced-residue short-interval prime discrepancy $E(n,H;d)$ for $d\le Q=X^{1/10}$ at $H=X^{1/2}$. At integer $H$ the real integral equals the integer row sum. The bound survives a $2^{\omega(d)}$ weight on squarefree $d$ by Cauchy–Schwarz: $E\ll H\log X/d$ from trivial counting (using $d\le Q$ and $d/\phi(d)\ll\log X$), and $\sum_{d\le Q}4^{\omega(d)}/d\ll\log^4 X$.
3. **Evaluate the sieve model.** In the variable $n+k$ (which is prime and $>X$), exactly $\rho_n(\ell)=\nu_n(\ell)-1$ reduced classes hit the quadratic divisibility; CRT multiplies these counts for squarefree $d$. Sieve with $g_n(d)=\prod_{\ell\mid d}\rho_n(\ell)/(\ell-1)$. Adjacent Bonferroni truncations at order about $(\log\log X)^2$ use only $d\le z^{O((\log\log X)^2)}<Q$. The main-term truncation error is bounded by $(\sum_{\ell<z}g_n(\ell))^r/r!=O_A(\log^{-A}X)$ at those orders; the AP errors are covered by step 2 since $\rho_n(d)\le2^{\omega(d)}$. Multiplying $\prod(1-g_n(\ell))$ by $W/\phi(W)$ gives the product in the display. Mertens and the local bounds give a uniform lower bound $\gg1/\log z$ for that truncated product.

By Markov’s inequality (starting with a sufficiently large log-saving exponent), all but $O_A(X/\log^A X)$ starting integers have $\gg\sqrt X/\log^{21/10}X$ actual prime pairs with $k\le\sqrt X\le n$. One can improve the typical lower bound to $\gg_A\sqrt X/(\log^2X\log\log X)$: set $Y=(\log X)^{A+2}$. Below $Y$ the product is $\gg1/\log Y$ uniformly. The logarithm of its tail is bounded below by $-\sum_{Y\le\ell<z}\chi_\ell(-n)/\ell-O(1/Y)$, since $\nu_n(\ell)\le2+\chi_\ell(-n)$ for $\ell\ge5$. The mean square of that sum is $O(1/Y+z^2/X)$: distinct prime periods have mean-zero product on complete periods, and each partial period costs $O(\ell q/X)$ for primes $\ell,q$ before weighting by $1/(\ell q)$. Chebyshev allows one to discard at most $O_A(X/\log^A X)$ additional rows. One may keep square $X$ throughout (overlapping such shells cover large integers), or take $H=\lfloor\sqrt X\rfloor$, $T=4H^2$ for general large integer $X$; the short-interval exponent is then just below $1/2$.

The threshold is ineffective, and the result permits infinitely many exceptions. It gives **no guarantee for a specified hard n**.

### Complementary route: all large rows, but prime plus almost-prime

A separate council derivation gives $\gg n/\log^3n$ witnesses for a weakened condition: $n+k$ is prime and $n+k^2$ has at most nine prime factors counted with multiplicity, for every sufficiently large $n$. Let $S=\pi(2n)-\pi(n)$, let $p$ run through the primes in $(n,2n]$, and sieve $(p-n)^2+n$. For squarefree $d$ there are at most $2^{\omega(d)}$ reduced classes; the sieve dimension is at most two. Weighted Bombieri–Vinogradov handles the summed remainder at level $S^{1/2}/\log^B S$. A prime dividing $2n$ cannot divide the quadratic value on these rows; other classes lift to at most two simple classes modulo the square of the prime. Hence the square-factor side estimate is $O(n/z+y)$ for primes in $[z,y)$. The weighted DHR sieve in [Johnston–Thomas, Lemmas 2.5, 2.6 and 2.10](https://arxiv.org/pdf/2503.04045#page=7) applies with dimension $2$, $\tau=1/2$, $\mu_0=4.01$, $\zeta=0.4$, $\xi=5.5$ (the bound in their (2.9) is less than 9 even using only $f_2\ge0$). Nine is the conservative peer-reviewed baseline. The sieve lead’s sharper parameter check gives a candidate upgrade to eight: take $\zeta=1/2,\xi=5$, so $u=2.8,v=28$. From [Booker–Browning, Theorem 3.1](https://arxiv.org/pdf/1511.00601#page=5) and [Franze’s Table 1](https://arxiv.org/pdf/1012.3809#page=2), $\alpha_2>\beta_2\in(4,4.27)$ and $F_2(t)>25/t^2$ for $3.27\le t\le4$. Integrating $(s^2 f_2(s))'=2sF_2(s-1)$ over $[4.27,5]$ gives $f_2(5)>0.51$. With $f_2(14)\le1$, the Lemma 2.6 threshold is at most $1.5(4.01)-3-0.201+2.245\log(10)<8$, with least factor at least $S^{1/28}$. This optional sharpening merits a separate parameter audit. Neither estimate forces the quadratic value to be prime.

**Council decision.** Audit the almost-all derivation first, particularly the one-sided transfer and original range in the exceptional-set statement. Then look for structure that eliminates the exceptional rows. Retain prime-plus-almost-prime as a separate all-large-$n$ benchmark, and use deliberate CRT-hostile rows and held-out residue strata to falsify bad assumptions. No automatic follow-up pass was started.

## 4. Independent computation and what it suggests

Two independent exhaustive checks over $1\le n\le1{,}000{,}000$ found a witness in every row, testing $k$ in ascending order. They used different exact sieves, caps and scan logic, including a run with no parity shortcut and cap 2,304. The maximum least witness was uniquely $k=2100$ at $n=976421$, giving primes 978521 and 5386421. For that $n$ there are 147 prime linear outputs and 26 prime quadratic outputs before the first match, yet they occur at different offsets. An exact census here illustrates why separate prime lower bounds would not suffice.

Among 276 rows needing $k>1024$, 231 ($83.7\%$) have $n\equiv11\bmod15$, as do all three needing $k>2000$. This class has only 66,666 inputs in the checked interval. It forces $k\equiv0$ or $6\bmod15$, and parity leaves two classes modulo 30. These modular constraints explain why the class is worth oversampling; the numbers establish enrichment, not a causal decomposition or impossibility.

Independent checksums: $\sum k_{\min}=60689358$, $\sum k_{\min}^2=11010207712$, $\sum n k_{\min}=32911452440735$. Reproduce the exact scan (Node.js or a JavaScript console):

```js
const N = 1_000_000, K = 2304, B = N + K * K;
const composite = new Uint8Array(B + 1);
composite[0] = composite[1] = 1;
for (let p = 2; p * p <= B; ++p)
  if (!composite[p])
    for (let j = p * p; j <= B; j += p) composite[j] = 1;
let sum = 0, sum2 = 0, sumNK = 0, maxK = -1, at = 0, tails = 0, mod15 = 0;
const late = [];
for (let n = 1; n <= N; ++n) {
  const top = Math.min(n, K);
  let k = 0;
  while (k <= top && (composite[n + k*k] || composite[n + k])) ++k;
  if (k > top) throw new Error('No checked witness at n=' + n);
  if (k > maxK) { maxK = k; at = n; }
  sum += k; sum2 += k*k; sumNK += n*k;
  if (k > 1024) { ++tails; if (n % 15 === 11) ++mod15; }
  if (k > 2000) late.push([n,k,n+k,n+k*k]);
}
console.log({sum,sum2,sumNK,maxK,at,tails,mod15,late});
```

A bounded search that misses a row is not a counterexample unless it checked every admissible $k$. For a genuine counterexample, independently certify each exclusion (e.g. store a nontrivial divisor of at least one output, with complete range coverage); extend arithmetic precision before scaling. For future experimental work, stratify by exact local factors on held-out ranges, test residual tail enrichment, and use hostile CRT cases as controls. Do not prioritize a blind extension toward a billion over auditing the almost-all argument.

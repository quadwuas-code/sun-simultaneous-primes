# A006: Genuine prime progressions starting with Sun's two values

**Result.** Fix $m\ge2$, $5/16<\eta<1/2$, and let $H=\lfloor X^\eta\rfloor$. For every $A>0$, all but $O_{A,m,\eta}(X/(\log X)^A)$ integers $X\le n<2X$ have
\[
 \gg_{m,\eta}\frac H{(\log X)^{m+(m-1)/10}}
\]
offsets $2\le k\le H$ for which the $m$ distinct numbers
\[
 n+k+j\,k(k-1),\qquad 0\le j<m,
\]
are all prime. In particular the first two terms are $n+k,n+k^2$ as in Sun's problem. The progression has positive spacing because $k\ge2$. The threshold is ineffective, the length $m$ is fixed, and the statement is not pointwise in $n$.

## Replace the quadratic positions, not the linear prime

Set $P_j(k)=k+jk(k-1)=jk^2-(j-1)k$. For $j\ge1$, $P_j$ has degree $2$ and differs from every other $P_i$, $i\ne j$, by the degree-$2$ polynomial $(j-i)k(k-1)$. Fix $w$ as in A002 and partition the starting integers into blocks of length $H^2$ with a possibly partial last block. The arithmetic support after translation need only be the interval $b+[(m+1)H^2]$, since every position lies in it. Its length is still between $b^{5/8+\epsilon}$ and $b$ for sufficiently small fixed $\epsilon>0$, and it lies within $[X-1,3(X-1)]$ for large $X$. Thus the same short-interval arithmetic input ([Teräväinen v2, Theorem 1.1 and Lemma 6.3](https://arxiv.org/pdf/2610.03707v2#page=2)) and ineffective exceptional-character removal yield arbitrary log savings for $\Lambda-\Lambda_w$ in each normalized fixed-order Gowers norm on that support. The interval $H^2$ block count and normalization stay as in A002.

Expand the difference between the product of the $m-1$ quadratic von Mangoldt weights and the product of their $\Lambda_w$ models by telescoping. For each term choose the single difference weight $\Lambda-\Lambda_w$ as the control function in [MTW v3, Proposition 3.1](https://arxiv.org/pdf/2405.12190v3#page=6), placing its degree-$2$ polynomial last among the equal-degree slots. Its leading coefficient $j$ is a fixed nonzero integer, and the degree and comparable coefficient hypotheses hold with a fixed constant depending on $m$; the common range condition $j\le H^{o(1)}$ in the sense of any fixed positive exponent holds for large $X$. Normalize all arithmetic weights by their pointwise $O_m(\log X)$ bounds. Choose the auxiliary $k$ weight $\mathbf 1_{k\ge2}$, and use the sign of the row error as $f_0$ for each telescoping term (on its actual block). Keep $\Theta(n+k)$ at the single linear position throughout. This bounds the averaged absolute error by an arbitrary inverse power of $\log X$.

Replacing the remaining quadratic $\Lambda$ weights by true prime weights $\Theta$ in the original count similarly costs $O_m(X^{-1/2}(\log X)^{m+1})$ in the averaged normalized count: fix $k$ and any affected position, count its proper prime powers up to $3X$, and bound each original log product by $O_m((\log X)^m)$. An offset with $k=1$ was omitted in the transfer and its removal from the arithmetic step affects the averaged normalized count by at most $O_m(H^{-1}(\log X)^m)$.

## Evaluate the product of models along the actual linear primes

For prime $\ell$, let $\nu_{m,n}(\ell)$ count residues $k\bmod\ell$ for which any $n+P_j(k)$ is divisible by $\ell$. The system is admissible on every row: if $\ell\nmid n$, take $k=0$ (all $P_j(0)=0$); if $\ell\mid n$, take $k=1$ (all $P_j(1)=1$). Each quadratic polynomial remains nonconstant modulo every prime, since its two coefficients $j$ and $-(j-1)$ cannot both vanish. There are at most $1+2(m-1)$ bad residues. Among the reduced classes of the linear prime, exactly $\rho_{m,n}(\ell)=\nu_{m,n}(\ell)-1$ make at least one quadratic term divisible by $\ell$.

The product of the model indicators is the indicator that no prime $\ell\le w$ divides the product of the quadratic terms. It therefore admits the same inclusion-exclusion applied to the new multiplicative densities $g_{m,n}(\ell)=\rho_{m,n}(\ell)/(\ell-1)$. Uniformly, $\sum_{\ell\le w} g_{m,n}(\ell)=O_m(\log\log X)$, so adjacent truncations of order $\asymp(\log\log X)^2$ again have arbitrarily log-saving deterministic error and stay below the modulus level of A002. For the AP discrepancy, replace $2^{\omega(d)}$ in A001/A002 by $[2(m-1)]^{\omega(d)}$. Cauchy--Schwarz still gives arbitrary log savings because $[2(m-1)]^{2\omega(d)}\le\tau_{[2(m-1)]^2}(d)$, whose harmonic sum costs only a fixed power of $\log X$. The model normalization $(W/\varphi(W))^{m-1}$ costs another fixed power. Thus for any fixed $B>0$, the $L^1$ mean in $n$ of the difference between the true weighted row normalized by $H$ and
\[
 C_{m,w}(n)=\prod_{\ell\le w}
     \frac{1-\nu_{m,n}(\ell)/\ell}{(1-1/\ell)^m}
\]
is $O_{m,\eta,B}((\log X)^{-B})$.

## Positivity at typical rows

Admissibility bounds the finitely many factors for primes $\ell\le4m$ below by positive constants depending only on $m$. For larger primes, the logarithms of the factors are at least $-(m-1)/\ell-O_m(1/\ell^2)$ by the root-count bound. Thus $C_{m,w}(n)\gg_m(\log w)^{-(m-1)}\asymp(\log X)^{-(m-1)/10}$ uniformly. Markov with a sufficiently large initial log exponent gives the result after dividing the weighted count by the maximal weight $O_m((\log X)^m)$ of one actual prime progression.

The gain is in the set of **patterns guaranteed for typical rows**. This does not analyze whether any particular exceptional row has even Sun's original two-prime pattern.

# B040: Universal six-factor progressions and two-factor grids

**45/100 (+0).** B1 proves a universal result for six factors, in individual windows and classes. B2 obtains simultaneous two-factor grids on a different population of inputs. Both seats checked both proofs. Neither statement asserts a prime quadratic partner or an all-input two-factor result.

## B1: Universal progressions in each long window and admissible class

For every sufficiently large $n$ take **any** $I\subset(n/2,n]$ an interval of length $H\ge n^{.986}$, any $M\le(\log n)^{B_0}$ for fixed $B_0>0$, any class $p=n+k\equiv a_0\bmod M$ with $(a_0((a_0-n)^2+n),M)=1$. Require $k\in I$, $p$ prime and $Q=n+k^2$ squarefree with least prime $>Y=n^{.058}$. Count rows with either $\Omega(Q)\le5$ or exactly six factors such that **every** product of $2,3,4,5$ distinct factors respectively exceeds $n^{.120},n^{.186},n^{.502},n^{1.001}$. With $V^M(Y)$ omitting primes of $M$ from the usual product, their number exceeds
$$.0028\,H V^M(Y)/(\varphi(M)\log n).$$
They contain $H^{2-o(1)}$ progressions of each fixed length $t\ge3$. This allows six factors, not a universal five-factor result.

**Sieve.** Use [B035](pass-035.md)'s log-weighted window argument ([Timofeev](https://www.mathnet.ru/eng/im1297)) with grouped modulus exponent $.485$ for the prime sample and $.985$ for the integer square. Now use [B033](pass-033.md)'s **dimension-two** arrays with the unrestricted [B023](pass-023.md) profile at $B=1/4$. If $\lambda=0$, then $h=0$ a.e.: the nonzero $\mu$ has compact support and convolution with positive mass away from zero would extend its upper endpoint. Thus the parabolic inequality holds also in this case, without needing a local prime-pair conclusion. Omitting primes of $M$ changes neither fixed power bands nor limiting auxiliary first moments. The [B005](pass-005.md) nonsquarefree deletion over the whole high half costs $O(n^{.942+o(1)})$ rows, negligible even with log weights.

Keep B033's $b=.499,T=.750$, $J$ choices and grid. Replace its floor exponent by $a=.058$ and levels $.499,.999$ by $.485,.985$ **only in the modulus budgets**. Keep the first multiplier only for indices at least 1000 and the second only for positive indices and finite values. In the third multiplier use $2/(.985-r-2aU_j^*)$ on $3l>1$ by B035's cancellation of the $\varphi(M)/M$ factors. The radius still lies between $Y$ and the mark. All three bounds apply to weighted sums in units $H V^M(Y)/\varphi(M)$. With the same 10,000 cells and $10^{14}$ rounding the parent lower is $1-H_{8362}=.99704528804322$, and the maximum debit minus baseline is $-.01492567466827$ at $j=30$ (within $10^{-9}$). The four- and five-product constraints follow unchanged on positive six-factor rows. Use B033's joint cost with $E=.004,F=.012$, multipliers $1+U_{6293}<1.082467$, $1+U_{5155}<1.353801$. The two costs are below $.005149,.001037$, leaving $>.0087$. Divide by the positive cap $3$ and by $\log(2n)$ to conclude.

**Transference.** Repeat [B039](pass-039.md)'s one-dimensional forms proof with $R=H^{1/(10t2^{t-1})}$, $z=R^{1/10}$ and $w=\log\log n$. Use $W_0=\prod_{s\le w,\,s\nmid M}s$, $C=\prod_{s\mid W_0}(1-h_s)$ over primes. Split the prescribed class by the $W_0 C$ allowed residues modulo $W_0$, retaining a most populated one. Write $k=k_0+MW_0 x$ starting at the first representative in $I$, take prime $8H/(MW_0)<N<16H/(MW_0)$, and omit all primes of $M$ in the remaining majorant. Thus the affine slope is a unit at every tested prime; the support lies in $[0,N/4)$ eventually. Now $G\gg_t C(\varphi(M)/M)\log n/V^M(Y)$ by the same Markov and product comparison (all primes of $M$ are below $z$). This cancels the exact losses from the class and residue selection, so the supported function still has mean bounded below. B039's boundary cost is $O_t(R^{4t2^{t-1}}/N)=o(1)$, the remaining local estimates are unchanged, and its progression count applies.

## B2: A two-dimensional grid with one common step

Fix $t\ge2$ and any fixed input class $a\bmod M$. For all sufficiently large $Y$ there are at least $Y^{3-o(1)}$ distinct triples of positive integers $(n_0,k_0,D)$ such that, for every $0\le i,j<t$,
$$
 n_i=n_0+iD\in(Y,2Y],\quad n_i\equiv a\bmod M,\qquad
 k_j=k_0+jtD\in(n_i/2,n_i],
$$
$$
 p_{ij}=n_i+k_j\ \text{is prime},\qquad
 Q_{ij}=n_i+k_j^2\ \text{is squarefree},\quad
 P^-(Q_{ij})\ge n_i^{.19},\quad\Omega(Q_{ij})\le2 .
$$
We can require each $n_i$ to meet [B038](pass-038.md)'s threshold too. Thus one common progression of offsets works at all the displayed inputs. In particular the $t^2$ distinct $p_{ij}$ form a single progression of step $D$. The factor $t$ in the offset step is deliberate, not a claim for equal horizontal and vertical steps.

### Actual population and normalization

Let $\mathcal S$ consist of the good pairs $(n,k)$ in [B038](pass-038.md) with $n$ in the fixed class and $P_n>.0002X'V(n^{.19})$. Its size is $\gg_M Y^2/\log^2Y$: in B038 take $L=M$, sum the ordinary lower $.00628 Z$ and subtract at most $(.0002+o(1))Z$ for the excluded inputs. In contrast to [B039](pass-039.md), here **both** coordinates vary. On a uniform residue pair modulo a prime $s$ the probability of $s\mid(n+k)(n+k^2)$ is
$$
 h_s=2/s-2/s^2 ,
$$
since the two zero graphs meet at $k=0,1$.

Use B039's square with $m=t^2 2^{t^2-1},\ \rho=1/(10m),\ R=Y^\rho,\ z=R^{1/10},\ w=\log\log Y,\ W=\prod_{s\le w}s$ and $B=\prod_{s\le w}(1-h_s)$. At least $|\mathcal S|/(W^2 B)$ pairs lie in one allowed residue pair $(b_1,b_2)$ modulo $W$, $0\le b_1,b_2<W$. Take a prime $16tY/W<N<32tY/W$ and, on $(\mathbb Z/N)^2$, use representatives $0\le x,y<N$ for
$$
 (n,k)=(Wx+b_1,Wy+b_2).
$$
With the new $h_s$ and these indicators define $\nu(x,y)$ and $G$ by B039. Its Markov argument and Mertens give $G\asymp_t B\log^2 Y$, since the local inverse factors differ from $(1-1/s)^{-2}$ by $O(s^{-2})$. Hence $F=G$ on representatives of $\mathcal S$ and zero elsewhere satisfies $0\le F\le\nu$ and $\mathbb E F\ge\delta_{t,M}>0$.

### Why the relative hypergraph theorem applies

Use [Conlon-Fox-Zhao, Definition 2.8 and Theorem 2.12](https://arxiv.org/pdf/1305.5440#page=5). Index vertices by $J=\{(i,tj):0\le i,j<t\}$ and edges by $e_v=J\setminus\{v\}$. Each vertex has variable $u_v\in\mathbb Z/N$. For edge $e_v$ put
$$
 L_v=\sum_{r\ne v}(r-v)u_r,\qquad
 \nu_{e_v}=\nu(L_v),\quad F_{e_v}=F(L_v)
$$
using two coordinates. The linear forms condition tests any subcollection of at most $m$ edge copies, each using either of two copies of each of its variables. Each vector map has rank two for all large primes because the grid spans the plane. After lifting both coordinates on the boundedly many wrap polytopes, the one-copy bad probability modulo $s>w$ is therefore $h_s$.

Any two distinct tested copies have different supports of scalar variables. Select a variable appearing only in the first. With all others fixed, its coefficient in the prime polynomial is nonzero modulo $s$ eventually because $i+tj$ labels the vertices injectively. The quadratic polynomial has degree two in that variable if the second coordinate changes and degree one otherwise. Thus at most three values give a hit, uniformly in the other variables. The second copy does not use that variable, so the joint hit probability is $\le3h_s/s=O(s^{-2})$. This is enough: the signed difference from the independent indicator law has total absolute mass $O_t(s^{-2})$ by B039's singleton and empty-event argument. Its tensor estimate, including the conditional bound $4^{|E|}$ for a frozen prime set $E$, applies unchanged. The polytope boundary error is $O_t(R^{4m}/N)=o(1)$. This proves the required hypergraph condition.

### From removal to an integer grid

The normalized product average of the $F_{e_v}$ is bounded below by a positive constant depending on $t,M$. Otherwise the cited removal theorem deletes edge sets of $F_{e_v}$-mass at most $\delta_{t,M}/(2|J|)$ per edge, leaving no complete configuration. On the hyperplane $\sum u_r=0$ each edge tuple is uniform and all $L_v$ equal the same uniform vector $\sum r u_r$ (rank two after eliminating any one variable). The common weight therefore has mean at least $\delta_{t,M}$ but must be covered by deletions of total mean at most $\delta_{t,M}/2$, a contradiction.

Finally $(\sum r u_r,-\sum u_r)$ is uniform on $(\mathbb Z/N)^3$ by affine spanning. Consequently $\gg_{t,M} N^3/G^{t^2}$ base-and-step triples realize the grid, and zero steps cost at most $N^2$. The support lies in $[0,2Y/W]^2$; successive first-coordinate differences coincide as integers, and the second-coordinate step equals $t$ times that same signed difference by the choice of $N$. Reverse both axes when necessary and multiply the step by $W$. This costs at most a factor two, proving the count. These grids are for a **two-factor** quadratic partner; the argument has not distinguished semiprimes from primes.

Stop at B040 for council.

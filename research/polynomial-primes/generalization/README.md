# Prime values beyond Sun’s pair

> **Unverified research.** Check the [four AI proof checks and priority search](audits/README.md) before citing any claim. These drafts and computational checks were developed with AI assistance.

**Six proposed extensions · 1 January 2027 · Research draft**

Sun asks whether for every positive integer $n$ some $0\le u\le n$ makes both $n+u$ and $n+u^2$ prime. Write $p=n+u$. Now the second prime is $p+u(u-1)$. This lets us study an entire family of quadratics by varying the first prime. The cost is that a given $n$ lies along the diagonal $p=n+u$, where an average over $p$ can miss it.

The two results I would ask a specialist to check first are the **shorter range of shifts** and the **infinite chains**. Each has a different potential payoff. The first gives a numerical comparison with an existing theorem. The second uses a stronger estimate for the number and shape of the exceptions to turn many one-step choices into indefinitely many successive choices.

## How short can the average be?

For $x^2+h$ of size $N$, count how often it is prime as $x$ varies. Allow $h$ to range from 1 to $H$. An estimate that holds for almost every $h$ becomes harder to obtain as $H$ shrinks. All the exponents below are relative to the **output** size $N$.

| Source | Smallest shift range discussed | Lower-bound fraction | Status |
|---|---:|---:|---|
| [GMPP, Theorem 1.2](https://arxiv.org/pdf/2610.41356v1#page=2) | $N^{0.400}$ | 0.098 | Preprint theorem |
| Same paper, footnote 1 | $N^{0.391}$ | 0.0001953 | Explicitly unverified suggestion |
| [Our shortest range](scales.md) | $N^{0.385}$ | 0.03 | Proposed bound for intervals |
| [Our stronger fraction](scales.md) | $N^{0.390}$ | 0.16 | Proposed bound for intervals |

The fraction multiplies a prediction adjusted for divisibility by small primes. It is **not** the percentage of shifts that succeed. The [comparison in the original normalization](review.md) accounts for the difference between a count in an interval and the paper’s logarithmically weighted count. Our method keeps track of one prime factor while splitting a divisor into two parts. This leaves room to handle two such factors in a difficult part of the sieve. Exact arithmetic puts the relevant integral above 0.031298 at the shortest range. The transfer from the integral to actual primes still needs review.

## Can one success lead to the next?

The [continuation argument](continuation.md) proposes that almost every large starting prime can begin an infinite chain. For instance, one can choose square jumps $p\mapsto p+k^2$ or jumps $p\mapsto p+k(k+1)$ at each step. The argument allows a finite menu of rules and many choices of $k$ at every stage.

A separate choice of the interval for $k$ makes each jump of the second kind a Sun pair. Take $u=k+1$ and $n=p-u$. Then the **second prime becomes the first prime on the next row**. Here is a finite example verified by trial division.

| Row $n$ | Offset $u$ | First prime $n+u$ | Second prime $n+u^2$ |
|---:|---:|---:|---:|
| 49 | 18 | 67 | 373 |
| 298 | 75 | 373 | 5,923 |
| 4,845 | 1,078 | 5,923 | 1,166,929 |
| 891,648 | 275,281 | 1,166,929 | 75,780,520,609 |

In every row, $n$ and $n+1$ are composite, so the easy offsets 0 and 1 fail. The infinite statement allows exceptional starting primes. It gives no guarantee for 67 or for this particular finite chain.

## Four directions explored independently

| Direction | Example | What the proposed result allows |
|---|---|---|
| [General quadratic coefficients](quadratic.md) | $2k^2+k+p$, $3k^2+2p$ | An asymptotic count averaged over primes $p$ and integers $k$ of comparable size. A fixed positive leading coefficient may be nonsquare. |
| [Common inputs](weights.md) | $k^2+k+p_1,\ldots,k^2+k+p_r$ | A positive proportion of nearby prime tuples have many shared $k$. The tuple can vary with the scale. |
| [Higher powers](higher.md) | $n+k^2$ and $n+k^3$ | The same $k$ works for almost every $n$ in the specified range. For $k$ of size $X$, the row scale runs from $X^2(\log X)^B$ to $X^3$. |
| [Shorter shift ranges](scales.md) | $k^2+k+p$ | A positive lower bound for almost every prime $p$ of scale $P$ with $X^{0.770}\le P\le X$ and $k$ of scale $X$. |

A further consequence combines the shift estimates with prime values of linear forms. The [polynomial shifts argument](mixtures.md) predicts an asymptotic count for six numbers prime at once,
$$
u,\quad v,\quad w,\quad u+v+w,\quad k^2+uvw,\quad l^2+l+u^2+v^2+1.
$$
Here $u,v,w$ range on scale $T$, and $k,l$ move separately on scales $T^3,T^2$. For example, taking $(u,v,w,k,l)=(11,13,17,1010,100)$ gives the six primes $11,13,17,41,1{,}022{,}531,10{,}391$. The same argument accepts a product of any fixed number of prime inputs in the shift.

**What remains open.** No draft here proves Sun’s conjecture for every $n$ or infinitely many primes of a single prescribed quadratic such as $k^2+1$. None assumes Grand RH. These are mathematical drafts with internal checks. Independent verification and a fuller priority search are needed before claiming a discovery. The [review guide](review.md) separates the dependencies and the finite computations.

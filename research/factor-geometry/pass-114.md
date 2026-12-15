# C114: A composite substitute for prime energy and a short fourth price

**55/100 (+0).** On the square-neighborhood test, a nonnegative sum supported only on composites can replace the original prime coefficients after negation and restriction. In the separate four-role test the fourth price needs only divisors through $X^{.2502}$, retaining actual coprimality and the original signed comparison. Neither estimate is closed.

## C1. A nonnegative composite substitute for the actual prime coefficients

Fix the actual [C112](pass-112.md) set $\Omega$ throughout. We can replace the prime coefficients in the energy test by a **single nonnegative integer multiplicity times the same smooth log weight**, supported entirely on composites. The transform is negated in the comparison. The set $\Omega$ still comes from the original prime transform, not from the substitute.

Use either $D=X^{.317}$ or $D=(5X)^{1/3}$, and put $Y=\sqrt D$. For $m$ on the support of $v(m/X)$ use a multiplicity $w_+(m)$ with the following properties, writing $p=P^-(m)$ for the least prime factor and $P^-(1)=\infty$.

* On primes it is zero. For composite $m$ with $p>Y$ it is one. There are **at most six prime factors** with multiplicity in this latter group at the first $D$, and **at most five** at the second ($Y^6=5X$, strictly smaller than the product of six permitted primes).
* If $p\le Y$ it counts the stops defined below, with $0\le w_+(m)\le\tau(m)$. Every such stop gives a factor $dp\mid m$ having at least three **distinct** prime divisors through $Y$, with
  $$
      D^{3/4}<dp\le D^{3/2},\qquad m/(dp)\gg X^{1/2}.
  $$
  Hence $m$ has at least four prime factors with multiplicity. Composites with a lone small prime factor and no such configuration do not occur.

Put
$$
 G_+(\xi)=1_\Omega(\xi)\sum_m v(m/X)(\log m)\,w_+(m)e(-m\xi).
$$
Then for any fixed $A>0$,
$$
 \boxed{\begin{aligned}
 D=X^{.317}:&\quad\|P_V(f_*+G_+)\|_2^2\ll_A X^{-A},\\
 D=(5X)^{1/3}:&\quad\|P^\sharp(f_*+G_+)\|_2^2\ll X^{.993+o(1)} .
 \end{aligned}}                                                           \tag{91}
$$
Thus the corresponding $X^{.995}$ energy test is equivalent on the composite substitute. For either $D$, even on the original greedy space, (83a) is equivalent to $\|1_{\mathfrak M_*}T_0P_V G_+\|_2^2\ll X^{1.956}$.

### Construct the multiplicities by stopping complete branches

Start with $1_{P^-(m)>Y}$. Use the exact identity
$$
 1_{P^-(m)>Y}=1-\sum_{q\mid m,\ q\le Y,\ q\ {\rm prime}}
                        1_{P^-(m/q)\ge q}.
$$
At subsequent steps expand the last indicator by subtracting the analogous sum over primes **strictly smaller** than the preceding one, applied to the remaining cofactor. This always selects the least factor in the subtracted sum, even for repeated prime factors. At a node with selected product $d$ of strictly decreasing primes the sign is $\mu(d)$. Start with $d=1$. At a positive node, omit the **whole negative child** obtained by adjoining $q$ if $dq^2>D$; count one stop if that child's indicator equals one. Do not expand an omitted child. At a negative node keep every child.

All expanded nodes have $d\le D$: a retained negative child $dq$ of a positive node has $dq^2\le D$, enough for every subsequent $dqr$ with $r<q$. The expansion terminates, and every selected product has a unique decreasing order. Let $\mathcal D_+$ be the set of expanded products, including one, defined by these tests independently of $m$. The resulting identity is
$$
 \sum_{\substack{d\in\mathcal D_+\\d\mid m}}\mu(d)
    =1_{\{m\ {\rm prime}\}}+w_+(m).
$$
Indeed it is the original rough indicator **plus** the counted stops. In a counted stop the last prime $q$ must equal $p=P^-(m)$ since all earlier primes are larger and the residual cofactor has no smaller factor. The root cannot stop since $p\le Y$. Thus the positive parent has at least two distinct prime factors larger than $p$, and $dp>\max(D/p,p^3)\ge D^{3/4}$. The upper bound follows from $d\le D$ and $p\le Y$.

### Pay for the expanded side without an assumption on primes

The sum $f_*+G_+$ is now a clipped sum over $d\in\mathcal D_+$ of smooth multiples $m=dt$, with arbitrary signs of modulus one allowed in the bound. The inner sum in $t$ is
$$
 \ll_N (X/d)L(1+(X/d)\|d\xi\|)^{-N}
$$
by [C112](pass-112.md)'s summation by parts. For $d\le X^{.317}$ and $\xi\in\Omega$ we have $\|d\xi\|>1/H$, proving the first bound by taking $N$ large. For the larger $D$, the whole sum is negligible to arbitrary order off C112's arcs of radius $C X^{-.994}$ through $D$. The constant factor in $D$ does not change their per-packet measure $\ll X^{-.567}$. Before restriction the expanded side has squared norm $\ll X^{1+o(1)}$ by Parseval and divisors. [C111 (85a)](pass-111.md) on the restricted arcs therefore gives squared smooth output $\ll X^{1.948+o(1)}$ and canonical projected energy $\ll X^{.993+o(1)}$. The greedy complementary squared output costs $\ll X^{1.955+o(1)}$ as in (85), proving the stated equivalence with the **output** mask intact.

The nonnegative multiplicities describe physical composites; their Fourier coefficients need not have the same sign as the prime ones. Their proximity after negation and restriction is not an upper on either energy. No individual square or neighborhood result follows yet.

## C2. A short divisor expansion for the fourth price, with coprimality retained

Keep [C113 (90)](pass-113.md)'s actual $\pi,t_i,\chi,J,w',C_4$, the original C107 split and all starts. Let $D_0=X^{.2502}$, unrelated to the much smaller rational denominators of C093. The fourth multiplier can be replaced **on the exact admissible tuples** by
$$
 t_{4,0}(k)=\sum_{\substack{d\mid Q_k\\ d\le D_0}} b_d,\qquad
 b_1=1,\qquad |b_d|\ll X^{o(1)}/d.                                         \tag{92}
$$
The coefficients use no fourth prime flags. They vanish outside squarefree numbers supported on $\mathcal P=\{p\text{ prime}:z<p\le5M\}$. At a hit $t_{4,0}=1$ exactly. With the same signed triple debit, the resulting $\mathcal W_0$ satisfies
$$
 |\mathcal W_0-\mathcal W|\le\epsilon\mathcal H+
                 O_\epsilon(X^{1.0497+o(1)}M^2)
$$
against the original [C110 (84)](pass-110.md). We also give a short arithmetic expansion of the **combined** mask at each triple.

### Invert survival on the divisor lattice

On any contributing row, let $d\le Y=4.5M^2$ have the indicated squarefree support. Set
$$
 \rho_d=\Pr_\pi(d\mid R_a),\quad
 H(d)=\Pr_\pi((d,R_a)=1)=\sum_{\ell\mid d}\mu(\ell)\rho_\ell,\quad
 b_d=\sum_{e\mid d}\mu(d/e)/H(e),
$$
using the Mobius function $\mu$ and $R_a=Q_1Q_2Q_3$. For all these $d$,
$$
 \rho_d,\ |b_d|\ll X^{o(1)}(1/d+1/M).                                     \tag{92a}
$$
First, $\pi$ has bounded density with respect to the three independent weight measures of (90). Assign each prime of $d$ to one of the three training positions and let $d_j$ be the assigned products. Each congruence $Q_j=0\bmod d_j$ has at most $2^{\omega(d_j)}$ roots. By (88) and the singleton normalization, the probability for this assignment is
$$
 \ll X^{o(1)}\prod_{j=1}^3(1/d_j+1/M)\ll X^{o(1)}(1/d+1/M).
$$
There are boundedly many assignments since $\omega(d)\le2400000$ eventually. In particular $H(d)=1+O(X^{-1/2200000+o(1)})$ by a union bound on its primes.

For the inverse, multiply $H(d)\sum_{e\mid d}b_e=1$ and group by least common multiple. Mobius inversion gives, at $d>1$,
$$
 H(d)b_d=-\sum_{\substack{e\mid d\\e<d}} b_e
              \sum_{\substack{\ell\mid d\\[e,\ell]=d}}\mu(\ell)\rho_\ell .
$$
Induct on $\omega(d)$ using $(1/e+1/M)(1/\ell+1/M)\ll1/d+1/M$ when $[e,\ell]=d$. The bounded depth and bounded number of terms allow the uniform $X^{o(1)}$. This proves (92a).

Every shared prime of distinct $Q_i,Q_k$ divides either the sum or difference of their offsets, hence is $\le5M$; the training factors are $z$-rough. Thus (90) gives the exact identity $t_4(k)=\sum_{d\mid Q_k} b_d$ with the support above, for **all integer offsets in role four**. By (92a) truncating costs $D_0^{-1} X^{o(1)}$ uniformly since $D_0<M$. In the original admissible expression of C113 the error per triple before its weight is at most $X^{o(1)}M/D_0=X^{.27481+o(1)}$. Hence the same Young argument applies: $4(.27481)=1.09924<1.09972$. The coprimality, resonance and linear-divisor rules in $J$ have not been relaxed.

### A simultaneous frequency description, not an independence claim

For a fixed training triple in $B$ and squarefree $q\le D_0$ on $\mathcal P$, write $g=(q,R_a)$ and $\alpha_{a,q}=\mu(g)b_{q/g}$. Uniformly,
$$
 \sum_{k\in4}\left|
 t_4(k)1_{(Q_k,R_a)=1}-
            \sum_{\substack{q\mid Q_k\\q\le D_0}}\alpha_{a,q}\right|
       \ll X^{.27481+o(1)},\qquad
 \sum_{q\le D_0}|\alpha_{a,q}|\ll X^{o(1)}.                                \tag{92b}
$$
Here the offsets are integers, not only candidates; unsupported coefficients are zero. To verify this, first truncate $b$ as above and drop terms with $(d,R_a)>1$ **inside** the coprimality indicator where they vanish. Expand that indicator by divisors $g$ of $R_a$ supported on $\mathcal P$. Now $(g,d)=1$, so $q=gd$ gives exactly the claimed coefficient. Each discarded $gd>D_0$ occurs at most $X^{o(1)}(1+M/D_0)$ times by the quadratic root count. Sum over the boundedly many $g$ and use $\sum_{d\le D_0}|b_d|\ll X^{o(1)}$ by (92). This proves both estimates. Any additional fourth-position masks may be applied to both sides of this approximation.

In particular the short expression in (92b) is a sum of exponentials $e(hk/q)$ in the **offset**, with total absolute coefficient sum $\ll X^{o(1)}$: expand each congruence using at most $2^{\omega(q)}$ root classes, each of Fourier mass one. Nonzero frequencies have reduced denominators between $z$ and $D_0$; distinct reduced frequencies are separated by at least $D_0^{-2}=X^{-.5004}$. These are not frequencies in $Q$, so C103's projection cannot simply kill them. Also $\mathbb E_\pi\alpha_{a,q}=0$ for $q>1$: in the unrestricted divisor product the expected coefficient at $q$ is $\sum_{[e,\ell]=q} b_e\mu(\ell)\rho_\ell=0$ by the inversion above (terms with $(e,R_a)>1$ cancel in pairs over $\ell$). The new description controls the individual prices. It is not cancellation of the actual signed exterior, whose one-sided upper remains open.

**Mutual checks.** C2 checked the signs and supports of the stopped branches, repeated factors, the six- and five-factor caps, and the two masked projection estimates. C1 checked the joint divisor probabilities, reciprocal inversion even above $M$, the truncation cost, and the aggregate cancellation of the auxiliary coefficients. These are internal checks, not external validation.

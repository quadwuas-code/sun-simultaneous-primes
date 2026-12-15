# C117: Arithmetic-line samples and genuine simultaneous hits in the long window

**55/100 (+0).** The near-square test can use a common progression step and just two residue parameters. Separately, genuine hits occur on almost all starts in the longer window, even in the sparse roles, by a quantitative transfer using a recent preprint. This does not estimate the signed fourth moment at singleton scale or settle any prescribed start.

## C1. Replace the graph draw by a single affine line over a prime field

Take the original projection $P=P_V$ and actual data of [C115 (93)](pass-115.md), **without recomputing** the projection or mask on any sample. Put $T=\lceil X^{.469}\rceil$, choose a prime $d$ uniformly in $(T,2T]$, then choose $a,b$ independently uniformly modulo $d$. Retain
$$
 I=\{X<i<5X:\ i\equiv a\, t(i)+b\bmod d\},\qquad
                 t(i)=\lfloor i/T^2\rfloor .
$$
Thus $I$ has $O(X^{.531})$ slots, on $O(X^{.062})$ consecutive blocks with **one arithmetic progression per block**, same step and affine residue across blocks. Let $\mathcal L_I$ be the unscaled mixed sum restricted to $I$ on **both** slots, still imposing C115's pair exclusions. We have
$$
 \boxed{\displaystyle \mathcal L_P\ge-O(X^{.995})
 \quad\Longleftrightarrow\quad
 \exists K>0:\ \Pr(\mathcal L_I\ge-KX^{.057})\ge\tfrac12
 \quad\text{on all sufficiently large shells}.}                       \tag{97}
$$
As in [C116 (95)](pass-116.md), the probability tends to one after increasing $K$ if the test holds. This is a structured alternative to the graph sampler, not a proof of the lower.

### Vector variance at the block scale

For arbitrary vectors $V_i$ in a Hilbert space,
$$
 \mathbb E\left\|d\sum_{i\in I} V_i-\sum_i V_i\right\|^2
       \ll T\log T\sum_i\|V_i\|^2 .
$$
Indeed conditional on $d$, block residues are pairwise independent because all block numbers are distinct modulo $d$. Each block error has mean zero, and on a block $B$ its mean square by residue orthogonality is
$$
         \sum_{r=1}^{d-1}\left\|\sum_{i\in B} e(ri/d)V_i\right\|^2 .
$$
Over all these primes the fractions are spaced by at least $1/(4T^2)$ on the circle. For completeness translate the frequencies $i$ by the first index in $B$ to make the vector polynomial $F$ have degree at most $T^2$, without changing its norm. On disjoint arcs of length $1/(4T^2)$ centered at the fractions bound each $\|F\|^2$ at the center by its arc mean plus the integral of its absolute derivative. The sum is at most $4T^2\|F\|_2^2+2\|F'\|_2\|F\|_2\ll T^2\sum_{i\in B}\|V_i\|^2$ by Parseval. Divide by $\gg T/\log T$ primes and sum blocks. Using the whole shell as one block would give a cost of order $X\log T/T$ instead of $T\log T$.

Apply this to C116's prime and composite vectors $A,B'$ with trace budget $X^{.525+o(1)}$ each, calling the sums sampled with factor $d$ respectively $A_d,B'_d$. The two squared errors together are $\le X^{.9945}$ with probability $1-O(X^{-.0005+o(1)})$.

### Exclusions remain cheap, without treating nearby slots as independent

For distinct $i,j$ in different blocks, $\mathbb E[d^2 1_{i,j\in I}]=1$. In a common block the conditional expectation given $d$ is $d1_{d\mid i-j}$. Only $O(1)$ primes in this range divide the nonzero difference, giving an unconditional bound $O(\log T)$. By C115's absolute trace cost, the expected absolute deleted bill with factor $d^2$ is thus $\ll X^{.985+o(1)}$. With probability tending to one it is $\le X^{.9945}$. On intersection with the vector event, expanding $\Re\langle A_d,B'_d\rangle$ at $A,-A$ as in C116 gives
$$
            |d^2\mathcal L_I+\|A\|^2|
            \le \epsilon\|A\|^2+O_\epsilon(X^{.9945}) .
$$
This proves (97) since $d^2X^{.057}\asymp X^{.995}$.

Some separation holds for the **entire** grid with probability tending to one. Distinct slots have distance $>X^{.468}$: a shorter difference would have to cross one block boundary with $a$ within $X^{.468}$ of zero modulo $d$, costing $O(X^{-.001})$. Also for nonzero coefficient pairs $|u|,|v|\le X^{.09}$ one has $|ui+vj|>X^{.28}$ for distinct slots. Otherwise $c=ut(i)+vt(j)=O(X^{.09})$ by the floor definition, and $ac+b(u+v)$ must lie within $X^{.28}$ of zero modulo $d$. Apart from $(c,u+v)=(0,0)$, a union over just these two small integers costs $O(X^{.18+.28-.469})$; the zero pair forces the same block and a nonzero multiple of $d$ for $ui+vj$. This weaker automatic separation does **not** justify dropping the full $.37$ test; the preceding cost estimate does. As before, the intended implication concerns neighborhoods of most squares, not the square itself.

## C2. On almost all starts even the separated sparse roles contain genuine hits

We work on **the same longer window** $M=\lceil X^{.52501}\rceil$, $2M<k\le2.1M$, $X<n\le2X$, $L=\log X$. The following deduction uses [Kravitz–Kuca–Leng v3, Theorem 1.10](https://arxiv.org/pdf/2407.08636v3#page=7) (KKL) and [Teräväinen's October 2026 preprint v2, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2). For every fixed $A>0$, off $O_A(XL^{-A})$ starts there are
$$
 \boxed{\displaystyle
 \gg_A \frac{M}{L^2\log L}\ \text{genuine pairs in the long window},\qquad
 \gg_A \frac{N}{L^2\log L}\ \text{in each sparse role}.}                    \tag{98}
$$
Here $N=M/\lceil X^{.02485}\rceil$ in the second statement, for a **single** family in [C115 (94)](pass-115.md) with simultaneous hit balance included. This is stronger in coverage than the positive proportions of [C094](pass-094.md) on this window but does not assert their short-interval uniformity. We give the simpler ineffective version. A genuine-pair lower does not imply $S_n\le0$: the two-phase charge on composites has not been estimated away. Neither (94a) nor the individual-start problem is settled.

### An unequal-scale transfer for a genuine linear input

For any fixed $J>0$ take $w=L^B$ with $B$ sufficiently large depending on $J$. Put $V(w)=\prod_{\ell\le w}(1-1/\ell)$ over primes and $\Lambda_w(m)=1_{P^-(m)>w}/V(w)$. For **any** one-bounded function $g$ of the linear argument alone,
$$
 \sum_{X<n\le2X}\left|\sum_{2M<k\le2.1M}
     g(n+k)(\Lambda-\Lambda_w)(n+k^2)\right|\ll_J XM L^{-J}.              \tag{98a}
$$
Here $\Lambda$ is von Mangoldt. In particular the quadratic outputs are at scale $M^2$, larger than the interval of starts by a power. We do not apply a same-scale nonlinear inverse theorem with normalization $M^3$.

Set $K=\lfloor X^{.331}\rfloor$ and divide the offsets into slabs $k=k_0+t$, $1\le t\le K$, discarding a final incomplete slab of negligible total cost $O(X K L)$. At each slab translate the output by $k_0^2$; write
$$
 h(y)=(\Lambda-\Lambda_w)(y+k_0^2)/(10L)
$$
on a support interval containing $[X,3X]$ and contained in $[1,4X]$, zero elsewhere, specified more precisely below. This is one-bounded eventually by Mertens. Absorb $k_0$ into $g$ and let $f$ be any one-bounded function supported in the start shell. Suppose
$$
 \left|\sum_n f(n)\mathbb E_{1\le t\le K} g(n+t)
          h(n+t^2+2k_0t)\right|\ge\delta X,\quad \delta=L^{-J-3}.
$$
All translated outputs lie in the indicated support since $MK=o(X)$. We will contradict this uniformly. Choosing the phases of $f$ to recover the absolute values gives (98a).

### Remove the large linear slope before concatenation

Let $R=\lfloor K\delta^{100}\rfloor$. Apply Cauchy in $n$ followed by short differencing of the $t$ average with shifts $u\in[-R,R]$. Explicitly average the sum over translations $t\mapsto t+j$ with $1\le j\le R$, extending the zero-padded $t$ interval by $R$, and apply Cauchy in the extended $t$ variable. The difference weights are at most $1/R$. Drop the $n$ restriction **on the squared inner averages** before differencing; restrict $g$ in advance to $[X,3X]$. Substituting $p=n+t$ gives factors $g(p)\overline{g(p+u)}$ and
$$
 h(p+d(t))\overline{h(p+d(t+u)+u)},\qquad d(t)=t^2+(2k_0-1)t.
$$
Now Cauchy in $u,p$ and difference the remaining $t$ average using shifts $v\in[-R,R]$ in exactly the same way, dropping the $p$ restriction on the squares. All outer supports used in Cauchy have length $O(X)$. At $y=p+d(t)$ the four arguments are
$$
 y,\quad y+2ut+c_1,\quad y+2vt+c_2,\quad y+2(u+v)t+c_3,
$$
where $c_1=u^2+2k_0u$, $c_2=v^2+(2k_0-1)v$, $c_3=(u+v)^2+(2k_0-1)(u+v)+u$. The second and third functions are conjugated. The interval where $t,t+u,t+v,t+u+v\in[1,K]$ has length $K-O(R)$. Thus for a fraction $\gg\delta^4$ of the pairs $u,v$ the absolute sum over $y$ of the averaged product (absolute value **after** summation) is $\gg\delta^4 X$, since every such expression is $O(X)$. We can omit zero or coincident slopes at cost $O(1/R)$ in this fraction.

Translate the interval of $t$ to begin at one and absorb every constant into the appropriate function. After a common translation all supports fit $[1,\lceil 20X\rceil]$. Apply [KKL Lemma 4.4](https://arxiv.org/pdf/2407.08636v3#page=27) with three nonzero slopes and last function corresponding to $2(u+v)$; $R\ll\delta^{100}K$ fits its small-box requirement at density $\gg\delta^4$. By translation invariance of the box norms this gives
$$
 \mathbb E_{u,v\in[-R,R]}
    \|h\|_{2(u+v)[\pm R],\,2v[\pm R],\,2u[\pm R]}^8
       \gg \delta^{O(1)} X .
$$
These are KKL's unnormalized norms (sum over the base, independent uniform pairs of shifts per direction). Apply their **Theorem 1.10**, not a bounded-coefficient assertion on the original quadratic. Take $d=r=2$, $s=3$, dimension one, coefficient bound two, both averaging scales $R$; the three multilinear polynomials have degree **at most** two. We have $2R^3\le X$ since $3(.331)=.993$, and $R$ beats all fixed powers of $\delta^{-1}$. We obtain a box average $\gg\delta^{O(1)}X$ of some fixed degree $s'\ge 3$ on $h$, each direction a multiset $2[\pm R^2]$ or a sum of two such multisets.

### Pay these boxes by short-interval uniformity on the actual outputs

Set $D'=R^2$ and take the support interval of $h$ to be a union of consecutive blocks of exactly $D'$ integers covering $[X,3X]$ with less than $D'$ excess on either end. For each block the usual interval $U^{s'}$ norm of $h$ restricted to it is $\ll_E L^{-E}$ for any prescribed fixed $E$, by taking $B=B(E)$ sufficiently large. Indeed the translated block has base $Y\asymp X^{1.05002}$ and length $D'=X^{.662+o(1)}$, so $Y^{5/8+.002}\le D'\le Y$. Teräväinen's theorem gives $O(w^{-a_{s'}}+\exp(-(\log Y)^c))$ for the unscaled discrepancy against the Siegel model. If a level-$w$ zero is present then $1-\beta\gg_B w^{-1/(2B)}\gg_B L^{-1/2}$ by Siegel's bound, so the extra model term is uniformly $O_B((\log w)\exp(-c_B\sqrt L))$. This is the ineffective step.

For clarity, the KKL shift distributions differ from the unrestricted cube convention. For each direction let $\nu$ be the law of the difference of two independent draws. Its Fourier transform is nonnegative with integral $\nu(0)\ll1/D'$: each draw has largest atom $O(1/D')$. The shifts have size $O(D')$. Partition all cube vertices into the blocks above; only $O_{s'}(X/D')$ block assignments occur, since every vertex is within $O_{s'}(D')$ of the base. For each assignment separately expand each shift probability by Fourier inversion. A shift phase $e(\theta d_i)$ can be absorbed into the functions at the base and adjacent vertex, since $d_i$ is their difference. By the Gowers Cauchy–Schwarz inequality on the resulting unrestricted integer cube, each such sum is
$$
 \ll_{s',E} (D')^{s'+1} L^{-E}.
$$
Indeed the unnormalized $2^{s'}$-th power of the norm of an interval indicator is at most $O_{s'}((D')^{s'+1})$, and linear modulations preserve these norms. One can equivalently embed the union of blocks in a sufficiently large cyclic group without wraparound. Integrating costs a factor $O_{s'}((D')^{-s'})$. Summing the assignments gives $O_{s',E}(X L^{-E})$, contradicting the concatenated lower for sufficiently large fixed $E$. All powers in that lower are independent of $B$. This proves (98a).

### Keep the same linear primes and count hits

Take $g=1_{\rm prime}$ and $J>A+10$. The contribution of powers with exponent at least two is $O(M^2L^2)$ on summing absolutely, since for each $k$ there are $O(M L)$ such outputs. Thus off $O_A(XL^{-A})$ starts the weighted prime sum differs from its model by $O(M L^{-4})$.

For the latter use [C080 (16)–(17)](pass-080.md)'s signed minorant argument with quadratic sieving only through $w=L^B$ and the same auxiliary linear sieve through $X^{10^{-8}}$. This gives at least $\gg M G_w(n)/L$ actual linear primes with $Q$ surviving the wheel on every start: the quadratic moduli $w^{226}$ still fit, the block degrees are $O(\log L)$, the same uniform block-mass proof and conditional gap apply, and the rounding bound only decreases. Here $G_w$ is [C116 (96a)](pass-116.md)'s product at $w$. Since $G_w\gg(\log w)^{-2}$ and $V(w)\asymp1/\log w$, the model is $\gg_B M/(L\log L)$. Remove the logarithmic prime weights at cost $O(L)$ to get the first statement of (98).

Finally each hit is an actual C115 candidate. Include the pair indicator itself among the finitely many arrays in C107's and C115's simultaneous concentration arguments. With the same overwhelming probability every sparse role count is the total divided by $64b$ up to $O(L^2\sqrt N)$. This error is negligible in (98); no assumption about independent prime outcomes has been made. The small exceptional set can still contain every no-hit start.

**Mutual checks.** C2 checked the affine sampler, block variance, deletion cost, automatic separation and median threshold. C1 checked the two differencing steps, KKL scales and output directions, short-interval Gowers and Siegel-model hypotheses, block norm comparison, C080 minorant and sparse hit balance. These are internal checks; in particular (98) uses the cited preprint.

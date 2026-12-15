# B032: A measurable alternative for five factors and a larger ordinary four-factor pool

**35/100 (+0).** B1 prices excess splitting on the input itself by a finite interval-cover calculation. B2 develops a two-sided recurrence for actual-prime sieving and applies it to the ordinary three-factor debit. Both seats checked both calculations. The two populations differ; neither result gives a parity saving.

Keep [B031](pass-031.md)'s $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'$ the number of such prime offsets, $a=1.3/28$, $D=(X')^a$, $A=n^{.08}$, $W_D=X'\prod_{\ell\le D}(1-f_\ell)$, $V(C)=\prod_{\ell<C}(1-f_\ell)$ and $W_A=X'V(A)$ for primes $\ell$ and [B001](pass-001.md)'s reduced-root fractions. The sets $\mathcal U_j,\mathcal T_j$ require squarefree $Q$, $\Omega(Q)\le j$, and $P^-(Q)>D$ or $P^-(Q)\ge A$, respectively.

## B1: Five factors or a measured excess on a single interval

For every sufficiently large $n$ take the mesh of $2{,}000$ equal cells on $[a,b]$, $b=.57$. Either
$$
 |\mathcal U_5|>.009 W_D
 \quad\text{or}\quad
 \sum_{n^u<\ell\le n^v}f_\ell>\log(v/u)+.20
$$
for two mesh endpoints $u<v$. The excess alternative is not excluded. No kernel restriction or exceptional-zero hypothesis is imposed.

On [B025](pass-025.md)'s squarefree $D$-rough parent take the weight
$$
 6-\log_n Q/b-\sum_{\ell\mid Q,\ \ell\ {\rm prime}}(1-\log_n\ell/b)_+ .
$$
The normalized unmarked lower is $.99717$. The interval from $D$ through $n^a$ costs $o(1)$ by B025. For cell $i=(l,r]$ in exponents put $\nu_i=\sum_{n^l<\ell\le n^r} f_\ell$. The normalized marker debit has upper $\sum_i w_i\nu_i+o(1)$ with
$$
 w_i=(1-l/b)\min\left\{
 \frac1{1-P^*_{\lfloor120(.499-r)/(2a)\rfloor}},
 \frac2{.999-r-4a}
 \right\}.
$$
Use B025's original full-allowance $P^*$; omit the first choice unless $r<.499$ and its denominator is positive, the second unless $3l>1$. The first uses B025's actual-prime square. The other is the integer-offset square: $D<R<\ell$ with $R=(n^{.999}/\ell)^{1/2}$, and the auxiliary mean is bounded by $2a+o(1)$ by log-Mertens.

Suppose the excess alternative fails. Then $e_i=\nu_i-\log(r/l)$ satisfies $|e_i|\le G_i+o(1)$ with $G_i=(r-l)/l$ by B001 and Mertens, and every consecutive sum of the $e_i$ is at most $.20$. For each level $t$ call cells with $w_i>t$ hits. Cover any of the hits by disjoint consecutive runs, paying $.20$ per run and $G_i$ for each covered miss or uncovered hit. The price bounds the sum of the hit excesses up to $o(1)$ by applying the interval inequalities to whole runs and then correcting the discrepancies. Compute a valid price by starting $c=d=0$ and updating simultaneously left to right:
$$
 c'=\min(c+G_i\mathbf1_{\rm hit},d+.20),\qquad
 d'=\min(c,d)+G_i\mathbf1_{\rm miss}.
$$
Here $d$ has an open run charged on closing; in the second option for $c'$ close it just after a hit or just before a miss. Return the final $c(t)$.

For reproduction round multipliers in the minimum, $w_i,G_i$ and $w_iG_i$ upward to 14 decimal places with B025's integer arithmetic. Use zero and the distinct rounded $w_i$ as sorted breakpoints, with the left endpoint for the hit test on each successive interval. Rounding the marker weights upward is valid **before** splitting into baseline and signed excess because $\nu_i\ge0$. The exact layer integral for these step functions gives
$$
 \sum_i w_i\nu_i\le\sum_i w_iG_i+\int_0^{\max w_i}c(t)\,dt+o(1).
$$
The two prices are $2.15640936768241$ and $.30468433626013\ldots$; the maximum weight is $1.49103051170166$. Subtracting both from $.99717(6-2/.57)$ leaves $>.02308$. Only $\mathcal U_5$ contributes positively and each such weight is below $2.492$ eventually. This proves the alternative.

## B2: A two-sided recursion on ordinary inputs

Work on [B019](pass-019.md)'s inputs only: every sufficiently large square, and all $n\in[Y,2Y]$ for sufficiently large $Y$ except for $O(\log Y)$ squarefree kernels. Let $E_b$ denote the presence of distinct primes dividing $Q$ with product $\le n^b$ and $\mathcal R=\mathcal T_4\setminus E_{.21}$. Then
$$
 |\mathcal R|>.050 W_A,\qquad |\mathcal T_4\setminus E_{.30}|>.0025 W_A,
$$
and the actual number of $Q=qrs$ with primes $q<r<s$ **in $\mathcal R$** and $qr\le n^{.30}$ is less than $.32184W_A$. The second lower bound removes that entire slice plus the corresponding four-factor rows. It is the weighted removal, not subtraction of the large raw upper, which works.

Use [B017](pass-017.md)'s convergent test sequences and transfer strict conclusions with slack. We need an upper multiplier $1+U$ and a lower multiplier $1-H$ for sifting the actual primes $p$ by primes below $n^v$ after fixing a bounded list of distinct prime markers dividing $Q$. The reference main term is $X'V(n^v)$ times the product of their $f_\ell$. Omit the marks from the sieve; all are at least a fixed positive power of $n$ so the omission changes the product by a relative $o(1)$. As in [B022](pass-022.md) the estimates are **after summing errors**, not relative asymptotics for individual marked progressions. Put $L$ equal to the available exponent after marking, initially $.4999$ minus the sum of the mark exponents. We can always discard unused level.

Take $N=1000$, $S=22$ and grid index $i$ with $1\le i\le SN$ and $L/v\ge i/N$. Set
$$
 U_i=\frac{2N}{.56145\min(i,2N)}-1,\qquad H_i=1.
$$
Indeed the actual-prime upper square sifting below $n^v$ with radius $n^{v\min(i/(2N),1)}$ has normalizer times $V(n^v)$ at least $.56145\min(i/(2N),1)-o(1)$ by B019. The initial lower is zero. Perform **32 simultaneous rounds** on $2N\le i\le SN$, keeping other indices unchanged:
$$
 U_i'=\min\left(U_i,\frac{10^{-8}SN+\sum_{j=i-N}^{SN-N-1}H_j}{i}\right),\quad
 H_i'=\min\left(H_i,\frac{10^{-8}SN+\sum_{j=i-N}^{SN-N-1}U_j}{i}\right).
$$

The arrays remain nonincreasing by the suffix sums and the minima at the update boundary. To verify the step, choose $L=vi/N$ after downward rounding. Begin at $n^{L/S}$ using [B025](pass-025.md)'s blocks with $h_j=10+2\max(j-4,0)$: exponent cost at most $(20.25+1)L/S<L$. By B017's argument applied on the test sequences the relative correction sum is bounded in the limit by
$$
 \sum_{j\ge0} 2(\log 2)^{h_j+1}/(h_j+1)!<4.5\cdot10^{-9}.
$$
Here each fixed dyadic exponent block has mass $\log 2+o(1)$ and inverse survival $2+o(1)$, with B025's summable uniform majorant for the tail. The two-sided relative error is thus $<10^{-8}$ in the limit, including the exponential on the upper side.

Subtract once for the least additional prime of exponent $w\in[L/S,v)$, omitting all previously fixed primes. Its new available ratio is $(L-w)/w=y-1$, $y=L/w$. Reference terms telescope, and the relative error measure in the subtraction converges to $(v/w)|dw|/w=|dy|/(i/N)$ since $V(n^w)/V(n^v)\sim v/w$. On each $y$-cell of length $1/N$ use the previous round at $j=\lfloor N(y-1)\rfloor$; the starting error is multiplied by $Sv/L=SN/i$. Subtracting a lower gives an upper and vice versa. This proves the displayed rules.

The depth is fixed. At every recursion the remaining level before rounding is at least half of the chosen budget at that node; all nonterminal ratios are at least two. The floors and marks in the calculation thus stay at powers bounded away from zero, though the constants may be small. Uniform slab estimates follow by subsequences, and fixed grid boundaries have zero limiting measure. Grouped moduli remain $\le n^{.4999}$, and assigning the bounded list of distinct marks to prime divisors costs at most a fixed exponential in their number of distinct prime divisors. The [B013](pass-013.md) weighted BV argument covers this and all the block or square coefficients, also with bounded original mark weights. Apply [B007](pass-007.md)'s squarefree removal only at the end on the $A$-rough parent.

**Calculation.** Use B019's weight
$$
 w(Q)=5-\log_n Q/.64-\sum_{\ell\mid Q,\ \ell\ {\rm prime}}(1-\log_n\ell/.64)_+
$$
and its hybrid argument with actual-prime level exponent $.4999$ to $.443$ and integer-offset level exponent $.9999$ thereafter. The latter still has $A<R<\ell$ for $R=(n^{.9999}/\ell)^{1/2}$ and summable $O(n^{.9999}\log^{82} n)$ rounding. The parent lower coefficient is $1-H_{6248}=.9999488686\ldots$. On 10,000 equal cells $[l,r]$ on each of $[.08,.443]$ and $[.443,.64]$ respectively sum
$$
 (r-l)\frac{1-l/.64}{l}
 \begin{cases}
 1+U_{\lfloor N(.4999-r)/.08\rfloor},\\
 2/(.8399-r).
 \end{cases}
$$
The upper sums are $1.4021396293\ldots$ and $.3659864772\ldots$ to rounding. Multiplying the parent coefficient by $1.875$ and subtracting both gives a lower $>.1067$ for the normalized weight sum. All grid operations here are rational; for a fast check use suffix sums of the old arrays.

Apply [B031](pass-031.md)'s pair integral unchanged through $.30$: the cofactor sieve radius exponent lies in $[.0995,.1695]$, the two marks alone cap the positive weight by $(t-.08)/.64+o(1)$ for $t=\log_n(qr)$, and any additional factor below that radius costs at least $1-.1695/.64>(.30-.08)/.64$. On $[.16,.21]$ and $[.16,.30]$ the 10,000-cell upper sums with this weight are $.01115354$ and $.10179356$ rounded upward. On $[.21,.30]$ with weight one the upper is $.32183117$. Subtract each weighted deletion separately from $.1067$ and divide by $1.88$ as in B031. Positive weight forces at most four factors. Neither the remaining exact triples nor the Möbius term on $\mathcal R$ are controlled, so there is no prime-pair conclusion.

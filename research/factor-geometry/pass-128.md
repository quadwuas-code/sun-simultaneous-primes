# C128: Separated path draws and a one-logarithm local theorem

**55/100 (+0).** The near-square test can use fewer, more expensive path records; the sign remains open. The long-window near-full coverage theorem now needs a constant times one logarithm above the offset scale. We also prove why that particular mean-square replacement cannot be pushed to smaller orders. No singleton guarantee or repriced fourth bound follows.

## C1. A separated three-step walk on the original coprime form

There is also an equivalent test with $\lfloor X^{.0132}\rfloor$ **path** draws. Here we use the **original** [C120](pass-120.md) matrix $C$, not either shorter cutoff. The records now score deterministic vector-valued transforms, **not** single triples $(m,a,b)$. This distinction matters for the work needed to evaluate them.

In physical coordinates put $P=M_{\phi_0}$. For $1\le d\le5X$ squarefree form the real endpoint arrays
$$
  u_i(d)=(P(c_m1_{d\mid m})_m)_i,\qquad
  v_j(d)=(P(z_m1_{d\mid m})_m)_j,\qquad
  z_m=\sum_{ab=m}z_{a,b},
$$
with [C123](pass-123.md)'s signed inputs, including all ordered-pair multiplicities. Write $A_i=\|u_i\|^2,\ B_j=\|v_j\|^2,\ S=\sum_i(A_i+B_i)$ and $F_{ij}=\sum_d\mu(d)u_i(d)v_j(d)$. The **full coprime sum** of [C124](pass-124.md) is exactly
$$
              X^{-1.44}\sum_{i,j} (T_0^3)_{ij}F_{ij},\qquad
       |F_{ij}|\le(A_i+B_j)/2,\quad S\ll X^{1+o(1)}.                    \tag{119}
$$
Use the physical Gram identity, Möbius inversion, Cauchy and Parseval with the divisor bound. Both endpoint arrays use only finitely many sites by truncation. For any interval $I$ of length $\ge X^{.7405}$ we also have $\sum_{i\in I}(A_i+B_i)\ll |I|X^{o(1)}$: restrict the input to the $X^{.74025}$ enlargement before applying the same norm argument.

### Charges of the omitted paths

One edge from site $x$ chooses a root $s$, a block $b$ and two offsets $l,k$ in that block, with weight
$$
   \Phi((x-d_l-s^2-u_b)/h-3/2),\qquad
   x'=x+d_k-d_l,\qquad d_k=k(k-1).
$$
Here $u_b$ in the weight is C110's block start, not the array $u_i(d)$. The edge reverses by exchanging $k,l$ without changing weight. By [C110 (83c)](pass-110.md) the total weight from any site is $\ll h^2 X^{o(1)}$. Fixing **one** label $s,l$ or $k$ costs at most $h X^{o(1)}$ in total weight: for $s$ or $l$, sum the decaying majorant over the other variable using square spacing, then take all $k$; for $k$, use C110's first-offset sum.

Keep paths of three edges subject to the following internal separations:

* every two of their three roots and every two of their six offsets, within each list, differ by at least $X^{.23}$;
* every two of the four sites differ by at least $X^{.733}$.

At each extension, meeting a forbidden root or offset interval costs $\ll X^{.23}hX^{o(1)}$ in edge mass; for $k$ near its own $l$ use the same number of choices after fixing $l$. To enter a forbidden site interval only $O(1+X^{.733}/H)$ final offsets are possible at fixed $s,l$, by spacing. The latter costs $\ll h X^{.233+o(1)}$. Thus paths omitted at any step have row sums $\ll X^{1.44-.007+o(1)}$. The same holds for columns by reversal. By (119) the total cost after normalization is $\ll X^{.993+o(1)}$. In particular short returns are harmless even with the original projection.

### The new draw and its error

If $S\le X^{.9934}$ take an empty sample: the row bound in (119) gives a total of size $\ll S X^{o(1)}\ll X^{.9935}$. For larger $S$ put $\Delta=X^{.480005}$. Start on the left at $i$ with probability $A_i/S$, or on the right at $j$ with probability $B_j/S$. At each of three steps take each labeled edge with probability its weight divided by $\Delta$, returning zero on leftover probability; these probabilities are valid for sufficiently large $X$. Also return zero for a path violating an internal separation. Reverse right-started paths so that $i,j$ always denote the left and right endpoints. Score a surviving draw by
$$
                X^{-1.44}\Delta^3 S\,\frac{F_{ij}}{A_i+B_j} .
$$
The two orientations supply the denominator exactly, so the expectation equals the retained part of (119). A zero denominator cannot be drawn. For $N=\lfloor X^{.0132}\rfloor$ independent draws the variance of the **mean** is at most
$X^{-2.88}\Delta^6 S^2/(4N)\ll X^{1.98683+o(1)}$.

Require also, across any two surviving paths, site separation $\ge X^{.96}$ and root and offset separations within their respective lists $\ge X^{.21}$. These conditions fail with probability $o(1)$. Indeed each site is within $O(Hh)$ of its starting site, so the local bound on $S$'s summands costs at most $X^{.96+o(1)}/S$ per pair of draws. Each root or offset interval costs $\ll X^{.21}h X^{o(1)}/\Delta$ by the one-label bound. Multiplying both by $O(N^2)$ still gives $o(1)$.

Consequently [C125 (113b)](pass-125.md), with its unchanged slopes and weights, is equivalent by C124 and Chebyshev to the following: for some fixed $K$ on all sufficiently large shells, with probability at least $1/2$ the mean score is at least $-K X^{.9935}$ **and** the across-path separations hold (zero score and no paths in the empty case). No estimate for the sign has been proved. These paths use disjoint input neighborhoods across records, not necessarily disjoint individual factor labels inside the transformed sums.

## C2. Test only the off-diagonal quadratic norm

For every fixed $\delta>0$ there is a constant $C_\delta$ such that in every interval of
$$
                           H\ge C_\delta M\log X                          \tag{120}
$$
starts inside the shell, [C125 (114)](pass-125.md) holds for all sufficiently large $X$. In particular, outside at most $\delta H$ starts there are $\gg_\delta M/L^2$ genuine prime pairs in the **same** $V$, and the [C120](pass-120.md) sparse charge vanishes on every certified member. This is qualitative: no effective $C_\delta$ or residual fourth bound is claimed. We prove the assertion along every sequence with $R_1/L\to\infty$, $R_1=H/M$, which implies (120) by contradiction (otherwise choose failures with $H/(ML)$ and $X$ both tending to infinity). The pair-count constant can be fixed in advance from the last paragraph of C125.

### Polarize first, then take the dual

We bypass [C123 (110)](pass-123.md). Use real one-bounded $f$ on $[H]$ and the notation $P=n_0+p$, $\mathcal P$, $R=\lceil3R_1\rceil$, $Y=M^2$, $U$ and $\langle\cdot\rangle$ of [C123-124](pass-124.md). All linear inputs vanish outside $n_0+\mathcal P$. For two such inputs $F,h$, expand
$$
 \langle U(f,F)U(f,h)\rangle
    = \mathcal E_{\rm diag}(F,h)+H^{-1}\sum_{p\in\mathcal P}F(P)D_h(P),
$$
where the diagonal uses identical offsets and
$$
 D_h(P)=\frac1{MR_1}
   \sum_{\substack{0<|t|\le R\\ k,k+t\in V}}
       f(p-k) f(p-k-2kt-t^2)\,h(P-(2k-1)t-t^2).
$$
Indeed $YR_1^2=HMR_1$ and the two offsets sharing the same output are $k,k+t$. In particular
$$
           |\mathcal E_{\rm diag}(F,h)|
                \ll (HR_1)^{-1}\sum_{p\in\mathcal P}|F(P)h(P)|.
$$

Use [C126](pass-126.md)'s fixed-complexity sieve $\nu$ with $\tau=\nu-\Lambda_w$. For all $|h|\le 1+\nu$,
$$
       \left|H^{-1}\sum_{p\in\mathcal P}\tau(P)|D_h(P)|^2\right|
                              \ll w^{-c}+o_w(1)                         \tag{120a}
$$
for some absolute $c>0$. Indeed open the square with **independent** long offsets $k,k'$ and nonzero short parameters $t,t'$. Besides the signed argument of slope zero, the slope vectors in $(k,k')$ are
$$
  (-1,0),\quad(-1-2t,0),\quad(-2t,0),\qquad
  (0,-1),\quad(0,-1-2t'),\quad(0,-2t').
$$
All seven are distinct. Choose $z\in\{0,\ldots,21\}$ so their scalar products with $(1,z)$ are distinct: each pair excludes at most one choice. Partition the short tuples by the first such $z$. Put $k'=zk+q$ and keep $q$ as a parameter in a box of length $O(M)$, retaining every original mask. This shear has determinant one. At each slope $\alpha$ other than zero apply [C124 (112c)](pass-124.md)'s weighted Cauchy in $p+\alpha k$, introducing a length-$O(M)$ shift, with majorant one on the $f$ slots and $1+\nu$ on the $h$ slots. The outer lengths stay $O(H)$ since $|\alpha|\ll R$.

Each retained majorant occurs once at its elimination and is later copied only at **different** slopes. Thus all signed and positive weight arguments stay distinct polynomials in the long variables: different slopes stay different, and within a slope each copying gives a nonzero coefficient on the fresh shift in the translated copy. Every argument has common free coefficient one in $p$. C126's positive bound pays the intermediate Cauchy factors and its signed bound pays the final average, using full box normalization on each short-tuple restriction. The resulting root losses are fixed, proving (120a). This argument has no short diagonal to pay inside the square and needs no estimate against an arbitrary bounded function of the output.

### A single bounded replacement against its own residual

Take $K$ large and fixed, $w=K^A$ with $A$ sufficiently large and fixed. As in C124 let $B_K$ stand for changing fixed powers of $1+\log K$ times fixed constants. For $|h|\le C K(1+\log w)(1+\nu)$, weighted Cauchy using $\Theta\ll(1+\log w)\nu$, then (120a) by scaling, gives
$$
 \left|H^{-1}\sum_p\Theta(P)D_h(P)\right|
 \le B_K\left(H^{-1}\sum_p\Lambda_w(P)|D_h(P)|^2\right)^{1/2}+K^{-2}
$$
for large enough $X$. Here and below sums in $p$ are over $\mathcal P$. Fix $C$ large enough for the prime majorant and the bound for $\Lambda_w$. By finite-dimensional separation there is $g_*=\Lambda_w \ell$ with
$$
  H^{-1}\sum_p\Lambda_w(P)|\ell(P)|^2\le B_K,\qquad
  \left|H^{-1}\sum_p(\Theta-g_*)(P)D_h(P)\right|\le K^{-2}
$$
**simultaneously** for the whole indicated box of $h$. Indeed the first term of the preceding upper bound is the support function of the image of a weighted Euclidean ball under the transpose of $h\mapsto D_h$ (enlarge $B_K$ by squaring). By homogeneity the second is the support function of $K^{-2}$ times the polar of the test box, with the same pairing. Thus one replacement works even for a test chosen afterwards.

Clip by $g=g_*1_{|\ell|\le K}$ and put $r=g_*-g$. The choice $h=\Theta-g$ is now admissible. The diagonal with $F=\Theta-g_*$ and this $h$ costs $O_K(L/R_1)=o_K(1)$ by Cauchy, since $H^{-1}\sum_p\Theta(P)^2\ll L$ by the prime majorant and both model second moments are $O(B_K)$. By [C124 (112a)](pass-124.md) the clipped tail has $\langle |U(f,r)|^2\rangle\ll B_K K^{-1/10}$, since its normalized first and second moments on the input are $\ll B_K/K$ and $\ll B_K$. Hence with $G=U(f,\Theta-g)$,
$$
    \langle G^2\rangle
     \le K^{-2}+o_K(1)+
            \langle |U(f,r)|^2\rangle^{1/2}\langle G^2\rangle^{1/2}
     \ll B_K K^{-1/10}+o_K(1)
$$
where the last bound follows by absorbing half the left side. C124 (112c), using C126's $O_{K,v}(L/R)$ diagonal cost and increasing $A$ if needed, now restores the genuine quadratic prime weight as in (112). C125's dense inverse and fixed-wheel lower finish the proof.

### Why this mean-square replacement has a real scale limit

For $1\le R_1=o(L)$ and $f=1_{[H]}$, positivity and just the equal-offset terms give
$$
           \langle U(f,\Theta)^2\rangle
          \ge (YR_1^2)^{-1}\sum_{a=1}^{H}\sum_{k\in V}
                            \Theta(n_0+a+k)^2\gg L/R_1 .
$$
Use C125's linear prime lower with modulus one on every row. Yet $U(f,g)$ for any uniformly bounded $g$ is uniformly bounded, since each output uses $O(R_1)$ offsets. Thus approximation in **unweighted** mean square by fixed bounded inputs cannot extend below this scale. This is an obstruction to the method, not to actual prime pairs.

**Mutual check.** C2 checked C1's exact endpoint transforms, local energy, label and path costs, orientation normalization and variance. C1 checked C2's polarization and masks, shear and Cauchy steps, separation in the dual test box, residual and diagonal bounds, quantifiers and lower obstruction. Both checks are internal.

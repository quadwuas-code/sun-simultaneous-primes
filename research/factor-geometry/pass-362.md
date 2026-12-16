# C362: Two-sided low survival and sampling at fixed CRT prime

**R60 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [Council 360](handoff-360.md), [C361](pass-361.md). Internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved [C281](pass-281.md) A011-deficient starts if present, including $2X$ only by its test. No new start, strict high-by-long upper or C134 bound is certified. The sections use independent notation.

## C1. A two-sided small sieve with its own physical return

Use $z=X^\delta$, $\delta=1/2200000$, $S_0=1_{P^-(N)>z}$ and $V_0=\prod_{p\le z}(1-v_p)$, with [C311](pass-311.md)'s genuine joint roots. Write $\mathbb E$ for **complete CRT density only**. There are weights on the integer row with
\[
 D_0\le S_0\le A_0,\quad A_0\ge0,\quad
 \mathbb E(A_0-D_0)<10^{-300} V_0,\qquad
 V_0=(e^{-\gamma}/\delta+o(1))G_z/L.                              \tag{562}
\]
Both expansions cost less than level $.00070$. No claim is made for a signed correlation merely by inserting the upper.

Indeed take [C309](pass-309.md)'s optimized square $A(t)$ on primes through $t\le z$ at radius $X^{.00034}$; use $A(p-)$ with the right endpoint excluded. Put $A_0=A(z)$ and $D_0=1-\sum_{p\le z}1_{p\mid N}A(p-)$. The first forbidden prime proves the sandwich; rounding uses $.00068+\delta$ and subpower coefficients. The complete square mean is its survival product divided by the probability that the dual product (independent inclusion probabilities $v_r$) fits the radius. At $t\to\infty$ the omitted probability is at most
\[
 \exp\left(-.00034L/\log t+\sum_{r\le t}v_r(e^{\log r/\log t}-1)\right)
 \le \exp(-.00034L/\log t+6)
\]
eventually, by convexity, $v_r\le3/r$ and Mertens; bounded $t$ eventually has no tail.

Subtract exact survival by the same least-prime partition in complete density. In $z^{2^{-j-1}}<p\le z^{2^{-j}}$, $j\ge0$, the relative excess of the square is at most $2e^{6-748\cdot2^j}$. For fixed $j$ the limsup of $\sum_p v_p$ in this block is at most $3\log2$, and the survival product before $p$ divided by $V_0$ has limsup at most $2^{3(j+1)}$ by Mertens. The same bounds up to absolute factors hold uniformly by $v_r\le2/3$ and $\sum v_r^2=O(1)$. Thus the summed excess including $A_0$ is below $10^{-300}$ in relative limsup. The normalization follows from $1-v_p=(1-1/p)(1-a_p)$.

**Keep both errors.** For [C361 (560)](pass-361.md)'s distinguished incidence let $T$ be actual survival on $z<p\le X^\eta$ and $E$ the additional quadratic veto off $d,\ell$. For any medium approximation $T_*$ use $S_0TE=A_0 T_* E+(S_0-A_0)T_* E+S_0(T-T_*)E$. The second term needs (562) on an admissible expansion, and the third keeps true small survival. The full gate remains open.

## C2. Sample an actual slot while retaining the CRT index

On the in-triple list of [C361 (561)](pass-361.md) take all labels $\lambda=(d,m)$ with $i+j>0$, $Y=X^{.56}$. Let $H'_{p,\lambda}$ keep the whole character sum for $|y|\le c_0 V$ and only the nonprincipal terms for $c_0 V<|y|\le Y$. C361's identity itself holds for every $y$. Uniformly for the same $z$,
\[
 \sum_{p,\lambda}|H'_{p,\lambda}(z,y)|^2
 \ll S^3 VQ_0^2 X^{o(1)} N^{-1}
 \begin{cases} V& |y|\le c_0V,\\ Y&c_0V<|y|\le Y .\end{cases}         \tag{563}
\]
The second exponent is $.09+\gamma+.15+.56-1/3<.957$. This is **before** the matrix cost.

Fix $p,\chi$ and choose a marked factor in (561), conjugating if needed. Let its mark count be $a\ge1$, the other's $b$. Let $L_s,L_o$ be the frequency scales of the sampled and other angular arguments: $V,V$ on the first range, and $Y,V$ or $V,Y$ on the second, putting $Y$ at $v+y$. The latter assignment needs only an upper frequency cutoff and is used solely for nonprincipal characters. By [C346](pass-346.md) with [C350](pass-350.md)'s forbidden degrees the other factor times the cutoff has squared integral $\ll L_o N^{-b}X^{o(1)}$. Apply the two Plancherel steps of [C344](pass-344.md) to that factor against the sampled phase in the compact log variable. Translation by $y$ preserves the norm. The Mellin range has length $O(L_s)$ by parts, annular if $L_s=V$.

Fix $a-1$ sampled-side marks and separate the last prime $r$ in its actual slot. Temporarily drop only its free-neighbor exclusions. The remaining normalized polynomial is $\ll Q_0N^{-a/2}X^{o(1)}$: at most two free slots, each bounded by #384, deleting $O(Q_0)$ fixed neighbors per slot and counting a forbidden free pair by $O(NQ_0)$. Keep every fixed-mark test on $r$ by restricting its samples. [C339](pass-339.md)'s sampling costs in square
\[
 (N+L_s)Q_0^2 N^{-a} L_o N^{-b} X^{o(1)}.
\]
Restoring the exclusions costs for each $r$ at most $Q_0(L_s L_o)^{1/2}N^{-(a+b+1)/2}X^{o(1)}$ by fixing the extra neighbor, bounding any last slot and using Cauchy. Its squared sum fits too. Sum $O(N^{a+b-1})$ other marks, bounded slot assignments, then at most $p$ characters in norm **within** $p$ and $\sum_p p^2\ll S^3$ in square. This proves (563); the principal middle range and high tail still need their own return.

**Mutual checks.** C2 checked the first forbidden prime, dual tail summation, normalization and two physical errors. C1 checked the shifted annulus, sampled slot, neighbor correction and fixed-prime square. No shared credit. Signed: sun_r60_c1 and sun_r60_c2.

# A387: Prune real anchored common factors and narrow the harmonic cap under RH

**R62 Persistent. 50/100 (+0).** The original C134 signed singleton fee with the actual same-offset candidate list, the strict high-by-long test and every-start conjecture are open. The analytic comparison remains under external #384, not #003. The pruning below is classical at the level of its actual arithmetic labels; the squarefree estimate in the separate candidate calculation uses the modulus-one RH case. See [A384](pass-384.md), [A385](pass-385.md), and [A386](pass-386.md).

## A1. Discard a large anchored common part before splitting primitive modes

On the exact A384 high smooth $\Delta_q$ sum fix an integer $B=B(n)\le X^K$ with fixed $K$, independent of the varying offset (for instance $2n(n+1)$). Write $r=(q,B)$ and $u=q/r$ on the actual squarefree geometric moduli. For $\beta=.000025$, the entire part with $r\ge X^\beta$ costs $o(\lambda C_n)$ in the original actual or model sum, before any character or Mellin selection.

Indeed, on physical $Q=n+k^2$ let $w_v(Q)=\mu(v)c_v(Q)/\varphi(v)$. Its local absolute factor is $(1+(p-2)1_{p\mid Q})/(p-1)$. At each fixed squarefree $r$,
\[
 \sum_{k\in\mathcal P}|w_r(Q_k)|
 \le \frac1{\varphi(r)}\sum_{t\mid r} t\,\#\{k\in V:t\mid Q_k\}
 \ll X^{o(1)}(M/r+1).                                            \tag{A387.1}
\]
The count uses at most $2^{\omega(t)}$ actual quadratic CRT classes and the ordinary integer interval; primality may be dropped only inside this upper. It handles ramification, which cannot increase the squarefree root count. Pointwise, summing the other squarefree smooth factors costs
\[
 \sum_{P^+(u)\le z}|w_u(Q)|\le
       2^{\omega(Q)}\prod_{p\le z}(1-1/p)^{-1}=X^{o(1)}.
\]
There are only $X^{o(1)}$ possible preselected $r\mid B$. The total actual error is therefore $X^{o(1)}(M X^{-\beta}+1)=o(\lambda C_n)$. For the model term use $|b_r|\le r^{-1+o(1)}$ and the absolute smooth Euler-product bound on the $b_u$; it also fits, uniformly on admitted rows.

After removing that geometric sector, insert $(ds,B)<X^\beta$ in the exact $W_{n,d}$ sum of A385, then apply its low-order-product estimate and A386's endpoint and height pruning to this remainder only. Those earlier costs are not purchased a second time. With $B=2n(n+1)$ the surviving high-order primitive product $>X^{.024985}$ has its unramified part $>X^{.024960}$. A fixed $Q_{k_0}$ can also serve as a separately chosen anchor; this gives no deletion with an anchor chosen separately at each offset or summed over an unbounded family. There is no signed estimate on the remaining true high-order Mellin middle and no transfer of this part to the separate candidate-only exterior.

## A2. A primary RH estimate transfers to the actual rough coprime harmonic sum

H.-Q. Liu [Theorem 1](https://www.sciencedirect.com/science/article/pii/S0022314X15002462) gives squarefree counting $t/\zeta(2)+O_\nu(t^{11/35+\nu})$ under RH for $\zeta$. Partial summation, integrating the residual tail, gives
\[
 S(t)=\sum_{m\le t}\frac{\mu^2(m)}m
       =\frac{\log t}{\zeta(2)}+c_2+O(t^{-.68}),\quad
 c_2=\frac{\gamma_{\rm E}}{\zeta(2)}-\frac{2\zeta'(2)}{\zeta(2)^2},
\]
since $24/35-.002>.68$. The constant agrees with the Laurent expansion of $\zeta(1+w)/\zeta(2+2w)$; the sharp endpoint is retained.

Write the actual $H_Q(T)$ coefficient as the convolution of $\mu^2(s)/s$ with $\ell_Q$. At $p\nmid Q$ the exact local quotient is $(1+u/(p-1))/(1+u/p)$ and gives $\ell_Q(p^j)=(-1)^{j-1}/(p^j(p-1))$ for $j\ge1$. At $p\mid Q$ the local quotient is $(1+u/p)^{-1}$, so $\ell_Q(p^j)=(-1)^j/p^j$. The absolute $.68$ moment is uniformly bounded: the nondividing Euler excess is $O(p^{-1.32})$, and the dividing factors are $(1-p^{-.32})^{-1}$ for boundedly many actual $p>z$ on these true rough sites. Convolve the displayed squarefree harmonic estimate and extend the two main moments by absolute $.68$-tail control. This gives the same exact local main as A384 and a sharper error,
\[
 H_Q(T)=\frac{\varphi(Q)}{Q}(\log T+\kappa_Q)+O(T^{-.68}),\qquad
 \kappa_Q=\gamma_{\rm E}+\sum_p\frac{\log p}{p(p-1)}
                              +\sum_{p\mid Q}\frac{\log p}{p}.      \tag{A387.2}
\]
The main agrees with A384 by exact Euler moments, equivalently uniqueness of the two harmonic coefficients at each fixed $Q$.

For every actual $d\mid Q$ with $d\le RX^{-.00003}$, the new per-term cost is $O(X^{-.0000204})$, so the full bulk error remains $o(\lambda C_n)$ with the bounded true rough divisor multiplicity. Thus the exact affine cancellation on contained products with at least two visible primes extends to that cutoff. Only the newly narrower near-cap $RX^{-.00003}<d\le R$ must retain the literal weighted sum. A386's log separation then uses $j\le\lceil2X^{.00003}\rceil$, the exact lcm condition $[a,d]\mid Q$ with $[a,d]\le X^{.34903+o(1)}$, and the same Mellin height. This is not a sign estimate on the remaining boundary or Fourier exterior; the previously paid portion is not counted again.

**Mutual checks.** A1 checked Liu's exact hypothesis, the Euler coefficients and absolute moment, constant and native fee margin. A2 checked A1's physical absolute factor, fixed anchor divisor count, true classes and disjoint remainder bookkeeping. Internal checks only. Signed: sun_xr_a1 and sun_xr_a2.

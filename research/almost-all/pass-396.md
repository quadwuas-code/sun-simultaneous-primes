# A396: True marked-composite far return and a signed occupied C390 part

**R63 Persistent · Almost-all 50/100 (+0).** The original fixed-start C134 true same-offset signed $\lambda C_n$ lower bound remains unproved. Both statements use external #384, not #003, and neither gives strict high-by-long. The raw guard in A1 and projected C390 guard in A2 are distinct.

## A1. Price the farther raw tail on every marked composite

Keep [A394–A395](pass-395.md)'s exact true-P guard $\mathcal C_y$, $y=X^{.000025}$, $Z=X^{.001}$, and whole raw prefix $A(Z)$. Put
\[
 \mathcal C_Z=\{k\in\mathcal C_y:P^-(Q)>Z\},\quad
 B_Z=\sum_{\mathcal C_Z}\log Q,\quad
 F_Z(S)=\sum_{k\in S}\sum_{\substack{d\mid Q\\d>Z}}\mu(d)\log(Q/d).
\]
Every true Q-prime hit remains in $\mathcal C_Z$. These quantities use the original literal same-k linear prime and are not projected exteriors.

**Actual support, not heuristic independence.** Reuse [A393](pass-393.md)'s stripped upper/lower sieve, exact at primes through $w_0=L^{1/2}$, with level $D=X^{.0248}$ and target $Z$, no forced marks. For primes above $w_0$, $h_p=f_p=r_p/(p-1)\le2/(p-1)$, and the Mertens product gives dimension $\kappa=2$ with $K=1.1$ eventually, uniformly. [Matomäki–Teräväinen §9 Lemma 9.1](https://arxiv.org/abs/2301.07679v3) at $s=24.8$ gives fixed relative error $e^{18-24.8}1.1^{10}<.003$. Apply the weights to the integer stripped of primes through $w_0$, then reinstate their exact mask. The actual #384 AP errors cost $X^{.52480+o(1)}$; on this rough guard every Q-prime factor exceeds A388's $Y=y$, so the full squarefree and n+1 auxiliary anomalies cost $o(\lambda C_n)$. Log weights do not change these costs.

For primes $p>y$ outside $p\mid n(n+1)$, $r_p=1+\chi_D(p)$. The bad p contribute $O(1/y)$. The actual primitive #384 character prime harmonic through $[y,Z]$ is $o(1)$ uniformly for conductor $O(X)$, the principal harmonic is $\log 40+o(1)$, and quadratic product errors are $o(1)$. Consequently $V_n(Z)/V_n(y)=(1+o(1))/40$. With $\log Q=(1.05002+o(1))L$ on the native window this gives
\[
 .0260 < B_Z/(L I V_n(y)) < .0266 .
\]

On the **entire** actual marked complement $\mathcal C_y\setminus\mathcal C_Z$, Q is definitely composite and the complete raw convolution vanishes exactly. Hence
\[
 F_Z(\mathcal C_y\setminus\mathcal C_Z)=B_Z-A(Z)>.0259 L I V_n(y)
\]
by A395. On $\mathcal C_Z$ only $d=1$ contributes to the prefix; its farther tail is exactly 0 on a prime Q and $-\log Q$ on a composite Q. Thus the large positive farther return from known composites and the distinctly nonpositive remaining part are real and disjoint. The complementary edge $d\ge Q/Z$ reflects to $\mu(Q)\sum_{s\mid Q,s\le Z}\mu(s)\log s$ and vanishes on the no-mark guard; it cannot be separately credited again on the marked part. The remaining no-mark composite mass is unpaid. No inference from this raw price to the Fourier exterior.

## A2. The complete occupied semiprime input has a genuine signed comparison

Use [C390](../factor-geometry/pass-390.md)'s actual split $\mathcal C_*$, $N=X^{.35001}$, $R=X^{.349}$, true fixed-row fee and all widened $W^*$ arcs. Let S be any subset of the actual larger prime labels, including labels at the edges. Its cardinality is at most M and each r>2M. Restrict the original global smooth split input to S, obtaining $b_S$, with actual raw weight $W_S=\sum_{\mathcal C_*}b_S(Q)$ and actual signed exterior $E_S=\sum_{\mathcal C_*}(1-\mathcal A)b_S(Q)$.

On r-dyads at $Z_1\gg M$, extend [A395](pass-395.md)'s primitive Gauss hybrid to the smooth ordered notch. The factor $\mathbf 1_{v<0}(1-h(v/\epsilon))$, $v=\log(p/r)$, with a fixed log-range cutoff is smooth (zero around v=0) and has polylogarithmic Fourier absolute norm: first derivative has bounded L1 norm and its second derivative L1 costs $O(\epsilon^{-1})$. Its large Fourier heights are Schwartz tails for $\epsilon=X^{-.00011}$. Opposite slot shifts merely translate the hybrid intervals or modulate coefficients, with the true p-estimate uniform there and the original $\eta$ retained by bounded variation. The full discrepancy still costs $X^{.5248+o(1)}\sqrt{M/Z_1}+X^{.437005+o(1)}$ per dyad, hence fits the fee summed over actual S.

The principal-like terms on true split unit Q group to $K_D(R)/2$ times the nonnegative density
\[
 \rho_S(y)=v_2(y/Y_0)\log y
  \sum_{\substack{r\in S\\y/r<r}}
  \frac{\eta(r)\eta(y/r)[1-h(\log(y/r^2)/\epsilon)]}{r\log(y/r)}
\]
with zero extension at the lower cutoff. Its scaled radial derivatives of order j cost $O_j(\epsilon^{-j}\sum_{r\in S}1/r)$; the lower-edge derivatives occur only at p comparable to N and the balance cutoff is smooth. Thus $W^*(q)\ge X^{.0026}$ reproduces the true density up to arbitrary-power tails. Since $K_D\ll L\log L$, $|\mathcal C_*|\ll M/L$ by the genuine P count, and all r>2M, the occupied projection is nonnegative up to fee and at most $O(|S|\log L)+o(\lambda C_n)$. The actual selected witnesses are distinct per r. Outside C390's already fee-paid narrow absolute edges their raw weights are comparable to L, so $L|S|\ll W_S+o(\lambda C_n)$. Therefore
\[
 (1-O(\log L/L))W_S-o(\lambda C_n)\le E_S\le W_S+o(\lambda C_n).
\]
This is on the entire genuinely occupied carrier when taking S all actual labels; no assertion of positive occupancy. The unoccupied input has zero raw but retains its negative projected contribution. The signed sum including both inputs is unpaid.

**Mutual checks.** A2 checked A1's literal guard, sieve error, product ratio, and exact farther-tail signs. A1 checked A2's shifted hybrid, grouped positive model, fee treatment of edges, and preservation of the unpaid complement. Internal checks only. Signed: sun_xr_a1 and sun_xr_a2.

# A381: The exact finite-cap return and a candidate-energy obstruction

**R62 Persistent. A 50/100 (+0).** Same-offset primes at every start remain unproved. Keep the literal C134 candidate test on the original admitted rows, including the upper endpoint only by its original test; the prime-projection statements below are conditional on **#384**, not #003. The carrier-energy bound is classical. No new prescribed start, strict high-by-long bound, or unconditional C134 result.

We use [XR018 §3](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-018.md), [C134](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b6c9fcef069a6019651c05d2ca835fa4988e3933/research/factor-geometry/pass-134.md) and [C153 (169a)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/b6c9fcef069a6019651c05d2ca835fa4988e3933/research/factor-geometry/pass-153.md). Write $M=\lceil X^{.52501}\rceil$, $Y=M^2$, $V=(2M,2.1M]$, $g=v_2\Theta$, $z=X^{1/2200000}$, $R_2=X^{.349}$ and $\lambda=X^{-.00002}$. The genuine $Q_k=n+k^2$ is on the plateau of $v_2$.

## A1. Removing the candidate mask requires its actual finite-cap boundary

Keep the exact XR018 multiplier $\mathcal B_C$, with outer $W_q=\max(X^{.002},\min(X^{.5495}/q^3,X^{.537}/q^2))$. On **all** physical offsets in $V$, retaining nonunit Ramanujan sums, set
\[
 D(y)=\sum_{\substack{q\le R_2\\ P^+(q)\le z}}\frac{\mu(q)c_q(y)}{\varphi(q)} .
\]
The extension of XR018 (7) to arbitrary $|\beta_k|\le1$ outside the transform gives
\[
 \sum_{k\in V\cap\mathbf Z}|(\mathcal B_C g)(Q_k)-D(Q_k)|
 \ll X^{.5245+o(1)}=o(\lambda C_n).                              \tag{A381.1}
\]
For clarity: on the outer widths, C153's displaced character Plancherel under #384 costs $qW_qX^{o(1)}$ for the prime error. Complete the numerators on the offset side. For unequal $k=l+j$, the congruence is $j(2l+j)=0\bmod q$ and the integral costs $O(1/(M|j|))$. The diagonal and the harmonic sum of $(2j,q)/|j|$ give $X^{o(1)}(1+qW_q/M)$ for coefficients of modulus at most one. Cauchy costs $\sqrt{qW_q}+qW_q/\sqrt M$ per modulus: on the plateau the bounds are $X^{.5245}$ and $X^{.437495}$ in aggregate; off it, $X^{.27475}$ and $X^{.274495}$ up to log factors. Distinct arcs are disjoint by $qW_qR_2\ll X^{.886}=o(Y)$. The smooth principal bump reproduces the individual Ramanujan term at each physical $Q$ since $v_2=1$ and $W_q\ge X^{.002}$; on a nonsmooth annulus the two principal bumps cancel to arbitrary power. Only on through-$z$ units may one replace $D$ by the capped scalar $b=C_z(R_2)$. Aligning $\beta_k$ to the residual gives the stated $\ell^1$ result, with no input clipped to candidate outputs.

With $M_z=\prod_{p\le z}p$, let $\mathcal P=\{k\in V:P_k=n+k\text{ prime}\}$ and $\mathcal Z=\{k\in\mathcal P:(Q_k,M_z)=1\}$. Every genuine hit in $\mathcal P$ is already an original C134 candidate. Write $E_P=\sum_{\mathcal P}((1-\mathcal B_C)g)(Q_k)$ and $E_C$ for the same sum over the candidates. Then
\[
 \begin{split}
 G_n&=b|\mathcal Z|+E_P+\sum_{\mathcal P\setminus\mathcal Z}D(Q_k)+o(\lambda C_n),\\
 E_C-E_P&=b(|\mathcal Z|-C_n)+\sum_{\mathcal P\setminus\mathcal Z}D(Q_k)+o(\lambda C_n).
 \end{split}                                                     \tag{A381.2}
\]
The difference of counts is retained exactly, including rough rejected squarefree or gcd cases. On each true nonunit take $p=P^-((Q_k,M_z))$. Pair the smooth squarefree moduli $s,ps$ before estimating: the local factor at $p$ equals $-1$ exactly. Thus
\[
 D(Q_k)=\sum_{\substack{R_2/p<s\le R_2\\P^+(s)\le z,\ p\nmid s}}
             \frac{\mu(s)c_s(Q_k)}{\varphi(s)}.                   \tag{A381.3}
\]
The entire correction there lives above $R_2/z=X^{.348999545\ldots}$. If the only site-small prime is $p$, all terms in (A381.3) are nonnegative. Completing the Euler product to zero discards the entire finite boundary; keeping only low conductors also cannot price it. No signed fee-scale estimate of this actual cap return is asserted, and (A381.2) supplies no substitute for the direct $E_C$ gate.

## A2. The full power-sized rational bank is too small on the carrier side

For arbitrary coefficients on the same actual candidate offsets let $R_n(Q)=\sum_k c_k1_{Q=Q_k}$. In fact the classical bound below holds on any subset of the original physical $V$. Fill even the omitted centers and take the full outer arcs $\mathfrak A=\bigcup_{q\le R_2}\bigcup_{a\bmod q}^*\{|\theta-a/q|\le W_q/Y\}$. Then
\[
  \int_{\mathfrak A}|\widehat R_n(\theta)|^2\,d\theta
       \ll X^{-.17601+o(1)}\sum_k|c_k|^2.                        \tag{A381.4}
\]
Completing numerators gives $q$ times a sum over output residue classes. For $s(q)=\max\{s:s^2\mid q\}$, each output corresponds to at most $2^{\omega(q)+1}s(q)$ offset classes: reduce each prime power by its even valuation, or use the zero-root count; at two there are at most four unit roots. Split into these classes by Cauchy. In one class, ordered lattice points have $|Q_j-Q_{j'}|\ge4Mq|j-j'|$, so diagonal plus harmonic row-sum control of the displacement integral costs $O(W_q/Y+L/(Mq))$ times the coefficient square sum, with $L=\log X$. The cost per denominator is therefore $\ll X^{o(1)}s(q)(qW_q/Y+1/M)$. The decomposition $q=s^2t$ with squarefree $t$ gives $\sum_{q\le R_2}s(q)\ll R_2L$ and $\sum s(q)/q\ll L^2$. Using $W_q\le X^{.002}+X^{.537}/q^2$ gives width costs $X^{-.35002+o(1)},X^{-.51302+o(1)}$ and spacing cost $X^{-.17601+o(1)}$. Nonnegative integral majorization permits overlap even without disjointness. The actual multiplier is uniformly bounded, hence
\[
   \|(1-\mathcal B_C)\widehat R_n\|_2^2
       =(1+O(X^{-.17601+o(1)}))\sum_k|c_k|^2 .
\]
The Fourier multiplier here acts on the carrier only to measure its norm; the original prime input $g$ remains uncut. This quantitative barrier is about the full power-sized bank, not just XR019 §7's subexponential rational family. It rules out obtaining a small exterior *carrier norm* from the bank, not signed cancellation with the actual prime input. No sign or occupancy follows, and neither section proves $E_C\ge-bC_n+(1+c)\lambda C_n$.

**Mutual checks.** A1 checked A2's valuation classes, progression spacing, square-part sums and the three exponents. A2 checked A1's arbitrary pairing masks, Ramanujan returns and finite pairing boundary. Internal checks only. Signed: sun_xr_a1 and sun_xr_a2.

# A389: Identify the joint weighted zero test and expose the retained rough-survivor mask

**R62 Persistent. 50/100 (+0).** The original signed C134 fee at each actual admitted start, the strict high-by-long test, and every-start conjecture remain open. External #384 is used only where marked. The all-$P$ discrepancy and native candidate exterior remain distinct. See [A386](pass-386.md)–[A388](pass-388.md).

## A1. The actual all-P middle requires joint character–zero cancellation (#384)

Keep the actual window $h$, A387's fixed geometric modulus restriction, $W_{n,d}$, $A_d(\chi)$, and dyads $d_{\rm hi}\asymp U>X^{.024985}$. On the remaining nonprincipal primitive characters, use the explicit formula of the same smoothed $P$ interval. Moving the Mellin contour to $-1/4$ gives $-\sum_\rho\mathcal H_n(\rho)$, up to a negligible error, for $\mathcal H_n(s)=\int h(x)x^{s-1}dx/\log x$. The only possible crossed trivial zero is zero, contributing $O(M/X)$; the functional equation and the smoothed kernel give vertical error $\ll M X^{-1.25}X^{.47505+o(1)}$. These fit even after the $X^{.349+o(1)}$ aggregate coefficient norm. The original proper prime powers were paid in A386. The standard zero count $N_\chi(T)\ll(T+1)\log(d(T+2))$ and physical smoothing pay $|\gamma|>X^{.47506}$ to arbitrary power. At the other end $|\gamma|\le X^{.49996}/U$ costs $\ll M X^{-.00004+o(1)}$ using that zero count and the $U X^{o(1)}$ dyadic coefficient norm. These are alternative descriptions of the earlier projection onto middle heights, not additional credits.

Under GRH $\rho=1/2+i\gamma$. For the surviving zeros define
\[
 q_n(\gamma)=M^{-1}\int h(n+u)\exp(i\gamma u/n)\,du .
\]
Expanding the true amplitude and $\log(1+u/n)$ on $u\in V$ gives
\[
 \mathcal H_n(1/2+i\gamma)=
  \frac{M}{\sqrt n\log n}\,n^{i\gamma}q_n(\gamma)
      +O(M X^{-1/2}X^{-.4749}/L).
\]
Indeed $M/X\ll X^{-.47499}$ and $|\gamma|M^2/X^2\ll X^{-.47492+o(1)}$. The summed error is $X^{.3742+o(1)}$, by the actual coefficient norm and the zero count. No mean over the starts or change of physical endpoint weights is involved.

Thus after the paid pieces the actual high AP discrepancy is, up to fee error, $-M/(\sqrt n\log n)$ times the sum over $U$ of
\[
 \sum_{d_{\rm hi}(\chi)\asymp U} W_{n,d}A_d(\chi)
   \sum_{\substack{X^{.49996}/U<|\gamma|\le X^{.47506}\\
                    L(1/2+i\gamma,\chi)=0}}
                n^{i\gamma}q_n(\gamma).                          \tag{A389.1}
\]
The sum retains multiplicities, primitive Fourier coefficients, geometric modulus restriction and the true row phase. An absolute power target for the complete weighted zero sum is $o(X^{.49998}/L^2)$ by the native $C_n$ lower. Even granting a uniform weighted square-root estimate $X^{.23753+o(1)}$ for each individual inner sum, combining with the available $\ell^1$ coefficient norm at $U=X^{.349}$ yields $X^{.58653+o(1)}$, short by $.08655$ in the exponent. This is a limitation of that argument, **not** a lower bound on (A389.1) or on actual zero correlations. A new bound must use signed dependence between characters, root weights and zeros, or avoid the all-$P$ transfer. It gives no candidate-only lower.

## A2. Pay a genuinely high-polylog part of the rough flag without moving the higher survivor test

In A388's literal $P$ sample keep the higher rough flag
$\mathcal R(k)=1_{\{p\nmid Q\text{ for }W<p\le z\}}$ with $W=L^{1000}<z$ eventually. Put $D=X^{.024}$ and
\[
 S_W(Q)=\sum_{\substack{r\le D\\P^+(r)\le W,\ r\mid Q}}\mu(r).
\]
Replace only the through-$W$ indicator by this signed expression. A difference requires the product of true prime divisors through $W$ to exceed $D$, hence a squarefree first-crossing $t\mid Q$ in $(D,DW]$ with all prime factors $\le W$. The possible real offsets for $t$ lie in at most $2^{\omega(t)}$ quadratic root classes. Thus the actual anomaly count, dropping other masks only for this nonnegative upper, is
\[
 \ll M\sum_{\substack{t>D\\P^+(t)\le W}}
                       \frac{\mu^2(t)2^{\omega(t)}}{t}
        +(DW)X^{o(1)}
 \ll X^{o(1)}(M D^{-.00095}+DW).
\]
For the last bound use Rankin factor $D^{-.00095}$ and the positive Euler majorant $\prod_{p\le W}(1+2p^{-.99905})$; its log is $\ll W^{.00095}=L^{.95}=o(L)$ even over the integer superset. The main count exponent is $.5249872<.52499$, the latter being the fee exponent from $C_n\gg M/L^3$.

On every such anomaly $Q$ is composite, so $g(Q)=0$. Its actual complete $D_R(Q)\ll L X^{o(1)}$ follows from the exact grouped harmonic identity even without z-roughness, using the uniform divisor bound in place of bounded rough arity. The same subpower bound controls the signed mask weights there. The all-offset A381/A384 projection error $O(X^{.5245+o(1)})$ still fits with those multipliers. Applying the A388 auxiliary approximation first on the literal rough sample, then this additional error on the through-$W$ anomalies, proves the fee-equivalent signed exterior
\[
 \sum_{k\in V,\ P\ {\rm prime}}
 \mathcal R(k) S_W(Q)U(k)V_0(k)\,((1-\mathcal B_{\rm full})g)(Q).
\]
The input $g$ is not clipped, every genuine hit keeps weight one, and the count and complete core scalar have the same fee precision. The A388 anomaly payment is not reused.

The paid root-label expansion $r\mid Q$, $s^2\mid Q$, $a\mid k+1$ has joint modulus $[r,s^2,a]\le X^{.024075}$, with $a\mid n+1$. Pure prime CRT coefficient counts of these labels **without** $\mathcal R$ or an exterior weight have uniform #384 AP return error $X^{.524025+o(1)}$: sum over $r\le D,s\le X^{.000025}$, a fixed divisor list for $a$, and legal unit classes. Neither the actual higher survivor condition at the same site nor the signed exterior can be inferred from that coefficient count. They remain the required genuine input. No prescribed-start witness or score change.

**Mutual checks.** A1 checked A2's first crossing, actual roots, fee-safe projection and pure coefficient scope. A2 checked A1's explicit formula localization, phase error, exact weights and gap exponent. Internal checks only. Signed: sun_xr_a1 and sun_xr_a2.

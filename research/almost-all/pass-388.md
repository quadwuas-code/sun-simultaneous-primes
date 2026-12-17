# A388: Remove the short Mellin polynomial and expose the literal low-modulus auxiliary masks

**R62 Persistent. 50/100 (+0).** The original same-offset C134 signed fee at each admitted start, the strict high-by-long test and the every-start conjecture still lack their bounds. The analytic comparisons use external #384, not #003. A1 keeps the all-$P$ high discrepancy of [A386](pass-386.md)–[A387](pass-387.md) separate from A2's candidate-only transfer.

## A1. A short Dirichlet polynomial costs nothing at the original fee scale in the middle-height return

Keep A386's literal smoothed interval, $\sigma=.500002$, and the geometric modulus restriction of A387. On a surviving dyad $d_{\rm hi}\asymp U$, put
\[
 T_-=X^{.49996}/U,\qquad T_+=X^{.47506},\qquad Y_U=X^{.9999}/U^2 .
\]
The primitive coefficients still have norm $\ll U X^{o(1)}$ and the true interval lies at $x\asymp X$. Since $X^{.024985}\ll U\ll X^{.349}$, one has $Y_U\ll X^{.9500}$. Thus on the same middle-height interval we may subtract the actual finite polynomial
\[
 P_\chi(s;Y_U)=\sum_{m\le Y_U}\Lambda(m)\chi(m)m^{-s}
\]
from $-L'/L(s,\chi)$ at total cost $o(\lambda C_n)$. This is an integrated assertion, not a pointwise assertion about the polynomial.

Indeed insert the precise $\mathcal H_n(s)=\int h(x)x^{s-1}dx/\log x$ and interchange with the finite sum. For $m\le Y_U$, $|\log(x/m)|\gg L$ on that actual support. The $t$ integral of $\exp(it\log(x/m))$ over $T_-<|t|\le T_+$ is the difference of the two sine endpoints divided by its log argument, and costs $O(1/L)$ uniformly. The per-character integral is therefore $\ll M X^{\sigma-1}Y_U^{1-\sigma}X^{o(1)}$, even dropping the extra logarithmic gains. The dyad cost is
\[
 M X^{\sigma-1}U Y_U^{1-\sigma} X^{o(1)}
   =M X^{-.0001(1-\sigma)+o(1)}U^{2\sigma-1}
   \ll M X^{-.0000486+o(1)}=o(\lambda C_n).
\]
The number of dyads only costs a log. This uses no additional density or prime hypothesis for the finite coefficient sum, and no repayment of A386's heights outside the middle. The unpaid signed integral still involves the actual analytic **remainder** $-L'/L(s,\chi)-P_\chi(s;Y_U)$, the real coefficients, endpoints, and middle heights. In particular it is not a claim of convergence of the long prime Dirichlet series at $\sigma$, nor a bound on that remainder.

## A2. Fee-equivalent signed low-modulus form for the two auxiliary masks

Keep the literal true-$P$, $z$-rough carrier $\mathcal Z$ of [A381](pass-381.md) and the threshold using the original $C_n$. Set $Y=X^{.000025}$. On this carrier $P>n+1$ is prime, hence $(k-1,n+1)=1$. The congruence $Q\equiv(k-1)(k+1)\pmod{n+1}$ gives the exact gcd identity $(Q,n+1)=(k+1,n+1)$, including powers and the prime 2. Define
\[
 U(k)=\sum_{\substack{a\le Y\\a\mid n+1,\ a\mid k+1}}\mu(a),\qquad
 V_0(k)=\sum_{\substack{s\le Y\\s^2\mid Q}}\mu(s).
\]
Their product can replace the auxiliary squarefree and gcd indicators (with the real roughness and true $P$ unchanged) at absolute fee error $o(\lambda C_n)$ in both the complete core and the **signed** full exterior. Its values on other sites need not be positive, and true hits retain weight 1.

For the gcd truncation, a difference requires a divisor from the fixed $n+1$ above $Y$, and all such possible labels cost at most $X^{o(1)}(M/Y+1)$ actual sites since $a\mid k+1$. For squarefreeness, if all primes whose squares divide $Q$ are $\le Y$ but their product exceeds $Y$, choose its first crossing $Y<t\le Y^2$; then $t^2\mid Q$. No such prime can divide $n$ on true $P$, since it would divide $k$ and the larger prime $P$. Hensel and CRT give at most $2^{\omega(t)}$ roots mod $t^2$, so this costs $\ll X^{o(1)}(M/Y+Y^2)$. A squared prime $Y<p\le X^{.5249}$ similarly costs $O(M/Y+X^{.5249})$ in union, even counting integers in the upper sum.

For a true square divisor $p>X^{.5249}$ use [A339 §A2](pass-339.md)'s determinant on true $P$. Write $Q=bp^2$, $b\ll X^{.00022}$. The ratio $k/p\bmod n$ is defined (the preceding unit argument applies) and is a root of $x^2\equiv b\bmod n$; at most $X^{o(1)}\sqrt b$ classes are possible by valuations. Two sites for fixed $b$ and root have $n\mid k_1p_2-k_2p_1$ while
\[
 |k_1p_2-k_2p_1|
   =\frac{n|p_1^2-p_2^2|}{k_1p_2+k_2p_1}
   \le \frac{n|p_1-p_2|}{2M}<n .
\]
The last inequality uses that $p=\sqrt{(k^2+n)/b}$ is 1-Lipschitz on $V$, whose length is less than $M$. Zero determinant gives the same site at fixed $b$. Summing $\sqrt b$ gives $X^{.00033+o(1)}$. All anomalies therefore form an actual union of size $O(X^{.524985+o(1)})=o(\lambda C_n/L)$.

On these anomalies $g(Q)=0$ because $Q$ is composite. Every multiplier difference of the auxiliary masks is $O(1)$ by the bounded arity of real rough $Q$. Moreover, on rough $Q$ even if not squarefree, A384's exact divisor formula gives $D_R(Q)=O(L)$. The A381/A384 uniform arbitrary-pairing estimate gives $\sum_{k\in V}|(\mathcal B_{\rm full}g)(Q)-D_R(Q)|=o(\lambda C_n)$ under #384 even with all integer offsets, since the mask is outside the input. Together these give the actual signed transfer with the stated absolute error, not a pointwise bound obtained by dropping the projection error.

Expanding the new weight exposes only joint moduli $[a,s^2]\le X^{.000075}$ for these two auxiliary flags, with $a\mid n+1$ and the genuine roots. Their coprimality is not assumed. The actual prime $P$ and $z$-rough flag stay unchanged. This does not supply a signed exterior estimate on that low-modulus presentation or a new prescribed-start prime pair.

**Mutual checks.** A1 checked A2's true gcd identity, root and determinant anomaly costs, and signed projection transfer. A2 checked A1's actual height-integral separation, dyadic cost and analytic remainder. Internal checks only. Signed: sun_xr_a1 and sun_xr_a2.

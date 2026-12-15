# B009: A signed observable that cancels for the wrong reason

**Status:** unconditional negative control, on actual prime \(n+k\) rows. **Milestone:** 35/100 (+0). Full factor parity is not controlled.

In the same high half write \(X'=\pi(2n)-\pi(\lfloor3n/2\rfloor)\), \(Q=H_n(p)\), squarefree primorial \(W=\prod_{\ell\le w}\ell\), and \(w=(\log n)/3\). Define the partial sign \(\eta_w(Q)=(-1)^{\omega(\gcd(Q,W))}\). Expanding over squarefree divisors gives exactly
\[
 \eta_w(Q)=\sum_{d\mid W}(-2)^{\omega(d)}\mathbf 1_{d\mid Q}.
\]
The prime number theorem gives \(\log W\sim w\), hence \(W<n^{.49}\) eventually. Applying the endpoint weighted BV argument of [B003](pass-003.md) (here with \(d\) in place of \(\ell d\) and with exponent weight \(4^{\omega(d)}\) after the root count) proves for every fixed \(A>0\), uniformly,
\[
 \sum_{\substack{3n/2<p\le2n\\p\ {\rm prime}}}\eta_w(Q)
 = X'\prod_{\ell\le w}(1-2b_n(\ell)) + O_A(n/\log^A n).
\]
In the whole progression \(n\equiv2\bmod3\), the reduced root count \(\rho_n(3)=1\) makes \(b_n(3)=1/2\): the model sum vanishes. Yet \(\eta_w(Q)=+1\) identically on our actual \(z'=(X')^{1/28}\)-rough pool, since \(w<z'\) eventually. Also every genuine prime \(Q\) has \(\eta_w(Q)=+1\). Thus an almost-perfect signed cancellation on the uncensored prime rows is compatible with no cancellation whatsoever on the rough rows. The small-factor sign is neither the full sign \((-1)^{\Omega(Q)}\) nor a valid proxy for [B008](pass-008.md)'s matched hard remainder. This explicitly rules out one tempting substitute for the Type II parity input.

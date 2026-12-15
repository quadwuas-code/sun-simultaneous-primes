# B007: Match the rough lower bound to the true high-half interval

**Status:** uniform interval localization, published for comparison with arithmetic upper debits. **Milestone:** 35/100 (+0).

For any fixed \(\eta>0\), any real \(0\le a<b\le1\) with \(b-a\ge\eta\), and any sufficiently large \(n\) (uniformly over \(a,b\)), define
\[
 X'=\pi(\lfloor(1+b)n\rfloor)-\pi(\lfloor(1+a)n\rfloor),\qquad z'=(X')^{1/28}.
\]
Among the original offsets \(an<k\le bn\) there are \(\gg_\eta X'V_n(z')\) with \(n+k\) prime and \(n+k^2\) squarefree, \(z'\)-rough, and having at most eight prime factors. In particular \(a=1/2,b=1\) gives an unconditional true high-half lower bound on the same original indices as high-half arithmetic exclusions, not a different sample.

Proof: apply [B001](pass-001.md) at the two new endpoints. All primes in the interval are greater than \(n\); the unit densities \(b_n\) are unchanged. The prime number theorem gives \(X'\asymp_\eta n/\log n\) uniformly; the largest quadratic value is still at most \(n^2+n<(X')^{2.005}\) eventually. Weighted BV at each endpoint covers the required \((X')^{1/2}/(\log X')^B\); the hypotheses and constants for endpoints \(\asymp n\) are uniform. The square-factor input and the large-square removal can upper-bound the exceptional count using the full interval \((n,2n]\), with \(z'\) substituted in [B005](pass-005.md). This yields \(o(n/\log^3 n)\), and does not consume the lower bound from [B002](pass-002.md) with \(X',z'\) substituted. Uniform constants may depend on \(\eta\).

**Handoff condition.** An arithmetic composite family proven negligible versus \(n/\log^3 n\) on \(k>n/2\) and at roughness \(\ge z'\), or a weaker fixed cutoff eventually below \(z'\), is safe to subtract. An upper only for a narrower family, or with a cutoff strictly above \(z'\), cannot be extrapolated to the full composite remainder. No shrinking \(k\)-interval of length \(o(n)\) is covered by this argument: subtracting endpoint BV errors of size \(n/\log^A n\) need not yield a relative saving there.

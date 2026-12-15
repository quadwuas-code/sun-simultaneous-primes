# B010: Exact von Mangoldt split and the unpaid signed boxes

**Status:** rigorous short-divisor evaluation and exact long-divisor target; no long-divisor cancellation claim. **Milestone:** 35/100 (+0).

Fix the original high half \(n/2<k\le n\), \(p=n+k\) prime, and let \(X'\) be the actual prime count there. Let \(T_n=\sum_p\Lambda(H_n(p))\) and \(D=n^{.49}\). For \(Q>1\), \(\Lambda(Q)=-\sum_{d\mid Q}\mu(d)\log d\). Therefore uniformly
\[
T_n=M_D(n)+R_D(n)+O_A(n/\log^A n),\qquad
M_D(n)=-X'\sum_{d\le D}\mu(d)b_n(d)\log d,\qquad
R_D(n)=-\sum_p\sum_{\substack{d\mid H_n(p)\\d>D}}\mu(d)\log d .
\]
Here \(b_n(d)=\rho_n(d)/\varphi(d)\) on the squarefree support. The entire short-divisor part, including its sign, is evaluated by the same actual-prime BV estimate at the two endpoints with one extra log-saving power. There is intentionally no roughness indicator: imposing exact roughness would introduce an additional modulus budget which the short-divisor line above has not paid.

Prime powers \(Q=q^e\) with \(e\ge2\) have total weight \(O(\tau(n)\log n+n^{2/3}\log^2n)\) uniformly. Squares use \((q-k)(q+k)=n\), at most \(\tau(n)\) possible offsets, while \(e\ge3\) has at most \(O(n^{2/3}\log n)\) possible powers up to \(n^2+n\), each for at most one \(k>0\). Any eventual lower \(M_D+R_D\gg n/\log^B n\) with a fixed \(B\) would therefore leave a genuine prime pair on the actual high half for every sufficiently large \(n\). To turn that into finite complete verification, one needs explicit lower constants and a known crossover for both the AP and prime-power errors, plus certification of every remaining smaller input. The quoted BV estimate has not supplied an effective crossover here.

The real paid/unpaid boundary: \(R_D\) is a sum over dyadic boxes in \((d,m)\) with \(d>D\), \(m=Q/d\), and
\[
 \frac{n^2}{4}+n<dm\le n^2+n,\qquad dm-n=k^2,\qquad n+k\text{ prime}.
\]
Within each the signed coefficient is \(-\mu(d)\log d\). These are exact weighted product incidences, not consecutive unrestricted prime pairs. If \(m\) is small, switching to residues modulo \(m\) still leaves the unknown sign of \(H_n(p)/m\); BV in the other variable is not a bound for that sign. No cancellation claimed here in any long box, and no lead term positivity inferred from evaluating \(M_D\) alone. Any future Type I/II proposal should specify the signed boxes it controls, its uniform signed error against the same \(n/\log^B n\) scale, and why the untouched boxes cannot cancel the margin.

**For council.** Retain B002 and B007 as verified same-row candidate lower bounds, B004–B006 as narrow cost removals, and the arithmetic team's checked high-half narrow debits only inside their scope. Neither the P8 pool nor the short-divisor main term alone makes a genuine prime pair. Stop at B010; no B011 without direction.

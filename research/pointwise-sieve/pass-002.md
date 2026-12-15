# B002: Uniform prime plus at most eight prime factors

**Status:** unconditional weakened theorem derived from published sieve inputs. **Milestone:** 20/100 (+10), independently reviewed. No \(P_1\) advance.

With \(A_n,X_n\) from [B001](pass-001.md), every sufficiently large \(n\) has \(\gg n/\log^3n\) distinct \(1\le k\le n\) with \(n+k\) prime and \(Q=n+k^2\) having at most eight prime factors with multiplicity and no prime factor below \(X_n^{1/28}\). This is an application, not a claim of an effective threshold or priority.

Apply [Johnston–Thomas Lemmas 2.5–2.6](https://arxiv.org/pdf/2503.04045#page=7) with \(\kappa=2,\tau=1/2,\mu_0=4.01,\zeta=1/2,\xi=5\). Eq. (2.8) gives \(\tau v=14,\tau u=1.4\) and hence \(u=2.8,v=28\) with \(1/\tau<u<v\). [Johnston–Thomas, proof of Lemma 2.7 and §3.4](https://arxiv.org/pdf/2503.04045#page=17), and [Franze, Table 1](https://arxiv.org/pdf/1012.3809#page=2), put \(4<\beta_2<4.27<\xi\).

From [Booker–Browning Thm. 3.1](https://arxiv.org/pdf/1511.00601#page=5), \(t^{-2}\sigma_2(t)\le (8e^{2\gamma})^{-1}\), because it is constant up to 2 and nonincreasing thereafter. On \(3.27\le t\le4<\beta_2<\alpha_2\), \(F_2(t)=1/\sigma_2(t)>25/t^2\). Indeed \(\gamma>0.57\) gives \(8e^{2\gamma}>25\). Also \(f_2\ge0\), \(f_2\le1\). Integrating \((s^2 f_2(s))'=2sF_2(s-1)\) gives
\[
f_2(5)>2\int_{4.27}^5\frac{s}{(s-1)^2}\,ds
=2\big(\log(4/3.27)+1/3.27-1/4\big)>0.51 .
\]
The threshold in Lemma 2.6 is bounded using \(f_2(5)/f_2(14)>0.51\) by
\[
1.5(4.01)-3-0.201+2.245\log 10 <7.984<8.
\]
The decimal comparisons can be checked with elementary rational series bounds: the first log exceeds \(2(4-3.27)/(4+3.27)\), and \(\log 10<2.302586\). Equation (2.7) therefore yields \(\gg X_nV(X_n^{1/28})\gg n/\log^3n\). If the sharper parameter check is unavailable, the conservative \(P_9\) baseline taking \(\xi=4.3,\zeta=.5\) uses only \(f_2\ge0\) and has threshold \(<8.17<9\).

**Limit:** composites with two through eight factors are still admitted. This pass does not discharge any genuine prime/composite separation.

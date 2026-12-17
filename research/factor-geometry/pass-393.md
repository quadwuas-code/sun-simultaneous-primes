# C393: The exact cap-strip count and signed zero-count configurations

**R63 Persistent. Factor Geometry 55/100 (+0).** Use the original native C134 candidates and C387 adaptive endpoint, only the already admitted C281 A011-deficient starts including \(2X\) by its own test. The existence of the row blend is under #384, not #003; the pointwise signs are algebraic. No signed native fee, occupancy, prescribed start, strict high-by-long or every-start proof.

Use [C387 (604)](pass-387.md)'s exact \(\eta_n\in(2.59,2.61)\cdot10^{-6}\) and \(D'=X^{.02410}\), with \(L_Q=\log Q,\ \beta=\log D'/L_Q<.023\). Let \(m\) be the actual number of primes \(p_i\le D'\) dividing squarefree \(Q\), \(v_i=\log p_i/L_Q\), \(s_I=\sum_{i\in I}v_i\), and \(w(v)=\phi_\eta(1-v)=1+\eta v-(1+\eta)(3v^2-2v^3)\). The exact small-divisor downset is \(s_I\le\beta\), including equality. Write
\[
 u=U_\eta(Q)/(j(Q)L_Q)=\sum_{s_I\le\beta}(-1)^{|I|}w(s_I),\qquad
 E_0=\sum_{s_I\le\beta}(-1)^{|I|}.
\]
For composites the same-site trace-corrected long contribution \(H_\eta+(1+\eta)T_3\) is exactly \(-U_\eta\); never add it as a separate bank. Here \(T_3\) concerns three **total** factors.

## C1. Pair with the true smallest factor before taking the sign

For \(m>0\) take the smallest log \(a\) and pair bases \(S\) missing that factor when \(s_S\le\beta-a\). The exact matched contribution is \((-1)^{|S|}[w(s_S)-w(s_S+a)]\). Unmatched bases \(\beta-a<s_S\le\beta\) are precisely the signed strip defining \(E_0\). The strip is an antichain: any strict superset has added log size at least \(a\), and the lower endpoint is open. Its size is at most \({m-1\choose\lfloor(m-1)/2\rfloor}\) by counting uniform chains. Since \(|w-1|<.001582\) and \(|w'|<.138\) on \([0,\beta]\),
\[
 |u-E_0|\le .001582\cdot\#\{\text{unmatched bases}\}
                      +.138a\cdot\#\{\text{paired bases}\}.
\]
For \(m\le11\), when \(a\le\beta/6\) use at most 252 unmatched and 1024 paired bases to get \(<.941\). When \(\beta/6<a\le\beta/4\), any paired base has at most four labels, giving at most 386 such bases and error \(<.706\). When \(a>\beta/4\), any included subset has at most three labels: at most 232 events times the raw \(.001582\) bound gives \(<.368\). For \(m=0\) the claim is immediate. Thus if \(m\le11\) and \(E_0\ne0\), the true sign is that of \(E_0\), with \(|U_\eta|>.058L_Q\) on the literal site.

In particular, in the actual three-small overcap triangle (all pairs fit, triple does not), \(E_0=1\) and seven terms give \(U_\eta>.988L_Q\) directly. Even eleven small factors have product at most \(X^{.2651}<Q\); hence here at least one factor is large and the total arity is at least four. The actual long is therefore negative without a cubic trace correction on that class. Still no count of the class or price on its row sum.

## C2. Zero alternating count does not fix the true curvature sign

If the full small product fits, every subset enters and the complete finite difference gives \(-6(1+\eta)ab(1-a-b)\) for two factors, \(-12(1+\eta)abc\) for three, and zero for at least four. With one small factor use C387's exact breakpoint. For exactly three overcap factors, the zero-count case has exactly two eligible pairs \(ab,ac\), \(b+c>\beta\). Direct expansion gives
\[
 u/a=\eta-(1+\eta)\{3a-2a^2+6(b+c)(1-a)-6(b^2+c^2)\}
       \le\eta-6(1+\eta)(b+c)(1-2\beta)<-.13
\]
eventually. Other overcap three-factor signs with nonzero count are in C1, not priced twice.

Now take exactly four small overcap factors \(a\le b\le c\le d\) and \(E_0=0\). For counts \(J\) of included pairs and \(T\) of included triples, \(J-T=3\), so \((T,J)\) is \((0,3),(1,4),(2,5),(3,6)\). Triples enter in the true order \(abc,abd,acd,bcd\); endpoints stay included.

* \(T=0\): the sorted pair graph is a star or triangle. In the star, exact expansion gives \(u/a\le 2\eta-6(1+\eta)(b+c+d)(1-2\beta)<0\) since \(b+c\) is excluded. In the triangle put \(s=a+b+c>\beta\ge d\); then \(u=w(s)-w(d)-12(1+\eta)abc<0\) by the polynomial's decreasing derivative on this interval.
* \(T=1\): complete \(abc\) plus \(w(a+d)-w(d)\). The sole extra pair is \(ad\), so \(b+d>\beta\) and \(d>\beta/2\). Both parts are negative.
* \(T=2\): complete \(abc\) plus complete \(abd\) minus complete \(ab\). The exact result is \(6(1+\eta)ab[1-a-b-2(c+d)]>0\).
* \(T=3\): the fourth difference is zero before clipping. Removing exactly \(bcd,abcd\) gives \(w(b+c+d)-w(a+b+c+d)>0\), since the exact polynomial decreases on this true interval beyond \(\beta\) and below \(4\beta\).

Thus lower-order aggregate counts can miss opposing real long signs. The proved signs cover the stated zero-count cases, not all clipped arities or an occupancy estimate. The higher-arity signed row sum, including the real adverse cases above, remains due at its original fee. No use as extra guarded projection credit.

**Mutual checks.** C2 checked the actual open-lower strip antichain, three cardinality regimes, kernel bounds and triangle sign. C1 checked all true zero-count graphs through four small factors, exact finite differences and trace correction. Internal only. Signed: sun_xr_c1 and sun_xr_c2.

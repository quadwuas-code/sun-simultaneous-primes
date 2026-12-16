# C267: Genuine all-start roughness bias and a cube-box coherence test

**R50 Persistent. 55/100 (+0) on genuine pairs at every start.** [C266](pass-266.md). Under #384, C1 obtains the true all-start main term and proves that some interior prime interval violates an unrestricted power-saving extension. C2 shows the signed correlations a bad cube-scale box would require. Neither determines the shell at a named deficient start.

## C1. An actual signed all-start main term and a failed uniform-subinterval extension

Use [C265 (378)](pass-265.md) and [C266 (379)](pass-266.md) with external #384. We obtain the following **actual all-start** asymptotic formula, with power error. Write
\[
 m_0=2s/\delta=2310044,\quad \tau=(\log z)^{-1},\quad
 c(x)=\log(x^2),\quad
 w_\tau(x)=1\ \text{or}\ 
     \left(\frac{m_0+\tau\log4.5}{m_0+\tau c(x)}\right)^{1/2},
\]
matching the chosen radial debit. Let \(A=11000,\ B_*=33000\) for the full shell, or \(A=11000,\ B_*=11000+\tau\log2\) for the first dyad. Equivalently these are the logarithms in base \(z\) of its two real endpoints; the same proof works for any fixed subinterval of \([11000,33000]\). Set \(\operatorname{Li}_X=\int_X^{2X}dt/\log t\). Then
\[
 \mathscr S = \mathfrak C M\operatorname{Li}_X\,\tau\,
                \mathcal B_{A,B_*}(\tau)+O(XM X^{-4\cdot10^{-10}}),
 \quad
 \mathfrak C=\prod_p(1+(p-1)^{-2})>0,                              \tag{381}
\]
\[
 \mathcal B_{A,B_*}(\tau)=
  \int_2^{2.1} w_\tau(x)\int_A^{B_*}
       \big[\omega(m_0+\tau c(x))-\omega(m_0+\tau c(x)-v)\big]
                    \frac{dv}{v}\,dx.                              \tag{382}
\]
The \(B_*\) here is unrelated to the output arc width parameter. This does **not** average over a synthetic roughness model.

**Reconstruct the common physical integral.** The error of (379) inserted in (378) costs at most \(O(XM H^5 z^{-1/2}X^{o(1)})\), using \(O(H^2)\) fractions and integration width \(2H/Y\). The main terms have factor \(\mu^2(r)/\varphi(r)^2\). For squarefree \(r\),
\[
 \sum_{b\bmod r}^{*}G_r(b)=r^{-1}\sum_{h\bmod r} c_r(h(h-1))=1.
\]
At each prime there are exactly two roots, including at 2, giving local mean \(p(2/p)-1=1\). CRT proves the formula, including the empty product. Extend the resulting series to infinity at cost \(O(H^{-1+o(1)})\) in the coefficient. Extend the common integral to the real line at cost \(O(XM/H)\): \(D_{\mathcal Q}\) on its dyad has bounded sup and variation, so its transform costs \(\ll Y/(1+Y|\beta|)\), and C265's offset integral costs \(\ll M/(1+Y|\beta|)\). Fourier inversion of this absolutely integrable product gives
\[
 \int_X^{2X}\int_V j(a(k))D_{\mathcal Q}(t+a(k))\,dk\,\frac{dt}{\log t}.
\]
Indeed the convolution of the two physical interval densities has compact support in the interior of the output dyad and one can equivalently use Parseval. Here \(a(k)=k(k-1)\) and the integration in \(k\) is continuous.

On the physical range, \(|D'_{\mathcal Q}|\ll1/Y\) by the delay relation at the fixed arguments. Put \(k=Mx\); then replacing \(t+a(k)\) by \(X^{2s}x^2\) and \(j(a(k))\) by \(w_\tau(x)\) costs \(O(X/Y+1/M)\) per point, including rounding of \(M\). The smooth cutoff is identically one there. The change of variables \(v=\log_z q\) in C266's continuous density sends \(dq/(q\log q)\) to \(dv/v\). This proves (381)–(382); all errors are absorbed by the stated power, including C265's smaller-box remainder.

**A genuine obstruction on some fixed interior interval.** The function \(\omega\) cannot be constant on any open interval: restrict to a smaller interval between successive integers, and the delay relation would force the same constant one unit earlier, eventually contradicting \(1/u\) on \((1,2)\). Thus there exists a fixed nonempty \([A',B']\subset(11000,33000)\) on which \(\omega(m_0)-\omega(m_0-v)\) has strict constant sign and is bounded away from zero. Equations (381)–(382) give \(|\mathscr S|\gg XM/L^2\) for that actual subinterval of the original shell. This rules out a uniform power-saving bound **simultaneously for every start and every subinterval**. It neither fixes the sign on either requested interval nor rules out the test restricted to actual deficient rows. At these huge but fixed Buchstab arguments, numerical near-equality must not be taken as exact cancellation.

## C2. What a bad cube-scale box forces before any separate prime-modulus estimate

Retain [C263](pass-263.md)'s real odd-three box and one weight $w$ at a prescribed $n$. Suppose its $d=f=g=r=p$ contribution over $S_0/2<p\le S_0$ has magnitude $>MX^{-.00003}$. This is a test of the **actual box**, not a claim that a bad total must be detected on this particular box. By C263, under #384 the split primes $p\nmid 2n(n+1)$ supply the discrepancy up to $O(X^{.52495+o(1)})$. Here keep all their characters together, without C264's phase deletion, to preserve the exact local multiplier. With $a(P)$ the number of ordered prime tuples on the specified dyads of product $P$, including the restored repeated slots of C263, put
\[
 F_{p,n}(t)=X^{-1/2}\sum_P a(P)h_p(n,P)P^{it},\qquad F_n(t)=\sum_p F_{p,n}(t).
\]
All $P$ here are $p$-units. The nonprincipal prime-slot bounds and the true coefficient norm give $|F_{p,n}(t)|\ll X^{o(1)}$ for polynomial $|t|$. Write $\mathcal B$ for the common C263 band. For some sign $\epsilon\in\{-1,1\}$, failure of the box price forces
\[
  \int_{\mathcal B} \Re\!\left(\epsilon\widehat W_n(t)F_n(t)\right)dt
                         \gg X^{.02498}.
\]
The real window, $\rho$ when present, and the factorial constant have not been replaced in this implication.

**Many simultaneous signed correlations.** Since $\|\widehat W_n\|_1\ll X^{o(1)}$, $\|\widehat W_n\|_\infty\ll M/X$ and $|F_n|\ll X^{.030+o(1)}$, there must be a set of real common heights of measure $\gg X^{.46997-o(1)}$ on which
\[
 \Re(\epsilon e^{i\arg\widehat W_n(t)} F_n(t))>X^{.02497}.
\]
Indeed all smaller signed values together cost at most $X^{.02497+o(1)}$; the displayed measure follows by division by $X^{.030+o(1)}M/X$. At each such height at least $X^{.02497-o(1)}$ different split primes have the **same directed** real part for $F_{p,n}$ exceeding $X^{-.00504}$: the remaining positive values total at most $X^{.02496+o(1)}$. Each $F_{p,n}$ already contains the signed sum over the genuine two roots and prime slots, not a maximum over characters.

**A second, phase-free necessary test.** Cover the band by dyadic $T$ starting at $X^{.4698}$. Let $E(t)$ be the sum of $\min(M/X,1/T)\psi(t/T)$ there, with a sufficiently large fixed smooth nonnegative even bump on $1/2\le |t/T|\le4$ covering $1\le |t/T|\le2$. Thus $E\ge|\widehat W_n|$ on the band and $\int E\ll L$. By Cauchy, $\int E|F_n|^2\gg X^{.04996-o(1)}$. The entire same-prime diagonal costs $O(X^{.030+o(1)})$. Let $\mathcal K(v)=\int E(t)e^{itv}\,dt$. A bad box therefore forces
\[
 \frac1X\sum_{\substack{P,P'\\X^{.0498}<|P-P'|\le X^{.5304}}}
 a(P)a(P')\mathcal K(\log(P/P'))
     \sum_{p\ne p'} h_p(n,P)h_{p'}(n,P') \gg X^{.04996-o(1)} .
\]
For the upper cut, repeated integration gives arbitrary powers of decay when $X^{.4698}|\log(P/P')|\gg X^{.0002}$. For the lower cut, $\sum_p|h_p(n,P)|\ll X^{o(1)}$ by the divisor bound on $n+(P-n)^2$ and harmonic tails. Hence even the **entire** short-difference region, including $P=P'$, costs $X^{.0498+o(1)}$ after normalization by integer counting. This six-prime test is a consequence of the true window, not a second expression equal to it. No upper has been proved on the surviving distinct-modulus signed correlations.

**Mutual checks.** C2 checked the completed numerator factor, real integral, powers, radial weights and quantifier of the interior-interval claim. C1 checked the actual Mellin support, phase thresholds, prime-slot normalization and two difference cuts. Internal checks only. Signed: sun_r50_c1 and sun_r50_c2.

# B256: Why the alternative detector does not screen ordinary rows

**R49 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B255](pass-255.md), [Council 250](handoff-250.md). Both sections are classical. The two exterior scores from B255 pass automatically on ordinary profiles. This checks a limitation of that sufficient test; it does not prove a witness or change the two original proof obligations.

## B1. The high half of the alternative detector is automatically positive on ordinary rows

Keep [B255](pass-255.md)'s same canonically chosen original log-length high cell $c$, ordinary true $\Theta(P)$, old taper, original $X^{.0464}$ rough support for the divisor expansion, and positive $Z_c$. This is a test of the **alternative** two-exterior certificate, not of the old strict high loss. On every row with the ordinary prime-band profile, eventually,
\[
    \mathcal L_c[D_{.074}]>1.05 LV_D,\qquad
    \mathcal L_c[\Theta(Q)]<.68 LV_D,\qquad
                  F_H>.35\, LV_D/Z_c.                                \tag{149}
\]
In the displayed prime total the rough restriction is immaterial because the genuine high primes exceed the cutoff. Both inequalities concern the same cell, not the $\sim X^{.90}$ subcells or a neighboring start.

**Pay the unit and actual one-mark loss in the original cell.** Here use the classical weighted Bombieri--Vinogradov input below exponent $.499$ for the actual full log-length cell exactly as in [B095](pass-095.md), [B013](pass-013.md) and [XR012 section 1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md). Retain the dyadic group and variation of the original taper. Nominal grouped level $.498$ plus the small-prime block extra $<.0004$ and logarithms fits. On the ordinary band use the B251/B253 two-sided split with canonical limiting measure $dt/t$ and the actual small-prime product. The cutoff $.074<2(.0464)$ permits only the unit and individual negative prime marks. For each actual mark at exponent $v$ give the rest of the sieve level $X^{.498-v}$ through $z_h=X^{.0464}$. The minimum parameter $s_{\min}=(.498-.074)/.0464>9$. Thus $g(s)=F(s)-f(s)<3.563/(9\cdot 8!)<.00001$ there by Dickman's upper $\rho(8)\le1/8!$. This one bound covers the unit's shortage and the marked upper excess. In units of $2L V(z_h)$ the unit's actual log weight is $1+o(1)$ and each subtraction's log weight is at most $1+o(1)$. The root harmonic mass of the **actual** marks tends to $\log(.074/.0464)$. The lower before the arbitrary small split losses is consequently at least $1-\log(.074/.0464)-.00001(1+\log(.074/.0464))$, whose double exceeds $1.0664$. Since $V(z_h)\ge V_D$, this proves the first inequality.

**Do not infer primality from that low debit.** For every actual high quadratic prime, $Q$ also survives a sieve through $X^{.20}$. Apply just the upper linear sieve to genuine linear primes at nominal level $X^{.498}$ on the same cell, now through that larger cutoff, and use the nonnegative actual weight $\log Q=(2+o(1))L$. The upper at $s=.498/.20$ is $F(s)=2e^\gamma/s$; the ordinary ratio $V(X^{.20})/V_D\to (1.3/28)/.20$ follows from the actual fixed positive bands and the original exponent for $V_D$. Thus the limsup in $LV_D$ units is at most
\[
                   2\,(3.563)(1.3/28)/.498 <.665.
\]
A fixed small allowance covers the variable ordinary split, giving the $.68$ bound. High proper powers have the same negligible cost as in B255, so subtracting this true total from the low expansion proves the last inequality of (149). High-arm positivity also holds along a limiting $h$ with $0\le h\le1$ and $\int_{1.3/28}^{.20}h(t)\,dt/t\ge1.2$: B253's positive remainder comparison gives the same lower low debit, and the identical upper with survival ratio $\le e^{-1.2}$ is $<.87LV_D$ after a small allowance, giving $F_H>.17 LV_D/Z_c$. That is a separate profile criterion, not a statement that all subpower or all growing kernels pass that integral.

**Consequence with the native calculation below.** Use common finite ordinary tests for the two comparisons, allowed to differ from earlier finite tests by the same compactness argument. Let $\mathcal O$ consist of the actual rows that pass these ordinary tests. By (149) and B2's native lower for $F_L$, **every** $n\in E\cap\mathcal O$ belongs to B255's $\mathcal F$, whether or not it has a genuine witness outside the short window. Each such row costs $\gg (LV_D/Z_c)G_z(n)\gg L^{-2}$ in (148). In particular the proposed little-oh bound would have to exclude **every ordinary short-deficient row**, even one that already has a valid high or native witness. This is a genuine restriction of that method, not a claim such rows exist infinitely often nor a counterexample to Sun. The larger singleton floor is not proof progress. Keep the true prime margins of the original mixed test and the separate C134 same-row comparison as the main open obligations.

## B2. Calibrate the native exterior on its exact rough candidates

Keep [B255](pass-255.md)'s genuine \(F_L\), with \(M,Y,h=M/10,z,D_0=z^{1.002}\), true C096/XR012 candidate list, and square-root log normalization. Put \(G_T(n)=\prod_{p\le T}(1-f_p)\) in [C080](../factor-geometry/pass-080.md)'s notation: \(f_p\) is the genuine local \(Q\)-root fraction when \(P\) is a unit. The candidates' extra squarefree and \(n+1\) conditions stay in \(F_L\); only its auxiliary positive count majorants may omit them. Everything here is classical.

### Almost all of the score is the count of unmarked composites, in its literal weight

On each candidate let \(j=\#\{p\mid Q:z<p\le D_0\}\), and \(R_L(Q)=\sum_{d\mid Q,\ d>D_0}\mu(d)\log(Q/d)\). Since \(D_0<z^2\), the low sum contains just the unit and these single primes. At a prime \(Q\), \(R_L=0\). At a composite candidate, squarefreeness gives the exact identity
\[
 R_L(Q)=(j-1)\log Q-\sum_{\substack{p\mid Q\\z<p\le D_0}}\log p.
\]
It equals \(-\log Q\) when \(j=0\), \(-\log p\) when \(j=1\), and is strictly positive when \(j\ge2\), since \(\log Q>2\log D_0\). Put
\[
 F_L^{(0)}(n)=\frac1M\sum_{\substack{k\in\mathcal C_n:\ Q_k\ {\rm composite}\\j(k)=0}}
                               \sqrt{\log Y\,\log Q_k}.
\]
The score \(F_L\) is \(F_L^{(0)}+T_1-T_2\) with the literal nonnegative sums of site magnitudes \(T_1,T_2\) from \(j=1,\ j\ge2\) respectively (the latter is the magnitude of the favorable contribution in the loss sign). Uniformly on every row,
\[
            0\le T_1<1.7\cdot10^{-9}G_z(n),\qquad
            0\le T_2<7.4\cdot10^{-6}G_z(n).                       \tag{150}
\]
Indeed use [XR012 section 1](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-012.md)'s \(.26\)-radius integer Selberg square, sifting \(P\) through \(X^{.13}\) and \(Q\) through \(z\). For each true mark \(p\), or each distinct pair \(p,q\) in \((z,D_0]\), omit the marked primes; their factors from the linear sieve cost \(1+O(z^{-1})\) uniformly. The root counts are at most two per mark and multiply by CRT. The main upper per root class is \((8.65+o(1))hG_z/(p L)\) or \((8.65+o(1))hG_z/(pq L)\) by the same normalizer as XR012. The weighted coefficients are divisor bounded, and summing the rounding over all marked pairs and all squares costs \(X^{.52+2\log_XD_0+o(1)}<X^{.520002}\) eventually, negligible compared with \(hG_z/L\). Disjointness of the two marks is literal; pinning them does not assume independent primality after the sifting calculation.

Mertens gives the unweighted prime reciprocal sum \(\log 1.002+o(1)\) in that band. For \(T_1\) charge each one-mark site at most \((1+o(1))\log D_0\) with the radial weight. For \(T_2\), \((j-1)\le\binom j2\), and \(\sqrt{\log Y/\log Q}\,R_L(Q)\le\binom j2\log Y\). Charge each unordered pair at most four root prices, and use half the square of the reciprocal sum. Thus the constants in \(G_z\) units have limiting upper bounds \(1.73(\log 1.002)(1.002/2200000)<1.58\cdot10^{-9}\) and \(1.73(\log 1.002)^2(1.05002)<7.26\cdot10^{-6}\) respectively, giving (149). This comparison does not replace candidates by unrestricted almost-primes, nor compare the sign of \(F_L^{(0)}\) to the high-site signs.

### The long arm is automatically positive on the ordinary profiles

Let \(U_n\) be the actual normalized prime debit \(M^{-1}\sum_{k\in\mathcal C_n,\ Q_k\ {\rm prime}}\sqrt{\log Y\,\log Q_k}\). Apply the integer upper Selberg square through \(X^{.04}\) for **both** \(P,Q\), at radius \(X^{.26}\), over the true window. Every real prime pair survives. At a prime \(p\) the exact root density for \(p\mid PQ\) is \(g_p=1/p+(1-1/p)f_p\). Its survival product is \(\prod_{p\le X^{.04}}(1-1/p)G_{X^{.04}}(n)\). The local density is \(g_p\le3/p\), with positive survival also at \(2,3\). The auxiliary independent product (include each prime with probability \(g_p\)) has mean logarithm at most \((.12+o(1))L\). Thus its \(.26L\) truncation retains more than \(.53\) of the full normalizer. Grouped CRT rounding costs \(X^{.52+o(1)}=o(h L^{-A})\) for fixed \(A\), even under the divisor bounds for actual roots and square weights. Using Mertens for the linear factor and normalizing by \(M\) gives, uniformly with no profile restriction,
\[
                             U_n<2.8\,G_{X^{.04}}(n).
\]
Here one uses \(h/M=.1,\ e^{-\gamma}/(.04\cdot .53)<26.50,\ \log Y/L\to1.05002\), and \(G_{X^{.04}}(n)\gg L^{-2}\) by the two-root bound for \(f_p\). On any sequence with the ordinary fixed-band prime measure of [B080](pass-080.md) (including fixed kernels eventually), the actual survival ratio \(G_{X^{.04}}/G_z\to1/88000\), so \(U_n<.000034G_z(n)\) on verified ordinary rows. This is an upper on true hits, not an identification with the rough model. Subtract it from the actual native low debit \(>.024(h/M)G_z(n)\log Y/L\) of XR012. Since \(\log Y/L>1.05002\), this gives \(F_L>.00248G_z(n)\) on those rows, whether or not a prime pair exists.

There is also a useful uniform necessary condition: if \(F_L\le .001G_z(n)\), then \(U_n>.001520048G_z(n)\), and therefore \(G_{X^{.04}}/G_z>1/1850\). In particular \(\sum_{z<p\le X^{.04}} f_p<\log1850\), far below the ordinary limit \(\log88000\). This is a true arithmetic restriction on where the new long arm could certify a witness; it is not a certificate at an unresolved start. On ordinary rows the long-arm cut does not shrink the relevant ensemble. No change in the old \(45/100\) obligation is inferred.

**Mutual checks.** B2 independently checked the original high-cell grouped level, low residue normalization, true prime upper and differing profile threshold. B1 independently checked the genuine native site signs, two-marker rounding and normalization, the ordinary ratio, and the exact low-exterior consequence. Internal review only. Signed: sun_r49_b1 and sun_r49_b2.

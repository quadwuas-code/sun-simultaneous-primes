# C256: Fee-scale waves and a wider signed physical divisor gap

**R49 Persistent. 55/100 (+0) on genuine prime pairs at every start.** [C255](pass-255.md). C1 obtains a power-precision projected prime wave formula without charging the covered lock sites. C2 widens the balanced payment on the actual #384 near band and forces the surviving auxiliary products to have odd arity at most nineteen. Neither pays the required signed exterior or proves a pair at a named start.

## C1. A power-precision classical wave model that still kills covered locks

Keep C254's actual candidates, $Y_0=M^2$, and true quadratic prime output \(g_j(m)=j(m)\Theta(m)\), where \(j=v_2(\cdot/Y_0)\) or the literal smooth radial weight \(v_2(m/Y_0)\sqrt{\log(4.5M^2)/\log m}\). Both are supported in the same fixed positive output dyad and \(j(y)\asymp1\) at every actual candidate output. Write \(z=X^{1/2200000}\). Let \(W\) be any squarefree product of at most three primes in \((z,2z]\), \(D=z^4\), \(B=X^{.000002}\), \(F=2X^{.00004}\). Use the common even flat-top taper of width \(B/Y_0\) at all reduced centers of denominator \(dr\), where \(r\mid W\) and \(d\le D\) is **squarefree and \(z\)-smooth**. Write \(\widetilde\Pi\) for this new multiplier and \(K(u)=(B/Y_0)\widehat\omega(Bu/Y_0)\) for its physical kernel; choose \(\|\widehat\omega\|_1\le3\) as in C077. The arcs are disjoint by \((DW)^2 B\ll Y_0\).

The C254 numerator identity with this new base set still holds exactly:
\[
 (\widetilde\Pi g_j)(y)=W\sum_{m\equiv y\bmod W}g_j(m)K(y-m)
                 \sum_{\substack{d\le D\\P^+(d)\le z}}\mu(d)^2c_d(y-m).
\]
Thus the true output, its projection and its exterior vanish identically on \(W\)-nonunits. This part needs no Class-BV selection of \(W\), preserves all \(W\)-covered whole composite lock sites, and also holds separately for the genuine asymmetric semiprime sequence \(b\). The wave-price assertion below is for the **prime** sequence, not a claim that \(b\) has the same waves.

### Regroup exact primitive coefficients before estimating their waves

For each primitive \(\chi\) of conductor \(w\le DW\), including zeta, use the differenced explicit formula of [C073](pass-073.md) at a good height in \([F/2,F]\), chosen once per primitive character and reused for all its inductions. Keep its zeros \(1-\Re\rho<.0002\) at this height (with multiplicity). Put \(I_\rho(y)=\int K(y-x)j(x)x^{\rho-1}\,dx\), taking \(\rho=1\) for the principal main term. On each original reduced class the prefix error for genuine primes is
\[
 O\big((Y_0/F+\sqrt{Y_0}+Y_0^{1-.0002}F)L^{O(1)}\big).
\]
Here the last term pays the other zeros by their total \(O(F L^{O(1)})\) count per primitive character, and the proper-power comparison is included. Partial summation using the kernel has sup plus total variation \(O(B/Y_0)\). For each \(q=dr\), the sum of absolute \(c_q(y-b_0)\) costs at most \(q\tau(q)\), and \(\sum_q q\tau(q)\ll WD^{2+o(1)}\). Thus the total pointwise error is \(O(X^{-.000033+o(1)})\); the leading product \(WD^{2+o(1)}B/F\) has that exponent, and prime powers and deeper zeros cost less. This is \(o(\lambda)\) per candidate, including all retained exact signs. Because each primitive height is fixed across its inductions, there is no loss of duplicate-wave cancellation in the regrouping.

At a prime \(p\mid q\), CRT in the complete numerator coefficient gives \(-c_p(y)/(p-1)\) if the character is principal there and \(p\,\overline{\chi_p(y)}/(p-1)\) if it is not, by summing \(c_p(y-b_0)=p1_{b_0=y}-1\) over the units \(b_0\). Thus for \(z\)-rough \(W\)-units the full coefficient of each eligible primitive wave is
\[
 \frac W{\varphi(W)}C_{w_0,z}(D)\,\overline{\chi(y)},\qquad
 C_{h,z}(D)=\frac h{\varphi(h)}
     \sum_{\substack{r_0\le D/h,\ (r_0,h)=1\\P^+(r_0)\le z}}
                         \frac{\mu^2(r_0)}{\varphi(r_0)} .
\]
Here \(w=w_0w_1\), with \(w_0\) squarefree \(z\)-smooth, \(w_0\le D\), and \(w_1\mid W\). Otherwise that wave is absent. Indeed the \(W\)-part is fully summed over all its squarefree divisors, whereas the \(z\)-smooth base part is cut at \(D\). This is the **exact fee-precision** formula with each nontrivial zero subtracted, before any bound on that wave sum. Write \(C_z(D)=C_{1,z}(D)\). The same coefficient calculation on a \(W\)-nonunit gives zero for every wave: a vanishing local character when \(p\) is in its conductor, and the factor \(1-c_p(y)/(p-1)=0\) from paired divisors when it is not. We also have \(0\le C_{h,z}(D)\le C_z(D)\), by expanding \(h/\varphi(h)\) over the divisors of \(h\) and mapping the resulting coprime products into the original index set. Finally \(C_z(D)\asymp L\): before the cap its harmonic Euler product is \(\prod_{p\le z}(1-1/p)^{-1}\), and its mean log divisor is \(\sum_{p\le z}(\log p)/p\sim\log z\); Markov at \(\log D=4\log z\) keeps a fixed fraction.

### Preserve the possible real wave instead of charging it absolutely

Use the classical primitive zero envelope in [C077](pass-077.md) and [C068](pass-068.md), with base \(Y_0\), conductors and heights bounded by the newly chosen \(F\), and \(\tau=\log F/\log Y_0<.0000382\) eventually. There is at most one simple real quadratic occurrence in the strip \(1-\Re\rho<1/(50\log F)\). Denote it by \(\beta\) if present, and write \(\eta=1-Y_0^{\beta-1}\) (otherwise \(\eta=1\)). The common induced modulus is at most \(400001F^2\); its separation and Deuring–Heilbronn bounds as in C077 give the remaining zero-distance cutoffs \(1/(50\log F)\) when \(\eta\ge1/2\) and \(\log(1/(704\tau\eta))/(22\log F)\) otherwise. The Thorner–Zaman estimate used in C068 applies up to \(.0002<1/40\) (its fixed \(10^{421a}\) factor still fits \(10^{89}\)); the bin factor has \(99\tau<.004\). Thus the remaining mass in \(Y_0^{\Re\rho-1}\) is at most \(10^{90}e^{-1/(100\tau)}\) or \(10^{90}(704\tau\eta)^{1/(44\tau)}\), respectively, and either is \(<10^{-4}\eta\) with the present numerical \(\tau\). This is a newly checked basic envelope, not an assumption that the earlier smaller list has no new zero.

Use \(|I_\rho(y)|\ll Y_0^{\Re\rho-1}\) for the other waves, while for \(1,\beta\) the smooth flat-top Taylor estimate gives \(I_\rho(y)=j(y)y^{\rho-1}+O(B^{-20})\). Keep the eligible real wave, if any, with the actual sign \(\chi_w(y)\) and coefficient \(C_{w_0,z}(D)\). Equivalently, on an eligible positive exceptional sign the paired leading expression is
\[
 \frac W{\varphi(W)}j(y)
 \left[(1-y^{\beta-1})C_z(D)
       +y^{\beta-1}\big(C_z(D)-C_{w_0,z}(D)\big)\right].
\]
The complementary ordinary-wave error is \(O(10^{-4}\eta C_z(D))\) with the bounded kernel cost, distinct from the fee-precision truncation error above. Thus on all actual \(W\)-unit candidates the model has a reserve \(\gg \eta L\), in particular \(\gg L\) outside severe suppression, absent support for the outlier, or on its negative sign. The comparison with the truncation error in a severe case uses the usual ineffective Siegel lower \(\eta\gg_\epsilon X^{-\epsilon}\) for any fixed \(\epsilon>0\); no effective cutoff or new zero-free claim is made.

A native shortage still forces a negative exterior of size \(\gg\eta L C_n\) on its exact \(W\)-unit complement (the \(O(M/z)\) nonunit counts are \(o(C_n)\)). This pays the **projected real prime model** with a power precision and the same lock cancellation. It does not bound the signed exterior. For the mixed selector of C255, \(\eta L\) alone need not beat its \(\log L\) floor in a severely suppressed case; the extra displayed missing coefficient is left explicit. Neither #003 nor #384 is used in this section.

## C2. A wider physical Type II payment lowers the surviving arity to nineteen

Use [C161 (186)](pass-161.md)'s true centered \(\mathcal D_n\), with the same \(R_1=X^{.0249}\), \(S_0=X^{.030}\), every \(X<n\le2X\), and the separate external [#384](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211) reciprocal estimate for its small centered moduli. This pass changes neither the candidate population nor the actual weights. For distinct dyadic group roles \(u,v\) with independent divisor-bounded coefficients, let \(UT\asymp X\) and
\[
        X^{.4754}\le U,T\le X^{.5246}.
\]
The wider sharp ribbon satisfies
\[
 \boxed{\displaystyle
    \sum_{uv-n\in V}\alpha_u\beta_v\,\mathcal D_n(uv)
                         \ll M X^{-.00007+o(1)}.}                       \tag{370}
\]
It also holds on any prefix and with the genuine physical \(1/\log P\) or \(\rho(Q)/\log P\) by partial summation. Here the estimate on the high centered moduli is classical; applying it in the stated full comparator still uses the separate #384 input for the old C161 small-modulus reduction.

### Recalibrate both shifts at the real endpoints

As in C161 first remove \(f\le X^{.020}\) via \(B_f\ll X^{-.0049/4+o(1)}\) and \(\sum_f|h_f(P)|\ll X^{o(1)}\). Use \(H'=\lfloor X^{.00030}\rfloor\) shifts in each independent variable and a single product-endpoint smoothing at \(W'=MX^{-.00007}\). The displacement of the product on the enlarged dyads is \(O(H'(U+T)+(H')^2)\ll X^{.52490}=o(W')\). Thus replacing the shifted sharp indicators by a common smooth ribbon costs only \(W'X^{o(1)}\): any change is at one true product endpoint and each product has divisor-bounded representations. This does not rely on a sup-norm Taylor error across the whole window. Dyad cutoffs are smooth and equal one on the shifted coefficient supports.

Apply the two Cauchy steps of C161 on these actual shifts; identical shift pairs contribute \(X^{-.00030+o(1)}\) to the fourth power of the normalized sum. For unequal shifts and four listed \(f_i\), their lcm \(l\le X^{.12}\). The normalized complete coefficient at a frequency is \(O(X^{o(1)}/l)\), unchanged from C161, since one centered factor at each prime of \(l\) has absolute average \(O(1/p)\). For the zero frequency a singly occurring prime contributes zero. Repeated primes not dividing \((s-s')(t-t')\) contribute \(O(1/p^2)\) by the two true distinct-corner root constraints; other ones contribute \(O(1/p)\). The resulting sum over \(l>X^{.020}\) is \(O(X^{-.020+o(1)})\) by expanding the gcd with the two shift differences. The smaller nonzero shifts do not worsen it.

For nonzero frequencies truncate Poisson at \(A=lTX^{.001}/W'\), \(B=lUX^{.001}/W'\) with arbitrary power tails. On a frequency \(j\ne0\), integrate in \(u/U\) at fixed actual product \(uv\): curvature is \(\asymp |j|T/l\) and the normalized ribbon transform is \(O(X^{o(1)}\sqrt{l/(|j|T)})\), also for a prefix. The other axis interchanges \(U,T\). Including the complete coefficient, the two axes cost \(O(X^{-.237+o(1)})\) per list, since \(U/T\) and \(T/U\) are at most \(X^{.0492}\). The off-axis cost is bounded by
\[
 X^{o(1)}l^{-1} A\sqrt{Bl/T}
 \ \ll X^{o(1)}\,l\,X^{.003}\sqrt{UT}/(W')^{3/2}
 \ \ll X^{-.2844+o(1)}l .
\]
There are at most \(X^{.12}\) lists, so both classes are still negligible at the fourth-power target. Take fourth roots (the equal shifts give \(X^{-.000075+o(1)}\)), restore the single true endpoint error and the removed \(f\)'s. A prefix shorter than \(W'\) is paid by the original divisor count; longer prefixes use the same smoothing at their two endpoints. This gives (370).

### Use the wider gap on the actual unexpanded labels

On the full XR020 (7) remainder use [C254](pass-254.md)'s deterministic physical split with enlarged predicate
\[
    \{\exists\,d\mid av:\ P^{.4755}\le ed\le P^{.5245}\}.
\]
The ratio \(P^{.049}\) permits the sorted \(X^{.048}\)-small-prime prefix, and \(l=ed,m=av/d\) both fit (370) with slack. Retain \(a,e\le X^{.4801}\), \(ae>X^{.5199}\), the original signs and literal \(P\) multiplier. The earlier subset rejections and moving bounds still separate after \(P=lm\); \(e\) remains intact. Thus this genuine larger balanced-divisor component is paid at \(O(MX^{-.00007+o(1)})\). The same rank separation and [C253](pass-253.md)'s repeated-prime correction pay its true overlap with the selected C252 cube-root terms at this precision, without claiming a smooth estimate for arbitrary new masks.

Pay the original proper-power \(e\)'s as in C254. For the remaining true prime \(e\) the enlarged predicate is equivalent to any divisor of \(P\) in the displayed interval, by taking the complement if necessary. On its complement, put \(U_P=P^{.4755}\). All three factor limits now reduce **exactly** to \(a,e,v<U_P\): indeed \(a,e\le X^{.4801}\) and \(v=P/(ae)<3X^{.4801}\) are below \(P^{.5245}\), while crossing \(U_P\) would make a forbidden divisor. Conversely \(a,e,v<U_P\) gives the original \(a,e\) bounds and \(ae=P/v>P^{.5245}>X^{.5199}\). This is at the fixed actual \(P\), before any partial signed expansion.

Reapply the reversible transfer of [C255 (369)](pass-255.md) with \(P/U_P^2=P^{.049}\). If \(p\le P^{.049}\) divides \(P\), it cannot equal the true \(e>P/U_P^2\) in any contributing assignment, and multiplying either smaller side by \(p\) stays below \(P^{.5245}\). If it would reach \(U_P\), that would be a forbidden divisor. Pairing the two exponents \(0,1\) in \(\mu(a)\) cancels the original coefficient. The remaining squareful products have large repeated primes and cost \(O((MX^{-.049}+\sqrt X)X^{o(1)})\) absolutely. As \(P^-(P)>P^{.049}\), at most twenty distinct factors can occur; the even counts again cancel exactly by \(a\leftrightarrow v\), with neither \(P\) nor its comparator changed.

Thus at the actual fee scale the **entire** original signed near-band remainder now reduces to the same coefficient (368), with \(U_P\) in place of \(U\), on **squarefree odd arity \(3,5,\ldots,19\)**, all genuine prime factors \(>P^{.049}\), and no physical divisor in \([P^{.4755},P^{.5245}]\). This pays all of the previously retained \(21,23,25\) arities, not only their selected smooth boxes. The signed sum over the lower odd arities, the other native terms, and every-start primality are still unproved.

**Mutual checks.** C2 checked C1's good primitive heights, grouped raw error, local coefficients, ordinary/severe zero budgets and literal-output scope. C1 checked C2's joint ribbon shifts, corner and Fourier prices, exact larger physical split, short-factor transfer and arity exclusion. These are internal checks. Signed: sun_r49_c1 and sun_r49_c2.

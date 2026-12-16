# C279: Force raw debits on a positive fraction and isolate prime-box exceptions globally

**R51 Persistent. 55/100 (+0) on genuine same-offset primes at every start.** [C278](pass-278.md), [Council 270](handoff-270.md). Under external #384, C1 obtains simultaneous two-weight negative shell counts on each unrestricted progression, separately per window. C2 bounds exceptions to an absolute root-energy test over the whole shell and identifies common costly residue lists. Neither controls every deficient start.

## C1. A positive fraction must show the raw negative debit, simultaneously for both weights

Under external #384 fix either literal window \(i\), any fixed \(0<\theta<1\), and a [C270](pass-270.md) start block \(I\subset(X,2X]\), length \(N\ge X^{.90}\). On any progression \(a\bmod b\), \(b=X^{o(1)}\) as in [C272](pass-272.md), write \(S_{i,j}\) and \(T^+_{i,j}\) for the genuine shell and positive magnitude of its [C278](pass-278.md) center for the two radial choices \(j\). Then
\[
 \#\{n\in I:n\equiv a\bmod b,\quad
          S_{i,j}(n)\le-\theta T^+_{i,j}(n)\ \text{for both }j\}
                      \gg_\theta N/b .                                \tag{401}
\]
The constant can be extremely small. This is per window, **not** a joint assertion across windows. In particular even a one-sided fee-scale lower on the uncentered shell fails across a fixed fraction of each unrestricted progression. No fitted or auxiliary labels are used.

**Control concentration of the arithmetic weights.** Let \(\mathbb E\) denote the uniform average over these actual starts, \(\mathbb E_p\) the complete residue mean. For \(r=1,2\),
\[
 \mathbb E\Gamma_z^r=
 \prod_{p\le z,\ p\mid b}\beta_p(a)^r
 \prod_{p\le z,\ p\nmid b}\mathbb E_p\beta_p^r
 \prod_{p>z} c_p^r+O(X^{-.002}).
\]
To justify the second moment, run [C271](pass-271.md)'s signed Perron proof without the log weight with \(u_p\) replaced by
\(v_p=\beta_p^r-1=-r\chi_n(p)/p+O(p^{-2}+1_{p\mid 2n(n+1)}/p)\).
The same \(-1/16\) line has bounded square cost, the same exceptional-prime bound and at most twice the signed prime cost. Thus truncation at \(X^{.05}\) still costs \(X^{-.003125+o(1)}\) pointwise. Period completion costs \(X^{.05+o(1)}\) before division by the number of starts. Since \(\mathbb E_p v_p=O(p^{-2})\) by C271 and \(|\beta_p-1|\ll1/p\), the completed Rankin tail is \(X^{-.025+o(1)}\), including the frozen product at \(p\mid b\). These prove the estimate. The main product for \(r=1\) is \(\gg1/L\), and the ratio for \(r=2\) to its square is bounded by
\(\prod_p(1+\mathrm{Var}_p(\beta_p)/c_p^2)<\infty\).
Hence \(\mathbb E\Gamma_z^2\ll(\mathbb E\Gamma_z)^2\) uniformly.

**Force real negative rows.** Start with the flat radial choice. Abbreviate \(S=S_{i,j},\ T=T^+_{i,j}\). By (399), \(T\asymp M\Gamma_z/L^{b_i}\), and (387) with \(y=z\) gives \(\mathbb E(-S)=(1+o(1))\mathbb E T\). By [C274](pass-274.md), C261 and \(G_z\asymp\Gamma_z/L\), there is a fixed \(K\ge1\) with \(|S|\le K T\) pointwise: \(A_i C_n\ll M\Gamma_z/L^{b_i}\). For \(\theta'=(1+\theta)/2\) put \(D=\{-S\ge\theta' T\}\). Then
\[
 (1-\theta'+o(1))\mathbb E T\le K\mathbb E(1_D T)
       \le K\Pr(D)^{1/2}(\mathbb E T^2)^{1/2}.
\]
The moment comparison gives \(\Pr(D)\gg_\theta1\).

Finally the two \(T^+\)'s have ratio \(1+O(1/L)\) by (399). The change between the two \(J_B\)'s is \(O(1/L)\) on the physical interval by [C256](pass-256.md)'s flat-top estimate. The unweighted positive marked count is \(O(A_i C_n)\) by (391) and positivity of the flat \(J_B\), so the two actual shell values differ by \(O(A_i C_n/L)+O(MX^{-.495008+o(1)})=o(T)\). Thus the same \(D\) works for both weights at the stated threshold.

On the full integer shell and fixed-polylog progressions, even removing the internal [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/e54abd02616f24a138a8c92f16b7e7fa148c6d3f/research/almost-all/pass-011.md) exceptional set and a possible endpoint leaves a positive fraction. This does **not** place an obstruction on any genuinely unresolved deficient name, or settle the corrected signed gate there.

## C2. A common list of costly unit residues and a global bound for the stronger RMS test

Keep #384, fixed true ordered slot dyads, $S=X^{.030}$ and [C267](pass-267.md)'s common $E$. For **every** prime $S/2<p\le S$ and unit $b\bmod p$, independent of the start, form
\[
 Z_{p,\chi}(t)=X^{-1/2}\prod_{j=1}^3
          \sum_{x_j\ {\rm prime\ in\ slot}\ j}\chi(x_j)x_j^{it},\quad
 D_{p,b}(t)=-\frac p{(p-1)^2}
          \sum_{\chi\ne1\bmod p}\overline{\chi(b)} Z_{p,\chi}(t),
 \qquad y_{p,b}=\left(\int E(t)|D_{p,b}(t)|^2dt\right)^{1/2}.
\]
For an actual $X<n\le2X$ retain just its split labels $p\nmid2n(n+1)$ and two genuine roots $\mathcal R_p(n)$ of $Q_n(b)$, otherwise take the root list empty. Set $Y_n=\sum_{p,b\in\mathcal R_p(n)}y_{p,b}$, with the sum meaning all indicated primes and their listed roots. Then for every set $\mathcal A$ of $s$ distinct starts in this entire shell,
\[
       \sum_{n\in\mathcal A}Y_n^2\ll (S^2+sS)X^{o(1)},\qquad
       \#\{n:Y_n^2>X^{.04992}\}\ll X^{.01008+o(1)} .                     \tag{402}
\]
This takes absolute RMS costs **before** adding even the two roots, unlike [C266](pass-266.md)'s physical comparison.

**Proof.** The shifted true-prime bounds give $Z_{p,\chi}\ll X^{o(1)}$ for nonprincipal $\chi$; unit Parseval gives
\[
 \sum_{b\bmod p}^{*} y_{p,b}^2
 =\frac{p^2}{(p-1)^3}\int E(t)\sum_{\chi\ne1}|Z_{p,\chi}(t)|^2dt
 \ll X^{o(1)}.
\]
Thus $\|y\|_2^2\ll S X^{o(1)}$. The zero-one incidence matrix from $\mathcal A$ to $(p,b)$ has row Gram diagonal at most $2S$ and off-diagonal $O(1)$. Indeed a common root for $n\ne n'$ requires
$p\mid 2(n-n')(4n+(n'-n+1)^2)$ by subtracting the two quadratics. The nonzero integer has polynomial size, hence only boundedly many such dyadic prime factors, each with at most two roots. Apply the maximum row-sum bound to the Gram matrix. This proves the first estimate. In the exceptional set $sX^{.04992}$ is dominated by that upper, with $sS X^{o(1)}$ absorbed, giving the second estimate. The same counts allow a common list of $X^{o(1)}$ fixed dyadic boxes by union.

**Implication and a named-row test.** At each start $F_n=\sum_{p,b\in\mathcal R_p(n)}D_{p,b}$ exactly, so $\int E|F_n|^2\le Y_n^2$ by the triangle inequality in the weighted space. This even allows arbitrary bounded phases per root varying with height. For the actual sum the same-prime terms cost $X^{.030+o(1)}$ by #384, and [C271](pass-271.md)–[C272](pass-272.md) restore cuts and paired means at $X^{.04991+o(1)}$. Hence the target follows outside the exceptions. This also prices the surviving expression of [C278](pass-278.md) by its proved differences, not by applying (402) to truncated characters.

Make the common list $\mathcal B_p=\{b:y_{p,b}>X^{-.00504}\}$. It has size $\le X^{.01008+o(1)}$ per prime by Parseval. Unlisted roots contribute $O(X^{.02496}/\log X)$ to $Y_n$ by the prime count, and $\max y_{p,b}\le X^{o(1)}$. Thus any row with $Y_n^2>X^{.04992}$ must have at least $X^{.02496-o(1)}$ incidences with these **fixed** lists. No proof excludes a particular unresolved A011-deficient row from them. Even a small $Y_n$ pays only the specified prime box for both radial choices, not a Sun witness.

**Mutual checks.** C2 checked the second Euler moment, concentration argument, radial transfer and conditional scope. C1 checked the common vector, resultant, incidence Gram, RMS normalization, exception count and list sizes. Internal checks only. Signed: sun_r51_c1 and sun_r51_c2.

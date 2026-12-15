# B166: Central-strip zeros and an invisible selector

**R32 Persistent. Team B 45/100 (+0) on the every-start prime-pair target.** These are two reductions, not bounds on the surviving contributions. We use the [handoff 165](handoff-165.md) scopes, including the external strip only.

## B1. Isolate the unresolved zeros without dropping the signs

Keep the external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), no #384 or local replay. Let $S$ be exactly [B165 (36)](pass-165.md) and $w_m(P)$ its weight multiplying the centered indicator, **including** $1/\log n$, all marks, the positive $B(m)$ and the row interval. Smooth $w_m(nt)/\log(nt)$ in $t$ by convolution with a fixed smooth compact probability kernel at scale $n^{-.0001}$, giving $g_m(t)$, with transform $G_m(s)=\int_0^\infty g_m(t)t^{s-1}dt$. Write $R_m$ for the unit roots of $Q(P)$ mod $m$, $\chi^*$ for the inducing primitive character of conductor $f$ and $\rho=\beta+i\gamma$ for its nontrivial zeros counted with multiplicity. Then for every sufficiently large start
$$
 S=-\sum_m\frac1{\varphi(m)}\sum_{\substack{\chi\bmod m\\ f>n^{.499}}}
   \Big(\sum_{a\in R_m}\overline{\chi(a)}\Big)
   \sum_{\substack{\rho:\ L(\rho,\chi^*)=0\\ |\gamma|\le n^{.0002},\ .486<\beta<.566}}
   n^\rho G_m(\rho)+O(n^{.99995}). \tag{37}
$$
This is an equivalent signed test for $o(W_A)$, not a bound on the remaining term or on the full exterior.

First use [handoff 165](handoff-165.md)'s $\Psi_m$ and $\sum_m|\Psi_m(P)|\le n^{o(1)}$ on the enlarged window. Replacing the primes by $\Lambda(P)/\log P$ costs $n^{.5+o(1)}$ for **all** proper powers together, before opening the characters. Smoothing costs $n^{.9999+o(1)}$ by the same Lipschitz and boundary argument as there. The character expansion deletes the principal character exactly. Replacing induced by primitive values in the remaining sums costs at most $n^{.531+o(1)}$: only powers of primes dividing $m$ change and $|R_m|\ll n^{o(1)}$. Use [B162](pass-162.md)'s smooth explicit formula, now with no prime-power subtraction. The transform decays as $\ll_j n^{o(1)}(1+|\gamma|n^{-.0001})^{-j}$ for $-1/2\le\beta\le 1$. Hence the zero tail is negligible; the trivial zero and new line cost $n^{o(1)}$ per character before the $1/\varphi(m)$ factor. For fixed $\chi^*$ the combined absolute coefficient over multiples of $f$ is at most $n^{o(1)}/f$.

On $f\asymp n^b$ the total absolute cost on a strip of width $1/\log n$ at $1/2\le\sigma\le7/8$ has exponent at most
$$
 D(b,\sigma)=\sigma-b+(2b+.0002)\frac{3(1-\sigma)}{2-\sigma}
$$
up to $o(1)$, by [Montgomery, Zeros of L-functions, Theorem 1, as stated in Inoue Lemma 1](https://www.numdam.org/item/10.5802/jtnb.1162.pdf#page=11). The reflected strip at $1-\sigma$ has bound $D+1-2\sigma$ by the functional equation. For $0\le b\le.499$ maximize at the endpoints since $D$ is affine in $b$; at $0$ it is below $.876$, at $.499$ it decreases from $.9992$. For $.499\le b\le.531$, both endpoint functions decrease in $\sigma$, so for $\sigma\ge.566$ the upper cost is below $.999425$, and for $\sigma\ge.514$ the reflected cost is below $.998$. This proves (37). Critical-line zeros are **not** eliminated: the absolute exponent can still be $1.0312$ there.

## B2. The full selector after a rational-frequency projection

Use [B155](pass-155.md)'s blocks $\mathcal B$ of length $U=\lceil HR^4\rceil$, $H=\lfloor X^\eta\rfloor$, $.0435<\eta\le.053$, $L=\log X$, $R=\exp(L^{.110})$, $W=\exp(L^{.120})$, and the #003 premise. Keep $d=2^{\lfloor\log_2R\rfloor}$, $I=(0,H]$. Fix $\delta>0$. Suppose on a retained block at least a $\delta$ fraction of starts have
$$
       \max_{j\bmod d,\ ((n+j)(n+j^2),d)=1} E(n;I,d,j)\ge\delta.
$$
Here $E$ is B155's absolute **actual two-prime** bias with the full reflected sign and missing cost one. The following implication holds uniformly outside additional blocks totaling $O_\delta(XW^{-1})$ starts. There is **no** restriction on how the maximizing labels vary, no schedule or coverage budget.

Take $J=\lfloor R^{11/4}\rfloor$ and $f=f_{d,z}$ of [B152](pass-152.md) for a sufficiently large fixed $z=z(\delta)$. Write $e_\ell$ for the prime indicator at the integer $\ell$. There are real cyclic masks $c_j$ on $\mathcal B$ with
$$
        \sum_j\mathbb E_n|c_j(n)|^2\le1,\qquad
 \widehat c_j(\theta)=0\quad
   \text{if }\|q\theta\|_{\mathbb R/\mathbb Z}\le R^{10}/H
                         \text{ for some }1\le q\le2dJ ,
$$
where $\theta\in U^{-1}\mathbb Z/\mathbb Z$. For $i\in[J]$ put
$$
   n_i=n-2ik-i^2,\quad k_i=k+i,\quad P_i=n_i+k_i,\quad M_i=n_i-k_i.
$$
Define the averages
$$
 Z=d\,\mathbb E_i c_{k_i\bmod d}(n_i),\qquad
 Z_*=d\,\mathbb E_i c_{k_i\bmod d}(n_i)e_{P_i}f(M_i).
$$
Keep the **same** rectangle: $n$ in the block trimmed by $4HJ$ at both ends, $1\le k\le H-J$. Then
$$
      \boxed{\quad\mathbb E|Z|^2\ll R^{-7/4},\qquad
                   \mathbb E|Z_*|^2\gg_\delta L^{-3}.\quad}            \tag{B}
$$
Thus the maximizing obstruction can be required to have negligible unweighted fixed-$Q$ shift energy. Its high-frequency part must regain substantial energy after inserting **only** the linear prime and the extracted sign. This does not exclude such a gain.

### Obtain the masks from the actual denominators

As in [B161](pass-161.md), retain at least a $\delta/2$ fraction of the indicated starts that are [B125](pass-125.md)-good with $S_{X^{.49}}^{(d)}(n)\ge c_\delta>0$ by the B155 log moment. Missing counts are covered by the discarded exceptions. Assign any maximizing legal $j$ and set $a_j(n)$ equal to the aligning sign, all other entries zero. B152's uniform extraction error on **those hits** is below $\delta/2$ for large enough fixed $z$. With $n\in\mathcal B,k\in[H]$ we obtain
$$
 d\,\mathbb E_{n,k}a_{k\bmod d}(n)e_{n+k}e_{n+k^2} f(n-k)
                        \gg_\delta L^{-2}.
$$
Delete orthogonally from each $a_j$ the modes specified above to get $c_j$. The deleted set is symmetric of size $R^{O(1)}$: for each $q$ there are $O(UR^{10}/H+q)$ modes by covering the $q$ arcs. By B161 (B) with zero chirp and $A=2$ this changes the display by at most $R^{O(1)}W^{-2}$, using normalized Fourier coefficients of modulus at most one. The norm bound follows by orthogonality.

For fixed $i$, the map $(n,k)\mapsto(n_i,k_i)$ from the trimmed rectangle is injective into the original one, misses fraction $O(HJ/U+J/H)$ and preserves $Q=n+k^2$. The discarded absolute contribution in the last display is
$$
     O_z\big(\sqrt{d(HJ/U+J/H)}\big)=O_z(R^{-1/8})
$$
by Cauchy, since $\mathbb E_{n,k}|c_{k\bmod d}(n)|^2\ll1/d$. Thus $\mathbb E e_Q Z_*\gg_\delta L^{-2}$ on the trimmed rectangle. There $\mathbb E e_Q\ll1/L$ by fixing $k$ and applying [B154](pass-154.md)'s one-form upper with lattice step one and fixed small sieve exponent. Cauchy gives the second inequality of (B).

### Bound the unweighted shift for these same masks

Enlarge back to the full rectangle at bounded cost by positivity of $|Z|^2$, now using cyclic extension in $n$ only for the masks. The diagonals cost $O(d/J)$ by the norm bound. For $i\ne i'$ apply Parseval in $n$ and group $k$ by residue $b\bmod d$. For each surviving frequency the phase changes per progression step by $2d(i'-i)\theta$ in turns; hence its normalized sum on that progression is $O(d/R^{10})$. The sum over $b,\theta$ of
$|\widehat c_{b+i}(\theta)\widehat c_{b+i'}(\theta)|$ is at most one by Cauchy (indices modulo $d$). Each progression has mass $O(1/d)$. Including the prefactor, the off-diagonal cost is $O(d^2/R^{10})$. This completes (B). No pointwise upper for the projected masks or uniform rate for B153's full-sign Gowers norm was assumed.

**Mutual checks.** B2 checked the order of smoothing and prime-power removal, primitive lift, explicit formula, density source, reflected strips and endpoint exponents. B1 checked the actual-count selection, Fourier deletion, same-interior shift, norm costs and off-diagonal progression bound. Internal checks only. Signed: sun_r32_b1 and sun_r32_b2.

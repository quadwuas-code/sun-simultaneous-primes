# C295: A larger cofactor arc payment and a modulus-pair alias test

**R53 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 290](handoff-290.md), [C294](pass-294.md). The following internal estimates use external #384 (primitive Dirichlet GRH including modulus one), not #003. Retain [C281](pass-281.md)'s unresolved A011-deficient names if present, with $2X$ only by the actual test. Neither the strict two-window upper nor an individual prime pair follows.

## C1. On the actual sparse samples, a low-denominator part of the old exterior has a signed price

Keep [C291](pass-291.md)'s exact $(q,k)$ carrier, $y=Q/q$, $Y=Y_q=M^2/q$ and $f_q=h_q\Theta$. Set $R=X^{.0249}$. Use **all** reduced centers of denominator $d\le R/q$, including nonsquarefree denominators, with [C261](pass-261.md)'s taper and respective widths $B_{q,d}/Y$, where independently
\[
 X^{.70}\le B_{q,d}\le X^{.78735}/(q d^2).
\]
Even the smallest upper endpoint is at least $X^{.74755}$. For fixed $q$ these arcs are disjoint since $(R/q)^2\max_d B_{q,d}\ll X^{.808}=o(Y)$. Write $\Pi_q^+$ for their multiplier; it equals one on the support of the old $\Pi_q$. Then
\[
 \sum_{q,k}((\Pi_q^+-\Pi_q)f_q)(y)
     =\Delta_n+O(X^{.52491}),\qquad
 E_n=\Delta_n+\sum_{q,k}((1-\Pi_q^+)f_q)(y)+O(X^{.52491}).             \tag{429}
\]
Here $\Delta_n$ is **exactly** [C293](pass-293.md)'s retained correction. This actually prices a slice of the signed exterior, not a new choice of comparator in (403).

**Smoothed true-prime error in mean square.** Put $B=B_{q,d}$, $H=Y/B$, $K_H(u)=H^{-1}\widehat\omega(u/H)$. For a character $\psi\bmod d$ let $D_\psi$ be the convolution by $K_H$ of the measure
\[
 h_q(x)\left(\sum_m\Theta(m)\psi(m)\,\delta_m(dx)-1_{\psi\ {\rm principal}}\,dx\right).
\]
For $j=0,1$, we have $\|D_\psi^{(j)}\|_2\ll H^{-j}B^{1/2} X^{o(1)}$ on the real line. Indeed, against a smooth compactly supported test $g$ of unit $L^2$ norm use $\Phi(x)=h_q(x)(K_H^{(j)}*g)(x)$ up to reflection. Young's inequality gives $\|\Phi\|_2+H\|\Phi'\|_2\ll H^{-j}$ since $h_q$ has bounded scaled derivatives. For $\sigma=1/2+\eta$ with any fixed small $\eta>0$, Mellin Plancherel and the log derivative $x\partial_x$ on $x\asymp Y$ give
\[
 \int (1+t^2/B^2)|\widetilde\Phi(\sigma+it)|^2\,dt
 \ll_\eta Y^{2\eta} H^{-2j},\qquad
 \widetilde\Phi(s)=\int_0^\infty\Phi(x)x^{s-1}dx.
\]
Shift the genuine prime Dirichlet series against this transform. It is $-L'/L(s,\psi)$ minus an absolutely convergent proper-power series on the new line; only the principal pole is crossed and is canceled by the displayed integral. On that line [C152](pass-152.md) bounds it by $(X+|t|)^{o(1)}$ for fixed $\eta$, so its squared integral with reciprocal weight is $\ll B X^{o(1)}$. Cauchy, duality and arbitrarily small $\eta$ give the claim.

**Sparse sampling and the actual numerator.** Denote the corresponding unit-class errors by $D_b$, $b\bmod d$ a unit. Character Parseval bounds the sum of their squared norms by the same squared estimate, since it is the **average** over $\psi$. For each of the at most two $q$-root progressions the physical samples are spaced by $\gg M$, because $k$ steps by $q$ and $y=(n+k^2)/q$. Here $H\ll M$. On disjoint intervals of length $H$ at the samples apply the fundamental theorem and Cauchy:
\[
 \sum_{k,b}^* |D_b(y)|^2
 \ll \sum_b^*(H^{-1}\|D_b\|_2^2+H\|D_b'\|_2^2)
 \ll B H^{-1}X^{o(1)}.
\]
Using $\sum_b^* |c_d(y-b)|^2\le d\varphi(d)$ by additive orthogonality, and $O(M/q)$ samples, the total absolute error **after summing the numerators** at this $(q,d)$ is
\[
 \ll d\sqrt{(M/q)B/H}\,X^{o(1)}=d B X^{o(1)}/\sqrt M .
\]
Summed over $q,d$ this costs $X^{.78735-.262505+o(1)}=X^{.524845+o(1)}$. No independent prime-label model enters.

**Return to the same row.** The smooth mean has factor $\mu(d)c_d(y)/\varphi(d)$, zero at nonsquarefree $d$. Return its line convolution to $h_q(y)$ with negligible cost by flatness. The linear-prime input prefix cost from (422) now sums to at most $X^{.5+o(1)}\sum_q(R/q)\ll X^{.5249+o(1)}$. At $q\mid d$ the conditional fraction for $q\mid y$ is $1/q$ by (425), so its local mean is zero; the absolute class sum modulo $q^2$ is bounded by two roots times $1+(q-1)/(q-1)=2$. For other $d$ the old factors $\lambda_p$ remain. Thus the coefficient multiplying $a_q I_q$ is
\[
 \sum_{\substack{d\le R/q\\(d,q)=1}}^{\rm sf}\prod_{p\mid d}\lambda_p
 =\Gamma^{(q)}+O((R/q)^{-1/2}X^{o(1)}).
\]
For the last step use the infinite product $\prod_{p\ne q}(1+\lambda_p p^{-s})$ in C292's Perron proof. Multiplying by $L(1+s,\chi)$ gives an absolutely convergent good-prime product at $\Re s\ge-1/2+\eta$, with exceptional factors as in C293; at $1/L$ the absolute Dirichlet series costs $L^{O(1)}$. Since $R/q\ge X^{.0139}$ the error fits (429). Subtract (422) **once**. The exterior beyond the enlarged arcs is still unpaid, and equals the signed prime-slot term of (427) within $O(X^{.52491})$.

## C2. A genuine residue coincidence on each side after both sharp real cuts

Within [C294 (428)](pass-294.md)'s remaining four-product sum, for each $p$ choose one slot $x$ of $U$ and one $r$ of $R$, and a set $A_p$ of $X^{o(1)}$ unit classes mod $p$. Independently for each $q$ choose slots $y$ of $V$, $s$ of $T$ and $A_q'$ of the same allowed size mod $q$. Remove the union
\[
             x/r\bmod p\in A_p\qquad\text{or}\qquad
             y/s\bmod q\in A_q'.                                       \tag{430}
\]
The signed change is $\ll X^{.03475+o(1)}$ under #384. For example $A_p=\{1\}$ removes matching first residues **also on** the spike $p\mid U-R$, where the two remaining products then coincide mod $p$. Neither the whole spike nor the negative centering factor is dropped. Choices at a modulus cannot depend on the other modulus, heights or products.

**Uncut gaps.** Separate (428)'s real factors by its Fourier proof, allowing independent polynomial slot shifts. Consider the first mark alone or intersected with the second. Expand the second, if present, in multiplicative characters modulo $q$, at absolute coefficient cost $\le|A_q'|$. In each height at most **one** slot can thereby become principal. Its normalized sum has squared $L^2(E)$ norm $\ll X^{o(1)}$ for any shift by distinct-prime log spacing and [C267](pass-267.md); all other unselected slots are bounded by #384. Thus C294's two dual sample bounds for the slots $x,r$ still hold, since they need only the squared integral of the remaining product. The mark has at most $O(|A_p|N/p)$ partners either way. Cauchy on its edges gains $X^{o(1)}/p$ in each character form, giving total $X^{.030+o(1)}$. Exchange sides for the second alone.

**Gap returns with a varying modulus mask.** For a left gap weight of bounded variation and sup on a bounded number of intervals of length $O(h)$, $h\ge X^{.23}$, repeat [C293](pass-293.md)'s contraction on the right. The optional second mark has the expansion just used; even with arbitrary individual Mellin shifts its two separate unit traces cost $X^{o(1)}$ per $q$ by the one-possible-principal argument. If there is no first mark, [C292 (424)](pass-292.md) applies unchanged. If it is present use ordered tuples in the remaining form instead of assuming $p$-independent coefficients. For fixed first tuple and $p$ there are $O(|A_p|N/p)$ choices of $r$. Given $r$, the other two factors of $R$ have product in intervals of length $O(h/N)$; on $p\mid U-R$ they occupy one class mod $p$, with bounded ordered multiplicity. Including the $O(1/p)$ centered tail, the absolute row and column sums after summing $p\ne q$ are therefore
\[
 \ll \sum_p (N/p)\big(1+h/(Np)+(1+h/N)/p\big)X^{o(1)}
 \ll (N+h/S)X^{o(1)} .
\]
C291's sampling still counts each integer only boundedly often. Thus the short-interval cost, including $1/X$ and summing $q,c$, is $\ll (M/X)(SN+h)X^{o(1)}$; likewise with sides reversed.

**Sharper smoothing cost.** In C293's coordinates the opposite $B_h$ has Fourier absolute cost $\ll (H_*/h)^{1/2}$. To see it, telescope from the smooth $B_{H_*/2}$ down to $B_h$. For each layer of scale $u$, the nonzero difference has area $O(u/H_*)$ since the displayed scaled gap there has $r$-derivative bounded away from zero. The same derivative and Plancherel proof gains the square root of this area over the former $H_*/u$ bound. Sum the geometric costs, keeping the same negligible tails.

Now telescope both sharp gaps as in (426), stopping at $h_0\in[X^{.23},2X^{.23})$. Since $SN\le\sqrt{H_*h}$ throughout, each step costs at most $(M/X)H_* X^{o(1)}$. The final double boundary costs $X^{-.4696+.46+o(1)}$ by absolute counting; (430) can only reduce that majorant. This proves the joint deletion. The actual two-far, separated, unmarked signed sum still needs the $.03477$ upper. The original named bad-root test is independent of these cuts.

**Mutual checks.** C2 checked true-prime Mellin subtraction, sparse sampling, class averaging, the repeated mark and (429)'s budget. C1 checked the possible principal-slot return, marked row and column counts, layer norms and final sharp-gap exponents in (430). Neither is an external validation. Signed: sun_r53_c1 and sun_r53_c2.

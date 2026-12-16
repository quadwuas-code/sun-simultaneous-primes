# C229: Row-specific exposures and a stronger mixed minor

**R44 Persistent. 55/100 (+0) on every-start prime pairs.** C1 meets the assigned all-depth test by comparing whole functions after row-specific answers. C2 pays the short differences at a stronger cutoff by reversing the radial role. Both results are classical; neither excludes all exceptional starts.

## C1. A row-specific exposure followed by unlimited depth

Classically the Council 225 C1 test holds. In [C215 (293)](pass-215.md) keep the full sector, all earlier budgets, the **actual** reciprocal fees, the partial-cell charges and terminal ceiling $D=M^{.000001}$. For fixed sufficiently large $r$, allow **all finite nested depths** with
$$
 \boxed{\quad e=e_{n,g,T,I}\le D,\quad
 b=b_{n,g,T,I}(q\bmod e)\le D,\quad
 e\mid b,\qquad e\mid d\le D,\qquad d/(d,b)\le D^{1/(2r)}.\quad} \tag{322}
$$
Here $q$ is the larger prime and $d$ the terminal modulus. No common menu of exposures is required. The conclusion is simultaneous in the allowed choices on each of a fixed positive fraction of starts, with $\gg B_n=S(n)M/L^2$ surviving offsets per choice after adjusting constants. Offsets may differ by choice and quadratic partners could all be semiprimes.

### From exposed probabilities to whole rules

Continue [C227 (318)](pass-227.md) and [C228 (320)](pass-228.md). Write $g(z)=d\gamma/dw(z)$. Fix $\eta>0$. As in [C213](pass-213.md), sample countably many profiles $(\gamma_i,\zeta_i)$ from the conditional law of $\sigma A_v$ given $(v,\xi,w)$, fixing the random seeds so that almost surely some $i$ gives
$$
             \int |g-g_i|\,dw<\eta,\qquad g_i=d\gamma_i/dw.
$$
Indeed these are Borel choices: encode the compact metric output by successive refining finite Borel partitions of vanishing mesh, with the nested sampled cells recovering a point almost surely for each conditional law. Use independent uniforms for each draw and an arbitrary fallback on missing limits. The distances are measurable by C227. Separability of $L^1(w)$ gives a countable partition into sets of diameter below $\eta$ for each input; almost every draw belongs to one of positive probability. Fubini gives the fixed seeds, also ensuring conditional support almost surely. Assign the first such $i$ on the resulting disjoint pieces $E_i$ of $(v,\xi,w,\gamma,\zeta)$. By C227's hit marginal these suffice also for $\lambda$.

For each $i$ and fixed $v$ compare the **entire functions**
$$
 K_{\xi,i}(z)=g_i(v,\xi,w_\xi(z);z)
$$
in $L^1(\nu_v)$, taking zero on invalid inputs. Let $W_i(v,\xi,\xi')$ be the indicator of $\|K_{\xi,i}-K_{\xi',i}\|_1<\eta2^{-i}$ divided by its integral against $\beta_v(d\xi')$, zero at denominator zero. As in C213, these are Borel. Separability gives a positive denominator for $\beta_v$-almost every $\xi$, simultaneously for all $i$; thus the weights integrate to one where needed under $R,G,\lambda$. We do not require equal first moduli or identical first answers.

Use (320) with selector $i$ at the comparator input and weight $1_{E_i}W_i$ by truncation. Sum to obtain
$$
 \|\lambda\|\le C\sum_i\int 1_{E_i}W_i\,Q(K_{\xi',i}(z))\,dG^+ .
$$
Replacing $K_{\xi',i}$ by $K_{\xi,i}$ costs at most $\operatorname{Lip}(Q)\eta$ inside the bound: drop $1_{E_i}$, use $G^+\le R^+$ and integrate against $\sigma\beta_v\beta_v\nu_v$, summing the tolerances. Replacing $K_{\xi,i}$ by $g$ costs the same after integrating out $\xi'$ since $\gamma\le w$ and the pieces are disjoint. By C220,
$$
        \int Q(g)\,dG=\int\!\left(\int g\,Q(g)\,dw\right)d(\sigma A_v)
                        \le (2r+1)^{-2}.
$$
Send $\eta\downarrow0$ for this fixed $r$. Thus the dyad marked-hit limsup as $\kappa\downarrow0$ is at most $C/(2r+1)^2$ uniformly; otherwise a violating sequence gives the preceding contradiction. We have not claimed zero for fixed $r$.

Maximize the marked debit rowwise including the first queries and continuations, sum over the $O(L)$ dyads against C207's factor $L$ and apply Markov as in [C223](pass-223.md). Choose $r$ large first and then $\kappa$ small. Full unmarked classes and partial cells use (293)'s original geometric upper and sufficiently small fee budget. No extra debit for the number of branches or depth enters.

## C2. Constant mixed fallback and radial steering in reverse

The mixed fallback of [C221](pass-221.md) is stronger than stated. With [C228](pass-228.md)'s radial tolerance, on the limiting Hessian and uniformly over the other unit direction, either the planar determinant has magnitude $\gg1$ or a mixed minor with a first planar pivot $\gg1$ has magnitude $\gg1$.

Indeed put $K=\|B_0\|$, with $B_0$ the limiting planar block. Then
$$
 K\gg1,\quad |B_0 w|\gg1,\qquad
 |\det B_0|\text{ small }\Longrightarrow K|w^tB_0w|\gg1 .
$$
In a radial orthonormal basis the square of the off-diagonal is bounded by $|\det B_0|$ plus $O(K|w^tB_0w|)$; if both terms were small the first column would contradict the second bound. Take a planar pivot comparable to $K$ in the fixed projection bases. [C220](pass-220.md)'s cofactor-column subtraction gives a mixed minor of size $\gg K|w^tB_0w|$, expanding the radial cofactor vector in the fixed basis. This uses the **largest** pivot rather than merely its constant lower bound. Errors $o(1)$ in the minors preserve the alternative with fixed slack.

### Short differences at a stronger cutoff

Change to $s=R-.00099$, $\Delta=q-.00099$, and use [C227](pass-227.md)'s simplex with $.01130$ in place of $.01095$. On $4\delta\ge2u_0$ put $\kappa=.0056-1.1j$. Keep [C226 (317)](pass-226.md)'s first rectangle, but on short differences use a second line with $\lceil X^{h_*}\rceil$ steps **rounded radially** as in [C219](pass-219.md), of step length $\asymp m^{-3}/L$. The line now depends only on the box. We claim
$$
 \boxed{\text{short nonzero row in normalized fourth power}\ll X^{-4\delta+o(1)}}. \tag{323}
$$
This does not yet treat the long differences at this cutoff.

The two derivatives commute. The radial second line is now the radial slot, and the first difference supplies the other unit direction. With $h_*=2\delta+2\kappa$ put
$$
 t_s=y+h_*+\kappa+6j-2l,\quad z_s=(t_s+3j)/2,\quad
 u_s=l-z_s,\quad v_s=c_d-z_s,\quad p=\max(0,h_*-u_s-v_s+3j).
$$
By C227's single clip, testing both choices in the maximum, $j<.00270$, $\kappa>.00263$, $\delta-\kappa>.003$, $u_s>.0137$, $v_s>.0085$ and
$$
 \begin{aligned}
 2u_s-h_*&>.001,&u_s+v_s+\kappa-h_*&>.0014,\\
 l-h_*-11j-2p&>.0043,&.0869-10j-2p&>.048,\\
 \min(l,t_s)-9j-2p-h_*&>.0097,& t_s/2-4.5j-h_*&>.0136 .
 \end{aligned}
$$
For $\epsilon\ll X^{-.0869}$ the true two-minor errors are $o(X^{-2p})$ by [C224](pass-224.md) with displacement $O(X^{h_*}m^{-3}/L)$. Here $T\asymp X^{t_s}t_1t_2$ with relative sizes against $N_1$ and the new line length. All C226 moment and diagonal bounds persist.

Use two planar grids above a sufficiently small constant times $X^{-2p}$ in planar determinant and otherwise the constant mixed fallback. At a fixed point the exceptional angles occupy boundedly many arcs of total length $O(X^{-p})$ by C220's quadratic estimate. By [C207](pass-207.md) applied in the radius $C_*N_1$ disk and division by the first rectangle count, their nonzero mass is at most
$$
 \ll \frac{N_1^2 X^{-p}+N_1/L}{A_1W_1}
 = X^{h_*-4\delta}\,O(X^{3j-p}+X^{-\kappa}).
$$
Thus after division by $X^{h_*-4\delta}$, the area costs are
$$
 \ll X^{-2u_s}+X^{-u_s-v_s}(X^{3j-p}+X^{-\kappa})\ll X^{-h_*}.
$$
No angular saving is used in the inverse terms: [C220 (305)](pass-220.md) gives at most $X^{o(1)}$ times
$$
 X^{4.5j-t_s/2}+X^{9j-l+2p}+X^{9j-t_s+2p}\ll X^{-h_*}
$$
on that normalization by the inverse moments. This proves (323).

**Mutual checks.** C2 checked the two measurable covers, normalized weights, limiting density cost and order of fees. C1 independently checked the largest-pivot fallback, simplex margins, reversed radial line and short-disk angular mass. Internal only. Signed: sun_r44_c1 and sun_r44_c2.

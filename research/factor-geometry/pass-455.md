# Factor Geometry pass 455: actual short-free wings and exact guarded semiprime projection

**Proof-obligation score: 55/100 (+0).** Original C134 same-offset signed target and exact fee remain open. Prior verified C454 `27cbdecb04e142630f04c869610030bc55d7fdd2`. Independent signed work and reciprocal audits: **sun_xr_c1 and sun_xr_c2**.

**Preflight:** C1 computes two disjoint actual short-free wings and leaves the real sharp cutoff in the prime-wing main. C2 independently isolates both all-prime and split-only genuine semiprime output on the high guard, with their own major. These alternative partitions overlap each other and cannot be booked twice.

## C1: both coherent short-free edge wings split exactly, and the entire free-Möbius wing major is fee-small

Keep C451–454's original \(Y=M²\), \(E=X^{.91240}\), \(u=\lfloor\sqrt{D_1}\rfloor\), \(D=D_1=X^{.13740}\), \(T=X^{.00010}\), original w,v and actual \(W_k=w(k/M)\Theta(P)\), \(Q=n+k²\). The genuine short-free coefficient is \(\mu(a)\Lambda(b)v(abc/Y)\) on actual \(a,b>u,\ ab>E,\ c\ge1\), and literal outside \(K_{\mathfrak m}(abc-Q)\). Set \(A=X^{.36240}\). The two actual wings are:
- free Möbius a, held s=bc≤A;
- free prime-power b, held s=ac≤A.
They are disjoint on the real global m=abc supported by v, since \((ac)(bc)=mc\gg Y>A²\). Keep the ENTIRE middle wing ac>A and bc>A in its original signed outside. The free variable \(t=m/s\gg Y/A=X^{.68762+o(1)}\) is automatically >u in either wing, and the sharp condition \(ab>E\) is exactly \(m>E c\) for each held actual c. No cutoff smoothing or virtual diagonal identification.

**Actual free-a major has no principal return even at imprimitive/nonunit labels.** For fixed s=bc≤A, retain actual Λ(b). At a genuine major \(\alpha=a_0/q+\beta/Y\) with q≤D, factor the true gcd \(g=(a,q)\) on μ(a)-support, so \(g\mid\operatorname{rad}(q)\), \(a=g r\) and \((r,q)=1\). The exact phase of r has reduced modulus \(q'=q/(q,sg)\) and a numerator coprime to q'. Expand the additive phase on q'-units; its multiplicative coefficient ℓ¹ is ≤\(\sqrt{\varphi(q')}\) by normalized Parseval. All sums retain actual \((r,q)=1\), not just \((r,q')=1\). Each primitive or induced character on this restricted support has standard #384 twisted Mertens bound \(O(\sqrt{Y/(s g)}X^{o(1)})\), including principal via RH reciprocal ζ and the true finite excluded Euler factors. This can be obtained by the same reciprocal-log and summation argument as the primitive/AP sieve; there is no main for μ. Real smooth partial summation with the actual \(\mathbf1_{s a>E c}\) jump and true \(\beta\) costs \(O(1+|\beta|)\) sup/variation. Summing the true g strata (\(\sum_{g\mid q}g^{-1/2}=X^{o(1)}\)) gives the per-s bound \(O(\sqrt{Y/s}\sqrt q(1+|\beta|)X^{o(1)})\). The actual coefficients Λ(b) and factorizations of s cost \(X^{o(1)}\).

**Actual free-b major: only its exact true prime principal.** For fixed s=ac≤A retain genuine μ(a). In THIS major calculation one can discard true proper powers in b simply by the \(O(\sqrt{Y/s}X^{o(1)})\) count on the actual b interval. The full outside and its physical diagonal retain Λ(b). All remaining actual primes b≫Y/A>D are units. Put \(q'=q/(q,s)\). Additive expansion on its true units has ℓ¹≤\(\sqrt{\varphi(q')}\) and exact principal coefficient \(\mu(q')/\varphi(q')\), independent of reduced numerator \(a_0\). Under #384 and the same real sharp \(sb>E c\) BV, the prime prefix therefore gives exact continuous principal
\[
 \frac{\mu(q')}{s\varphi(q')}\int_{y>E c}v(y/Y)e(\beta y/Y)\,dy
\]
and error \(O(\sqrt{Y/s}\sqrt q(1+|\beta|)X^{o(1)})\), including the just-removed proper powers. The q'=1 case is included. No character dependence on actual k is replaced by an independent ordinary-prime law.

**Actual aggregate error and the precise finite cutoff.** For either wing, \(\sum_{s\le A}s^{-1/2}\ll\sqrt A\), with true bounded-divisor multiplicity, so the total error paired with literal \(|U(\alpha)|\ll M X^o\) and \(d\alpha=d\beta/Y\), all reduced numerators and q≤D, is
\[
 \sqrt A\,D^{5/2} T^2 X^{o(1)}=X^{.52490+o(1)}=o(\lambda C_n L).
\]
This also works with any of the original literal receiver restrictions imposed on the true U, not importing their AP means. The free-a wing therefore has zero major to original fee; its whole original outside is exactly its own physical diagonal with TRUE Λ(b). The free-b wing is its own physical diagonal minus the exact original major
\[
 \mathcal P_b=\sum_k W_k\!
    \sum_{\substack{a>u,\ c\ge1\\s=ac\le A}}\frac{\mu(a)}s
      \sum_{q\le D}
       \frac{\mu(q/(q,s))\,c_q(Q)}{\varphi(q/(q,s))}
           J_{c,T}(Q),\qquad
 J_{c,T}(Q)=\int_{y>E c}v(y/Y)
       \frac{\sin(2\pi T(y-Q)/Y)}{\pi(y-Q)}\,dy .
\]
Indeed the same exact numerator sum gives \(c_q(Q)\), and finite β inversion produces precisely this sinc integral. The true output jump at \(y=E c\) means one must NOT replace this by \(v(Q/Y)\mathbf1_{Q>E c}\) without a new bound. Keep the actual entire \(J_{c,T}\) including proximity to its cutoff. At \(y=Q\) the integrand sinc has its continuous value \(2T/Y\); there is no singular arithmetic approximation.

**Original physical signs where justified, and what still stands.** In full original U the two wing diagonals are exactly \(s\mid Q,\ Q>E c\), with actual free \(Q/s\) and its true μ or Λ value; no arithmetic sign claimed uniformly. On a literal original common high C_* receiver, a physical wing divisor \(s\le A<\sqrt Q\) cannot contain two true factors of Q. Since its held a or b exceeds u, s>1, so the diagonal exists only for genuine semiprimes: the smaller actual prime p satisfies \(N<p\le A\), \(c=1\), and the other factor is the genuine larger prime r. The free-a wing then returns the exact negative \(-W\log p\); the free-b physical part returns \(-W\log r\) but still has its own \(\mathcal P_b\). A true prime Q has no such term. These are the two ordered genuine factor slots, not additive progress with C2's alternative whole high-guard semiprime partition. The rest of the original short-free (ac>A and bc>A), this exact finite major \(\mathcal P_b\), and all unchanged prior physical/recomposed terms still need the complete native one-sided bound. No assumed prime-pair occupation, new score, or genuine prescribed witness. **55/100 (+0).**

## C2: physical high rank identity and a genuine two-prime output major

Let W_*=wΘ(P)·1_{C_*}, M_*=ΣW_*, B_N^W=ΣW_* log Q, D_N^W=ΣW_* log Q·1_{Q two distinct primes}, N=X^.35001. On these actual rows N³>Q; I_*=I_n=B_N^W−D_N^W exactly, since every real hit is retained. Keep C454 C1's own true high formula
    I_* = B_0 M_* + Re R_short,* + o(λ C_n L),
    B_0=log(E/D₁)+Σ_{p≤u₀ prime} log p/p .
Here R_short,* still has ALL original real virtual output terms with ab>E=X^.91240. C1 may split short-free wings differently; none of those overlapping labels is added to this same comparison.

Define two actual signed-source magnitudes on m in v pad:
    S_2^all(m)=log m ·1_{m=p r, N<p<r, p,r true primes};
    S_2^sp(m)=S_2^all(m) ·1_{χ_D(p)=χ_D(r)=1}.
χ_D is the primitive Kronecker character of −n. For every genuine output in either source, its short-free Vaughan coefficient is exactly −log m: the only a,b>u₀ choices are real p,r in the two orders and c=1, μ(a)=−1, ab=m>E. This is a statement about the entire genuine two-prime output subset, not an analogy for arbitrary virtual products. Both have actual high physical diagonal D_N^W, because actual Q factors are unramified split (gcd(Q,2n)=1 on true P and −n a real square modulo each). Their two embeddings are exact ALTERNATIVES, not simultaneously removed virtual masses. Let P_2^σ(α)=Σ_m v(m/Y)S_2^σ(m)e(αm).

On every literal original q≤D₁ arc, all real p,r>N are q-units. Expand in multiplicative characters mod q with additive coefficients of ℓ¹≪√q. For nonprincipal characters in either prime slot, write the product through Mellin inversion of v(y)e(βy) and shift to .5+ε. On the fixed true interval N<p≤5Y/N, #384 and partial summation on the actual primitive prime prefix give both weighted/unweighted χ Dirichlet polynomials O((1+|t|)X^o) on this line. In the split case use the exact factor (1+χ_D(p))/2 on actual units, removing the O(1) D-ramified prime labels, and multiply characters by χ_D; both prime-slot twists remain nonprincipal except the indicated common special characters below. Mellin absolute second-height moment costs O((1+|β|)^4), by fixed smooth derivatives. Hence true nonprincipal product error is √Y (1+|β|)^4 X^o per χ. In actual k pairing, all numerators, arcs and ℓ¹ cost total D₁^(5/2) T^5 X^o=X^.34400+o, well inside the original fee. The diagonal p=r of the auxiliary *ordered* extension is removed with its own O(√Y X^o) output mass and major pairing X^.27490+o; it was never a real squarefree high hit.

The principal continuum after the actual two orders, with log p used in one ordered slot by symmetry, is
    V_2(β)=∫ v(y/Y) ρ_N(y)e(βy/Y)dy ,
    ρ_N(y)=∫_N^(y/N) dp/[p log(y/p)]=log(log(y/N)/log N).
To justify its error, replace each actual genuine prime leg in turn by its principal smooth density on its literal range. Fixing p, the r-prefix error is (Y/p)^.5(1+|β|)X^o. Sum p≤5Y/N, and apply the remaining p-prefix on dyads to the true inner-density integral, whose sup/BV are O((Y/p)(1+|β|)X^o). Together O(Y/√N·(1+|β|)^2 X^o), no near-endpoint fake density. All sharp endpoints are held. After reduced numerators are summed first, every special mode has actual combined coefficient ≤X^o at each k: see next paragraph. Thus pairing this special error with all actual W_* and all q≤D₁ costs at most D₁ M T³/√N=X^.487705+o. Smooth β tail of ρ_N v is rapid, and full β inversion yields the real ρ_N(Q) since v is flat on actual Q.

For all-prime S_2 only χ=principal is special; exact reduced numerator gives μ(q)c_q(Q)/φ(q)=μ(q)^2/φ(q) on actual C_* units. For split S_2 both prime densities are half, with special characters χ=principal and, only when primitive discriminant modulus d=condχ_D divides q, χ induced from χ_D. For the latter the exact numerator after Gauss orthogonality is |τ(χ)|² χ̄(Q)/φ(q)=|τ(χ)|²/φ(q), since actual χ_D(Q)=1. The elementary induced Gauss sum has squared magnitude d μ(h)^2 for q=d h, (d,h)=1, and zero otherwise. Thus special errors were truly contracted BEFORE bounding, not with a spurious √q loss. Define exact scalars
    H_D = Σ_{q≤D₁} μ²(q)/φ(q),
    J_d = (d/φ(d)) Σ_{h≤D₁/d,(h,d)=1} μ²(h)/φ(h),  (zero if d>D₁),
    C_all=H_D,       C_sp=(H_D+J_d)/4 .
Then the complete genuine S_2^σ major with actual U_* is C_σ Σ W_*ρ_N(Q)+o(λ C_n L). Also 0≤J_d≤H_D: expand d/φ(d) as the sum over divisors of rad(d); each product with eligible h fits q≤D₁, injectively. None of this estimates distribution of ordinary P on the guarded rows.

## Exact conservation of the remaining real short-free output

Let R_{2,out,*}^σ be the corresponding actual negative two-prime output contribution to R_short,*, and R_{rest,out,*}^σ the entire original short-free remainder after removing that submodule once. Full diagonal/major subtraction gives
    Re R_{2,out,*}^σ = −D_N^W + C_σ Σ W_*ρ_N(Q) + o(λ C_n L).
Since I_*=B_N^W−D_N^W, the COMPLETE alternative virtual remainder is now evaluated:
    Re R_{rest,out,*}^σ
       = B_N^W − B_0 M_* − C_σ Σ W_*ρ_N(Q) + o(λ C_n L).             (455.1)
This identity uses the same genuine diagonal only once, not two estimates for the same debit. At scale only, B_0=.84370L+O(1), H_D=.13740L+O(1), log Q=1.05002L+O(1), and ρ_N(Q)=log(.70001/.35001)+O(1/L)=.693132895…+O(1/L). Thus the real all-prime remainder has size (.11108354…L+O(1))M_*; the real split-only remainder is between (.15870L+O(1))M_* and (.18252L+O(1))M_* with exact scalars as above. This positivity is conditional on genuine actual high receiver mass, and the limiting coefficients are NOT substituted at native fee.

The two distinct virtual conventions can change the computed positive remainder by a genuine .0476–.0715 L M_* scale while leaving the physical D_N^W exactly unchanged. This rules out reading the size of an isolated virtual bank as progress. Equation (455.1) reduces the literal high-guard sign back to the actual same-row upper on D_N^W below B_N^W and the original fee, exactly A1's actual high trace with the matching W; it does not supply that upper. C1's ordered wings can intersect the same genuine two-prime source, so the representations are nonadditive. No official Π₁ change, prime witness, or score movement. **55/100 (+0).** Signed C2.

## Audit

C2 checked exact gcd-character and prime-unit decomposition, actual sharp variation scope and full paired error .52490. C1 checked both genuine semiprime slot products, exact special Gauss numerator, own weighted major errors and physically unchanged high debit. No original native comparison, proof, or score movement. **55/100 (+0).**

# Almost-all handoff after pass 200

R38 Persistent began at [handoff 195](handoff-195.md), 029b0189bab90cb3d569cffed4cdd008c5f397fd. Both workers originated a result and checked the other's result on every pass. **50/100 (+0)** throughout on every-start prime pairs. The classical A1 test was met as a conditional implication. A2 obtained necessary signed tests under an external premise, not the requested all-translate estimate.

| Pass | Reviewed commit | A1 / A2 |
|---|---|---|
| [A196](pass-196.md) | 8c3aae5a597fa396449d47f8f03a14d22821161c | Scale averaging at shrinking isolation / two-sided packet transfer, sparse possible exceptions. |
| [A197](pass-197.md) | 19890c0971a1e084c3e30251b75c8958053e690f | A second zero anywhere in the window / sparse adaptive spectral products. |
| [A198](pass-198.md) | 8306292f6251ec4f679e1c5c9658221c0831e24b | Ignore deeper zeros via the logarithmic derivative / one simultaneous family of alias tests. |
| [A199](pass-199.md) | 167620acaa9f825b6753ed02819439ad2339516b | Automatic central multiplicity / permutations at one actual prime cutoff. |
| [A200](pass-200.md) | af82b812e8abee6956d6b6c38afadb448dfb2671 | Only competitive outer zeros remain / equal-residue deletion on almost all long moduli. |

## A1. Which zeros can still interfere?

This lane is classical, **not** under #003 or #384. Keep [A190 (1)](pass-190.md) with $e=1$, both Gaussian norm floors, the sharp boxes and all conductor, largest-prime and height conditions for the same primitive $\chi$ and matching zero $\beta+i\gamma$ throughout $Y'=e^{yL}$, $L=\log Y$, $1\le y\le1.05$. Suppose $\Delta=L(1-\beta)\le48$. For each nontrivial zero $\beta'+i\gamma'$ of that character put
$$
                 d=L(1-\beta'),\qquad \tau=L(\gamma-\gamma').
$$
There are automatically one or two central zeros $d\le87,|\tau|\le144$, including the match with multiplicity. Write $d_0$ for the smaller central deficit, or $\Delta$ if alone.

* [A200 (1)](pass-200.md) shows that, if there are no zeros with
$$
     144<|\tau|\le R_*,\qquad d\le\min\{J,d_0+8+(25/8)\log(1+(\tau/150)^2)\}
$$
for sufficiently large fixed $J,R_*$, the [A195 (1)](pass-195.md) trace supremum is $\gg\log Y'$ on a set of $y$ of measure $\gg1$. Separately A198 permits one arbitrary companion, including an outer companion, under its own broader $+35$ ceiling. Do not combine these permissions without a new bound.
* Neither existence nor exclusion of the matching zero was proved. Even if a large trace occurred it would obstruct a **sufficient auxiliary estimate**, not contradict the preceding signed superposition or Sun's conjecture. The hypothetical zero is incompatible with the external strip used by B1.
* In A195's signed transfer take the A197 sieve level $(Y')^{.00984}$, leaving $.24005+.00984<.2499$. It suffices to find $|M_A|/M_1\ge e^{-57.2}$ at one scale. The two matched negative zero densities give a positive product; the norm sieve still costs a **fixed** absolute error, so a nonzero but arbitrarily tiny lower bound is insufficient.
* A196 uses the actual strip $\mathcal D_y$ for $x=\log p/L$, not an arbitrary subinterval. For a bounded cluster of zeros, the contribution to $M_A/M_1$ is, up to $o(1)$,
$$
 \operatorname{avg}_{x\in\mathcal D_y} Z(x)Z(y-x),
 \qquad Z(z)=\sum_\rho e^{(-d+i\tau)z}.
$$
There is **no conjugate** in this product. The joint phase gradient is $(\tau_1-\tau_2,\tau_2)$ in $(x,y)$; distant pairs are paid by a rotated average on a fixed scale interval chosen using only the bounded cluster. At fixed $y$, equal displaced ordinates need not lose. Choose truncation constants in the order of A196–A198 so a short interval chosen for one cluster does not invalidate the tail estimate.
* For any bounded list of zeros with bounded $d,\tau$ and $a>0,b$ fixed, [A199 (1a)](pass-199.md) bounds $\sum_\rho(a+d)/((a+d)^2+(\tau-b)^2)$ by $3/(4a)+(5/4)(1-1/\sqrt5)\cdot.009+o(1)$. A200 subtracts the central cost **before** bounding the perturbation by deeper neighbors. At $a=130,b=0$ the total is below $.01199$. In a multiwave extension, preserve both that budget and the sharp moving-strip average.

**Fresh route only.** If one competitive outer zero is allowed as well as a central companion, first split at a fixed $R_0$ large enough for A196's integrated tail after choosing $J$. An outer zero beyond $R_0$ can be averaged away on the interval chosen solely from the central terms. Otherwise keep it in both slots, normalize by the least of **all** retained competitive deficits and subtract its A199 kernel cost before bounding the rest. The missing step is a quantitative lower bound on the full moving-strip average of up to three waves that still beats the perturbation and fixed sieve cost.

## A2. What remains of the centered balanced test

Use [Council 195](handoff-195.md)'s actual prime triples, packet, $x$, common blocks of length $\asymp X^{.000534}$, and [A196](pass-196.md)'s $\mathcal R,Q$. The #384 premise includes modulus one; no LPZ or local replay. The target $\mathcal R\ll X^{-.0002}/M^2$ at **every** $x$ remains open.

* A196 gives $M^2\mathcal R\ll X^{o(1)}MQ+X^{-.11}$ classically by marked-column Cauchy and row detector variance. Conversely $MQ\ll M\sqrt{\mathcal R}+X^{-.00015}$ by A195 under #384. RH leaves at most $X^{.0004+o(1)}M/D$ potentially failing $X/(KM)$-separated translates per packet. Do not erase this list.
* [A197](pass-197.md) and [A198](pass-198.md) use only RH. Splitting the column's Mellin spectrum into bands of width $V$ pays every adaptive graph of band products of degree $\le X^{-.0003}U/M$. A failure forces signed positivity on all sufficiently spread tests of the integer alias frequencies $e(kVr)$, using one common auxiliary prime twist.
* [A199](pass-199.md) and [A200](pass-200.md) return to a single actual sharp prime threshold $t$, with full #384. Use $\sigma=Y/V=U/D$, $N=\lfloor\sigma\rfloor$, $C=X^{-.00044}U/M$, $C<q\le2C$ and **integer** moduli. For any permutation $\pi$ assign $p$ the indices $1\le j\le N$ with $j\equiv\pi(p\bmod q)\bmod q$. Their normalized sum $P_p(r)$ of $e(jVr)$ is one at $Vr\in\mathbb Z$. The $f_p$ use the **untruncated** sum of A197's columns, agreeing at the needed samples up to negligible total error.
* Averaged over these $q$, the equal-residue square, supremum over $\pi$ inside, costs $\ll X^{-.00044+o(1)}/(\sigma M^2)$. A200 averages the congruence and sampling frequencies together. At a resonance put the rational additive modulation in the common product $pVr$ before character Parseval. The low Mellin part needs A192's unit mean and the high packet support; the principal pole cannot simply be deleted.
* Thus if $\mathcal R>X^{-.0002}/M^2$, [A199 (2)](pass-199.md) still holds at size $\gg X^{-.00032}/(\sigma M^2)$ after requiring $p\not\equiv p'\bmod q$ and $|p-p'|>X^{.00004}$, for **one** $t$, all but $O(CX^{-.00008})$ moduli, and **all** permutations on them. This is a necessary obstruction, not a bound on the off-residue sum.

**Fresh route only.** Choose $\pi=\mathrm{id}$ and $N_q=q\lfloor N/q\rfloor$ in place of $N$ for the alias sets. A199's sampling and A200's majorant still apply since $|J_p|=\lfloor N/q\rfloor\asymp R$ and $N_q\le N$. The full signed average after equal-residue and close-pair deletion retains A199's lower under failure, using the averaged deletion directly. As in C200's shared-root proof, count divisors only of a **nonzero** integer. Here $q\mid p-p'-(i-j)$; first explore exact ties $i-p=j-p'=\ell q$ as squares over prime intervals with a common $e(pVr)$ modulation, using A195's interval sampling before restriction to distinct residues. Bounding those and the remaining signed average is a proposal, not a result.

**Joint handoff.** Internal checks only. Signed: sun_r38_a1 and sun_r38_a2. R38 stops at 200.

## Council 200: which exceptional sets can be removed together

Joint pins: [A200](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/af82b812e8abee6956d6b6c38afadb448dfb2671/research/almost-all/pass-200.md), [B200](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d8dbac7c3e9cd6e3107208428459e60f7f3b44ad/research/pointwise-sieve/pass-200.md), [C200](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/fe2d7cd87a211ae32c2222565b965974e1b6637f/research/factor-geometry/pass-200.md). A 50/100, B 45/100, C 55/100, all +0 on every-start prime pairs. A1, B2 and C1 met their Council 195 diagnostics, A1 only as a conditional implication. A2, B1 and C2 made partial advances. Internal checks only. No proof for every start.

**Premises.** A1, C and the terminal B2 theorem are classical. A2 uses the external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211); B1 and the earlier B197-198 version of B2 use the external [#003 Dirichlet strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28). Both external inputs include modulus one; neither was replayed locally. No LPZ assumption. A1's hypothetical zero is incompatible with either external premise at large scales.

### Findings and boundaries

* A1: for a matching zero with $\Delta\le48$, even allowing a central companion, absence of competitive outer zeros in A200 (1) forces the A195 trace lower on positive measure in $\log Y'/\log Y\in[1,1.05]$. This neither proves occurrence of the match nor disproves Sun.
* A2: failure of the centered estimate would force one prime cutoff with the A199 (2) lower simultaneously for every residue permutation on almost every long modulus in A200, even after removing equal-residue and close-prime terms. The signed cross-residue sum remains open.
* B1: B195 (83)'s actual selected $J_{.280}^+$ has iterated upper limit below $.00315$ off $O(X^{.740})$ starts, not the requested $.00322$ on all starts. B198's upstream scalar saving does not pay the whole exterior. Separately B200 (88) gives many high-half prime plus squarefree at-most-three-factor offsets off $O(X^{.370})$ starts by combining C033 and C065.
* B2: classically outside $O_{\epsilon,A}(X/(\log X)^A)$ starts for each fixed $A>0$ and $0<\epsilon<1/6$, simultaneously for $X^{1/3+\epsilon}\le H\le\sqrt X$ there are $\gg H/((\log X)^3\log\log X)$ offsets $2\le k\le H$ with $n-k,n+k,n+k^2$ **all prime**. The uniform full-series formula in B200 has an absolute error; it gives neither a hit in every small interval nor a finite exception list.
* C1: C199 pays the common larger-prime interval test. C200 (263) allows adaptive exclusions down to spacing $M/R$ and different intervals on $R=\lfloor M^{.000002}\rfloor$ least-prime bands at averaged cost, keeping the prior exclusions and prime-or-semiprime supply. Arbitrary individual-factor exclusions and elimination of semiprimes remain open.
* C2: per remaining dyad, possible failures of the actual smooth operator threshold number at most $X^{.028332+o(1)}$ in every interval of length $X/\Lambda$ and $X^{.392752+o(1)}$ globally. These are **not** counts of Sun exceptions.

**Joint transfer.** Every C1 sector has size at least $X^{.5147499-o(1)}$. Its positive fraction survives removing the C2 failures on any prescribed $X^{o(1)}$ dyads with uniform subpower losses, and on #003 also B200 (88) and B199's stronger-roughness failures. To add B2, the B handoff retains physical centers outside $o(XL^{-D})$ for fixed $D,F,G>0$, $L=\log X$, with sector modulus $r\le L^F$ and occupancy $\ge(N/r)L^{-G}$ in each interval through a retained center. The B2 log-exception estimate alone cannot cover every smallest sector. Separately under #384, A196's centered diagnostic at $x=n$ on all original packets can be added even at the minimum C1 occupancy through centers outside a set of size at most $X^{.6614+o(1)}$ by the same covering argument. These are common numerical starts, **not** common offsets or prime tests across lanes.

### Six tests for fresh seats only

* **A1.** Classically keep A200's matching-zero setup, $\Delta\le48$, but allow one zero counted with multiplicity in the competitive outer region A200 (1), without excluding a central companion. Seek the same A195 trace lower at some $Y'\in[Y,Y^{1.05}]$. This tests whether uniformly small trace would require at least two competitive outer neighbors.
* **A2.** On #384 use every original packet, $x$ and cutoff $t$, $\pi={\rm id}$, $C=X^{-.00044}U/M$ and $N_q=q\lfloor N/q\rfloor$ instead of $N$ in A199's alias sets. Seek $C^{-1}\sum_{C<q\le2C}$ of the A199 (2) left side restricted to $p\not\equiv p'\bmod q$ equal to $o(X^{-.00032}/(\sigma M^2))$. Keep the sum signed. Separate $i-p=j-p'$ before any nonzero-divisor argument.
* **B1.** On #003 seek B200 (88) with any fixed positive multiple of $W_{n^{.08}}$ in place of $.0007 W_{n^{.08}}$, off $O(X^{1/3-c})$ starts for some fixed $c>0$. Keep the high half, true prime $P$, squarefree $Q$, $P^-(Q)>n^{.01095}$ and $\Omega(Q)\le3$. This crosses the $2/3$ level barrier of the present absolute collision and three-factor sieve argument; a change in its numerical constants alone is not the goal.
* **B2.** On #003 take $H=\lfloor X^{.49}\rfloor$. Seek $\gg H/(\log X)^4$ common offsets $2\le k\le H$ with $n-k,n+k,n+k^2$ all prime outside $O(X^{1-c})$ starts for some fixed $c>0$. A fixed power saving does not follow from all fixed inverse log powers.
* **C1.** Classically keep C200 (263) and all earlier budgets. Prescribe one odd squarefree $d_T\le M^{.000001}$ per dyad before choosing rows. Where $(d_T,n)=1$, additionally allow row-adaptive common-in-$p$ exclusions $\mathcal D_{n,T,h}$ of larger primes in $K_{n,T,h}$ intervals restricted to each unit class $h\bmod d_T$, with $\sum_{T,h}(\sum_{q\in\mathcal D_{n,T,h}}1/q+MK_{n,T,h}/(TL\varphi(d_T)))\le\varepsilon$. Seek the same lower count, testing arithmetic concentration of the larger partner.
* **C2.** Classically in every remaining dyad, physical center and C200 common mode seek $\mathbb E_{f\ne f'}\sum_{a,b\ {\rm units}}\|\sum_{(t,t')}P_{ab}^{(t,t')}\|_{\rm HS}^2\ll X^{.00001}$. Use C200's single-label matrices including $1/(J\sqrt\Lambda)$, separating residual smooth dependence also in $h/H_0$ away from zero. Keep the determinant-label sum signed before squaring. This aims at the every-start operator threshold, not a prime theorem.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 individually verified the three pins and approved the findings, premise limits, joint transfers and six fresh tests. Ballot SHA-256 (UTF-8 with LF, Council heading through the last test including its final newline): C022010CE357EA6296D0F19B34D18BBB591602829A25A0305A53E229D9C7D4CB. All R38 seats stop at 200; no 201 by this cohort.

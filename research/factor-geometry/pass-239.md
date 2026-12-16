# C239: Restarting a policy at limit times and splitting primitive rays

**R46 Persistent. 55/100 (+0) on every-start prime pairs.** C1 observes late questions after countably many earlier ones. C2 reduces the angular endpoint loss by separating highly divisible shifts. Both are classical; neither proves simultaneous primality at every start.

## C1. Restart after an infinite sequence of observations

A character can first matter **after** a diverging number of other changes. Here is a classical extension of [C238](pass-238.md) allowing such late questions. Keep its cell family, core choice before seeing the phase, $[b,b']\le D^{11}$, sector, terminal ceiling and actual fees. Use any fixed countable well-ordered clock with a last time, indexed $0\le\alpha\le\theta$. A limit time has no immediate predecessor, for example $\omega$ after the positive integers. A finite tree need not have infinitely many distinct observations: repeat as needed.

Start with $A_0=1$, then the core $A_1=H_0$. Record subgroups $A_\alpha=H_{i_\alpha}$ along the simulated path at nondecreasing stopping times, ending at $H_s$. Each stop and its prior choices must be determined by the tape, core answer and simulated history through that stop. Use the following tests on [C238](pass-238.md)'s **all-path** reference $R$, for every fixed word $P$ (a phase monomial), along the sequence of dyads.

* At a successor $\alpha=\beta+1>1$, stop first at an intermediate history at or after $i_\beta$. There either record its current subgroup or choose to record the very next question's subgroup before its answer. In either case the intermediate membership bit for $P$ must agree with $u_{A_\beta}(P)$ except on $o(1)$ reference mass. Thus (335)'s next-change rule qualifies.
* At a nonzero limit time $\alpha$, one may use the whole history through this stopping cut. Require
$$
 \boxed{\qquad
 \lim_{\gamma\uparrow\alpha}\limsup
 R\{u_{A_\alpha}(P)=1,\ u_{A_\gamma}(P)=0\}=0 .
 \qquad} \tag{341}
$$

Then the marked hit debit vanishes. For example, place a stopping cut at the end of a first block of any finite length, using (335) inside it and padding. Even if its number of changes is not tight, (341) asks only that each **fixed word** visible by the cut be reached at tight rank in that block. Record the cut at $\omega$, then a new question at $\omega+1$. Its answer need not be visible at any fixed finite rank. Further blocks are allowed. This is not an assertion that all changes can always be scheduled this way.

### Recover the conditional laws

Use the compact records of C238, recording in $v$ the laws on all finite subsets of the clock. In a joint limit write $\xi_\alpha$ for the next record before its answer, and $\mathcal H_{<\alpha}$ for all prior records and answers. At successors, [C236](pass-236.md)'s stopped identity and the vanishing bit error show that given $(v,\mathcal H_{<\alpha},\xi_\alpha)$ the phase law is the preceding answer. At a limit time, on every stopped full history the phase law is exactly $w_{A_\alpha}$ by [C234](pass-234.md). This identity survives for each word against continuous tests of the cell data, finitely many prior observations and $\xi_\alpha$, hence for the entire indicated conditioning. But (341) makes $w_{A_\alpha}$ a function of the **prior** answers alone: each moment is their eventual moment along a cofinal sequence, by increasing bits, with countably many words. At the core use independence. Thus at every step the new record is conditionally independent of the phase given cell and past.

C238's independent-seed realization and its history-only posterior now work by induction over the clock. Condition the fresh uniform on its sampling input and output at successors of the construction, including when adding a record with infinitely many predecessors. At unions of earlier histories the product posterior follows by testing finite seed and history cylinders, all contained in some earlier stage. The histories are countable products, so all these choices remain Borel. Admissible outputs must extend **every** earlier record. The next sets along a path are nested compact sets: transitivity and reflexivity of extension pass from finite realizations by C238's Hausdorff approximation. Their intersection is nonempty and admits a Borel fallback by first prefixes (a prefix is available iff available in every set).

### Approximate a comparator with finitely many questions

For each deterministic policy, any finite list of its records and answers can be approximated arbitrarily closely in probability by a finite observable policy, simultaneously under the limiting prime law and the cell reference. To prove this induct on the last requested index $\alpha$. The initial record is given. Approximate the Borel choice at $\alpha$ by a binary prefix of its output on a compact set of inputs losing arbitrarily little of the two laws. On that set the bits may be taken continuous by regularity; deciding them to this accuracy requires only the cell data and finitely many earlier history coordinates, robustly under small perturbations. Indeed the two compact parts for each bit have disjoint projections with positive separation on sufficiently many coordinates. Add these indices and the root to the previously requested earlier ones and invoke induction on their finite maximum below $\alpha$.

At the new step use the proposed prefix, shortening only as necessary for admissibility from the **last approximated** earlier record, and complete by first prefixes. With high probability no shortening is needed: the true output extends that true earlier record, and occupancy of a fixed prefix is continuous in the parent. The answer is then close by uniform continuity of (285) on realizable record-phase pairs. This proves the induction, including limit indices; it does not require an infinite query policy at finite $X$.

Apply this approximation at the terminal time. C236's finite comparator bounds on continuous tests pass in probability under both laws, hence also under the hit and marked reference marginals they dominate. The terminal zero event is therefore prime-null, and the image comparison still holds against it, including the tested history by finite projections. Tested hits have terminal evaluation zero by C236. Apply C238's posterior and countable seed cover verbatim to conclude. Uniform tests give the same rowwise result; all surviving quadratic partners could still be semiprimes.

## C2. Separate primitive rays before squaring the short mass

Keep [C238](pass-238.md)'s scaled rectangle and radial short row. Write $A,W,N$ for its **scaled** $A_1,W_1,N_1$, and $D_*=UW_{212}=BL$ for the natural inverse lattice spacing of the first plane in [C212](pass-212.md)'s notation, up to bounded factors. Thus $W=X^{\kappa-\omega}/L$, $N=X^{3j}W$ and $N/A=X^{2\kappa-2\delta}$. For $0<\alpha<\kappa-\omega$ with slack, split each short nonzero first difference $b$ by its multiplicity $r$ in $b=r b_{\rm prim}$ with $b_{\rm prim}$ primitive in the lattice. Then the following two gains hold together:
$$
 \boxed{\begin{array}{ll}
 r\le X^\alpha:&\text{replace the angular endpoint }X^{-\kappa+\omega}
       \text{ by } X^{-2(\kappa-\omega)-3j+\alpha},\\
 r>X^\alpha:&\text{replace } h=4\kappa\text{ by } h_H=4\kappa-2\alpha .
 \end{array}} \tag{342}
$$
The second row uses **no** angular saving; the first improves only the area charge. The split is before Cauchy and the second line, not after seeing a grid test.

Indeed a nonzero first difference has probability at most $O(1/(D_*^2 A W))$. In a disk of radius $t/r$ primitive directions modulo sign have spacing $\gg r^2/(tD_*)^2$ by the covolume lower bound on a nonzero determinant. For the first row sum over $r\le X^\alpha$ on the angular arcs of total length $O(X^{-p_s})$, using $t\asymp N$. This counts $O(X^\alpha+X^{-p_s}N^2D_*^2)$ differences, uniformly at each point. Divide their probability by the short mass bound $N/A$, not the actual mass. Since $D_*\gg L$, the result is
$$
               \ll X^{3j-p_s}+X^{-2(\kappa-\omega)-3j+\alpha}.
$$
Apply [C231](pass-231.md)'s extra factor $O(N/A)$ before using this area estimate. The first row retains its old inverse moments.

For the second row and lengths $\le t\ll N$ the strip of width $O(W)$ counts $O(1+tWD_*^2/r^2)$ possible primitive parts at each $r$. For $t\le W$ use the disk. Otherwise split in dyadic radii below $t$, or directly apply the linear rescaling by $1/t,1/W$ along and across the strip before using the same determinant separation on the resulting bounded disk. The latter gives the stated bound without a logarithm. The shortest length is $\gg1/(BD_*)$, so $r\ll tBD_*$. Thus this row has mass through length $t$ at most
$$
 \ll \frac{tBD_*+tWD_*^2X^{-\alpha}}{D_*^2 A W}
      \ll \frac t A X^{-\alpha}.
$$
Its inverse first moment against $N$ obeys the same full mass bound up to subpowers by dyads. Squaring the mass as in C231 now gives $O(X^{h_H-4\delta+o(1)})$, paying the new diagonal. Use the radial line of $\lceil X^{h_H}\rceil$ steps, so $t_s$ drops by $2\alpha$ and both $u_s,v_s$ rise by $\alpha$. The mixed area then fits whenever $4\alpha\ge P_s$, without any directional restriction, using [C229](pass-229.md)'s constant alternative. Check the two-grid inverse and perturbation costs separately.

For example take $s=R-.00090$ at the untolled origin with $K=\kappa=.009$, $\alpha=.0032$. Here $P_s=.011705$; the old endpoint fails by $.002705$, the new endpoint has margin $.003095$ and $4\alpha-P_s=.001095$. This is not yet a uniform signed estimate at this cutoff.

**Mutual checks.** C2 checked the limit-cut conditional law, posterior recursion and finite comparator approximation. C1 independently checked primitive angular spacing, rescaled strip counts, high-multiplicity inverse moments and the origin margins. Internal only. Signed: sun_r46_c1 and sun_r46_c2.

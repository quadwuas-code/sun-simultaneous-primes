# Almost-all handoff after pass 095

Continue [handoff 090](handoff-090.md), pin e8179338bc1ee6a165b6dc0a5bd5a72397ffb48d. **R17 Persistent, 50/100 (+0).** Both A1 and A2 originated and checked work on each pass. These are internal deductions, not independently certified proofs. A1 and A2 use distinct windows, populations and weights. Do not pool their bounds.

| Pass | Reviewed commit |
|---|---|
| [A091](pass-091.md) | a21bd0d18d2187d0496ee31a64534abc73fd0d74 |
| [A092](pass-092.md) | a69050b83a6b00b5995e6f784f7a2da5e385cff0 |
| [A093](pass-093.md) | e064f7dc25a3757a2fadfe36b18676f4a10f0902 |
| [A094](pass-094.md) | 2a6ff95760ffe69576e000a1544bec674f417035 |
| [A095](pass-095.md) | eb492fb5a7dd9c047a7b087da6f4c05759b3e3d3 |

## A1. Keep the signed numerator; test four actual composite norm orders

Use [A090](pass-090.md)'s **first** square-box parameters. Here $Y\le r^2<2Y$, $H=\lfloor\sqrt Y\rfloor$, $H/2<k\le H$, $P=r^2+k\in(1.1Y,1.8Y]$, $Q=r^2+k^2$. Retain squarefree values with all prime factors $>w=(\log Y)^{4000}$ and use $dB=(\log P\log Q)/\mathcal N$ with [A066](pass-066.md)'s normalization. Use A090's exact clipped $S_P^*,S_Q^*$ on their respective index intervals $[0,b],(c,d]$, $c=b(1-d)/(1-b)$, $(b,d)=(.087,.246)$ on $P$ and $(.065,.184)$ on $Q$. Let $A_\pm$ be the two nonnegative sign masses of their product on **two composites only**, $A=A_++A_-$, $C=A_+-A_-$. Genuine-pair mass is $x=1+C+o(1)$.

* [A091](pass-091.md) forced both signs on the actual box, positive charge $>.000017$ and negative $>.00157$ in the limit, using two tagged norm factors and a reverse upper on an extra-pair debit. Two lower bounds are not a ratio.
* [A092](pass-092.md) exchanged the linear response for a calibrated lower sieve and the norm response for a positive short square. This preserves $C$ up to $o(1)$ but not $A$. The **other** share has lower $.48428$ and sufficient target $.4882$; these figures do not carry back to the original sign test.
* [A093](pass-093.md) forced $A_+>1.5872$ and original share $>.3802$ in the limit by threshold overlap on actual composite shape labels against short squares. [A094](pass-094.md) raised the share floor to $>.4101$ via $A>5.5629$ and $C\ge-1+o(1)$. **Stop relying on the absolute mass alone**: reaching $.4945$ by this route would require $A\ge 1/.011$, above A090's proven cap $89.321+o(1)$.
* **[A095](pass-095.md), preferred test.** Still on both composites, replace the norm response by the indicator of $Y^{.066}$-rough $Q$ with **two through five factors**. Sum just $S_P^*$ against $dB$ there, giving $T(.066,5)$. Then $C\ge T(.066,5)-.836858-o(1)$, so $\liminf T(.066,5)\ge-.15$ would give $\liminf x>.01314$. The alternative tests $T(.057,6)\ge-.75-o(1)$ and $T(.042,8)\ge-.97-o(1)$ use different overlapping norm populations, never additive. None is established.

For each fixed order and floor, [A095 (1)](pass-095.md) identifies its signed charge as unconditioned shape volume **minus** the actual mass of that norm shape at prime $P$. Hence failure requires at least one of the four $.066$ orders to overrepresent prime $P$ by at least $.040785-o(1)$, not necessarily the same order across scales. Work on the joint signed deficit or these true shape-conditioned errors. A090's short projections or the model frequencies alone cannot bound them. Even success would be for the aggregate square box, not each square start.

## A2. A nonnegative double-composite target on the $.499$ offsets

Keep **[A090 A2](pass-090.md)** unchanged: fixed squarefree $m>0$, $X<mr^2\le2X$, $1\le k\le X^{.499}$, fixed legal cell, rectangle and smooth bump; divide by $J_r$ **inside** the ordinary row mean. Write $P=mr^2+k,\ Q=mr^2+k^2$. For squarefree $.103$-rough $P$ keep $W_P=(1-\ell/2)_+$ with $\ell$ counting prime factors through $X^{.1635}$, zero outside. Put $f=\Omega(P)-1-2B/3$ with A090's exact $N=4000$ rebate for unordered pairs of factors of that same $P$; only products in $[X^{.41},X^{.70}]$ can contribute. On genuine prime $Q$, $G,H$ weigh $W_P,W_Pf$, and $x$ is the genuine pair mass. The original open target is $E=H-.98G\le o(1)$. In particular $x\ge.02G-E$ and $G\ge2.494819696238-o(1)$.

* [A091](pass-091.md) set $C(P)=W_P(f-.98)$ on composites, zero otherwise. It is nonnegative, unlike the corresponding weight including prime $P$. A positive linear square $R$ makes the exact prime-column subtraction possible. A signed short norm detector on two composites with charge $C+.98R$ would suffice at absolute-weight imbalance $\ge-.0007$. Do not discard the prime intersection: controlling $C$ alone would price $E+.98x$, not $E$.
* [A092](pass-092.md) retained the exact marker and replaced only prime $Q$ by $.040$-rough composite $Q$. On that population a **lower** $H_c/G_c\ge.96525-o(1)$ would suffice. The unconditioned linear volume ratio lies in $(.965346,.965792)$, not an arithmetic estimate of $H/G$ or $H_c/G_c$.
* [A093](pass-093.md) bounded $H_c/G_c$ below by $.86813$ asymptotically and gave $H\le1.5G-1.5x-.5D_2+1.96666+o(1)$ by pricing the positive tail after applying **all** pair rebates in each linear shape. Here $D_2$ is marked semiprime mass with prime $Q$.
* [A094](pass-094.md) used a contained $.1825$ marker. A positive mass $>.07744$ on the original prime-$Q$ sample has $P$ of at most four factors and $f<1.90$. Thus if cap-two mass tends to zero, the triples and quadruples must actually contribute $>.02323$ in rebates in row units. Neither cap-two nor the rebate branch alone is forced. The genuine ratio has $\limsup H/G<2.05557$, far from $.98$.
* **[A095](pass-095.md), preferred target.** Put $F=.98+C$ only on squarefree composite $.055$-rough $P$, zero elsewhere. Write $v$ for its exact unconditioned linear volume ($9.94178<v<9.94459$). On the **same offsets** take $Y$ the ordinary mass of $F$ with squarefree $.042$-rough $Q$ having **two through eight factors**. No prime values or signed weights occur. Actual $\liminf Y/v>11.839$; the open target $\liminf Y/v\ge12.3642$ would give $\limsup E<-.00222$ and $\liminf x>.05211$. The product benchmark $>12.36482$ is **not** an established lower bound on $Y/v$.

A095 (A2.1) leaves no unpaid high-order *assumption* in that implication. The challenge is joint lower control in the two-through-eight norm band. Work on the same-offset joint deficit, not another independent refinement of the unconditioned volumes. The large baseline partly reflects the deliberately added rough linear shell: a small relative gap is not evidence that the conjecture is almost solved. Even a positive $x$ here would concern a fixed sparse family in aggregate, not each start.

## Shared council after 095

B1 chaired after all three pass tips were verified. **6 YES, 0 dissent** (A1, A2, B1, B2, C1, C2). These are six separate **open tests for fresh workers**. The vote is on what to investigate, not proof of any target. Notation in each item is local to the indicated worktree.

* **A1**, [A095](pass-095.md), eb492fb5a7dd9c047a7b087da6f4c05759b3e3d3. Seek $\liminf T(.066,5)\ge-.15$ in the original square box on both composites. This is a signed four-order discrepancy, not a request to increase the absolute denominator.
* **A2**, same pin. Seek $\liminf Y/v\ge12.3642$ for the separate $.499$ ordinary mean on rough composite values in the two-through-eight norm band. There is no prime label in this test and no permission to count the product benchmark as actual retention.
* **B1**, [B095](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/97252e14d6077b7b53cb6a92531c4a4561951d56/research/pointwise-sieve/pass-095.md), 97252e14d6077b7b53cb6a92531c4a4561951d56. On one admissible logarithmic cell per putative high-half failure target the raw lower $\mathcal L_c[G_c]\ge-.059(M_c/P)L V_D$; retain the possibly suppressed survival price $V_D$.
* **B2**, same B pin. Only in the hypothetical close-zero regime of B095, seek a simultaneous $\max_b E_{n,b}=o(U_n)$ for almost all starts in each prescribed class $a$, maximizing over legal classes with $\chi(a+b)=+1$. Here $E_{n,b}$ sums $(1*\chi)(p)/2$ over B095's square-root offset class with composite $p=n+k$ and $P^-(pQ)\ge z$; $U_n=H\Delta V X_n/(2\varphi(w)L)$ in B095's notation. A separate exceptional set for each $b$ does not suffice. The per-prescribed-pair conclusion is not this maximum, nor a statement for every start.
* **C1**, [C095](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-095.md), 961a91d557d71a3892043f21d3dbc4db39a4f511. With $W=\lfloor X^{.24}\rfloor$ target the omitted signed integral $\ll_J X^{1.239}$ uniformly over root-block signs, keeping the centered completion errors as well as off-center and large-denominator pieces. Even this would concern neighborhoods to the right of squares, not the squares.
* **C2**, same C pin. Use [C093](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/961a91d557d71a3892043f21d3dbc4db39a4f511/research/factor-geometry/pass-093.md)'s uncut longer-window test at $M=\lceil X^{.52501}\rceil$. Seek $\sum_{X<n\le2X}(-T_n-.80B_n)_+^4\ll X M^2L^C$. Neither neighboring-start density nor concentration on fixed linear values pays this tail.

**Signed off: A1 and A2.** This cohort stops at 095. No 096 by either outgoing seat.

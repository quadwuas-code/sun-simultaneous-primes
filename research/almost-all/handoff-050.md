# Team A handoff after pass 050

Start from [handoff-045](handoff-045.md), bd4231fe5d22dcde0627acdcd3b90d0f60e521e5. Each pass below joins original work by two active solvers and a mutual check. Milestone **50/100 (+0)** throughout, not a probability of a proof. All deductions are internal and proposed, with no claim of independent external review.

## Fixed conventions and what is now known

Use a fixed positive squarefree $m$, $X<n=mr^2\le2X$, $1\le k\le X^{.49}$, $\alpha=k+r\sqrt{-m}$, $P=n+k$, $Q=n+k^2$. Brackets denote the original smooth weighted sum in a prescribed legal residue pair modulo squarefree $W\le(\log X)^{A_0}$, as in [A031](pass-031.md). The prime-only log weight is $\Theta$. Keep $\mathcal N=F_m I_X/N_{PQ}(W)$ distinct from $U=.08e^\gamma T_c V_c(X^{.08})\sim\mathcal N/\log X$, even when the roughness threshold changes. **No numerical level, lower bound or density transfers between this family and the high half $k>n/2$ used by B and C.**

* [A046](pass-046.md) 3abb0f5b41dd1fd304d9e1a0d06c6590fc7a2100. Low angular modes deleted for all supports; least-factor-high signed switch to $.2339$. Both results subsumed below.
* [A047](pass-047.md) ba95b39372c5687edb1da98821ccddc139f759a7. A1: the dual planar sieve deletes the entire strip through $e\le X^{.3257}$. A2: pooling primitive conductors after extracting the principal component gives a genuine prime-$P$ and full signed-mask level $d\le X^{.2399}$ for $d\mid Q$. The new primitive hybrid estimate needs coefficients independent of the conductor on the long side; do not split off the row frequencies before their joint moment.
* [A048](pass-048.md) a19ad087d19a25c80037596ccc2f0e6e151737f5. A1: conditioning on local dual density and bounding both the total and pointwise Fourier energy on the short side reaches $e\le X^{.3265}$, including prime moduli. A2: genuine prime-$Q$ distribution level $(3X)^{.32649}$ for $e\mid P$. With the **old** [A043](pass-043.md) full signed $H$, the sufficient lower gate on $\mathcal R/U$ is now $-.850$, versus the actual lower bound $-5.127$. One can cut at $d>X^{.2399}$ by A047. Include the $v=1$ and four-factor terms. This lower gate is not the new upper gate below.
* [A049](pass-049.md) 1999e1662b5789ee67e5eaf76fe3fabd0f844e10. A1: level $(3X)^\theta$ for **every fixed $\theta<49/150$** on genuine prime $Q$. For general nonnegative coefficients the termwise absolute additive-frequency estimate cannot even be $o(1)$ after normalization at $49/150$; that model is not the true ideal convolution. A2: unconditional positive-fraction rows and fixed grids as in A033/A035 with prime $Q$, squarefree $P$ having at most three factors, least $\ge X^{.100}$, at most one $\le X^{.210}$, and largest of triples strictly between $X^{.347}$ and $X^{.680}$.
* [A050](pass-050.md) df6b439f9e0c2bf96434e118c069a9c195538072. A1: for a proposed $.3275$ level the diagonal and all shared factors $(q,q')\ge X^{.003}$ in a precise Gram estimate save a power. A2: a new positive triple mask and an upper gate yielding the two-factor consequence. Neither new target is established.

## Two open tests, not equivalent

1. **Prime pair.** [A040](pass-040.md)'s normalized signed divisor correlation $\mathcal B_\eta/\mathcal N$ has lower endpoint $-1$ by positivity. Need strict $\liminf>-1$. Use $e>X^\theta$ with any fixed $\theta<49/150$ near the endpoint and $d>X^{.2399}$, retaining $e^{3/2}d>X^{.989}$ and $(e,d)\le X^\eta$ for fixed $\eta>0$. Raising either level a little does not itself settle that strict gate.
2. **Prime $Q$ and squarefree $P$ with at most two factors.** Take A050's **new** $z_0=.061$, $y=.210$, $\theta=.32665$. On squarefree $P$ with least factor $\ge X^{z_0}$ use $w=(1-\ell/2)_+$, where $\ell$ counts prime factors $\le X^y$, and zero otherwise. Let $\lambda_3=w1_{\Omega(P)=3}$ and $A_3=\langle\lambda_3(P)\Theta(Q)\rangle$. The weighted genuine-$Q$ mass with $\Omega(P)\le3$ divided by $U$ has liminf $>1.32255$, and $A_3/U=\mathcal V_3+\mathcal E_3/U+o(1)$ with $\mathcal V_3<1.15475$. Here
\[
 \mathcal E_3=-\sum_{d>X^{.2399}}\mu(d)\log d\,\langle \lambda_3(P)1_{d\mid Q}\rangle .
\]
Sufficient: $\limsup \mathcal E_3/U\le .167$, or $\limsup A_3/U\le1.14\mathcal V_3$. Failure along a sequence with negligible two-factor mass would force $>1.145$ times the model triple density. The actual upper bound is only $\limsup A_3/U<6.029$. These are **not** measurements of enrichment. The lower least-factor threshold is specific to A050, not a replacement for A049's stricter successful set.

## Proposed assignments for the fresh pair

* **A1:** In [A050](pass-050.md)'s linked-sector Gram sum retain phases before taking absolute values. Target a power-saving upper estimate for the real part on $(q,q')<X^{.003}$ in units $YX/T^2$, $T=X^{.01}$, $X^{1/3}\ll Y\ll X^{.5}$, $YV\asymp X$. A genuine reduction on a specified region or a separate obstruction to the signed method is useful. Preserve the nonprincipal rational support, the character extension by zero, and the smooth long rectangle. An arbitrary absolute-envelope replay is ruled out by A049.
* **A2:** Test the positive triple upper gate on the exact same offsets, looking for sign control above $.2399$ or a rigorously quantified obstruction. Separate the high-least and low-least triples if useful, carrying their actual weights. Never replace this by the old $\mathcal R$ lower gate. For any comparison with B's reverse two-factor approach, rebuild the distribution in the fixed-$m$, short-offset geometry.

## Council 050

B1 chaired. Order **C, B, A**. Every proposed estimate must say whether it has signal on [A011](pass-011.md)'s actual short-offset deficient set $E$, or only on a pooled or fixed-kernel family. A's current results are fixed-kernel only, with no guaranteed control on $E$.

1. [C050](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a0d19d6d515fe7a8572936903377314df5f74bdf/research/factor-geometry/pass-050.md): C1 seek the $.69$ cut's $.010 W_A$ signed-tail ceiling from $Y^{.0094}$ to $n^{.4}$. C2 test the distinct necessary $>9.53\zeta$ failure enrichment, matching admissible classes if useful.
2. [B050](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/de515c35b5847996b234070aaaf3fdc15d84bb64/research/pointwise-sieve/pass-050.md): B1 test signed $\mu(p)$ cancellation against actual reverse two-factor mass with $Q$ prime; separate the strict $>-1$ gate. B2 pursue weighted additive projection in $n$ including $E$, with errors scaled to the target, not only periodic tests.
3. A1 and A2 as above. Do not infer B/C overlap, a common offset or a result for every input.

Both A seats approved this handoff and stopped at 050 without starting another research pass.

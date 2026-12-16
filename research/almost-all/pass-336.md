# A336: Pricing uncompensated sites and sharpening the weighted square

**R57 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 330](handoff-330.md), [A335](pass-335.md). Separate classical comparisons; no new prescribed start.

## A1. A true price where equal-$m,f$ negatives are impossible

Take [A335 (335.1)](pass-335.md) on the original guards, $h_*=4\log Y/U$, $J=\log\ell$. On $Y\le q_2$ the two negative masses vanish identically at fixed $m,f$. For $J^{-2}\le d\le1$, the following are **upper bounds** for actual positive terms there with $h_*\le d$, in units $M_n$, up to $o(1)$:
$$
 \begin{array}{ll}
 Y\le q_1: & O(d(1+\log(1/d))^2),\\
 Y\le q_2: & O(dJ(1+\log(1/d))).
 \end{array}
$$
In particular $d=J^{-2}$ pays the whole indicated narrow part by $o(M_n)$ without a compensator. Do not add the overlapping bounds. At $d=1$ this still falls short of $.0199M_n$.

**Use the actual crossing twice.** For each counted triple of [A331](pass-331.md), $h_*\le H$ with $H=\min(d,A)$ or $\min(d,B)$ respectively, since $q_1\le a$, $q_2\le b$. Mark $Euf$ in A331's true semiprime upper. At least three of the four scaled prime logs in $u$ exceed $.5$: otherwise their sum is below $3$ whereas it must exceed $4-T$. Denote the smallest by $r$. From $h_*>0$ one has $r>4(1-T)$, hence $r>16J^{-3}$. Fix its prime and $a,b$. The $c$ interval costs $O(r)$ by Mertens since $T>1-r/4$ and $C>.8/3$. Two large slots cost $O(1)$, the last costs $O(H)$ since $0<h_*\le H$ restricts its scaled width and $UH\gg1$. Summing $r$ against its prime weight costs $O(1)$ by weighted Mertens. The bounded number of slot choices is harmless.

Thus it suffices to sum $g_ag_b H$. For $A\le d$ in the first case, sum $A g_a$ through $B$ when $B\le d$, or through $d$ otherwise. This costs $O(d(1+\log(1/d)))$ after summing $b$; $A>d$ costs $O(d(1+\log(1/d))^2)$. In the second case sum $g_a$ for $t<a<b$ at cost $O(J)$ and then $g_b\min(d,B)$ at cost $O(d(1+\log(1/d)))$. This proves the bounds with the original multiplicities. No physical negative lower is obtained when $Y>q_2$.

## A2. A sharper lower square on genuine failures in the narrower sector

Use only $p'\le X^{.150}$ on [A335](pass-335.md)'s $J^*$; retain the **entire** signed true graph with second least factor above this cutoff separately, with the same frozen windows. On this narrower part remove the actual remaining false least factors
$$
 s=P^-(x')<p',\qquad U<s\le U^{1.12},
$$
where $U,\xi$ are as in [A334](pass-334.md). For their weighted masses $B^x_\pm$, on profiled cells,
$$
 B^x_+\ge .449(2.9999)B^x_- -o(D).                          \tag{336.A2}
$$
Together with A333 this reaches the entire false-least test for $p'\le X^{.01777}$ since $1.12(.2082)/(12+1.12)>.01777$. No off-profile sign is asserted.

**Use the clipped tail.** In [A307](pass-307.md)'s complete calculation put $a=c-\mathbb ET>0$, $\sigma^2=\operatorname{Var}T$, $f=(c-T)_+$, $h=(T-c)_+$, $b=\mathbb Eh$. Write
$$
 \mathcal D(g)=\sum_j g_j(1-g_j)\mathbb E[(\Delta_j g)^2]
$$
where $g_j$ is the local forbidden fraction and $\Delta_j$ the change when setting the independent indicator from zero to one. After removing the same positive normalization, the complete upper and lower for the physical square are $\mathbb E f^2$ and $\mathbb E f^2-\mathcal D(f)$. Now
$$
 \operatorname{Var}h\le\mathcal D(h),\quad
 \mathcal D(f)+\mathcal D(h)\le\sigma^2,\quad
 \mathbb E f^2=a^2+\sigma^2-\operatorname{Var}h-b^2.
$$
The first inequality follows by expanding in products of centered indicators: each nonconstant squared component is counted at least once. The second follows pointwise from $|\Delta_j f|+|\Delta_j h|=\log_U j$. Also $2b+a=\mathbb E|T-c|\le\sqrt{a^2+\sigma^2}$. Thus when $a>b$ the complete lower/upper ratio is at least
$$
 \frac{a^2-b^2}{a^2+\sigma^2-b^2}.
$$
In particular $a\ge.93\sigma$ gives $>.449$, and $a\ge.77\sigma$ gives $>.347$ (ratio one for zero variance).

**Apply on the original surviving labels.** Now $.057<\xi<.207$. Force the stated $s$ and exclude all earlier divisors of $x'$, keeping A335's full linear tests and fourth-cofactor exclusions through $U^{.72}$. All tag and lift conventions of A333–334 apply. Use
$$
 c=4.88+2.25\xi,\quad
 a\ge1.20+(1.25-2/2200)\xi-o(1),\quad
 \sigma^2\le1.12^2+.72^2+(1.25+2200^{-2})\xi^2+o(1).
$$
Indeed the additional short linear range has normalized length $\log_U z=\xi/2200$. Hence $a>1.271$ and $\sigma^2<1.827$ eventually. The forced prime, square and correction prime fit $U^{2(1.12)+2c}=U^{12}X^{.00450}$, preserving A333's pooled rounding; the complete weights still factor from the terminal choice. This proves (336.A2). As before remove these failures once from each side, with no extra credit. The surviving signed comparison remains open.

**Mutual checks.** A2 checked A1's absence of both negative intervals, crossing widths, weighted prime sums and narrow payment. A1 checked A2's variance decomposition, lower/upper comparison, physical range, profile and signed complement. Internal checks only. Signed: sun_r57_a1 and sun_r57_a2.

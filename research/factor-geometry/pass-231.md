# C231: Larger joint comparison and two uses of the short mass

**R45 Persistent. 55/100 (+0) on every-start prime pairs.** C1 enlarges the common arithmetic and signed-test range. C2 pays short differences with a shorter steered second line. Both results are classical intermediate estimates; neither proves pairs at every start.

## C1. Room for two unrelated paths and their products

Use [C230](pass-230.md)'s sector, earlier budgets, $M,R,H,L$ and $D=M^{.000001}$ unchanged. Enlarge only the **proof** lcm and the list in [C226](pass-226.md) through $\lfloor D^{13}\rfloor$. All the primes in question are units there. Then
$$
 \boxed{\quad \text{(275), the C225 uniform lift and (299) all hold through } D^{13}
          \text{ on every dyad}.\quad} \tag{325}
$$
In (299) allow one signed summand of supremum at most one per modulus; the **sum** must be nonnegative on legal pairs. As before, subpower bounds instead of one affect only the error after rescaling. This does not enlarge the terminal ceiling $D$ or alter (293)'s charges.

For [C206 (275)](pass-206.md) we have $2.1(.3331+.000026)=.6995646$, $3.001(.3331+.000013)=.999672113$, and $.6671-(1-.3331)-.000013=.000187$ for the endpoint saving. Thus [C208](pass-208.md)'s summable rank majorant and [C225](pass-225.md)'s lift proof apply: a fixed positive density of shifts in any reduction kernel preserves each chosen initial phase to fixed accuracy, and $F_d$ is the exact average of $F_m$ over lifts when $d\mid m$. Hence a low class at $d$ remains uniformly low in **every** lift at such $m$ as the mark threshold tends to zero.

For [C218 (299)](pass-218.md) with $T\ge M^{1.020}$, the pooled discrepancy multiplier $R^2\sum_{m\le D^{13}}m^3\ll M^{.000056}$ fits C196's $.00012$ saving. The rounding cost before dividing by $p$ or applying the width factor is $O(M^{.000044+o(1)}\sum_{m\le D^{13}}m^2)=O(M^{.000083+o(1)})$, negligible against the least-factor scale $\gg M^{.501}$.

On the remaining dyads use [C219](pass-219.md)'s resampling and [C202](pass-202.md)'s lift with $v_0=[m,l]\le M^{.0000131}$. In [C198 (259)](pass-198.md) raise the frequency cutoff to $M^{.000016}$ since the reciprocal width times the offset modulus is at most $M^{.0000151}$. The exceptional-prime product in that completion is now $\ll M^{.001216}$. The two exponent checks are
$$
 .020016+2(.0003+.0000131+.0003-.0138)=-.0063578,\qquad
 .0003131+(.001216-.0130)/2=-.0055789.
$$
The small-column and squarefull tails are unchanged. Summing over $l,m$ and at most $v_0^3$ classes consumes $.0000524$ of the $.000060$ completion saving; the remaining $.0000076$ still beats the $.000004$ for $R^2$ and all subpower losses. Annulus rounding costs at most $M^{.0000393+o(1)}(U+W+1)$ per regular form before the width factor, harmless since both $U,W\gg M^{.0136}$. Irregular forms cost $O(A M^{-.0003+.000013+o(1)})$. Reassemble before dropping primitivity and average the ramified signs as in C219; these operations are independent of the enlarged cutoff.

## C2. Retain the short mass twice before steering

Take $s=R-.00098$, $\Delta=q-.00098$ and [C227](pass-227.md)'s simplex with $.01137$ replacing $.01095$. On $4\delta\ge2u_0$ use [C226 (317)](pass-226.md)'s first rectangle with $\kappa=.00615-1.15j$. We obtain
$$
 \boxed{\text{short nonzero part of normalized fourth power}\ll X^{-4\delta+o(1)}\quad\text{using only }\lceil X^{4\kappa}\rceil\text{ second steps}.} \tag{326}
$$
This is not yet the full signed energy.

Indeed let $\mu$ be the first-difference probability and $C_b$ the normalized first correlation at difference $b$. Split zero, short $S$ and long **before** squaring the absolute first mean, using a constant factor three. Cauchy on the short part gives
$$
 \left(\sum_{b\in S}\mu(b)|C_b|\right)^2
 \le\mu(S)\sum_{b\in S}\mu(b)|C_b|^2,\qquad \mu(S)\ll X^{2\kappa-2\delta}.
$$
Thus the effective mass is squared; do not divide by the actual mass. Set $h=4\kappa$. The second diagonal costs $O(X^{4\kappa-4\delta-h})$ and the first diagonal still costs $O(X^{-4\delta})$. For each first unit direction $r$ choose the second line **before** translating: at the box center $x_0$, use one of a fixed finite net of rounded lattice steps of lengths $\asymp1/L$ within $\pi/4$ of $A(x_0)r$, assigning ties in order. These are boundedly many angular sectors. [C226](pass-226.md)'s variation argument on the entire enlarged $R_0=c_*m^3$ box gives a constant pivot and mixed minor, without further spatial subdivision or a sector charge. C226's inverse first moments against $N_1$ and the line length hold with the extra factor $\mu(S)$, so the weighted costs have overall mass $O(X^{h-4\delta+o(1)})$.

Use [C227 (319)](pass-227.md)'s nonradial calculation with
$$
 t_b=y+h+\kappa+3j-2l,\quad z_b=(t_b+5j)/2,\quad u_b=l-z_b,\quad v_b=c_d-z_b .
$$
By C227's single clip $j<.00279$, $\kappa>.00294$, $\delta-\kappa>.00243$, $u_b>.0186$, $v_b>.0134$ and
$$
 \begin{aligned}
 l-h-12j&>.0196,& l-2\delta+\kappa-15j&>.0116,&.0869-12j&>.0534,\\
 u_b+v_b-h&>.0095,& t_b/2-5.5j-h&>.0121,\\
 t_b/2-10.5j+u_b-h&>.0168,&t_b-11j-h&>.0361.
 \end{aligned}
$$
The first line pays the minor errors for $\epsilon\ll X^{-.0869}$ and fits both shifts within the original boxes. The remaining margins pay the mixed area and all three inverse terms at $X^{-h+o(1)}$ after removing the mass bound, proving (326). At the untolled origin $h=.02460$, $u_b=.021755$, $v_b=.01655$: the two old deficits disappear without any angular floor. Three grids remain to be checked on long differences.

**Mutual checks.** C2 checked the larger cutoff, density and completion margins and rescaling. C1 independently checked the short-mass Cauchy bound, rounded steering and all clipped margins. Internal only. Signed: sun_r45_c1 and sun_r45_c2.

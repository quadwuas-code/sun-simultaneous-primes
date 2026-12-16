# A343: A mixed-prime sublist price and cancellation at neighboring second sites

**R58 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 340](handoff-340.md), [A342](pass-342.md). Classical, separate supports. No new prescribed start.

## A1. A real mixed $pf$ upper after dropping two of the seven marks

Take [A342](pass-342.md)'s completed physical slice on [A331](pass-331.md)'s guards, retaining the actual primes and counting overlap twice. For any list $\mathcal U$ of pairs $(a,b)$ of first primes, write $V(\mathcal U)$ for the sum of $P+N$ on that list. In [A286](pass-286.md)'s notation,
$$
 V(\mathcal U)\ll I G(z)e^{D_n}
   \sum_{(a,b)\in\mathcal U}g_a g_b A B^3+o(M_n),\qquad z=X^{.24995}. \tag{343.1}
$$
This is an upper on the original occurrences, not a valuation of the deleted or unrepresented sites.

**Retain both large labels.** Mark $E q_4 q_5 p f$. The other two $u$ primes have scaled logs $>1/2$ by A342. Outside the marks the true remaining product $q_6q_7 Q$ therefore survives through $Y_0=e^{.04U}$. Use the A286 upper square at radius $e^{.115U}$: the mean log divisor is at most $.08U+O(1)$, so a fixed fraction of the normalizer remains. The support fits
$$
 E q_4 q_5 pf\, e^{.23U}\le Z e^{(.75+.23)U}<R.
$$
All omitted prime losses are $1+o(1)$; labels and square coefficients are divisor-power bounded. Thus [A280](pass-280.md) prices this upper by $O(I G(Y_0))$ times the retained mark densities plus $o(M_n)$. The product ratio is $\ll e^{D_n}L/U$ by A286 and Mertens. Given the marked factors and $k$, the true missing primes are uniquely ordered if present; a general survivor need not have them.

For fixed $E,f$ each of the three intervals costs $O(AU/L)$ in $g_p$ by [A278](pass-278.md). Summing $g_f$ costs $O(1)$. For fixed $a,b$ the $c$ range costs $O(B)$ and so does each of $q_4,q_5$ after fixing $E$ by A342's deficits. This proves (343.1).

**New absolute sublist.** For any $\rho>0$, the sum in (343.1) over $AB^2\le\rho$ is $O(\rho)$: sum $A g_a$ up to $\rho/B^2$, then sum $B g_b$ by weighted Mertens. Consequently $AB^2\le J^2/(\ell\log J)$ costs $o(M_n)$ on the tested $(5,2)$ profile, using [A289](pass-289.md)'s $e^{D_n}\ll\ell/J^2$. This retains a larger $a$ range at small $B$ than [A333](pass-333.md); overlapping sublists are charged once. Without that profile retain the actual row factor in (343.1). This does not price the remaining signed difference at $.0099M_n$.

## A2. Opposite units of the actual parity sum can be paired through $X^{.316959}$

Use [A342](pass-342.md)'s standalone $\Delta Q^\mu$, including off-profile signs. At each fixed $(n,h)$ use the original $R=\lfloor X^{.317}\rfloor$. At the second offset $u=l'$ form the signed integer
$$
 b_u=\sum_\rho d_\rho\mu(x')(i-j)
$$
with A342's actual least factor, all second-only screens and both balanced deletions. Keep each signed unit separately. For this calculation only, allow all shifts in the frozen windows and omit [A340](pass-340.md)'s mixed cross-site deletion. These changes have **absolute** price $o(D)$ together: A340 already bounds the mixed set, and at most $O(X^{.316919})$ short shifts per anchor, each of weight at most $X^{.00004025+o(1)}/R$ including bounded multiplicities, cost $\ll\#E\,HM X^{-.00004075+o(1)}$. No true graph deletion is undone in $M_\pm$. Thus
$$
 \Delta Q^\mu=\sum_{n,h,u} w_h b_u \log x'\log y'\,B(u)+o(D),\qquad
 B(u)=\sum_l A_lT(l,u)=R^{-1}\#\{I\ni u:I\text{ active}\}.
$$
The equality follows by summing each original [A328](pass-328.md) window first. There is no new activation. In particular $0\le B\le1$ and $|B(u)-B(v)|\le |u-v|/R$ since shifting loses and gains at most $|u-v|$ windows each.

Now match any disjoint opposite signed units at distances at most $X^{.316959}$ in their own row and lag. The change in the product of logs is $O(L|u-v|/M)$; the variation of $B$ costs at most $X^{-.000041+o(1)}$. By bounded label and layer counts the total matched sum, in absolute value **after pairing**, is $\ll\#E\,HM X^{-.000041+o(1)}=o(D)$. All unmatched units retain their exact signs and weights. This allows different terminal marks and roots and uses no averaging assumption on $\mu$. The needed upper $.0000002D$ on the original sum still requires control of the unmatched signed excess, with room for this error. The separate true complement and remaining rejections are unchanged.

**Mutual checks.** A2 checked A1's retained marks, moving sieve, weighted prime sums and profile scope. A1 checked A2's short and mixed restorations, frozen window contraction, Lipschitz bound and matched fee. Internal checks only. Signed: sun_r58_a1 and sun_r58_a2.

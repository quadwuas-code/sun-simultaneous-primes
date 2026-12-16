# A232: Shifted wave interactions and the exact equal-prime removal

## A1. Uniform against an arbitrarily shifted leading frequency

Keep [A231 (1)](pass-231.md)'s classical conditional setup, including the $9/16$ coefficient. Let $P,Q$ denote the short and long sums of the **leading** entries, $P_1,Q_1$ their respective triangle majorants $\sum_{\rm lead}e^{-u(d-D)}$ at $u=.32,.65$. Use joint RMS norms over the actual strip and any scale probability law, allowing a further scale multiplier of modulus at most one. The absolute value of the joint mean of all terms in the normalized product involving an omitted entry is at most
$$
 \boxed{\displaystyle
 p_0\|Q\|_2+q_0\|P\|_2+a Q_1+b P_1+c,}                       \tag{1}
$$
where $p_0=.03191,\ q_0=.0005672,\ a=.00138,\ b=.000000016,\ c=.00001889$. This does not require the best entry to be the match.

Indeed by [A227](pass-227.md) the omitted near entries through $10^4$ have absolute short and long sums at most $p_0,q_0$. Apply Cauchy only to these against the leading slots. Against a fixed long entry of frequency $t$, the far short entries cost at most $a$ times its long majorant, and in reversed slots at most $b$ times its short majorant. To see this, sort the midpoints of A231's bins by distance to $t$. Positions $2m,2m+1$ (zero-based) have distance at least $800m$. Allow the half-bin $400$, so the antiderivative multiplier is at most one for $m=0,1$ and $5/(3m)$ thereafter. By rearranging against A231's decreasing bin bounds, one copy per wing, the total multiplier at power $p=.363,.728$ respectively is bounded by
$$
 4+\frac{10}{3}\left(\sum_{m=2}^{13}\frac1m+\frac1p\right)
 <20.45,\ 15.85
$$
respectively, using $r_m^{-p}\le(13/m)^p$ in the tail. Multiply by $A,B$ respectively. This is uniform even at exact frequency coincidence. The same bounds against omitted near entries, plus A231's far-far estimate, give $p_0q_0+a q_0+b p_0+2\cdot10^{-9}<c$.

In particular the triangle version of (1) is below [A227](pass-227.md)'s old $p Q_1+q P_1+pq$ with $p=.03395,q=.00057$, since $p_0+a<p,\ q_0+b<q,\ c<pq$. The two leading RMS terms in (1) still need separate treatment for the endpoint tests. Neither original $.0005$ floor changes.

## A2. Remove all equal primes from the nonzero detector square

Use [A231](pass-231.md)'s shifted rows and scales. [A212](pass-212.md)'s absolute equal-prime error $ETW/K=X^{-.00574+o(1)}$ after multiplying by $M$ is too large to yield the desired squared saving $X^{-.00946}$. Instead, decompose the **energy itself** before forming the adjoint. Color [A210](pass-210.md)'s support intervals with a bounded number of colors so intervals in each color are disjoint: process left endpoints in order and reuse a color only after its previous interval has ended. Bounded overlap suffices. Number the disjoint bands on each window, padding by empties to $L$. Write $\mathcal P_{as}$ for [A228 (2)](pass-228.md)'s energy on color $a$ and band index $s$. Then
$$
 \boxed{\displaystyle
 \mathcal P=\sum_{a,s}\mathcal P_{as},\qquad
 (M\mathcal Q_G^{\rm Pois})_{p=p',\,j\ne0;\,a,s}\ll_A X^{-A}
 \quad\text{for every fixed } A>0.}                                    \tag{2}
$$
The latter is the equal-prime portion of the nonconstant detector modes in [A216](pass-216.md)'s linearized Poisson expression, for one such adjoint at a time. The linearization error itself is priced separately as there and in A231.

Indeed for $p=p'$ the two arguments in [A212 (2)](pass-212.md) equal $r=y/(pV)$. Overlap forces $i=i'$, so both bends and both base modulations cancel. Keep the demodulated polynomials in the amplitudes as in [A215](pass-215.md), with derivative cost $H$ per order, using $e(l(Vr-\sigma)/W_i)$ as in A216. The exact lattice shift and bounded prime marks give only constant factors. The phase derivative is
$$
                  -jx/(pVr^2)+V(k-k').
$$
Its modulus is $\asymp F$ if $k=k'$, and $\gg V$ otherwise since $F\le X^{.375+o(1)}=o(V)$. Either exceeds $W$ by a power, and higher derivatives are $O_m(F)$. Repeated integration by parts on the original smooth supports, before any ratio expansion, proves (2) even after summing polynomially many indices. The zero detector is not removed; A231 bounds it with $L$ replaced by one for each test.

No cross-color or cross-band term is required: each energy is a sum of squares, not the square of a sum over the decomposition. Thus it suffices to prove $\mathcal P_{as}\ll X^{-.00473}$ uniformly and sum at cost $O(L)$. Distinct primes remain to be paid. This argument is classical.

**Mutual checks.** A2 checked the near and far budgets, rearranged antiderivative multipliers, product and triangle charges. A1 checked the interval coloring, one-band adjoints, shifted polynomials, phase derivatives and detector separation. Internal only. Signed: sun_r45_a1 and sun_r45_a2.

**Milestone 50/100 (+0).** A1 controls conditional mixed far terms against arbitrarily located leading waves. A2 removes the equal-prime cost for nonzero harmonics classically. Neither proves pairs at every start.

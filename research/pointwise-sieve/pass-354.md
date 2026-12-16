# B354: A local signed Gram saving and the high-arity strip price

**R59 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 350](handoff-350.md). Separate classical comparisons; no cross-credit.

## B1. A signed local saving on the actual adjacent Gram

On [B352 (330)](pass-352.md)'s only potentially excessive shapes $\Delta-\delta<.00007$ use one refinement of the moving divisor choice **before** [B353 (332)](pass-353.md). The true gap of $S$ is at most $.00004$ in exponent: the continued-index proof of [B344](pass-344.md) gives $p_j\le X^{.648-\delta-\rho}\prod_{p\mid S,p<p_j}p$ from $Y=X^{\theta-\delta}/P$, and $.648-\delta-\rho<.00003$. Tiny primes fit the stated gap. Choose deterministically
\[
 b\mid S,\quad .000095\le\beta=\log_X b\le.000135,\qquad
 m\mid S/b,\quad .007\le u\le.007175 .
\]
The first follows by crossing the lower endpoint; the gap after removing $b$ is at most $.000175$, proving the second. Now $S/m$ still contains $b$, has gap exponent at most $.00004+u$, and the old overlap $3y-\rho-2u$ stays $\ge.00559$ (lose at most $.00027$). The distinguished-prime test and $.37590$ floor hold unchanged. Thus the same (332) proof holds afresh with these choices, not by transferring signed estimates between groupings. Fix $b$ as a divisor of $q/m$ at subpower cost per outer choice.

On every remaining block let $F_a$ denote the **same** trace in (185) with $A_a=v^2c$ and $a_a$ its signed coefficient. In the Council's units $N_T=VC_0/T$,
$b_*=\gamma+1.5\rho-1+\min(0,z-z_*)-\tau-2\lambda$, one strict part satisfies
\[
 \left|\sum_{A_a\ne A_{a'}} a_a\overline{a_{a'}}
     \sum_{\substack{0<|w|\le4Z_d\\ b\mid w}}
               F_a(w)\overline{F_{a'}(w)}\right|
 \ll Z_dN_T^2 X^{-2(b_*+.00002)-.0000025+o(1)}.                    \tag{334}
\]
Here $w=j'k'$; the original frequency multiplicity and joint exclusions stay **outside** the Gram in the Cauchy step. Divisibility of the product by $p\mid b$ does not require divisibility of both indices.

**Why more than a thin count.** At $w=bw'$ every $p\mid b$ contributes the actual signed trace $p^{-1/2}S(1,0;p)=-p^{-1/2}$ by complete additive cancellation. Thus the two traces contribute $1/b$ together. Elsewhere $b$ changes the slopes by a common unit, so all distinct-map and shift tests persist. Use $f/(f,b)$ and $Q_1/(Q_1,b)$ as reduced factors **in the correlation bound**, keeping the physical normalization; their $H_i$ does not increase and the latter exponent is still at least $.375765$. The shortened range $Z_d/b$ loses at most $\sqrt b$ inside the translated correlation before the final Cauchy square root. Including its length and the exact local factor, the mixed Gram saves $b^{-3/2}$. The gcd count remains valid on the smaller modulus. The full-period term loses at most $b^{1/4}$ inside, against the same $b^{-2}$.

Indeed (332) failing the threshold forces $\tau<.00007$ and $\lambda<.000056$, so $\sigma_c=\tau$ and the first and second counts cost $N_T^2$ up to subpowers. After extracting $Z_dN_T^2$, the prior mixed Gram exponent is at most $(\log_XH_i-z+3\lambda)/2$ by B353. Adding $2(b_*+.00002)$ yields at most $.00014$, whereas $1.5\beta\ge.0001425$. This proves (334); complete periods have the larger margin of B353. The diagonal stays paid once. The comparison is on actual retained masks, not a lower bound on the occupied frequencies. The complementary $b\nmid w$ Gram and the larger products are **not** estimated here.

## B2. Price the actual high-arity strip with both factorial incidences

On [B351](pass-351.md)'s original strip let $F=1_{\{\omega(g)\ge3\}}K_g$. Restore [B323 (273)](pass-323.md) and [B324 (275)](pass-324.md) directly in the **upper integral** of [B353 (333)](pass-353.md), extending the same $K$ formula to the entire simplex. They give
\[
 \mathfrak H(F)\le .067+\sqrt{.2275\cdot2.90}\frac{35}3
                      4^{-3/35}-.25<8.24 .
\]
Indeed the first two terms cover arities at least two, including the entire arity-two integral: $K=y_1y_2$ there, so its unordered simplex integral is $1/4$. Subtract it **before** transferring the upper, not from a physical absolute count. One can check $\sqrt{.2275\cdot2.90}<.8123$ and $4^{-3/35}<.888$ by powers. On each retained arity $K$ is continuous in its logs by the finite positive-part formula, with bounded size at fixed $\epsilon$.

Apply (333) with $\psi_1(t)=.312/j!+6.097\cdot10^{-7}$ for $j<t\le j+1$ and $\psi_2=.312/12!$. At $10^{24}$ the sum of the six terms $(.312/j!)\log((j+1)/j)$, each using [B294](pass-294.md)'s positive log upper with upward tail and rounded up once more, has numerator $76075735846334586740$. Hence (329) gives
\[
 \begin{aligned}
 \limsup |U_6|
 &\le .0002(8.24)
 \left[3.321(.000076076+6.097\cdot10^{-7}(.693148))
        +6.949\frac{.312}{2(12!)}(.693148)^2\right]\\
 &<.000000419 .                                                   \tag{335}
 \end{aligned}
\]
The first term counts **each** eligible middle prime, the last counts unordered pairs, and the upper uses $\delta_X\le.0002$. No assumption is made on the signs or occupancy of the physical sites. The bound is for the retained unrounded coefficient, after the original fixed screen and with $X$ large depending on it. The separate low arities, other terminal profiles and signed ledger are not priced by (335).

**Mutual checks.** B2 checked B1’s common divisor construction, joint exclusions, reduced correlation and squared margin. B1 checked B2’s high-arity integral subtraction, six logarithm integers and both unordered prices. Internal checks only. Signed: sun_r59_b1 and sun_r59_b2.

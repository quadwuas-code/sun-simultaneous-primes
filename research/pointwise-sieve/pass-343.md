# B343: Rebuilding the primitive sum and matching a single incoming debit

**R58 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 340](handoff-340.md). Separate classical comparisons; no cross-credit.

## B1. Rebuild the primitive coefficients before returning to the two slots

Use [B342 (310)](pass-342.md), with no progression test. In each **actual** extension $q'=d_0e$ the tiny part has exponent at most $.00004$ and $\delta\ge0$, hence $q'\le X^{.64804}$ and $d_0e^2\le X^{.85008}$ since $2\theta-v\le.850$. Neither nesting inside the previous Rosser array nor agreement of its signs is required.

**Delete before grouping.** At fixed $\epsilon'$ apply [B269](pass-269.md) on every $p\mid q'$ with $p\ge X^{\epsilon'}$, with $\sigma=\epsilon'/10000$, $K=\lceil1/\epsilon'\rceil$, $\kappa=.001/K^2$. Reject extensions containing divisors $p$ of $2n(n+1)$, pairs with $(p-1,p'-1)>X^\kappa$, and any failure of order $>p^{.499}$ for the two actual roots raised to nonzero exponent pairs in the $X^\sigma$ box. Rootless terms already vanish. The true progression and model together cost at most $L^{O(1)}\tau(q')^{O(1)}/q'$ per extension since $Dq'\ll H_C$ by a power. The first two harmonic costs are $\ll LX^{-\epsilon'}+L^2X^{-\kappa}$. For $p\asymp Y$, B269's nonzero norm at $n\pm i\sqrt n$ has log size $O(lX^\sigma L)$ at order $l$; summing through $(2Y)^{.499}$ and over the box gives $O(LX^{3\sigma}Y^{.998})$ failed primes. Remaining Euler factors cost logarithms. This preliminary loss is $o(V_D)$, **not** assigned the final power saving.

Only now put $\widetilde c_{q'}=\widehat c_{q'}1_{\rm retained}$ and $\widehat B_g=\sum_{(b,g)=1}\widetilde c_{gb}f_b$. With [B266](pass-266.md)'s $H_g,T$ the correlation in (310) is
\[
 \sum_{\substack{t\mid D,\ g\ {\rm odd\ squarefree}\\r=tg>\sqrt X/L^{K_2}}}
 \frac{\widehat B_g}{\varphi(g)}
 \sum_{\chi\bmod r}^{*}\overline{\chi_t(a)}H_g(\chi_g)T(\chi)+o(V_D).
                                                                    \tag{312}
\]
Indeed actual primes exceed $Dq'$, complementary roots contribute $\varphi(b)f_b$ and only the dyadic denominator cancels. Since $f_b\le\tau(b)/\varphi(b)$ the grouped numerator is divisor-log bounded. For the small conductors invert over $j\mid r$: $\varphi(j)\sum_{j\mid r,\ r\le\sqrt X/L^{K_2}}\tau(r)^A/\varphi(r)\ll\tau(j)^{O_A(1)}L^{O_A(1)}$. Thus [B332](pass-332.md)'s divisor-weighted full-length Bombieri–Vinogradov reduction with sufficiently large $K_2$ pays these and the principal discrepancy, including taper.

**Sparse labels only.** In $r\asymp R_*$ split $g=g_0g_1$ at $X^{\epsilon'}$, and $g=g_dg_e$ at $z_h$ (rough first), $g_e\asymp G$. [B267](pass-267.md)'s counts per order divisor are $R_* X^{.00004+o(1)}$ on $g_1$, $R_*G X^{o(1)}$ on $g_d$. Their cuts at $X^{.9995}/R_*$ and $X^{.9999}/(R_*G)$ cost at most $X^{.9999+o(1)}$ labels. On surviving labels the marked order exceeds $X^{.1498}(d_0/g_d)(e/g_e)^2$ because $R_*G\le t g_dg_e^2$ and $t$ is polylogarithmic. B269's translated grid has modulus at least $g_1^{.499}X^{-.0005}$ by the pairwise gcd bound. Over all its tests the exponents are at most $2\sigma+\max(.99608,.997228)$ before subpowers, using $g_1\ge R_*X^{-.00004-o(1)}$. Thus (169) pays $X^{-.00005+o(1)}$ for removal or restoration on each divisor-bounded product box. The deleted **extensions** never return.

**Physical reconstruction.** On (312) the proper-power $\ell^2$ cost $X^{1/4+o(1)}$ gives $X^{-.10196+o(1)}$ after the large sieve. Use [B270](pass-270.md)'s literal $\Lambda=\sum_{j=1}^3(-1)^{j-1}\binom3j m_*^{*j}*\mathbf1^{*(j-1)}*\log$ on $P_{\rm lin}\le4X$, $m_*=\mu1_{[1,(4X)^{1/3}]}$. Restoring the sparse labels as needed, any free scale $\ge X^{.6485}$ costs $X^{.3515+.64804-1+o(1)}$: unit inversion cancels its integral and $\widehat B_g/\varphi(g)$ absorbs the $r^{1+o(1)}$ error per complementary product. On the remaining union with two free slots and $c\le X^{.0615}$ their sizes $\gg X^{.290}$ make this pair unique. With $\nu=\mu*\mu$, the two orders supply $-3\nu(c)\log b$ and $2\nu(c)\log b+(\nu*\Lambda)(c)$. Symmetry and $-2(\nu*\Lambda)(c)=\nu(c)\log c$ give exactly $-\nu(c)\log(abc)/2$. Extend to positive $a,b$, partition smoothly and take out long slots as above.

Use [B333](pass-333.md)'s actual $G_c$ and unit exclusions at every root. The zero density $\varphi(r)^2/(r^2\varphi(h))$ cancels against $\mu(r/h)\varphi(h)$ **over all $h\mid r$ before any cut**. Axes cost $X^{.0615+.6485-1+o(1)}$. For $h=h_2\ell q$ with odd joint frequency gcd $\ell$, keep all corners, faces and the scaled mixed derivative at $X^{o(1)}\min((J_1J_2)^{-1},AB/H^2)$ by rapid decay of the differentiated transforms, $h\asymp H$. Thus for $Z=J_1J_2/\ell^2$, $(\rho,\gamma,z)=\log_X(q,C_0,Z)$ the native exponent is $\gamma+1.5\rho-1+\min(0,z-(2\rho+\gamma-1))$ just as in (292), now with $\widehat B_g/\varphi(g)$. The moving-conductor price is still required.

## B2. Match the whole incoming interval against one true pair debit

Keep [B341 (309)](pass-341.md), [B342 (311)](pass-342.md) and the same predicates. Go back before [B309](pass-309.md)'s negative terms were dropped. By [B337](pass-337.md) its actual sector is
$\mathcal B=M_{\mathcal B}-\sum_{p,s}(U(\log_Xp)-S)I_{ps}+o(1)$
with the original positive model $M_{\mathcal B}$ taken once. Outside the distinct receiving pairs $\mathcal P$ of $\mathcal T_{\rm all}$ the negative terms may still be discarded. On each pair put
\[
 t=.504-x_2,\qquad r=\min(.036,.605-y),\qquad \ell=\log(1+r/t).
\]
Here $.1535\le t<.2185$ and $0<r<.2185-t$ by the strict depth failure. The incoming $x_1$ run exactly through primes with $x_1=t+z$, $0<z\le r$: this enforces both upper sums, and $x_1<.2185<.2855<x_2$ ensures order and distinctness.

For $s_0=.00000404$, $l=.00005627$, $K(z)=.00005766+.0001105z$, we get
\[
 \begin{split}
 \mathcal B+E(\mathcal T_{\rm all})&\le M_{\mathcal B}
                  +\sum_{\mathcal P} V(t,r) I_{p_2s}+o(1),\\
 V(t,r)&=s_0(1+\ell)-\int_r^{.036}\frac{K(z)}{t+z}\,dz
       -\ell\left(\int_0^{.036}\frac{K(z)}{t+z}\,dz+l\lambda(t)\right).
 \end{split}                                                     \tag{313}
\]
Indeed discard only the signed nonpositive genuine triple term in (309). In (311) the [B306](pass-306.md) law replaces the inner sum by integration against $dz/(t+z)$, uniformly by fixed mesh bracketing of endpoints and continuity on these compact bands. The error sums by bounded real pair mass. Subtract the original debit $U(x_2)-S$ at that **same** pair. Since $U(x_2)=\int_0^{.036} C(.504+z)\,dz/(t+z)$, its prefix cancels the integrated double increment exactly. What remains before bounding is
\[
 S(1+\ell)-\int_r^{.036}\frac{C(.504+z)}{t+z}\,dz
 -\ell U(x_2)-\int_0^r\frac{U(t+z)}{t+z}\,dz .
\]
Use [B308](pass-308.md)'s $S\le s_0+o(1)$, [B335](pass-335.md)'s $C(.504+z)>K(z)$ and [B333](pass-333.md)'s $U(t+z)\ge l\lambda(t+z)\ge l\lambda(t)$. This proves (313) as an aggregate with the defect cost already included. No old $\xi J_+$ is available in this comparison.

Finally $V$ increases with $r$ on $[0,.036]$: $(t+r)\partial_r V$ is $s_0+K(r)$ minus the parenthesis in (313), which is at most $.211K(.036)+.12l<s_0+K(0)$ by the endpoint logs. Numerical enclosure and actual multiplicity are still needed.

**Mutual checks.** B2 checked B1’s extension-first deletion, sparse label costs, convolution signs, zero density and physical envelope. B1 checked B2’s exact incoming interval, matching cancellation, singleton lower and monotonicity. Internal checks only. Signed: sun_r58_b1 and sun_r58_b2.

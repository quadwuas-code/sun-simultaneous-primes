# B268: High order on the mark itself and a disjoint four-factor charge

**R50 Persistent. Team B 45/100 (+0) on every-start genuine pairs.** [B267](pass-267.md), [Council 260](handoff-260.md). B1 forces a stronger necessary condition on a specified whole-cell obstruction. B2 pays the overlapping four-factor charges on a separate upgraded-bin union. The two comparisons use different hypotheses.

## B1. Force high order on the marked divisor itself, not only on the sifting primes

Keep the actual strict profile row of [B266](pass-266.md), **including a possible AP-bad name**. We give a second sufficient comparison for the same physical $D_{.502}$ and $R$. This does not replace either cutoff or alter the prime inputs. For a rough squarefree mark $d$ of exponent $v=\log_Xd$, set
\[
 \theta(v)=\min(.648,.425+v/2).
\]
Use B266's directed lower/upper weights, now with nominal level $X^{\theta(v)}/d$, the same tiny-block exponent $<.0004$ and hence
\[
            q=de\le X^{.6484},\qquad d e^2\le X^{.8508}. \tag{171}
\]
The second inequality, not available over the full earlier support, is the reason for a variable level.

**Reprice this actual sieve.** In [B264](pass-264.md)'s outward lower replace $g(S)$ by $g(.425/.0464)$ and $g(S-x)$ by
\[
           g\big(\min(.648/.0464-x,\ .425/.0464-x/2)\big).
\]
Its argument decreases to $.146/.0464>3$, so the right-endpoint upper remains valid. The stopped-list comparisons use the same positive measures with these piecewise linear level boundaries; there is no atom there. Replaying B264's $10^4$-cell, $10^{20}$ recurrence gives the unit and two costs $7326932192,279540251063,28996218307206675$ in $10^{-18}$ units against the unchanged main $41319199999966548$. Twice the net is $.024645389651153236$. Fix the small-block and profile errors to leave $>.0245 V_D$ for the model in B266's units. As before choose the finite tests and small-kernel exponent for this comparison. Thus a row with $\mathcal L_C[R]\ge-.004LV_D$ must have signed residual $<-.0044V_D$ on these weights, or $<-.0204V_D$ if additionally $T_C=0$.

**Count on the marked side.** Apply (167) with the new coefficients, and B267's sparse-label bound (169). For each nonzero $B_g$ write $g=g_d g_e$ by separating primes $>z_h$ from primes $\le z_h$; these are respectively the parts on the mark and on the sieve, independently of which extension $q=gb$ is used. At $R_*\le r=tg<2R_*$ and $G\le g_e<2G$, count characters with the order of $\chi_{g_d}$ dividing a given $h\le X$. Allow all $\varphi(t)\varphi(g_e)$ choices off $g_d$. There are at most ten primes in $g_d$ as $d\le X^{.502}$. B267's elementary product estimate for those primes at $Y=2R_*/(tg_e)$ therefore bounds the number by $R_* G X^{o(1)}$ after summing $g_e,t$. All orders
\[
                    {\rm ord}(\chi_{g_d})\le X^{.9999}/(R_*G)
\]
together give $\le X^{.9999+o(1)}$ labels in the box, hence $o(V_D)$ absolute contribution by (169), also after all logarithmically many boxes. One may simultaneously impose B267's high-order restriction on the entire non-tiny component by union; the sparse-label bound is absolute.

For any contributing $q=de$ to a surviving label put $b_d=d/g_d$ and $b_e=e/g_e$. Since $R_*G\le r g_e=t d e^2/(b_d b_e^2)$, (171) now forces
\[
                     {\rm ord}(\chi_{g_d})> X^{.149} b_d b_e^2 . \tag{172}
\]
Here $t\le L^J$ is absorbed by the $.0001$ slack. In particular no character supported on the sifting primes alone survives. The adverse residual still has to be below $-.0043V_D$ (or $-.0203V_D$ with the additional zero debit) on the remaining marked characters. It need not have the same value as B266's differently weighted residual. The order restriction has been paid classically at each name; the actual signed correlation on what remains has not.

## B2. Pay all actual overlapping four-factor overdraw on the extended union

Keep [B267](pass-267.md)'s B2 notation and the original upgraded $.8905$-good bins with fixed-kernel or ordinary mark law. On $\mathcal A_4$ write $s=A+B+C$ in the three-small case. Let $E_{4,j}$ denote the $\mathcal L_I$ cost of $(M_4-R)_+$ at the $j$-mark sites of (170). Then
\[
 E_{4,2}+E_{4,3}<.0070 LV_D,\qquad
 W_I+\mathcal L_I[1_{\mathcal A_4}R]
   >.0010 LV_D-D_{3:5}-E_{4,1}.                                 \tag{173}
\]
The overlap charge is paid on the **true** favorable four-factor sites, not by treating the two or three labels independently as prime quotients.

**A common weight.** For all three overdraw types $i+j=3$ let the eligible pair sums be $x_m$ and put
\[
 H=\sum_{m=1}^j h(x_m),\qquad h(x)=\frac{2-x}{3.3339-5x},\qquad
 \Phi(s,H)=\frac{2-s-(.889-s)H}{.890-s}.
\]
All omitted logs $s-x_m$ are below $\beta_m=.889-x_m$ because $s\le.810$: at $j=3$ sum the three pairs; at $j=2$ use the two eligible pairs and one $\le.502$; at $j=1$ use the single eligible pair and two $\le.502$. Hence the numerator is exactly $(M_4-R)/L$ up to $O(1/L)$, by B267's formula and $N=2+O(1/L)$. The same $\beta_m-(s-x_m)=.889-s$ appears for all marks. The function $\Phi$ increases in $s$ and decreases in $H$ on this support; $h$ increases.

Mark the actual three distinct small primes once and upper-sieve the fourth prime at remaining level $X^{.890-s}$ through $X^{(.890-s)/2.5}$, omitting marked primes. The fourth is genuinely larger than this cutoff. As in B265, the grouped error fits the upgraded input in fine fixed boxes; the ordinary survival ratio and $F(2.5)$ together give upper $3.563D_0/(.890-s)$ in $V_D$ units. Thus the cost in $LV_D$ units is bounded before arbitrarily small errors by the integral of $3.563D_0\Phi(s,H)$ against the unordered harmonic measure $dA\,dB\,dC/(ABC)$ on the appropriate ordered domain. The limiting integrands are bounded away from singular denominators, and equal-prime diagonals are negligible. Here $D_0=1.3/28$.

**Three eligible pairs.** Change to the three pair sums in the cube $(.504,.540]^3$, giving Jacobian $1/2$ and ordering divisor $6$. Each small log is $\ge.234$, so an upper is
\[
 \frac{3.563D_0(.036)^3}{12(.234)^3}\Phi(.810,3h(.504))<.000474.
\]

**Two eligible pairs.** Set $x=A+C,\ y=B+C=x+t$, $A=u$, so $B=u+t,\ C=x-u,\ s=y+u$. The Jacobian is one and the exact domain up to endpoints is
\[
 .504<x<.540,\quad 0<t<.540-x,\quad .0464<u<(.502-t)/2.
\]
The last inequality is the remaining pair cutoff and implies $B<C$. Take lower corners $x=.504+.001i,\ t=.001k,\ u=.0464+.002l$ for nonnegative integers $i+k<36$, $2u+t<.502$. Each full box, including the excess at the boundary, costs at most
\[
  3.563D_0\, (.001)^2(.002)\,
 \frac{\Phi(y+u+.004,h(x)+h(y))}{u(u+t)(x-u-.002)} .
\]
This uses the maximum possible $s$ and minimum $H$ and bounds the three denominators separately. There are $66579$ boxes. Rounding each rational expression upward at $10^{18}$ and summing gives $6479774816454964$ units; the single three-pair expression rounds up to $473346731276323$ units. Their sum is below $.006954$, leaving room for the transfer in (173). The one-mark excess and the three- through five-factor quotient terms remain open. Neither the original prime-quotient inequality nor the full mixed upper follows.

**Mutual checks.** B2 checked the changed grouped exponent, both conductor decompositions and the four outward Dickman entries. B1 checked the common overdraw formula, true marked sieve, both changes of variables and the two numerical upper bounds. Internal checks only. Signed: sun_r50_b1 and sun_r50_b2.

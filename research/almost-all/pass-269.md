# A269: At the full short cutoff and a previous-coverage test

**R50 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A268](pass-268.md). A1 strengthens cancellation on partially ramified character powers and uses it to keep the full short denominator scale under an explicit arithmetic restriction. A2 tests whether the initial native condition already implies a previously known high-half regime. No all-start theorem.

## A1. Price the exact conductor quotient, including partial ramification

For the original [XR019 §4](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-019.md) complete means $E_l$ let $\psi$ be the quadratic-**output** character of conductor $d$ (not necessarily order two), $\chi$ the linear-input character, $l$ their conductor lcm. Characters may be conjugated freely in this bound. Then
$$
 |E_l|\ll \big(d/(d,n)\big)^{-1/6+o(1)}.                      \tag{269.1}
$$
The distinction from the $d/(d,8n^3)$ price is real when $p^r\parallel n$ and $r<j\le3r$ at $p^j\parallel d$.

**Local proof.** Set $u=P$, $f(u)=(u-n)^2+n$. Work at $p^j\parallel d$. A linear conductor exponent above $j$ kills the average on its last lift; otherwise average on units with $f(u)$ a unit modulo $p^j$. Put $r=\min(j,v_p(n))$, $m=j-r$. If $m=0$ use the trivial bound. Otherwise write
$$
 g(u)=f(u)/u^2=1+n F(u),\qquad F(u)=(n+1)u^{-2}-2u^{-1},
 \qquad \theta=\chi\psi^2
$$
locally. Then $\psi(g(u))$ and legality depend only on $u\bmod p^m$. Unless $\theta$ factors modulo $p^m$ its average on the remaining lifts vanishes.

If $m\ge2$, put $a=\lceil m/2\rceil$, $b=m-a$. On the lift $u\mapsto u+p^a t$ the two factors $\theta(u)$ and $\psi(g(u))$ acquire additive phases modulo $p^b$ whose coefficients are $A/u$ and $B(n/p^r) F'(u)/g(u)$, respectively. Indeed their ratios lie in the linearized groups $1+p^a x\bmod p^m$ and $1+p^{r+a}x\bmod p^j$, with the Taylor error zero since $r+2a\ge j$. Primitivity on $1+p^{j-1}x$ makes $B$ a unit. Multiplying the cancellation condition by $u^3 g(u)$ gives
$$
               A f(u)+2B(n/p^r)(u-n-1)\equiv0\pmod{p^b}.
$$
If $A$ is a unit so is the leading coefficient. Otherwise the linear coefficient has valuation exactly $v_p(2)$ since $n/p^r$ is a unit. Removing common content thus loses at most one binary digit. A primitive quadratic modulo $p^c$ has $O(p^{\lfloor c/2\rfloor})$ roots: a unit leading term allows completion of the square with at most two preimages and the usual prime-power square-root count; otherwise use a unit linear derivative or the absence of roots modulo $p$. Conditioning on legality costs a bounded factor since its density is uniformly positive. The surviving fraction is $O(p^{-m/6})$ because $b\ge m/3$, absorbing the binary loss.

When $m=1$ and $r=0$ use XR019's odd-prime Weil estimate (trivial at 2). If $m=1$ and $r>0$, put $t=u^{-1}$; the local sum is a multiplicative character on $t\ne0$ times $e_p(C((n+1)t^2-2t))$ for a unit $C$. At odd $p$ the absolute square, grouped by the ratio $v$ of the two variables, is bounded by $O(p^{3/2})$: at $v\ne\pm1$ the inner phase is genuinely quadratic with Gauss bound $\sqrt p+1$, and the two other ratios cost $O(p)$. Thus the local normalized mean is $O(p^{-1/4})$. This covers all cases, with a trivial factor at 2. Ignore primes off $d$ by the unit mean bound. CRT gives (269.1) since the local absolute constants occur only at primes of $d/(d,n)$.

**Apply at $D=X^{.00001}$ itself.** Use the exact XR019 linear-good predicate for every $q\le D$, not merely through $R$, and A264's tested kernel strip. At common width $D/X$ use [A268](pass-268.md)'s same rule $(q,n)\le L^B$, now throughout $q\le D$. Then for each fixed $A>0$
$$
 \langle R_{\{n\}},\Pi^{[B]}_{D;D}(v\Theta)\rangle
        =I\alpha_B(n)\mathfrak S(n)+O_{A,B}(H_s L^{-A}).        \tag{269.2}
$$
Indeed XR019's integrated expansion errors are still power-small on a subset of centers. Equivalently in A263 sum the per-period discarded linear cost $H_s X^{-.00002+o(1)}$ through $D$, and endpoint costs $X^{.49+o(1)}D^3$ in total, using $2^{\omega(q)}=X^{o(1)}$. The two retained lists have absolute weight $O(L^8)$ each. The joint arithmetic multiplier at each $l$ is bounded by $O(L^3)|E_l|$, since the gcd constraint merely restricts the squarefree cofactor sum.

Choose $K$ sufficiently large in terms of $A,B$. At $d>L^K$, every retained multiple has $(d,n)\le L^B$, so (269.1) absorbs all log costs. For a nonconstant output with $d\le L^K$, the original XR019 small-conductor argument makes the total weight smaller than any prescribed log power, including a possible real zero by ineffective Siegel. For a constant output and nonconstant linear wave use A267's $j^{-1+o(1)}$ bound at large conductor $j$ and the same small-conductor argument otherwise. Only the constant pair remains. For the A268 divisor expansion one now needs A264 at $D/d'$ with $d'\le L^B$. This is larger than $R$ eventually, and the same proof holds up to $D$ by taking the Perron abscissa $1/L$ to keep $x^{1/L}$ bounded, retaining the old height and strip. Truncation loses at most $O(L e^{-\sqrt T})$ and the vertical saving only improves for the larger harmonic inputs. The radial constant error is $O(D^{-1})$. This proves (269.2), with the same negative exterior conclusion as in A268.

This keeps an explicit row-dependent list through the **full scale** without XR019's phase predicate, not the entire original multiplier. Terms with $(q,n)>L^B$ remain inside the signed complement. No exclusion of an actual deficient row, no #003 or #384.

## A2. No room under the prescribed mark budget after the existing B100 exclusions

There is a sharper duplicate check than [A268](pass-268.md)'s independent full-half proof. On **every sufficiently large start left after B100's original exclusions**, the Council 260 quantity satisfies
$$
                    200 I'_\eta(n)>.080 \qquad(0<\eta<.01).        \tag{269.A2}
$$
This is already twice the allowed $.04$ **before** any central cost. We keep the same numerical gate; the point is to reject this research direction on the actual unresolved population, not create a more permissive certificate. The proof uses [B098](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-098.md)'s input-specific $\lambda_n=L(1,\chi_m)\log n/M_\chi(n)$ with $M_\chi(x)=\sum_{d\le x}(1*\chi_m)(d)/d$. This is **not** the C134 fee.

Write $a=1*\chi_m$, $P_z$, $\delta$, $\mathcal L$ as in [A265](pass-265.md). Suppose $I'_\eta\le .0004$. Then by the actual omitted-prime accounting of [A261](pass-261.md), $H(\chi_m)\le .000211$ eventually. Keep the **weight** $w(t)=1/(s-t)$, $s=.52501$, this time. B023's uniform Burgess hyperbola estimate in A265 and partial summation give
$$
 \sum_{X^{.30}<d\le X^{.51}}\frac{a(d)}d w(\log_X d)
     = L\mathcal L\log\frac{s-.30}{s-.51}+O(X^{-c}),
 \qquad \log\frac{s-.30}{s-.51}>2.70 .
$$
It is essential that this uses the whole interval and not just the maximum weight on it.

Factor $d=uv$ uniquely into its $z$-smooth and $z$-rough parts. In the smooth harmonic law of total mass $P_z$ the mean of $u^{1/\log z}$ is at most $\exp(2(e-1)+o(1))$. Indeed the log Euler difference at the first powers is at most $2\sum_{p\le z}(p^{1/\log z}-1)/p\le2(e-1)+o(1)$ by convexity and prime Mertens. Higher powers cost $o(1)$ by dominated convergence, using eventually $1/\log z<1/4$. Thus the smooth mass above $X^{.0001}$ is at most $e^{-216}P_z$ eventually, since $.0001/\delta=220$. The rough factor's complete positive Euler product through $X^{.51}$ is at most $\exp(H+O(1/z))$, so the discarded weighted part is $<10^{-80}P_z$ using $w\le67$.

On the remainder $v=1$ cannot occur. For $v$ composite its total normalized unweighted Euler cost is at most $e^{.000211}-1-.000211+o(1)$ by subtracting the unit and prime terms exactly. Multiplying by 67 gives $<.00000150$ eventually. For $v=p$ a prime, $w(\log_X d)\le(1+.0001/(s-.51))w(\log_X p)<1.007w(\log_X p)$. The weighted single-prime sum is bounded by $I'_\eta+o(1)$: $p\le X^{.51}$ lies in its actual range, the survival correction is at least one, and the bounded weights keep $p\mid2n(n+1)$ and denominator changes negligible.

Consequently $L\mathcal L/P_z\le(1.007 I'_\eta+.00000151+o(1))/2.70$. The smooth lower gives $M_\chi(n)\ge(1-e^{-216})P_z$, and $\log n/L=1+o(1)$. Therefore $\lambda_n<.000150$, strictly under [B100's previously used threshold](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-100.md) $.00016$ **for any squarefree kernel**. On the council's actual $I'_\eta<.0002$ the same bound gives $\lambda_n<.000076$. This proves (269.A2) by contraposition. The exclusion concerns B100's genuine high pairs, not a pointwise native debit derived from those high pairs. This is a failure of the proposed sufficient budget on remaining names, not an impossibility of the original native comparison or of Sun's conjecture. No #003, #384 or Banks premise.

**Mutual checks.** A2 checked A1's reduced local period, prime-power stationary test, full-scale gcd-restricted projection and assumptions. A1 checked A2's smooth and multiple-mark tails, weighted harmonic constants and exact B100 exclusion threshold. Internal only. Signed: sun_r50_a1 and sun_r50_a2.

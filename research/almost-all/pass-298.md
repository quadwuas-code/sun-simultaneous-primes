# A298: Intersected short restrictions and a true opposite prime cancellation

**R53 Persistent. A 50/100 (+0) on genuine same-offset primes for every start.** [A297](pass-297.md), [Council 290](handoff-290.md). Classical. Keep the exact separate populations and their original one-sided price tests. No named unresolved start is certified.

## A1. Intersect the two short reductions on the same sites, not by adding their credits

Use [A297](pass-297.md)'s $s,T_D,h$ on the identical [A296](pass-296.md) third-prime cut. Let $B(x)$ be **only** the inner middle-arity divisor sum on the right of (296.1). Then
$$
 \sum_{k\in\mathcal I_n,\ s\ge3} a_k A_Z(x)
 =\sum_{k\in\mathcal I_n,\ s>h} a_k(1-P_3(s)) B(x)+o(M_n).              \tag{298.1}
$$
Thus both high small-prime multiplicity **and** a middle divisor arity are required in the weighted return. The multiplier may be large.

Here is the needed uniformity. For $i=2,3$ allow
$$
 P(s)=\sum_{j=i}^{h}\beta_j\binom sj
$$
with either $|\beta_j|\le(1+h)^2$, or $|\beta_j|\le8\cdot2^j$ and $\beta_j=0$ for $j>h/2$. Coefficients can depend on the actual row. The proof of A297 gives
$\sum_{\mathcal I_n}a_k P(s) A_Z(x)=o(M_n)$.
Indeed the new maximum coefficient is $L^{o(1)}$; in the second case on the A285 discarded tail $j\le .04r$ gives
$8\sum_{j\le .04r}2^j\binom rj\le8e^{.196r}$,
still summable against $e^{-.299r}$. At low arity the coefficients of the occurring terms are at most polylogarithmic in $L$ under the second bound, and $O(\ell^2)$ under the first, harmless against (280.1).

**For $i=3$ only**, the A296 replacement $A_Z(x)\mapsto B(x)$ is also valid in that polynomial identity. To see this, fix the first three marks $E=abc$ and expand
$\binom sj=\sum_{l=0}^3\binom3l\binom{s-3}{j-l}$,
marking the extra squarefree $u\mid x/E$ on $(c,D]$. Use the same exclusion through $c$ outside $E$. All supports now fit
$Z\exp((.996+.0024+o(1))U)<R$,
and grouped errors still have divisor-power multiplicity apart from $L^{o(1)}$.

The extra mark need **not** be coprime to the old divisor $d$. In the signed and absolute complete mains of A296, the distinguished large prime $q$ never divides $u$ since $q>\exp(L/(4j'))>D$ for $j'=\omega(d)<10\ell$ on its smooth support. Thus at fixed $d'=d/q$ the extra factor is $g_{u/(u,d')}$ independent of $q$. Allowing all choices in the absolute label sum bounds this factor after summation by
$$
 2^{\#\{p\mid d':c<p\le D,\ p\ {\rm prime}\}}
 \prod_{c<p\le D,\ p\ {\rm prime}}(1+g_p).
$$
The product is bounded since $c>t$. The power of two merely replaces $S$ in A296's factorial bound by $S+O(1)$, equally for the unsplit $j'\ge10\ell$ tail with $d$ instead of $d'$. This preserves both strict exponents, including the first omitted price. For restoration the unexpanded absolute multiplier is bounded by $L^{o(1)}4^{\omega(x)}$ and A280 applies. The final A285 return uses the entropy estimates above or in A297. Hence $\sum_{s\ge3}a_k P(s) B(x)=o(M_n)$ on $\mathcal I_n$. Taking $P=P_3$ in this identity and using (296.1) gives (298.1).

This is not a bound for the joint residual, for $T_{5,e}$ alone, for $F_\delta$ off its profile, or for the high-$J_n$ branch.

## A2. A real terminal cancellation and the first two-prime return

Keep [A297](pass-297.md)'s original $W$, $j\ge1$ and all actual ordered, unflagged edges in $S_1$. Use $q=P^-(y)$ here. For terminal primes $t\mid y$ with $Y/z^2<t\le Y$ write
$$
 j_t=\#\{r\mid y:\ r\ {\rm prime},\ z<r\le Y/t\}.
$$
The entire contribution from [A291](pass-291.md)'s marked $e$ containing a terminal prime equals
$$
 \sum W\sum_{t}(1-j_t).                                               \tag{298.A2}
$$
Indeed two terminal primes cannot fit. Group $-a_Y(y)$ directly: the only divisors through $Y$ containing $t$ are $t$ and the $tr$ above, since $Y/t<z^2$. Pairing by $q$ does not move any term between terminal and nonterminal lists. Thus the whole terminal part on $j=1$ is nonnegative, and every $j_t=1$ cancels **on the original edge**. A surviving adverse $t$ needs two actual small primes at most $Y/t$. In the remaining nonterminal list every $e>Y/q\ge Y/z^2$ is composite; keep all even and odd signs there.

**First uncancelled box.** At $\Omega(y)=4$, $j=2$, write $q<r$ for both small primes and take a terminal prime $t$. Then
$$
 y=qrtv,\qquad v\ {\rm prime},\quad v\gg X^{.94602}/z^4>Y,\qquad
 \theta_{qr}(t)=1_{Y/q<t\le Y}-1_{Y/z^2<t\le Y/r}.
$$
There is just one terminal prime and no nonterminal contribution since $r<Y/q$. Conversely on these two root marks $q,r$, squarefree $y$ of arity four and a terminal $t$ already force this **genuine prime** $v$; no extra sieve is needed. The intervening interval $Y/r<t\le Y/q$ has coefficient zero, including the exact upper equality. No divisor of this $y$ can flag the edge: every divisor either divides $qrt\le Yz^4$ or includes $v$.

Let $T$ be the sum of $W\theta_{qr}(t)$ in this box with $z^{3/2}<q<r\le z^2$. In particular $pqrt<X^{.374002}$ for [A286](pass-286.md)'s first prime $p$. One sufficient subtest is $T\ge-.000025D$, **not** a necessary allocation. If paid, $S_1-T\ge-.000225D$ suffices for the original strip. This retains the smaller $q$ cases, all other arities and the full signed nonterminal balance. No occupancy or weighted two-interval bound is asserted; A291's exterior and exact flag return stand.

**Mutual checks.** A2 checked A1's marked overlap, factorial mass, combined support, entropy and mask returns. A1 checked A2's terminal regrouping, cutoff equalities, four-factor prime return and allocations. These checks do not certify a remaining bound. Internal checks only. Signed: sun_r53_a1 and sun_r53_a2.

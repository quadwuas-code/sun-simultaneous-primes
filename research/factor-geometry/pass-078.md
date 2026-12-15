# C078: Completing the local model without CRT exceptions, and a sparse erasure test

**55/100 (+0).** C1 constructs a low-denominator model whose arithmetic part matches all required residue averages exactly, but has a **uniform** local floor instead of [C066](pass-066.md)'s CRT exclusions. This part is a finite local calculation, not a transfer to primes. C2 tests which signed information can be invisible even to exact rational moments. Neither part supplies a witness for a specified short failure.

## C1. Complete only the blocks that overflow

Keep the [C077](pass-077.md) unit measure: at each prime $p\le Z$ take the formal offset $t$ uniformly subject to $p\nmid P=n+t$, independently across primes. Write $Q=n+t^2$ and $g_n(p)=\Pr(p\mid Q)$. The scale $Z$ is arbitrary and large. Fix an integer $1\le w\le Z$, intended to be the conductor of a possible quadratic outlier. Define on integers $x$
$$
 a_p(x)=-c_p(x)/(p-1)=
 \begin{cases}-1,&p\mid x,\\1/(p-1),&p\nmid x,\end{cases}
 \quad
 J(x)=\prod_{p\le Z}(1+a_p(x)),\qquad
 \mathcal J(n)=\mathbb E J(Q)=\prod_{p\le Z}\frac{p(1-g_n(p))}{p-1}.
$$
We have $\mathcal J(n)\gg (\log Z)^{-2}$ by C077. The exact $J$ has excessive period. We construct real $V,Y$ with the following simultaneous properties:

1. $V$ is a sum of $\mu(d)c_d(x)/\varphi(d)$ over selected squarefree $d\le Z^{229}$ with prime factors $\le Z$. All such $d\le Z^2$ occur. In particular for any period $m=[q,\ell]$ with $q,\ell\le Z$, the complete mean of $V$ times any $m$-periodic function equals that of $J$ times that function. A term with a prime missing from $m$ has mean zero.
2. Pointwise $|V|\le Y$. Each of $V,Y$ can be expanded in divisibility indicators $1_{d\mid x}$ with $d\le Z^{229}$ and coefficients $Z^{o(1)}$. For $X\le x\le 5X$ with $Z$ a fixed small power of $X$ this gives sup norm $X^{o(1)}$ by the divisor bound.
3. Uniformly in **every** $n$,
$$
 \mathbb E|V(Q)-J(Q)|\le10^{-6}\mathcal J(n),\qquad
 \mathbb E Y(Q)\le (1+10^{-6})\mathcal J(n).
$$
Both $V$ and $Y$ have the exact factor $J_w=\prod_{p\mid w}(1+a_p)$ and their remaining factors involve no prime dividing $w$. This exactness matters if the local main term is extremely suppressed: a fixed relative error for the unsuppressed term would not suffice.

**Construction.** Remove primes dividing $w$. Use nonempty blocks $I_i=(Z^{2^{-i-1}},Z^{2^{-i}}]$ of the remaining primes, $i\ge0$, and $m_i=110+2i$. For any subset $S$ of primes use $a_S=\prod_{p\in S} a_p$, $d_S=\prod_{p\in S}p$. Write
$$
 J_i=\prod_{p\in I_i}(1+a_p),\qquad
 V_i=\sum_{S\subseteq I_i,\ |S|\le m_i} a_S,\qquad
 B_i=C_i\sum_{S\subseteq I_i,\ |S|=m_i+1}|a_S|,\quad
 C_i=\prod_{p\in I_i}(1+1/(p-1)).
$$
Taylor's formula at zero for $\prod_{p\in I_i}(1+u a_p)$ on $0\le u\le1$ gives $|V_i-J_i|\le B_i$: the unmarked factors have absolute product at most $C_i$, and the coefficient of the integral remainder cancels the derivative factorial. Since $J_i\ge0$, $|V_i|\le Y_i:=V_i+2B_i$.

Call a block overfull in an index when more than $m_i$ of its primes occur. Form $V$ by summing
$$
 J_w \prod_{i\in\mathcal I}a_{S_i}\prod_{j\notin\mathcal I} V_j
 \quad\text{over all }\mathcal I,\quad
 S_i\subseteq I_i,\quad |S_i|>m_i,\quad
 \prod_{i\in\mathcal I}d_{S_i}\le Z^2.                             \tag{6}
$$
Include the empty choice. Form $Y$ by replacing $a_{S_i}$ by $|a_{S_i}|$ and $V_j$ by $Y_j$. The product cap in (6) is **only** on the overfull blocks. All other blocks remain independently completed to their ordinary degree. This gives (1) above because the choices are unique and
$$
 w Z^2 Z^{\sum_{i\ge0}(111+2i)2^{-i}}\le Z^{229}.
$$
It also proves pointwise domination. To check the indicator coefficients, a chosen prime in $a_p$ or $|a_p|$ has constant part $1/(p-1)$ and indicator coefficient bounded by $2$. For any fixed set of chosen primes, its block type is determined by the degrees except for a choice between $2B_i$ and an overfull term at degree $m_i+1$. There are $O(\log\log Z)$ blocks, $C_i\le e^8$ by C077's log-weighted bound, and the full $J_w$ can first be expanded into subsets. Thus the coefficient at squarefree $d$ is bounded by
$$
 (\log Z)^{O(1)}2^{\omega(d)}\prod_{p\le Z}(1+1/(p-1))=Z^{o(1)}
$$
by summing over all possible extra constant parts. Here $\omega(d)$ counts distinct prime divisors.

**Local estimate.** Write $b_p=\mathbb E|a_p(Q)|\le3/(p-1)$. C077 gives $\sum_{p\in I_i}b_p\le24$, $\sum_{p\in I_i}g_n(p)\le12$ and $j_i:=\mathbb E J_i(Q)\ge e^{-24}$. Put
$$
 u_i=\frac{\mathbb E B_i(Q)}{j_i}
 \le e^{32}\frac{24^{m_i+1}}{(m_i+1)!},\qquad
 v_i=\frac{1}{j_i}\sum_{\substack{S\subseteq I_i\\|S|>m_i}}\mathbb E|a_S(Q)|
 \le e^{24}\sum_{h>m_i}\frac{24^h}{h!}.
$$
The factorial bound and decreasing successive ratios give $\sum_i(3u_i+v_i)<10^{-8}$. Dropping the cap in (6) **only in the nonnegative upper bound**, independence now gives $\mathbb E Y(Q)/\mathcal J(n)\le\prod_i(1+3u_i+v_i)$. For the error in $V$, expand the full $J$ by ordinary and overfull blocks. Precisely the overfull tuples violating the cap are omitted. Their absolute expectation divided by $\mathcal J(n)$ is at most $\prod_i(1+3u_i+v_i)-\prod_i(1+3u_i)$, by summing the nonempty overfull choices and using $\mathbb E|V_i(Q)|/j_i\le1+3u_i$ in each remaining block. This proves (3) above.

This construction is uniform also at $p\mid n(n+1)$, since the probabilities used were conditional on a **linear unit**, not on an independent quadratic root model. The next analytic obligations are to transfer these local estimates to the actual prime selector and bound the signed error on the actual composite short mask $F_s^0$. No such implication is assumed from (6).

## C2. An exact-moment erasure test on genuine small masks

In this section the symbols are local: $Z$ is a deletion set, not the preceding sieve scale. Take $B=D^{1000}=X^{3\cdot10^{-10}}$ and $m=\lceil100B\rceil$. Fix **any** $E\subseteq F_s^0$ of size $N\le H/B^6$. Let $J=(3X,4.5X]$ and choose any set $Z$ of $O(NH)$ genuine primes in $J$. For instance choose **all** distinct quadratic prime outputs of genuine medium witnesses on $E$, including every eligible $k$ whether or not $W_2(k)>0$. There is a nonnegative **synthetic** sequence $\Theta'$ satisfying:

1. Outside $J$ it agrees with $\Theta$. In $J$ it vanishes on $Z$ and on composites; all other primes retain weight $(1+O(B^5 NL^2/H))\log p=(1+o(1))\log p$.
2. For **every** $q\le B$, class $a\bmod q$ and polynomial $P$ of degree at most $m$,
$$
 \sum_{\substack{x\in J\\x\equiv a\bmod q}} (\Theta'(x)-\Theta(x))P(x/X)=0.              \tag{E}
$$
3. Throughout **all** arcs with denominator $\le B$ and width $B/X$, the Fourier transform of the difference is $O(XL e^{-cB})$ for an absolute $c>0$. The same holds after multiplication by $v_2(x/X)$ since it is one on $J$.

Thus one can erase the last genuine medium hit of a marked singleton, or every such hit on the specified mask, while preserving exact high-order rational moments and perturbing the low arcs by exponentially little. There is **no** assertion that a second prime sequence exists, that $\Theta'$ is an indicator times $\log$, or that the full individual-interval AP estimates are unchanged.

### A quantitative Gram lower bound on true primes

Take all primitive characters $\chi$ of conductor $\le B$, including the constant, at most $B^2$ characters. With $I=(3,4.5]$, work in the orthogonal direct sum of polynomial coefficient spaces
$$
 f(p)=\sum_\chi\chi(p)P_\chi(p/X),\qquad
 \|f\|_{\rm c}^2=\sum_\chi\int_I |P_\chi(t)|^2\,dt,\qquad \deg P_\chi\le m .
$$
Every prime in $J$ is a unit for every conductor. On $I$, $\|P\|_\infty\ll m\|P\|_2$ by Cauchy in the normalized Legendre basis (see [NIST DLMF Table 18.3.1](https://dlmf.nist.gov/18.3#T1) and [18.14.1](https://dlmf.nist.gov/18.14#E1) with both parameters zero). Therefore $|f(p)|\ll B^2\|f\|_{\rm c}$. For a pair of degree-$m$ polynomials $P,Q$, the product $P\bar Q$ has supremum plus variation $\ll m^3\|P\|_2\|Q\|_2$: each real and imaginary part has $O(m)$ monotonicity intervals, or is constant.

We claim
$$
 X^{-1}\sum_{p\in J}\log p\,|f(p)|^2\gg \frac{1}{BL}\|f\|_{\rm c}^2,                   \tag{G}
$$
with sums over primes. In a block $(\chi,\chi')$, the primitive character $\psi$ inducing $\chi\bar\chi'$ has conductor $\le B^2$. For this fixed character the normalized prime sum over any prefix of $J$ equals the integral in $dt$ of
$$
 1_{\psi=1}-\sum_{\rho_\psi}(Xt)^{\rho_\psi-1}
$$
over the scaled prefix, up to $O(B^{-8}L^2)$. Here $|\Im\rho|\le F=B^{10}$ and $a_\rho=1-\Re\rho<.00004$. Indeed apply the [C067 differenced formula](pass-067.md) at height $F$ on unit classes of its conductor (use modulus 2 for conductor one), then sum against $\psi$. Even charging all $B^2$ classes the normalized errors are
$$
 \ll B^2(F^{-1}L^2+X^{-1/2}L^2+X^{-.00004}F L)\ll B^{-8}L^2.
$$
After partial summation with $P_\chi\bar P_{\chi'}$ and summing all blocks, the total operator error is $\ll B^2 m^3 B^{-8}L^2=o(1/(BL))$. The constant integrals give precisely $\|f\|_{\rm c}^2$.

Repeat [C077](pass-077.md)'s joint zero estimate with $F=B^{10}=X^\tau$, now $\tau=3\cdot10^{-9}$. The same two bounds $10^{90} e^{-1/(100\tau)}$ and $10^{90}(704\tau\eta)^{1/(44\tau)}$ are still $<10^{-4}\eta$ in their respective ranges. For each **fixed** $\chi$, the primitive products as $\chi'$ varies are distinct: lift to a common multiple, cancel $\chi$ on units, then use uniqueness of the primitive inducing character. The same holds in columns. Thus each nonexceptional wave block has operator norm at most $X^{-a_\rho}$ by Cauchy in $t$, and the sum of these bounds in each block row or column is $\le 10^{-4}\eta$. A possible exceptional zero occupies at most one block in each row and column, with block norm $\le 1-\eta$. If its conductor exceeds $B^2$ it is absent, giving a constant Gram gap. Otherwise its conductor bound from C077 gives $\eta\gg1/(BL)$. The row and column test now proves (G). This argument does **not** multiply the exceptional wave by the dimension.

### Delete, then restore moments without introducing new prime flags

Removing $Z$ costs at most $O(B^4 NL/H)\|f\|_{\rm c}^2$ on the left of (G), which is $o(1/(BL))\|f\|_{\rm c}^2$ by the size condition. The resulting form is therefore invertible. Solve on the remaining genuine primes for $u$ in the same coefficient space satisfying, for every $f$,
$$
 X^{-1}\sum_{p\in J\setminus Z}\log p\, u(p)\overline{f(p)}
 =X^{-1}\sum_{p\in Z}\log p\,\overline{f(p)} .
$$
The right side has norm $\ll B^2 NL/H$. Hence $\|u\|_{\rm c}\ll B^3 NL^2/H$ and $\sup|u(p)|\ll B^5 NL^2/H=o(1)$. It can be taken real on these primes by conjugation invariance. Put $\Theta'(p)=(1+u(p))\log p$ there. Characters modulo $q\le B$ on primes in $J$ are the corresponding primitive characters, so character orthogonality gives (E) on unit classes; the others are empty. For the arc estimate expand $e(-\theta(x-3.75X))$ through degree $m$ for $|\theta|\le B/X$. Its uniform remainder is at most $(1.5\pi B)^{m+1}/(m+1)!\le e^{-cB}$. The expanded terms vanish by (E), proving the estimate by the trivial mass bound.

**The exact cost to the signed exterior.** For the all-hit deletion, $T_2$ becomes zero on every row of $E$ and the short test including $k=0$ is untouched. Medium linear prime weights and the rough selector are unchanged. Thus for any C073-type tapered multiplier $\Pi$ supported in the indicated arcs, putting $\Delta=\Theta'-\Theta$, the actual difference on the rough deposit of [C077](pass-077.md) satisfies
$$
 \langle R_E^D,(1-\Pi)\Delta\rangle
 =-\sum_{n\in E}T_2(n)+O(S_E XL e^{-cB}),\qquad S_E=\|R_E^D\|_1.
$$
The same construction with a **single** deleted output costs $-R_E^D(Q_0)\log Q_0$ in the full pairing, up to the reweighting of other surviving hits. In the singleton sole-witness case there are no such surviving hits. In particular the masked exterior must distinguish data that even (E) cannot distinguish. This is an obstruction for these summaries, not a counterexample to Sun or an impossibility result for other methods.

**Mutual checks.** C2 checked the overfull completion, Taylor majorant, unit averages, factorial margins and exact outlier support. C1 checked Gram stability under deletion, the full conductor-product budget, moment restoration and the signed test. Both approve the distinction between a local model, a synthetic sensitivity test and genuine recovery.

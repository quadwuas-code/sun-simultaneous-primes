# A286: One-mark short debit and a covariance on each true native row

**R52 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A285](pass-285.md), [Council 280](handoff-280.md). Classical, separate populations. The additional short character test is not applied to the unaltered native graph. No new designated start is certified.

## A1. Pricing the one-mark debit by a short prime-character test

Keep [A281](pass-281.md)'s actual rows and [A282](pass-282.md)'s $t=\exp(\ell^{5/2})$, $\ell=\log L$. Put $y=\exp(.2U)$, $U=\ell^4$, and for the primitive quadratic kernel character $\chi$ of [A264](pass-264.md) set
$$
 D_n=\sum_{y<q\le z,\ q\ {\rm prime}}\frac{\chi(q)}q,\qquad z=X^{.24995}.
$$
Let $F=\sum_{w<q\le t,\ q\ {\rm prime}}F_n(q)$ in [A283](pass-283.md). Then
$$
 0\le F\le (35+o(1)) I G(z)\,\ell^{-3/2}e^{D_n}+o(M_n).
 \tag{286.1}
$$
Consequently whenever $D_n\le\log\ell$ the **entire signed** $B_n$ on $P^-(x)\le t$ is $o(M_n)$ by (282.1). This test is not assumed on all unresolved starts.

**Physical upper.** Each charge has actual primes $q,f$ with $w<q\le t,\ Z/q<f\le Z$. Every other factor exceeds $y$: if one were at most $y$, the four-factor product would be at most $tyZ^2<X$. Mark $qf$ and upper sieve through $y$ excluding $q$ at radius $V=\exp(.48U)$.

Here are details for this moving cutoff. In the independent complete model with indicators $X_j$ of means $g_j$ on the sifted primes, take
$$
 H_s'=\prod_{j\mid s}g_j/(1-g_j),\quad
 L_s=\prod_{j\mid s}(g_j-X_j)/(1-g_j),\quad
 B=\sum_{s\le V}H_s',
$$
summing only squarefree products of sifted primes including $1$. The square $(\sum_{s\le V} L_s/B)^2$ is one on survivors and has complete mean $1/B$ by orthogonality. In the full normalizer the mean of $\log s$ is $\sum g_j\log j\le2\log y+O(1)$, leaving more than $1/7$ below $V$. Thus $1/B\le7G(y)/(1-g_q)$. The coefficient of $\prod_{j\mid v}X_j$ before squaring the normalized sum has magnitude at most $\prod_{j\mid v}(1-g_j)^{-1}\le\tau(v)$ by summing the other $H_s'$ factors. Hence all grouped coefficients including the two distinguished primes cost only a divisor power. The final modulus is $\le t Z V^2<R$. With the **actual** indicators $1_{j\mid x}$, A280's extension of (277.1) therefore gives the upper
$$
 F\le 7 I G(y)\sum_{w<q\le t}\frac{g_q}{1-g_q}\sum_{Z/q<f\le Z}g_f
      +O_A(H_s L^{-A}),
$$
over primes. [A278](pass-278.md)'s local law bounds the inner sum by $(2+o(1))\log q/L$ uniformly; the weighted outer sum with $\log q$ costs at most $(2+o(1))\log t$. Above $y$, primes dividing $2n(n+1)$ cost $O(L/y)$; elsewhere $g_j=(1+\chi(j))/j+O(j^{-2})$. Thus $G(y)/G(z)=(1+o(1))e^{D_n}\log z/\log y$, proving (286.1).

In A282's one-mark list any other prime $\le t$ is already impossible at arity four with $p\le Z$. Its debit is therefore exactly $-F$ up to the old $o(M_n)$ error. The new bound is asymptotic only: large positive $D_n$ and the signed zero-mark remainder are still open, as is the high-$J_n$ alternative.

## A2. A selected-row covariance after paying many genuine weighted means

Keep the full [A283](pass-283.md) mixed expression, writing $w_h$ outside the inner sums. This is a **different exact centering** from [A281](pass-281.md), not an added credit against that center. Fix $n\in E$, a permitted lag $h$, and let $k$ range over $k,k+h\in V$. Write $F_i(t)=n+(t+ih)^2$, $P_i(t)=n+t+ih$ for $i=0,1$; $x=F_0(k),y=F_1(k)$.

**Price the constant modes on short pieces of true cofactor progressions.** For each least prime $p$ of $x$ that occurs with $c(k)\ne0$ we have
$$
 X^{.00198}\ll p<X^{.27}
$$
by A281 and $p^2<pd\le X^{.54}$. On each of the at most two root progressions $F_0(k)=0\bmod p$, put
$$
 V_p(k)=1_{\{\text{true unflagged edge},\ P^-(x)=p\}}\, c(k)\log x\log y .
$$
Set this to zero off the support; in particular it carries the actual starts, both primes, roughness, squarefreeness, all exclusions and the **full** signed cofactor cut. Partition each progression into at most $X^{.1509}$ consecutive pieces, arbitrarily even after inspecting the values. Let $\overline V_p$ be its actual arithmetic mean on each piece, including zeros.

For each prime $z<q\le Y$ impose on $k\bmod q^2$ the legal mask $U_q$:
$$
 q\nmid P_0P_1 F_0,\qquad q^2\nmid F_1,\qquad
 q\nmid F_1\text{ if }q\mid n+1 .
$$
Let $\pi_q$ be the fraction with $q\mid F_1$ among these residues. Use products $U_s,\pi_s$ on squarefree $s\le Y$ free of primes through $z$ (including the empty product), and put
$$
 R_s=1_{U_s}(1_{s\mid F_1}-\pi_s),\quad
 J_{n,h}=\sum_s\mu(s)\pi_s,\qquad
 J_x=\sum_{(s,x)=1}\mu(s)\pi_s .
$$
All denominators are positive since only a bounded number of classes modulo $q$ are affected. On support, $1_{U_s}=1_{(s,x)=1}$ and $(x,y)=1$. Hence
$$
 a(l)=J_x+\sum_s\mu(s)R_s(k).
$$
Also $\pi_q\ll1/q$, so $J_x=J_{n,h}+O(X^{-.00198})$ by [A282](pass-282.md)'s Euler argument. Retain $J_x$ if not charging this rowwise error.

For each such $s$ coprime to $p$, $R_s$ has exactly zero adjusted mean on a full period along the progression. On **every** consecutive piece its sum is $O(C^{\omega(s)})$ for an absolute $C$, not $O(s^2)$. Indeed $1_{U_q}$ and $1_{U_q}1_{q\mid F_1}$ each expand in boundedly many single classes modulo $1,q,q^2$ with bounded coefficients: after the first exclusions the surviving roots of $F_1$ are simple (if $q\mid n$ its only root forces $P_1=0\bmod q$), losing just one lift each if allowed. Multiply by CRT and round each class once. When $p\mid s$, $R_s$ vanishes identically on this progression.

Consequently the original discrepancy term on this row after this new centering is
$$
 \sum_{h,p,k}w_h V_p(k)\sum_s\mu(s)R_s(k)
 =
 \sum_{h,p,k} w_h(V_p(k)-\overline V_p)\sum_s\mu(s)R_s(k)
 +O(HX^{.5249+o(1)}).                                                \tag{286.A2}
$$
The cost uses $.27+.104+.1509=.5249$ and the actual means bounded by $O(L^2)$ by A284. It is $o(H\lambda^2 M/L^7)$ on each row and absorbable against summed floors, not necessarily an absolute pooled singleton price.

The mixed sum still has its factor four, actual $K\lambda$ term, negative $J_x$ contribution and **minus** four times this true covariance. The weighted means are paid only against $R_s$. The remaining lower on the covariance at the original budget, and the comparison with the true weighted center, are not obtained by this step.

**Mutual checks.** A2 checked A1’s one-mark physical support, orthogonal upper, true modulus headroom, local band and product ratio. A1 checked A2’s least-prime range, legal lift expansion, actual piece means, rounding cost and remaining signed direction. Internal checks only. Signed: sun_r52_a1 and sun_r52_a2.

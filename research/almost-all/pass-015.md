# A015: A positive fraction of successful starts in every power-short interval

**Joint result.** Fix $5/16<\eta<1/2$. Put $H=\lfloor X^\eta\rfloor$, $Y=H^2$, $J=(X,X+Y]$ for any sufficiently large integer $X$. Then
\[
 \frac1{YH}\sum_{n\in J}\sum_{1\le k\le H}\Theta(n+k)\Theta(n+k^2)
  = \mathfrak C +o_\eta(1),\qquad
 \mathfrak C=\prod_p\left(1+\frac1{(p-1)^2}\right)>0. \tag{1}
\]
Moreover **at least $c_\eta Y$ distinct starts** in $J$ each have at least $c_\eta H/(\log X)^2$ genuine prime pairs, for some $c_\eta>0$. Thus for every fixed $0<\epsilon<3/8$, every sufficiently far-out interval $(X,X+X^{5/8+\epsilon}]$ contains a positive fraction of successful starts. This gives a power bound on an entirely unsuccessful run, not a power bound on the total number of exceptional starts. No novelty claim or numerical threshold is intended.

The important reversal: average the modeled pairs over the starting integers **first**. The linear prime then runs over an interval of length $Y$, not $H$. Dividing the global exceptional count in A011 by $Y$ would give no information here.

## A2: Local quadratic transfer

Let $L=\log X$, $w=\exp(L^{1/10})$, $W=\prod_{p\le w}p$ (inclusive here), $\Psi(t)=W1_{(t,W)=1}/\varphi(W)$. Use the corrected model $P(t)=\Psi(t)(1-\chi(t)t^{\beta-1})$ with level-$w$ zero and primitive real character of conductor $q\le w$, if present; otherwise $P=\Psi$. Set
\[
 T_n=H^{-1}\sum_{k=1}^H\Theta(n+k)\Theta(n+k^2),\qquad
 R_n=H^{-1}\sum_{k=1}^H\Theta(n+k)P(n+k^2).
\]
For $I=(X,X+2Y]$, [Teräväinen v2, Theorem 1.1](https://arxiv.org/pdf/2610.03707v2#page=2) gives a stretched saving for $\|\Lambda-P\|_{U^s(I)}$ at each required fixed order: choose the interval-length margin less than $\min(2\eta-5/8,1-2\eta)$. Translate $n=X+j$, $1\le j\le Y$, and apply [MTW v3, Proposition 3.1](https://arxiv.org/pdf/2405.12190v3#page=6) at scale $H$ to $k,k^2$ with the row sign as in [A002](pass-002.md). All translated inputs are in $[2Y]$ and $H^3=YH$. Thus
\[
 \frac1Y\sum_{n\in J}|T_n-R_n|
 \ll L^2\left(H^{-1}+\|\Lambda-P\|_{U^s(I)}\right)^{1/K}
      +O(\sqrt X L^3/Y)=o(1). \tag{2}
\]
The last term counts proper quadratic prime powers for each fixed $k$ even by the crude bound up to $3X$. The linear prime is never replaced by a Gowers model.

## A1: The exact local mean, with both exceptional signs

Fix $k$, set $d_k=k(k-1)$ and $t=n+k$, so that the second entry is $t+d_k$. The $t$-interval has length $Y>X^{17/30+\epsilon'}$ for some fixed $\epsilon'>0$, with endpoints between $X$ and $2X$. Use [A012, (1)](pass-012.md) on this interval at base $X$, with progression moduli at most $D=\exp(L^{1/5})$.

We may synchronize the possible linear Page term there and the level-$w$ term as follows. A selected level-$w$ zero outside the narrower Page strip $1-\beta<c_0/\log(10D)$ contributes $O(\exp(-cL^{4/5}))$ in its power factor and can be suppressed here. A Page zero with conductor at most $w$ is automatically selected at level $w$ for large $X$. If the Page conductor $q_0>w$, there is thus no remaining quadratic correction, and the linear Page contribution only occurs for sieve moduli divisible by $q_0$; its total normalized cost is $\ll L^{O(1)}/\sqrt{q_0}$ by [A009](pass-009.md). Hence either no sign remains or the two signs use the same $q,\chi,\beta$. In the latter case replace both real factors $t^{\beta-1},(t+d_k)^{\beta-1}$ by $\theta=X^{\beta-1}$, including inside the linear integral. The uniform additive error $O(Y/X)$ here is harmless: $Y/X$ is power-saving and all sieve costs below are $X^{o(1)}$.

Impose each residue $t\bmod q$ legal for $t,t+d_k$ and sieve the divisors of $t+d_k$ among the primes $p\le w$, $p\nmid q$. In the absence of both signs use $q=1$ and both factors 1. For a squarefree sieve modulus $e$ there is exactly one reduced linear class modulo $qe$ per legal residue if $(d_k,e)=1$, and none otherwise, since $t$ is a prime exceeding $w$. Adjacent Bonferroni truncations about $L^{.05}$ give the following main expression after division by $Y$:
\[
 \frac W{\varphi(W)}\frac1{\varphi(q)}
 \sum_{\substack{a\bmod q\\(a(a+d_k),q)=1}}
 (1-\theta\chi(a))(1-\theta\chi(a+d_k))
 \prod_{\substack{p\le w\\p\nmid q}}
       \left(1-\frac{1_{p\nmid d_k}}{p-1}\right).\tag{3}
\]
Indeed $qe\le\exp(O(L^{.15}))<D$, and the number of terms including residues is $\exp(O(L^{.15}))$. The A012 error $\exp(-cL^{1/4})$ survives their sum. The product tail is $\le\exp(-c L^{.05}\log L)$ by the factorial bound since $\sum_{p\le w}1/(p-1)\ll\log L$; the legal-residue sum divided by $\varphi(q)$ is at most 4. These errors are $o(1)$ uniformly in $k$. The case $k=1$ needs no exclusion: the product outside $q$ then equals 1.

Average (3) over $1\le k\le H$. One can take the complete CRT average: first truncate the product at the same depth, average each bounded summand over a complete period $qe$ with error $O(qe/H)$ times its supremum, sum the errors (still $X^{o(1)}/H$), then restore the product using the same tail bound. With signs deleted, for each prime $p$ the number of pairs $(a,k)\bmod p$ with $a,a+d_k$ both units is
\[
 N_p=2(p-1)+(p-2)^2=p^2-2p+2.
\]
This counts the two shifts with $d_k=0$ separately. The local factor including normalization is $N_p/(p-1)^2=1+1/(p-1)^2$, both for primes dividing $q$ and outside it. Higher prime powers in $q$ lift uniformly.

The signs do not change the limit. At each odd $p\mid q$ the local character is the Legendre symbol $\chi_p$ by primitivity. On the same legal pairs the three sums of $\chi_p(a),\chi_p(a+d_k),\chi_p(a)\chi_p(a+d_k)$ are respectively
\[
 \chi_p(-1),\quad 1,\quad p.
\]
Indeed for nonzero shift the first two omit one sign each; use $\sum_k\chi_p(k(k-1))=-1$. The product sum over $a$ is $-1$ for nonzero shift, $p-1$ for shift 0. Both quadratic character identities follow by completing the square and counting $(u-v)(u+v)=c\ne0$ over the field. Divide by $N_p$, and bound each local mean at the 2-part by 1. By CRT each global signed moment in the expansion of (3), relative to the unsigned product, is at most
\[
 \prod_{\substack{p\mid q\\p\ {\rm odd}}}\frac{p}{N_p}=o(1)
\]
if the exceptional term occurs. Indeed the odd part is squarefree and the 2-part at most 8; the largest odd factor prime tends to infinity by the effective zero spacing for bounded conductors in A009. Every factor is $\le1$ and the factor at that prime tends to 0. Since $\theta\le1$, the mean tends to $\mathfrak C$ by absolute convergence. This proves (1) via (2).

## A2: A nonconcentration bound on the modeled rows

We need a second-moment bound, not just positivity of the mean. Write
\[
 C_w(n)=\prod_{p\le w}\frac{1-\nu_n(p)/p}{(1-1/p)^2},
\]
with $\nu_n$ as in [A001](pass-001.md). We prove $R_n\ll_\eta C_w(n)$ uniformly. For $p\le Z=H^{.01}$ forbid the class $-n$ in $k$, and also roots of $n+k^2$ if $p\le w$. These sieve conditions are necessary on the model support. Write $g(p)$ for the forbidden fraction, $c(p)=g(p)/(1-g(p))$, and extend both multiplicatively on squarefree products. Then $0<g(p)<1$, $g(p)\le3/p$.

For clarity, take $R=H^{.1}$ and indices squarefree, supported on primes $\le Z$, at most $R$. Put $G=\sum_l c(l)$, $y_l=\mu(l)c(l)/G$, and $\lambda_d=g(d)^{-1}\sum_{d\mid l}\mu(l/d)y_l$. These give $\lambda_1=1$, $|\lambda_d|\le c(d)/g(d)\ll(\log H)^3$. Bound the survivor count by squaring the sum of $\lambda_d$ over indices at which every prime divisor is forbidden for that $k$. CRT gives
\[
 H\sum_{d,e}\lambda_d\lambda_e g([d,e])+O(R^{2+o(1)})
 =H\sum_l y_l^2/c(l)+O(R^{2+o(1)})=H/G+O(R^{2+o(1)}).
\]
Here use $1/g((d,e))=\sum_{l\mid(d,e)}1/c(l)$ and inversion. Each CRT error counts at most $3^{\omega([d,e])}$ classes. Selecting primes independently with probabilities $g(p)$ gives product $d$ with mass $c(d)\prod(1-g(p))$ and expected log at most $(3+o(1))\log Z<\frac12\log R$. Thus $G\ge\frac12\prod(1-g(p))^{-1}$ by Markov. Finally
\[
 R_n\ll L\,\frac W{\varphi(W)}
    \left(\prod_{p\le Z}(1-g(p))+H^{-.8+o(1)}\right)
 \ll_\eta C_w(n),
\]
by Mertens and the uniform lower bound of A001; the possible sign factor costs at most 2.

The local factor $f_p$ in $C_w$ is $1+O(1/p)$ with complete mean $1+1/(p-1)^2$ over $n\bmod p$, by the same count $N_p$ using $a=n+k$. Thus $\mathbb E_{n\bmod p}(f_p^2-1)=O(p^{-2})$. Expand $C_w(n)^2=\prod(1+(f_p^2-1))$, truncate at $L^{.05}$ factors, and use the absolute factorial tail $\exp(-cL^{.05}\log L)$ since the sum of suprema is $O(\log L)$. Each period is $\le\exp(O(L^{.15}))$, so the averaged error from incomplete periods is $o(1)$ as before. CRT now gives $Y^{-1}\sum_{n\in J} C_w(n)^2\ll1$.

## Joint checks and limit

As a finite check, A2 independently enumerated the legal pairs for all 25 odd primes from 3 through 101 and confirmed the three character sums and the count $N_p$. This supplements the identities, not their proof.

The model has mean $\mathfrak C+o(1)$ and bounded second moment. Cauchy on $\{R_n\ge\mathfrak C/2\}$ gives a positive fraction of such rows. By (2) only $o(Y)$ can lose more than $\mathfrak C/4$ in transfer. Dividing the remaining true weight by $O(L^2)$ per pair gives the claimed abundance. This uses no second-moment transfer for the actual primes. To obtain the final interval statement take $2\eta=5/8+\epsilon$; the portion lost by rounding is $o(Y)$.

**Milestone: 50/100 (+0).** A positive proportion in each power-short interval controls gaps, not isolated misses. Neither (1) nor the model upper bound prevents one chosen integer from failing. After this pass, council and handoff only.
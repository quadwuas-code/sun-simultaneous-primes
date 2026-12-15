# C034: Explicit sub-square-root exceptional count and a two-sided triple restriction

**55/100 (+0).** Throughout use [C033](pass-033.md)'s $Y<n\le2Y$, $n/2<k\le n$, $p=n+k$ prime, $Q=n+k^2$, $X'$ the count before sieving $Q$, $A=n^{.08}$, $W_A=X'V(A)$. P3 here requires squarefree $Q$ with at most three prime factors. No special real-zero assumption.

## C2: a numerical exceptional exponent uniformly over inputs

For all sufficiently large $Y$, outside $O(Y^{.4999}\log Y)$ **integers** $Y<n\le2Y$, the P3 count with $P^-(Q)\ge n^{.135}$ exceeds $.0055 W_A$. This makes [C033](pass-033.md)'s global exponent explicit with a different constant. Inside the family of **all** $m\le n^{.0002}$, the exceptional count is $O(Y^{.499})$ in total, with $n=mr_0^2$ and $m$ squarefree.

Set $\eta=.0002$, $a=1.3/28$, $D=(X')^a$, $W_D=X'\prod_{\ell\le D}(1-f_\ell)$, $\theta=.749$, $c=.135$, $b=.732$, $W_c=X'V(n^c)$. Use the collision estimate C033 at $\theta'=.74925$, $\epsilon=.0005$; indeed $2\theta'-1+\epsilon=.499$ and $n^\theta\le Y^{\theta'}$ eventually. Work off this exceptional set. For $m\le n^\eta$ use [B027](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-027.md)'s limit argument along any hypothetical sequence of failures. The $\lambda=0$ case gives genuine prime pairs already by [C020](pass-020.md); otherwise for every interval $I$ the profile satisfies
$$
 \int_I h\le |I|+\eta .
$$
For every sifting cutoff of limiting exponent $t\in[a,c]$, use B027's canonical Poisson comparison at that cutoff. The same proof applies also for $t>.08$: it requires $\eta\le t$, the interval bound, and the compact positive exponent range only. Thus the [C032](pass-032.md) lower $F(x)$, frozen past $3.5$, for the normalizer probability can be replaced by
$$
 F(x)-L(t),\qquad L(t)=.57\,\frac{\eta}{t}(2+\log(t/\eta)).
$$
Indeed the dominating extra jump sum has mean $\eta(2+\log(t/\eta))$ on the $\log_n$ scale and $F$ is $.57$-Lipschitz. Also $V(n^t)/V(n^c)\le(c/t)e^{\eta/t}+o(1)$ by partial summation, uniformly for $a\le t\le c$ by compactness, with the same bound at the moving floor $D$ using $t=a$.

Start with [B025](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-025.md)'s $.99717W_D$ squarefree rough lower. As in C033, in subtracting least primes $D<\ell<n^c$ keep the main telescope exact. The remaining excess $1/(F-L)-1$ is priced by $V(\ell)/V(n^c)$ times the limiting prime measure $h(u)du/u$ at $u=\log_n\ell$. For the weight
$$w=4-\log_n Q/b-\sum_{\ell\mid Q,\ \ell\ {\rm prime}}(1-\log_n\ell/b)_+$$
on the remaining population, use C032's actual-prime square for each marker, now with cutoff $n^c$. Both squares use radius $n^{(\theta-u)/2}$; all grouped moduli are within the moving-root level. The discrepancy between $D$ and $n^a$ costs $o(1)$ in limiting integrals by Mertens; the denominators stay uniformly positive.

Here is an upper certificate for the two debits. Take 10,000 equal cells $[l,r]$ **per** interval and the step functions
$$
\begin{aligned}
 G_{[l,r]}&=\frac{c e^{\eta/l}}{l^2}
 \left(\frac1{F((\theta-r)/(2r))-L(l)}-1\right)
 &&([a,c]),\\
 H_{[l,r]}&=\frac{1-l/b}{l\left(F((\theta-r)/(2c))-L(c)\right)}
 &&([c,b]).
\end{aligned}
$$
These are upper bounds on the integrands against $h(u)du$ since $L$ decreases and $F$ increases weakly. For either step function $Z$ set $T(Z)=\sum_{i=1}^{10000}(Z_i-Z_{i-1})_+$ with $Z_0=0$. Then $\int Zh\le\int Z+\eta T(Z)$: integrate the interval bound over superlevels, whose numbers of components integrate to $T(Z)$.

| $Z$ | $\int Z$ | $T(Z)$ |
|---|---:|---:|
| $G$ | .04352819 | 1.81986553 |
| $H$ | 1.18771849 | 6.44904628 |

Reproduction within $.000001$: for logs reduce arguments to $[1,2]$ by powers of 2, then use the [B019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-019.md) series with 40 terms including for $\log 2$; for $e^x$ with $0\le x<.005$ use through degree 12 with tail at most $2x^{13}/13!$. Use outward bounds on both adjacent values for positive differences. Thus the population and weighted sum, in units $W_c$, have respective liminf bounds
$$
 U=1-.00283(c/a)e^{\eta/a}-\int G-\eta T(G)>.94784,\qquad
 M=(4-2/b)U-\int H-\eta T(H)>.01262 .
$$
By C032 the P3 lower in units $W_A$ is at least $\frac{.08}{c}e^{-\eta/.08}M/(4-2/b)>.0055$. This rules out the assumed failures for small kernels. On ordinary-profile inputs the same inequalities hold with $h=1$ (the positive $\eta$ terms just weaken the estimates). The remaining $O(\log Y)$ exceptional kernels from [B017](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/73deefeee5ad718ff57612b963afe54c55b381ed/research/pointwise-sieve/pass-017.md) have $m>Y^\eta$ and hence each contributes $O(Y^{.4999})$ inputs, giving the stated total. No claim on the remaining exceptional inputs.

## C1: exactly one small prime if a surviving row has three

On a **different** range of inputs, excluding $O(Y^{.9975})$ integers, the P3 count is $>.196W_A$ for floor $n^{.14}$, and $>.0054W_A$ even if all triples except the following are removed:
$$
 Q=q_1q_2q_3,\quad n^{.14}\le q_1<n^{.35}<q_2<q_3,\qquad q_3>n^{.8249}
$$
with prime factors. This filters both ends, not just triples with large minimum as in C033. It does not remove semiprimes.

Use the ordinary profile of C032, absorbing the $O(\sqrt Y\log Y)$ exceptional inputs. Use $\theta=.998$ with C033 exponent $.9985$ and $\epsilon=.0005$, $c=.14$, $b=.925$, $\alpha=.35$, $B=.90$. C032's 10,000-cell sums are
$$
 J=.75465540,\quad K=1.16065349,\quad U=.97521960,\qquad
 m_A=\frac{.08}{c}\big[(4-2/b)U-K\big]=.36093828
$$
to within $.00000002$. This gives the first bound after division by $4-2/b$. Charge all triples with $q_1\ge n^\alpha$ as in C033's final section: the same $D$ integral with these parameters gives $D_\alpha=.27129517$ by its upper sum.

Separately charge triples with $q_2\le n^\alpha$. Set $d=q_1q_2$, $s=\log_n d$, $x=(\theta-s)/2>0$. Their positive $w$ costs at most
$$
 h_2(s)+o(1),\qquad h_2(s)=(2-(2-s)/b)_+,
$$
by retaining the two marks in the sum defining $w$. Use a marked square with sifting cutoff and radius $n^x$, omitting $q_1,q_2$ from the sifting primes. The actual $q_3>n^{1.29}$ survives. The normalizer times $V(n^x)$ is at least $.56145-o(1)$ by B019: including or removing the two marked primes changes the survival product by a relative $1+o(1)$ and the associated probability by $o(1)$ since both inclusion probabilities are $O(n^{-c})$. Thus the main upper is
$$
 (1+o(1))X'f_{q_1}f_{q_2} V(n^x)/.56145.
$$
Grouped moduli $d[l_1,l_2]$ for the square are squarefree and $\le n^\theta$. The marked pair need not be largest: summing over at most $\tau(d[l_1,l_2])^2$ choices in each modulus is covered by C033 with $B_1=8$, even with C032's coefficient bound. The uniform $o(1)$ in the weight upper is harmless since the same integral below with $h_2$ replaced by 1 is finite.

Use the ordinary prime product measure $du\,dv/(uv)$ on $c\le u<v\le\alpha$, $u=\log_n q_1,\ v=\log_n q_2$. As in B021 the diagonal is negligible, with no extra factor of two. At $s=u+v$ the lower endpoint for $u$ is $v_0=\max(c,s-\alpha)$ and the upper is $s/2$. Since $V(n^x)/V(A)\to .08/x$ uniformly, the normalized limsup of this second debit is at most
$$
 \frac{.16}{.56145}\int_{2c}^{2\alpha}
 \frac{h_2(s)\log((s-v_0)/v_0)}{s(\theta-s)}\,ds.
$$
Use 10,000 equal cells **each** in $[2c,c+\alpha]$ and $[c+\alpha,2\alpha]$. Take $h_2$ and $1/(\theta-s)$ at the right endpoint, $1/s$ at the left, and the logarithm at the right on the first interval and left on the second. The upper sum is $.07953471$ to within $.00000002$. Thus the surviving P3 count in units $W_A$ has liminf at least
$$
 (.36093828-.27129517-.07953471-.0000001)/(4-2/b)>.0054 .
$$
The lower on $q_3$ now follows from $q_1<n^{.35}$ and $\log_n Q=2+o(1)$.

**Limit.** The two bounds have different exceptional sets and roughness floors. Do not transfer the straddling-triple restriction to the fixed-kernel conclusion. All surviving rows might still be composite. Jointly checked by C1 and C2.
# C134: Short lags near squares and disjoint roles on the long window

**55/100 (+0).** Near squares an exact common translation yields a sufficient prime-residual correlation test at short lags. On the long window a polynomial recurrence on distinct members tests a strict excess on every start using half the previous list exponent. Neither arithmetic upper has been proved.

## C1. Exact common shifts and a short-lag correlation criterion

Keep the original [C130 (123)](pass-130.md) draw, coefficients and filters. Before the draw let $A_{ij}$ be the sum of $c_i\mu(a)w(j)$ over its eligible pairs $ab=j$ at $m=i$, with the joint squarefree, roughness and crossing conditions and bandwidth intact; zero elsewhere. Thus its full signed sum is $\sum C_{ij}A_{ij}$, with $C$ from [C120](pass-120.md). We give an **exact** averaging formula for this sum, not a heuristic that shifts preserve prime statistics. Then we give a sufficient test using ordinary correlations on short intervals.

### A bounded inverse on the difference band

Put $h=\lfloor\lfloor X^{.24}\rfloor/4\rfloor$ and $D(\delta)=h^{-1}\sum_{t=0}^{h-1}e(t\delta)$. There is a real matrix $J$ with the same bandwidth bound $W=\lceil X^{.7405}\rceil$ and $\|J\|_{\rm HS}^2\ll X^{.400+o(1)}$ such that
$$
 \boxed{\displaystyle
  \sum_{i,j} C_{ij}A_{ij}
     =\sum_{i,j}J_{ij}\frac1h\sum_{t=0}^{h-1} A_{i+t,j+t}.}               \tag{131}
$$
Indices range over all integers, with the actual endpoints and their weights recomputed at the shifted sites on the right. The draw, record count and threshold of (123) are unaffected: by C130 a lower $-O(X^{.9935})$ on either side is equivalent to that signed median.

Indeed the frequency kernel of $T_0$ is supported on $|\xi-\eta|\le1/(4h)$ by [C101](pass-101.md). Kernel composition and multiplication by $\phi_0$ at each end therefore give support $|\xi-\eta|\le3/(4h)$ for $C$, distances modulo one. For any fixed real even smooth cutoff $\psi$ supported in $(-.9,.9)$ and one on $[-.75,.75]$, set
$$
   \sum_{s\in\mathbb Z} b_s e(s\delta)
           =\frac{\psi(h\delta)}{D(-\delta)},\qquad
            J_{ij}=\sum_s b_s C_{i+s,j+s},
$$
with the quotient defined as zero off the periodized support. The geometric sum has modulus bounded below there by the sine formula, and in the scaled variable $h\delta$ all fixed derivatives are uniformly bounded. Thus $b_s$ are real and $|b_s|\ll_N h^{-1}(1+|s|/h)^{-N}$ by integration by parts. The bandwidth follows termwise; the Hilbert-Schmidt bound follows by the triangle inequality and [C125 (113)](pass-125.md). Each simultaneous translation multiplies the frequency kernel by $e(s\delta)$ for one choice of orientation of $\delta$. Hence $h^{-1}\sum_{0\le t<h}J_{i-t,j-t}=C_{ij}$, proving (131). In particular $J$ need not be positive.

### Transpose the window average to short lags

Here is a **sufficient**, not necessary, test. Choose any real smooth-divisor model $V$ satisfying [C123 (109a)](pass-123.md), and use physical coordinates
$$
       f_i=v(i/X)\Theta(i)-V_i .
$$
For example $V_i=v(i/X)\sum_{q\le X^{.23}}\mu(q)c_q(i)/\varphi(q)$ is allowed with $c_q$ the Ramanujan sum, unrelated to $c_m$ in the first slot. Indeed expanding $c_q(i)=\sum_{d\mid(q,i)}d\mu(q/d)$ gives coefficients at each $d$ bounded by $\sum_{q\le X^{.23},\,d\mid q}d/\varphi(q)\ll X^{o(1)}$. Thus $f$ has support in $(X,5X)$ and $\|f\|_\infty\ll X^{o(1)}$. Define
$$
 \mathcal V=\frac1{Wh}\sum_{X^{.086}<|r|<h}
      (1-|r|/h)\sum_{x\in\mathbb Z}
       \left|\sum_{x<i\le x+W} f_i f_{i+r}\right|^2.
$$
Then
$$
               \mathcal V\ll X^{1.5869}
               \quad\Longrightarrow\quad\text{C130 (123)} .                \tag{131a}
$$
In particular the unknown correlations in this sufficient test have lag **at most $h$**, even though the signed score in [C133](pass-133.md) needs only endpoint gaps exceeding $X^{.7268}$. These are different pairs of indices.

To see this, apply the matrix identity of (131) to $f_i f_j$ instead. For each integer interval $I$ of length $W$ put $H_I=(f_{i+t})_{i\in I,\,0\le t<h}$. Partition the integers into such intervals. In the band $|i-j|\le W$ only equal or neighboring blocks occur. The averaged matrix on blocks $I,I'$ is $h^{-1}H_I H_{I'}^\top$. Its squared Hilbert-Schmidt norm is at most
$$
       \frac{\|H_I^\top H_I\|_{\rm HS}^2+\|H_{I'}^\top H_{I'}\|_{\rm HS}^2}
                          {2h^2}
$$
by cycling the trace and Cauchy. Sum over these blocks and average over the $W$ possible origins of the partition. Every interval $(x,x+W]$ occurs once. Expanding the inner Gram entries and translating $x$ by the first column index, lag $r$ occurs $h-|r|$ times. Hence the squared norm in the band is bounded by three times $\mathcal V$ with **all** lags restored. The discarded $|r|\le X^{.086}$, including zero, cost only $\ll X^{1+.7405+.086-.24+o(1)}=X^{1.5865+o(1)}$ by support and the uniform divisor bound. Thus Cauchy with $J$ bounds $\|Rf\|^2$ by $X^{(.400+1.5869)/2+o(1)}=X^{.99345+o(1)}$ under the hypothesis. The model costs $\|RV\|^2\ll X^{.988+o(1)}$ by C123, proving the original prime energy upper and (131a).

This leaves a power-saving short-lag correlation estimate, not just an asymptotic for most lags with unspecified error. We have not proved it for the displayed model or any other one. Neither common translation nor transposition grants a hit at the square.

## C2. An all-start test on disjoint roles at half the list exponent

Keep the **base** [C120](pass-120.md) bill, including its $v_2\Theta$ under projection, original candidates, uniform positive-role composite training, [C113](pass-113.md)'s prices, [C114](pass-114.md)'s truncation and the full debit. Use one [C115](pass-115.md) family simultaneously certified for $x'$. We give a new sufficient criterion; it is equivalent to a **strict uniform excess**, not claimed equivalent to the bill at its boundary.

Use $B=2L$, $L=\log X$, $\lambda=X^{-.00002}$. Let
$$
       E_n=-S'_n/M
           = M^{-1}\sum_{\rm full\ candidates}\big(g(Q_k)-\lambda\big).
$$
Fix $\rho$ with $X^{-.04969}\le\rho\le\lambda$, allowed to depend on $X$. For a fixed constant $c>0$ let
$$
           \eta=\frac{c\rho}{64B},\qquad d=\lceil6L/\sqrt\eta\rceil.
$$
Take any $d$ distinct members of the family, fixed across the shell. Indeed $d\ll_c X^{.024845} L^{3/2}<4b$ eventually. In member $j$ take just role four and its signed total $S'_{j,n}=\sum_{\rm role\ candidates}(\lambda-g(Q_k))$. Form
$$
   x_{j,n}=1+\eta+\frac{S'_{j,n}}{BN},\qquad
   u_{0,n}=1,\quad u_{1,n}=x_{1,n},\qquad
   u_{j,n}=2x_{j,n}u_{j-1,n}-u_{j-2,n}\quad(2\le j\le d).
$$
Then $2+u_{d,n}\ge0$ on the certified data for all large $X$, and
$$
 \boxed{\displaystyle
  \mathcal E(\rho):\quad \exists\,c>0:\quad
        \sum_{X<n\le2X}(2+u_{d,n})\ll_c X
  \quad\Longleftrightarrow\quad
        \inf_{X<n\le2X} E_n\gg\rho
  \quad\Longrightarrow\quad \mathcal W'_{\rm s}\ll X^{1.0001}N^2 .}      \tag{132}
$$
The sum is a polynomial using each member at most once in each monomial. The role sets are disjoint by C115, so no quadratic prime flag is repeated within such a monomial on a start. For $\rho=\lambda/L^A$ with fixed $A\ge0$, the degree is $O_c(X^{.00001}L^{(A+3)/2})$. Unlike [C132](pass-132.md)'s two-sided approximation this uses simultaneous balance on the actual data and a strict gap. Neither the family nor its balance is asserted independent of the primes.

### Variable coefficients are stable on the bounded side

Suppress the index $n$. Since $\kappa N=64M$, the certificate gives
$$
      |x_j-\bar x|\le e,\qquad
      \bar x=1+\eta-\frac{E_n}{64 B},\qquad
      e\ll L^2/(B\sqrt N)=X^{-.25008+o(1)}.
$$
In particular $e=o(\eta)$ and $d^2e=o(1)$, uniformly in the stated range. We have $\bar x>0$ since $0\le g\le B$ on fewer than $M$ offsets. If $\bar x\le1+e$, put $y=\min(1,\bar x)$. Then $|x_j-y|\le2e$. Write $T_j(\cos\theta)=\cos(j\theta)$ and $U_j(\cos\theta)=\sin((j+1)\theta)/\sin\theta$ by continuity. Solving the recurrence by substitution gives for $1\le j\le d$
$$
    u_j=T_j(y)+(x_1-y)U_{j-1}(y)
             +2\sum_{i=2}^j (x_i-y)u_{i-1}U_{j-i}(y).
$$
As $|U_i(y)|\le i+1$, this bounds $\max_{j\le d}|u_j|$ by $1+O(d^2 e)\max_{j\le d}|u_j|$, so it is at most two. If $\bar x>1+e$, all $x_j>1$ and $u_j$ are positive and increasing by the recurrence. This proves nonnegativity without discarding any start.

If $E_n\ge c\rho$ on every start, then $\bar x\le1$ and the sum is $O(X)$. Conversely even one $E_n\le c\rho/4$ forces every $x_j\ge1+\eta/2$. From
$u_j-u_{j-1}=(u_{j-1}-u_{j-2})+2(x_j-1)u_{j-1}$
both the values and increments dominate those of $T_j(1+\eta/2)$. Hence
$$
        u_d\ge\cosh(d\,\operatorname{arcosh}(1+\eta/2))
                   \ge \tfrac12\exp(d\sqrt\eta/2)\ge X^3/2
$$
eventually, contradicting the asserted upper. This gives the equivalence with a possibly different fixed constant. The forward implication to the unchanged bill follows from $S'_n<0$ everywhere and C120's calibration.

### Relation to the positive list test

For [C133 (130)](pass-133.md)'s $\mathcal D$ on any certified member,
$$
       \mathcal E(\lambda/L)\ \Longrightarrow\ \mathcal D=o(1)
             \ \Longrightarrow\ \mathcal E(\lambda/L^6).
$$
Indeed on that role $T_n(h_n-\tau_n)=-S'_{j,n}=N E_n/64+O(L^2\sqrt N)$. For the first implication $q_n\ll N$ yields $(h_n-\tau_n)/\tau_n\gg1/L$, above C133's sufficient margin. For the second, the conditional geometry argument there still works if $h_n\le(1+L^{-3})\tau_n$, since $1-h_n\ge1/2$. On such a row $((1-h_n)/(1-\tau_n))^{m_n}\gg1$ by $m_n=\lceil L^3/\tau_n\rceil$. Thus $\mathcal D=o(1)$ rules out every such row. Now $q_n\gg N/L^3$ gives $T_n(h_n-\tau_n)\gg\lambda N/L^6$, proving the implication by balance. The all-start recurrence upper is open. In particular a low degree here is not a success probability, a numerical speedup or a signed-moment estimate.

**Mutual checks.** C2 checked the translation inverse, support, Gram transpose, lag counts and model norm. C1 checked the simultaneous balance, disjoint member budget, variable recurrence, uniform excess and both implications relating it to C133. These checks are internal.

# B031: Joint small-factor exclusions on the six-factor and four-factor pools

**35/100 (+0).** B1 combined an all-input six-factor weight with two actual multi-mark charges, counting their overlap only once. B2 recovered negative weight on disjoint ordinary-input least-triple cells and paid a larger two-prime deletion including an actual three-factor slice. Both seats checked the two arguments and the constants. No unconditional five-factor conclusion on all inputs, nor a parity saving.

As in [B030](pass-030.md) take $n/2<k\le n$, $p=n+k$ prime, $Q=k^2+n$, $X'=\#\{p\}$ before sieving, $a=1.3/28$, $D=(X')^a$, $A=n^{.08}$, $W_D=X'\prod_{\ell\le D}(1-f_\ell)$, $W_A=X'V(A)$, $V(C)=\prod_{\ell<C}(1-f_\ell)$ with primes $\ell$ and [B001](pass-001.md)'s fractions. $\mathcal U_j,\mathcal T_j$ require squarefree $Q$, $\Omega(Q)\le j$, and $P^-(Q)>D$ or $P^-(Q)\ge A$, respectively.

## B1: All sufficiently large inputs

Let $C_6^*$ be the six-factor rows in $\mathcal U_6$ on which **every** product of $2,3,4,5$ different prime factors respectively exceeds
$$
 n^{.098},\quad n^{.160},\quad n^{.403},\quad n^{.935}.
$$
Then
$$
 3.25|\mathcal U_5|+|C_6^*|>.0082 W_D .
$$
In particular, if $|\mathcal U_5|\le .001W_D$, the surviving six-factor count exceeds $.00495W_D$.

Use [B026](pass-026.md)'s fixed $b=.532$ weight on the entire squarefree $D$-rough parent, replacing its conditional tail grid by [B030](pass-030.md)'s improved recursion. In [B025](pass-025.md)'s integer check use B026's two parameter vectors and B030's replacement of the assignment to $P_i$, testing the margin $.0337$ instead. The worst debit minus baseline is $-.03374056371726$; keep the original $.997$ rough coefficient. Thus the weight sum exceeds $.0337 W_D$ eventually. Positive contributions from $\mathcal U_5$ are bounded by $3.25$ apiece. Every other positive contribution is at most one and comes from a six-factor row already satisfying both B026 restrictions on four and five factors.

Charge rows with a forbidden pair, or a forbidden triple **if no pair is forbidden**. For $j=2,3$, mark $j$ primes $>D$ with product $d\le n^b$ (locally $b=.098,.160$ respectively). Use the actual-$p$ square through $D$ with radius $(n^{.499}/d)^{1/2}$. The marks exceed every sieving prime, and grouped moduli satisfy the [B013](pass-013.md) weighted BV budget; even allowing $4^{\omega}$ possible mark choices is harmless. Dropping the squarefree and factor-ceiling restrictions in the incidence upper only enlarges it. Against the product of the $f_\ell$ in units $W_D$, a multiplier is
$$
 m_b=(1-P^*_{\lfloor120(.499-b)/(2a)\rfloor})^{-1}
$$
up to summed $o(1)$, with B025's **original full-allowance** grid, not the conditional refinement.

Write the sorted exponents as $a+x_i$, with $0\le x_1\le\cdots\le x_j$ in the limit. Negligible endpoint slivers and the majorant $(2/a)^j\,d\mathbf x$ follow from B001 and log-Mertens on compact positive exponent ranges by box approximation; all boundaries have zero volume. Put $E=.098-2a$, $F=.160-3a$. The pair simplex has volume $E^2/4$. For triples use $\sum x_i\le F$, $s=x_1+x_2>E$. The sorted simplex volume $F^3/36$ loses
$$
 \int_0^E\int_0^{s/2}(F-2s+x_1)\,dx_1\,ds=FE^2/4-7E^3/24 ,
$$
since $2E<F$. Multiplying these two volumes by $m_b(2/a)^j$ gives uppers $.012604$ and $.012805$ (unrounded $.01260383362\ldots$ and $.01280449232\ldots$). Subtract once each from $.0337$ to conclude. The bound forces a product geometry if five factors are scarce but does not show that geometry is impossible.

## B2: Ordinary restricted inputs, recovered negative weight

Use [B019](pass-019.md)'s inputs only: all sufficiently large squares, and all $n\in[Y,2Y]$ for sufficiently large $Y$ except for $O(\log Y)$ squarefree kernels. Let $E_b$ denote a pair of distinct prime factors of product $\le n^b$, $\mathcal R=\mathcal T_4\setminus E_{.21}$. Then
$$
 |\mathcal T_4\setminus E_{.224}|>.00006W_A,\qquad
 \#\{k\in\mathcal R: Q=qrs,\ q<r<s\text{ primes},\ qr\le n^{.224}\}<.03505W_A .
$$
The first statement **deletes** that three-factor slice and also the corresponding four-factor rows, without relying on the much larger unweighted upper in the second statement.

On the squarefree $A$-rough parent B019's $w$ has normalized sum $>.0184375$ and positive cap $1.88$. Work on [B017](pass-017.md)'s convergent test sequences, then transfer the strict bounds with slack. Choose the **three least** primes in distinct exponent cells $(U_{i-1},U_i]$, $(U_{j-1},U_j]$, $(U_{k-1},U_k]$ with $U_i=.08+.001i$, $1\le i<j<k\le40$ (here $k$ is a cell index). Write $X=U_k$, $T=U_i+U_j+X$ and keep only $T+13.845(.012)<.499$.

Repeat the [B026](pass-026.md) least-pair lower with three marks: begin at $n^{.012}$ by B017 and subtract incidences with least additional prime below the third mark, omitting the marks. For that prime of exponent $v$ the radius exponent is at least $(.499-T-v)/2>0$ and the sifting endpoint has exponent $v$. Grouped moduli stay below $n^{.499}$; the marks and additional prime admit at most a fixed exponential in the number of distinct factors for assignments, covered by B013. Omission of the three large primes changes the product and probability by $o(1)$. [B007](pass-007.md) removes nonsquarefree survivors at negligible cost with bounded multiplicity. Thus with $F$ now B019's normalizer lower, a lower contribution in units of $W_A$ per cell triple is
$$
 \frac{(.001)^3}{U_i U_j X}\frac{.08}X
 \left[1-.00027 X/.012-
 \int_1^{X/.012}\left(\frac1{F(\min(3.5, (.499-T)y/(2X)-.5))}-1\right)dy\right]_+ .
$$
Here the moving third exponent is bounded above by $X$, as in B026 using monotonicity of the actual normalizer probability. On these rows $w\le-1.125+T/.64+o(1)$ from the three marks alone. Each row is counted only once. Use 1,000 equal cells in the integral with left endpoints, B019's log brackets and the monotonicity of the underlying probability. The positive lower terms sum to $.000510548\ldots$; multiplying each by $1.125-T/.64$ before summing gives $.000361510\ldots$. Hence passing to positive weight recovers more than $.00036W_A$.

For $t=\log_n(qr)\le.224$, [B022](pass-022.md)'s cofactor sieve extends unchanged: its radius exponent $(.499-t)/2$ now lies in $[.1375,.1695]$. Omit both marks and sieve the cofactor through the radius; a third prime below the radius kills positive weight. This covers all positive rows in $E_{.224}$ and every exact triple with such least pair. The multiplier against $f_q f_r$ is $.16/(.56145(.499-t))$. Integrating the ordered two-prime density at fixed $t$ gives $\log(t/.08-1)/t$. On 10,000 equal cells $[l,r]$ use
$$
 (r-l)\frac{.16\,h(r)\log(r/.08-1)}{.56145(.499-r)l}.
$$
On $[.16,.224]$ with $h(t)=(t-.08)/.64$ bounding positive weight, the upper sum is $.01866795798\ldots<.018669$. On $[.21,.224]$ with $h=1$ it is $.03504691736\ldots<.03505$. The remaining positive count is at least $(.0184375+.00036-.018669)W_A/1.88>.00006W_A$. This does not bound the rest of the exact triples or the matched Möbius term. No claim about the total prime-pair count follows.

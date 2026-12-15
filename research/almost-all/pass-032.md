# A032: Matched switching for the prescribed local class

**Joint proposed deduction.** Keep [A031](pass-031.md)'s notation and hypotheses: fixed squarefree $m>0$, $L=\log X$, $X<mr^2\le 2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$. Work in any of [A030](pass-030.md)'s logarithmically shortened rectangles with its product bump $W_X$ and $I_X=\iint W_X\,dr\,dk$. Impose one legal pair $(r,k)\equiv(a,b)\bmod W$ with squarefree $W\le L^A$, $((ma^2+b)(ma^2+b^2),W)=1$. All constants below are uniform in these rectangles and classes at fixed $m,A$ and bump. We replicate the switched deduction of [A029](pass-029.md) and [A030](pass-030.md) and extend its positive mass to each such class. This is a weighted aggregate, not a pointwise result.

## A1: The switched distribution with the extra modulus

For each labelled tuple mask $\lambda(P)$ of A029 or either additional triple in A030, put $U(P,r)=W_X(P-mr^2+r\sqrt{-m})$, $N(P)=\int U(P,r)dr$, $c_0=ma^2+b$, and
\[
 M_c=\frac1W\sum_{P\equiv c_0\bmod W}\lambda(P)N(P).
\]
The tuple conditions, including weights, are unchanged except for the residue and the row factor $1/W$. For squarefree $d\le X^\delta$ coprime to $W$ with all prime factors $<X^{\delta/2}$, the proposed distribution is
\[
 \sum_d B^{\omega(d)}
 \left|\sum_{\substack{P\equiv c_0\bmod W,\,r\equiv a\bmod W\\d\mid mr^2+(P-mr^2)^2}}
    \lambda(P)U(P,r)-g_*(d)M_c\right|
 \ll_{N_0,B} I_X L^{-N_0}
\]
for arbitrary fixed $N_0$, $B\ge1$, suppressing the field and window parameters. The conditional density $g_*$ is as below. The levels are $\delta=.15$ for both A029 and the nearly equal triples, $.13$ for extreme triples. Each prime dividing $Wd$ is smaller than $X^z$, $z=.0808$; it is not necessary that the modulus itself be this small.

* **Poisson.** At fixed $P$ use rows modulo $Wd$. The prefactor is $1/(Wd)$ and frequency $h$ contributes
\[
 e(ha\overline d/W)\, R_d(P,h\overline W)\,\widehat U(P,h/(Wd))
\]
in A029 notation, with the inverses in the corresponding CRT factors, $e(t)=\exp(2\pi i t)$. A factor at modulus one means 1. At $h=0$ the all-principal $d$ coefficient gives exactly $g_*(d)M_c$. For nonprincipal support $q>1$ in $d$, summing coefficients over $d$ including $1/d$ costs at most $L^{O(1)}q^{-3/2+\epsilon}$ per character as in A029. The additional restriction $P\equiv c_0\bmod W$ is an average of characters modulo $W$. By CRT the combined characters modulo $Wq$ are nonprincipal. Use [Siegel–Walfisz on one prime slot](https://arxiv.org/pdf/1603.00743#page=10) at $q\le L^C$, arbitrary log savings, partial summation against $N$; above that split use fixed-phase character orthogonality and Cauchy on the bilinear groups of sizes $Y_1,Y_2$ below. Indeed $Wq\le\min(Y_1,Y_2)$, so the sum of absolute values of separated products over these characters costs $O(Y_1Y_2)$ up to logs. Fourier separation of $N(P)$ costs $X^{-.01}L^{O(1)}$. Summing $q^{-3/2+\epsilon}$ beyond the split pays any remaining fixed logs for large $C$.
* **Mixed coefficient.** For $h\ne0$ the $d$ character coefficient is $\ll_\epsilon d^{-1/2+\epsilon}(d,h)^{1/2}$, also for $d=1$ or $d\mid h$. In fact the CRT unit does not change the local vanishing of $h$. At split primes, on each line $k=cr$ set $r=1/u$, $w=-m/c$. Then $mr^2+cr=-c(w-u)/u^2$. For $f=U-u$ the multiplicative expression $f(w)/f(0)^2$ and additive expression $-f'(0)/f(0)$ give exactly the two arguments up to the scalar $-c$. They define a character modulo $U^2(U-w)$; its components can be tested independently by CRT. Unless both the multiplicative character is principal and the additive frequency zero, the [function-field RH degree-one bound](https://arxiv.org/pdf/1903.05491#page=20) gives $2\sqrt p$ per line as in A029; repeated modulus is allowed. Otherwise use the trivial bound. Division by $p-1$ and multiplication give the claimed bound.
* **Heights.** After taking out $X^{-.01} e(-h\sqrt{P/m}/(Wd))$ the smooth amplitude has fixed derivatives costing only fixed log powers. This follows by using $t=(P-mr^2)/X^{.49}$, $v=P/X$, so $r=\sqrt{X/m}\sqrt{v-X^{-.51}t}$ and $(r-\sqrt{P/m})X^{.01}$ has $t$ derivative bounded away from zero in magnitude. Repeated integration by parts truncates at $|h|\le Wd X^{.01+\epsilon}$. For $F=|h|\sqrt X/(Wd)$, the Mellin coefficients in $\log v$ are $O(F^{-1/2}L^{O(1)})$ on heights $|\tau|\le C_m F$ by second derivative, rapidly decreasing outside by integration by parts. Split prime slots into dyadic intervals restricted to the prescribed ranges; order the **intervals**, not the primes. The two groups in A029 (outer two versus middle two for four, largest two versus other three for five) give $Y_1Y_2\asymp X$, $\max Y_i\le X^\kappa$, $\kappa=.620$. For triples take the largest interval alone and use $\kappa=.668$ or $.710$ for the respective cases as in A030. Grouped tuple coefficients are bounded by the fixed factorials.
* **Summation.** Cauchy in the joint variables $(\chi\bmod Wd,\tau)$ uses the integrated second moment $(Wd F+Y\log(2Y))\sum|c_n|^2$ up to constants for coefficients on $n\asymp Y$. This follows by orthogonality: for distance $jWd>0$ the height integral is $O(Y/(jWd))$, and the diagonal uses the full height. Thus before restoring $X^{-.01}/(Wd)$ the bound is, up to $X^{O(\epsilon)}$,
\[
 \frac{\sqrt{(d,h)}}{\sqrt{dF}}
 \sqrt{(WdF+Y_1)(WdF+Y_2)Y_1Y_2}
 \ll \sqrt{W(d,h)}\big(X^{.75}|h|^{1/2}+X^{(1+\kappa)/2}\big).
\]
Here $WdF=|h|\sqrt X$. Summing using $\sum_{h\le H}\sqrt{(d,h)}\le H\tau(d)$ gives exponents $.755+1.5\delta$ and $(1+\kappa)/2+\delta$ up to arbitrarily small losses. These are respectively $(.980,.960)$, $(.980,.984)$ and $(.950,.985)$ for the three shape groups, strictly below $.99$. This proves the stated remainder.

Finally $M_c\sim I_X\mathcal V/(LW\varphi(W))$ for each shape of volume $\mathcal V$. Once the other slots are fixed, the last prime lies in a single unit class modulo $W$, since the other slots are automatically coprime to $W$. Siegel–Walfisz applies on its polynomial scale and gives the factor $1/\varphi(W)$; the uniform real-volume details follow next.

## A2: Independent tuple accounting and moving normalization

Use $g_*$ of [A029](pass-029.md), the conditional probability of $Q=0$ given $P\ne 0$ locally. For split $p\nmid 2m$, the two lines $k=cr$, $c^2=-m$, each have $p-2$ points with $P\ne0$. At inert primes or $p\mid 2m$ the count is zero. Hence with $J(W)=N_{PQ}(W)$ the number of joint unit classes modulo $W$,
\[
 J(W)=W\varphi(W)\prod_{p\mid W}(1-g_*(p)).
\]
A031's pre-switch lower bound uses $T_c V_c(Z)\sim TV(Z)/J(W)$, because deleting the $W$ primes from $V$ contributes $\prod_{p\mid W}(1-b(p))^{-1}$. The switched local factors must produce that **same** divisor.

### Truncated Selberg sum

Take $\delta=.15$ or $.13$ as in [A030](pass-030.md), and let $D_0=X^{\delta/2}$. The Selberg divisors use primes $p<D_0$ outside $W$. Write $h(p)=g_*(p)/(1-g_*(p))$ and extend to squarefree integers. For $t\le D_0$ write $G(t)=\sum_{d\le t} \mu^2(d)h(d)$ with primes $<D_0$, and $G_W(t)$ with primes of $W$ also omitted. A useful one-sided argument removes any need for a **uniform** asymptotic in varying $W$:
\[
 G(D_0)=\sum_{a\mid W}h(a)G_W(D_0/a)
 \le G_W(D_0)\prod_{p\mid W}(1-g_*(p))^{-1}.
\]
All $p\mid W$ are below $D_0$ for sufficiently large $X$. For the unrestricted sum $G(D_0)\sim F_m^{-1}\log D_0$ as in A029: locally $h(p)=(1+\chi_K(p))/p+O_m(p^{-2})$, and multiplying $1+h(p)U$ by $(1-U/p)(1-\chi_K(p)U/p)$ gives an absolutely summable correction with logarithmic moment. The two removed factors have convolution sum $L(1,\chi_K)\log D_0+O_m(1)$ by bounded partial sums of the nonprincipal quadratic character and harmonic summation. The combined constant is $\prod_p (1-1/p)/(1-g_*(p))=F_m^{-1}$ by local counting. Omitting a prime exactly at $D_0$ changes the sum by $o(1)$.

Consequently the switched prime weight for any indicated shape of volume $\mathcal V$ costs at most
\[
 \frac{(1+o(1))L}{G_W(D_0)}
 \frac{I_X\mathcal V}{L W\varphi(W)}
 + o\!\left(\frac{I_X}{LJ(W)}\right)
 \le \left(\frac{2\mathcal V}{\delta}+o(1)\right)
 \frac{F_m I_X}{LJ(W)} .
\]
Here we use the nonnegative Selberg square of A022 on $Q$, paying $\Theta(Q)\le(1+o(1))L$, and A1's distribution with divisor weights. As $TV(Z)\sim F_m e^{-\gamma} I_X/(.08 L)$, the final unit is exactly $.08e^\gamma T_c V_c(Z)$ asymptotically. In particular the extra divisor is not $W^2$ in general.

### Multiplicities and numerical replay

On the positive support $(1-\ell/2)_+$, with $\ell$ counting primes of $P$ at most $X^y$, $z=.0808$, $y=.210$, six factors are impossible since $z+5y>1$. On squarefree $P$ each $j$-tuple has $\ell!(j-\ell)!$ orderings within its two groups; repeated-prime tuples in the upper bound are harmless. All-large five-factor products are absent. Thus the four- and five-factor volume has the three terms of A029 (V), with denominators $24,12,48$ respectively. To check the scaling, the last large prime contributes $I_X/(a_0 L(1-\log_X a_0))$ times its progression factor, where $a_0$ is the product of the others. Reciprocal prime sums over the remaining slots give $\prod dt_i/t_i$; scaling $j$ large exponents by $y$ leaves the single factor $1/y$ since one variable is eliminated against the sum. For the moving rectangle, $\int N(P)dP=I_X$ exactly, $\|N\|_\infty+\operatorname{Var}(N)\ll X^{-.01}L^{O(1)}$; the last-prime partial summation error at any fixed log saving beats both $X^{.99}/I_X$ and $\varphi(W)$ by taking sufficiently many log powers. Near a slot boundary use the nonnegative integral bound $O(I_X/(a_0 L\varphi(W)))$ plus that same error. This makes the shrinking-window argument relative rather than an absolute $o(X^{.99})$ estimate.

For an independent **two-sided** calculation, let $D_1(t)=1/t$ for $t\ge1$, $D_j(t)=j t^{-1}\int_{j-1}^{t-1}D_{j-1}(s)ds$ for $t\ge j$, and zero below the respective threshold. On $[i/N,(i+1)/N)$, an upper bound takes the numerator at the right and denominator at the left; a lower bound reverses those choices. The following integer calculation rounds outward at every step, with $z=202/2500$, $y=525/2500$ and $y-z=323/2500$. The final two integrals range over $a\in[z,y]$, so each cell uses the minimum or maximum over all intersected cells of $(1-a)/y$.

```python
N, S = 8192, 10**18
def bounds(upper):
    def q(a,b):
        return (a+b-1)//b if upper else a//b
    D = {1:[q(N*S, i+(not upper)) if i>=N else 0 for i in range(5*N)]}
    for j in (2,3,4):
        c = 0
        D[j] = [0]*(5*N)
        for i in range(j*N,5*N):
            t = D[j-1][i-N]
            D[j][i] = q(j*(c+(t if upper else 0)), i+(not upper))
            c += t
    def shape(j, den):
        s = 0
        for i in range(N):
            lo, hi = [(2298*N-323*k)//525 for k in (i+1,i)]
            h = (max if upper else min)(D[j][lo:hi+1])
            s += q(h*323*2500,(202*N+323*(i+(not upper)))*525*den)
        return s
    return [q(2500*D[4][2500*N//525],24*525),shape(3,12),shape(4,48)]
for upper in (False, True):
    a = bounds(upper)
    print(upper, a, sum(a))
```

The lower and upper totals in units of $10^{-18}$ are $104090334492404269$ and $104176755499614465$. Hence $\mathcal V<.104177$. For the two triple debits on this same sample, A030's areas use respectively the all-large weight $1/6$ on the labelled triangle of side $.041$ and the single small weight $1/2$ on the uniquely labelled extreme triangle of side $.0092$. The products in the denominators are at least $.347^2(1-2\cdot.347)$ and $zy\cdot.700$. This gives $\mathcal V_{\rm eq}<.003802$ and $\mathcal V_{\rm ext}<.001782$. Therefore the retained mass in units $T_cV_c(Z)$ has liminf at least
\[
 .08e^\gamma\left(1.487-\frac{2(.104177+.003802)}{.15}
 -\frac{2(.001782)}{.13}\right)>.0028.
\]
This weights offsets with genuine prime $Q$ and squarefree $P$ of at most three prime factors, least at least $X^{.0808}$ and at most one $\le X^{.210}$. If there are three, the largest lies strictly between $X^{.347}$ and $X^{.700}$. Nothing here forces the linear partner to be prime or every row to succeed.

**Mutual checks.** A2 checked A1's CRT phase, exceptional mixed coefficient, dyadic grouping and full character–height bound. A1 checked A2's matched Selberg factors and independently reran the outward-rounded integer volume code. This is a proposed research deduction, not external verification.

**Milestone 50/100 (+0).** This controls the same-offset three-factor pool inside prescribed classes; the conversion to a uniform positive fraction of the rows in each class is separate.

# A064: Genuine power arcs and a two-by-two almost-prime test

Separate proposed internal deductions for a fixed squarefree kernel. The square-root and short windows are not interchangeable.

## A1. A power range for the outer quadratic-prime frequency

Use [A063](pass-063.md)'s genuine two-prime integral $\mathcal I$, $R,H,V,I,J,L$ at fixed squarefree $m$. For $D=Y^{.003}$ write $\mathfrak M(D)$ for the arcs about all reduced $b/d$ with $d\le D$, of radius $D/Y$. We obtain
\[
 \boxed{\iint_{\beta\in\mathfrak M(D)}\mathcal I
             =(c_*F_m+o_m(1)) RH .}                         \tag{1}
\]
Unlike A063 the norm-prime frequency has a fixed **power** cutoff in both denominator and width. The linear frequency is unrestricted here. We do not assume Siegel-Walfisz up to a power.

### Complete the sparse rows before the two prime sums

Write $e_d(x)=e(x/d)$, $f(k)=k^2-k$, $P=mr^2+k$, $Q=mr^2+k^2$. Define
\[
 K_d(a,b)=\mathbb E_{r,k\bmod d} e_d(aP+bQ),\qquad
 J(p,v)=\int_{H/2}^H \frac{e(v(p+f(t)))}{2\sqrt{m(p-t)}}\,dt ,
\]
using $J(p,v)$ for a function, not the prime interval $J$. Integration by parts gives $|J(p,v)|\ll_m(1+Y|v|)^{-1}$ for $p\in I$. Set
\[
 X(x,v)=\sum_{p\in I}\Theta(p) J(p,v)e(-xp),\qquad
 B(x,v)=T_J(x+v).
\]
For $\beta=b/d+v$ on these arcs, integrating first over $\alpha$ gives the factor $B(b/d,v)$ times
\[
 \sum_{r,k}\Theta(P)1_{P\in I}\,e(\beta Q)
    =\sum_{a\bmod d}K_d(a,b)X(a/d,v)+O_m(Y^{.989}).
 \tag{2}
\]
In the left sum $r$ ranges over the sparse shell and $k\in V$. We may drop the shell condition once $p=P\in I$ and $k\in V$ are imposed, keeping $r>0$.

Here are details of the uniform error. Smooth the two boundaries of $V$ on scale $HY^{-.012}$, at cost $O_m(Y^{.988}L)$ by counting $(r,k)$; use smooth cutoffs with derivatives of order $j$ in $k/H$ of size $O_j(Y^{.012j})$. At fixed $p$ put $k=p-mr^2$. Split $p$ and $r$ modulo $d$ so $e_d(bQ)$ is constant. Poisson summation on $r$ in each class gives the zero mode $J(p,v)/d$ with the smoothed endpoints, and nonzero modes
\[
 d^{-1}e(-h\sqrt{p/m}/d)\,A_h(p)
\]
up to a unit phase depending on the class. Indeed set $x=\sqrt{p/m}-r$, so $k=2\sqrt{mp}\,x-mx^2$. The integrand defining $A_h$ is the cutoff times $e(v(p+f(k))+hx/d)$ on a fixed bounded $x$ interval (use a fixed smooth localization selecting $r>0$). Thus $|A_h|\ll_m1$, $|pA'_h|\ll_m Y^{.012}$ and $|A_h|\ll_{j,m}(dY^{.012}/|h|)^j$. Truncate at $|h|\le dY^{.024}$ with arbitrary power saving. Restoring the sharp endpoints in the zero mode costs $O_m(Y^{.988}L)$ by integration; its finite Fourier expansion in the $p$ residue is exactly the right side of (2).

For the nonzero modes we use the following uniform bound on any subinterval of $I$, with arbitrary real $\gamma$:
\[
 \sum_p \Theta(p)e(\gamma p-h\sqrt{p/m}/d)\ll_m Y^{.89},
 \qquad 1\le |h|\le dY^{.024}.
\]
Replace by von Mangoldt at cost $O(\sqrt Y L^2)$ and use [A040](pass-040.md)'s convolution identity with both cuts $Y^{1/4}$. Put $F=|h|\sqrt{Y/m}/d$, so $Y^{.496}\le F\le Y^{.525}$ eventually. In each of the first two convolutions the free variable has length $M\gg Y^{1/2}$ after fixing the other slots. Its second derivative has size $\asymp F/M^2$ and gives $O(\sqrt F+M/\sqrt F)$ up to log weights. In the remaining convolution group $\mu_{>Y^{1/4}}*1$ against $\Lambda_{>Y^{1/4}}$, using dyadic lengths $M\ge N\gg Y^{1/4}$, $MN\asymp Y$. Cauchy in the long variable leaves inner sums at distinct shorter indices separated by $j$ with bound
\[
 O\big(\sqrt{Fj/N}+M/\sqrt{Fj/N}\big)
\]
by the same second derivative test on the common interval. The linear phase never affects this derivative. Summing $j$, including the trivial diagonal, bounds the squared bilinear sum divided by $Y^2$ by
$Y^{o(1)}(1/N+\sqrt F/M+1/\sqrt F)$
since the coefficients are divisor bounded up to logs. This proves the asserted bound. Detecting $p$ in its class by normalized additive characters costs no further factor. Summing the Poisson errors with partial summation costs $\ll_m d^2Y^{.024+.012+.89}$, proving (2). Over the full arcs (2)'s error costs $\ll_m D^3 Y^{.989} L=o(Y)$.

### A local operator bound uniform in prime powers

On the matrix $K_d$ restrict **only** the $b$ index to primitive additive frequencies $(b,d)=1$. Then in Euclidean norm
\[
                   \|K_d\|_{2\to2}\ll_m d^{-1/36}.           \tag{3}
\]
By CRT this is a tensor product up to permuting indices. At $q=\ell^e$, Fourier orthogonality identifies the norm with that of
\[
 y\longmapsto \mathbb E_{r\bmod q}
      y\big(mr^2+(P-mr^2)^2\big)
\]
on normalized $L^2$, where $P$ varies mod $q$ and $y$ has only primitive additive frequencies.

For $e=1$, $\ell\nmid2m$, let $\chi_\ell$ be the Legendre symbol. At fixed $P$ the multiplicity of $k$ is $1+\chi_\ell(m)\chi_\ell(P-k)$. The constant part is the average of $y(P+f(k))$ over $k$, with norm $\le\ell^{-1/2}$ on mean-zero inputs by quadratic Gauss sums. For the signed part take the matrix times its adjoint. Diagonal entries cost $O(1/\ell)$ since $f(k)=f(l)$ has at most $2\ell$ solutions. Between rows $P,P'=P+h$, $h\ne0$, sum over $f(k)-f(l)=h$. Put $u=k-l\ne0$, so $k+l-1=h/u$. The entry is $\ell^{-2}$ times the quadratic character sum over nonzero $u$ of
\[
 [-u^2+(2P-1)u-h]\,[u^2+(2P'-1)u-h].
\]
The two quadratics are not proportional. Except possibly for one $h$ per $P$ the first has two distinct roots, so the product cannot be a constant times a square. The [Weil bound for multiplicative character sums, Lemma 2.3](https://www.sciencedirect.com/science/article/pii/S1071579717301302) gives $O(\ell^{-3/2})$ per such entry. Use $O(1/\ell)$ on the exception. The absolute row and column sums are $O(\ell^{-1/2})$, proving $O(\ell^{-1/4})$ for the original operator.

For $e\ge2$ put $t=\lfloor e/2\rfloor$. Averaging $r$ over translates by $\ell^{e-t}$ kills each primitive mode unless
\[
          \ell^t\mid 2mr(1-2P+2mr^2).
\]
For each $P$ this occurs on a fraction $\ll_m\ell^{-t/3}$ of $r$. Indeed after subtracting $v_\ell(2m)$ from $t$ either $r$ has at least a third of that valuation or the quadratic factor has at least two thirds. Use the elementary bound of $4\ell^{j/2}$ roots of a given square modulo $\ell^j$ after removing the fixed coefficient (separate valuations and then unit square roots). At primes away from $2m$ constants are absolute. Also each output value $Q$ has at most $O_m((e+1)\ell^e)$ preimages $(P,r)$: write $k=P-mr^2$; if $k$ or $r$ is a unit, fix the other variable and use at most $4\ell^{v_\ell(m)}$ unit roots, while if both are divisible by $\ell$ recurse two exponents down with multiplicity $\ell^2$. Thus Cauchy in $r$ followed by averaging $P$ gives norm $\ll_m\sqrt{e+1}\,\ell^{-t/6}$. Since $t\ge e/3$, the divisor losses in the product are absorbed in (3); the finite bad primes cost fixed constants.

### Remove inactive primes, then use the large sieve

Call primes dividing $2m$ bad. For $\ell\nmid 2m$, $\ell^e\parallel d$, in CRT notation:

* If $e\ge2$ and $\ell\mid a$, the summed contribution is zero. Indeed the local coefficient for unit $b$ is the product of two quadratic Gauss averages, of leading coefficients $m(a+b),b$ with second linear term $ak$. Completing the square introduces $e_{\ell^e}(-a^2/(4b))$ (modular division). The two remaining pure Gauss sums depend on their unit coefficients only modulo $\ell$ by square lifting. Thus the coefficient is unchanged on replacing $b$ by $b+\ell^{e-1}$. The sum over that digit in $B$ vanishes since its physical input is prime and larger than $d$.
* If $e=1$ and $a=0$ locally, the coefficient is $\chi_{K_m}(\ell)/\ell$ by the Gauss identity. Summing the local primitive $b$ in $B$ contributes $-1$, again by primality.

Consequently the entire sum in (2) multiplied by $B$ and summed over reduced $b$ and $d\le D$ has main expression
\[
 \sum_{h=q_0 u\le D}\sigma_D(h)
 \sum_{\substack{a,b\bmod h\\(a,u)=1,\ (b,h)=1}}
         K_h(a,b)X(a/h,v)B(b/h,v),
\quad
 \sigma_D(h)=\sum_{\substack{s\le D/h\\(s,2mh)=1}}
                     \frac{\mu(s)\chi_{K_m}(s)}s .
 \tag{4}
\]
Here $q_0$ is the entire bad part of $h$, and $u$ has only good primes. This uses CRT coordinates $a/d=a_h/h+a_s/s$ and likewise for $b$, with $a_s=0$. There is no class-uniformity assumption on the prime in $B$.

For fixed $q_0$, the $a/h$ involved as $u$ varies are distinct: every good prime retains its full denominator in $a/h$. Likewise the $b/h$ are distinct. Both sets have spacing at least $D^{-2}$. The additive large sieve gives, for these two families separately,
\[
 \sum |X|^2\ll_m Y^2 L/(1+Y|v|)^2,\qquad \sum |B|^2\ll Y^2 L,
\]
by the prime log weights and the bound on $J(p,v)$. Hence (3), Cauchy and $|\sigma_D(h)|\ll L$ show the integrated cost of $h>L^{500}$ is
$\ll_m Y L^3 L^{-500/72}=o(Y)$:
split the saving as $h^{-1/72}q_0^{-1/72}$ and sum $q_0$ over its fixed prime support. For $|v|>L^{500}/Y$ integrate by Cauchy instead. The first large-sieve square integrates to $O_m(YL/L^{500})$ there; the second to $O(YL)$ by disjoint arcs and Parseval. This also costs $o(Y)$, summing $q_0$ with (3).

### The remaining product

For $h\le L^{500}, |v|\le L^{500}/Y$ apply Siegel-Walfisz as in A063 to both prime sums. The factor at $a/h$ is $\mu(j)/\varphi(j)$ for its **reduced** denominator $j$, at $b/h$ it is $\mu(h)/\varphi(h)$. The total variation in $p$ of $J(p,v)$ costs only a log power, so errors are negligible even after all remaining choices. Thus $h$ is squarefree. Its summed local coefficient on good primes is precisely A063's joint choice
\[
      \mathbb E c_\ell(P)c_\ell(Q)/(\ell-1)^2=O(\ell^{-2});
\]
on bad primes we include also the choice with $a=0$. The weights $\sigma_D(h)$ are bounded by $O_{m,\epsilon}(h^\epsilon)$ uniformly by [A062](pass-062.md)'s coprime partial-sum argument. For each fixed $h$ they tend to their ordinary series, so dominated convergence restores the product $F_m$: the missing good-prime single choice in A063 is exactly $-\chi_{K_m}(\ell)/\ell$ in $\sigma_D$, and the linear-only choice is zero.

The real factor is the integral of $\int_I J(p,v)\,dp$ times $\int_J e(-vq)\,dq$. Both decay by $(1+Y|v|)^{-1}$ relative to their trivial sizes; extending to the line and inverting restores $q=p+f(t)\in J$ automatically. Its value is
$\int_{H/2}^H\int_I(2\sqrt{m(p-t)})^{-1}\,dp\,dt\sim c_*RH$.
This proves (1), not a bound for its complementary frequency range.

## A2: A two-by-two test requiring only one third of the double-composite model

Return to the **original** $.49$ window and [A060](pass-060.md)'s $P$ populations. $A$ means squarefree $P$ with least factor at least $X^{.103}$ and one or two prime factors, $B$ the same with three through nine. Use [A061](pass-061.md)'s $a,b$ for their simplex volumes; $3.164<a<3.165$ and $b>2.285786$.

For $Q$ use a **new** weight $g=1_{\{Q\text{ squarefree},\ P^-(Q)\ge X^{.050}\}}(1-\ell/2)_+$, where $\ell$ counts factors through $X^{.110}$. Write $D$ for one or two norm factors and $E$ for at least three. Put
\[
        M_{JK}=L\langle 1_J(P)\,1_K(Q)\,g(Q)\rangle/U,\qquad
        J\in\{A,B\},\quad K\in\{D,E\}.
\]
Let $V$ be the marked unordered volume of $E$ below. We obtain
\[
 \boxed{\liminf\frac{M_{BE}}{bV}\ge .343\quad\Longrightarrow\quad
             \liminf M_{AD}>.0029 .}
\]
This suffices to put **at most two factors on each side at the same offset** on a positive fraction of fixed-kernel rows by [A033](pass-033.md). It is weaker than A060's target with genuine prime $Q$ and does not imply even one linear or quadratic prime. A lower bound on $M_{BE}$ is not proved. The comparison value $bV$ is the product of shape volumes, not an assertion of independence.

Indeed along any sequence with $M_{AD}\to0$, simultaneously
\[
 \limsup M_{BE}<2.818,\qquad
 \limsup M_{BE}/(bV)<.343,\qquad
 \liminf\frac{M_{AE}}{M_{AE}+M_{BE}}>.874 .
\]
Even restricting $E$ to **exactly three** factors in $M_{AE}$, its liminf must exceed $11.76$. Thus if the two low-factor events miss each other, the many-factor populations must be strongly depleted at shared offsets.

### Two margins of the same weighted rectangle

Abbreviate $t=.2399$, $\theta=.3232$, $z=.050$, $y=.110$. With [A050](pass-050.md)'s functions let
\[
 M=\frac{2l(t/z)}t-\int_z^y\frac{u((t-r)/z)}{r(t-r)}\,dr,\qquad
 C=\frac{2u(\theta/.103)}{\theta}.
\]
For $V_{j,y}$ as in [A049](pass-049.md), set
\[
 V=\sum_{j=3}^9 W_j,\qquad W_j=V_{j,y}(1)+\frac12\int_z^y V_{j-1,y}(1-r)\frac{dr}{r}.
\]
Then
\[
  \liminf(M_{AD}+M_{AE})\ge aM,\qquad
  \limsup(M_{AE}+M_{BE})\le CV.
\]
For the first bound apply [A059](pass-059.md)'s unsigned lower sieve and marker subtraction to [A060](pass-060.md)'s two linear shapes in $A$ at $t$. No removal of higher $\Omega(Q)$ is used. For the second bound apply [A062](pass-062.md)'s upper switched argument to the shapes of $E$, retaining the **same** $g$. For $j\ge3$ and $\ell=0,1$, label the small slot first when present and put a large slot last. On the balanced piece divide by $(j-\ell)!$, on the giant by $(j-1-\ell)!$, multiplying by $1-\ell/2$ as in A060. The last-slot cutoff uses $y$ and all slots are at least $X^z/3$. Thus the fixed-ray and nonunit estimates still apply, as does the free-slot margin $.49-\theta-1/6>0$. No ten factors occur on positive weight. Applying the upper sieve to **all** $.103$-rough $P$ gives price $C$ on each marked volume.

### Replay and subtraction

Use [A053](pass-053.md)'s delay arrays and volume function with `range(2,10)`:
~~~python
N,S,t,z,y=20000,10**12,4798,1000,2200
M=2*N*l[t*N//z]//t-sum(up(N*H[up((t-j)*N,z)],j*(t-j-1)) for j in range(z,y))
C=up(2*N*H[up(6464*N,2060)],6464)
lo,hi=volumes(False),volumes(True)
assert (M,C,sum(lo[1:]),sum(hi[1:]),sum(hi[2:])) == (
    6182484941416,6215058081776,3596999577247,3600700105873,1255000325640)
~~~
In particular $CV-aM<2.81718$, $.343bV>2.82013$ and $aM/(CV)>.874$. Use
$M_{AD}=(M_{AD}+M_{AE})-(M_{AE}+M_{BE})+M_{BE}$.
For the triple-only assertion subtract $C\sum_{j\ge4}W_j$ from $aM$ along the specified sequence. This calculation retains the same cells and offsets throughout; it does not use A1's other window.

**Mutual checks.** A2 checked the Poisson normalization, nonzero derivative costs, signed quartic and prime-power operator bounds, imprimitive cancellation, coprime series and integrated tails. A1 checked the matched masks, giant last slot and ordering, all five rounded integers and the three numerical implications. Both approve.

**Milestone 50/100 (+0).** No strict lower bound on the remaining prime arcs, on the double-composite population, on arbitrary rows or on actual pair-free starts.

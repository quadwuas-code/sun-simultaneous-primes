# A274: Near-square-root signed transfer and a compulsory first-band correction

**R51 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A273](pass-273.md). A1 transfers a longer signed sector on a new frequency test. A2 proves that the uncentered first-mark product is large on qualifying rows, and that dropping the exact compensation changes the comparison by more than the requested accuracy. The windows and row predicates are separate.

## A1. Near-square-root product transfer via primitive frequencies of the linear flag

Put $R_0=X^{.000030}$, $Z_1=X^{.49996}$ and $Z=X^{.164}$ as in [A273](pass-273.md). We prove
$$
               {\cal E}_n(B_Z-B_{Z_1})=O_A(H_s L^{-A})                \tag{274.1}
$$
on the A264 strip and a **new, quantified** test, using the very same full $\Pi_+$. No A272 lower-conductor test is needed just for this slice. To combine with (273.1) keep all its guards. Write $H_0=H_s$ below.

**Integer centering, not a prime-model substitution.** Put
$$
 u_p(n)=p^{-1}\sum_{k\bmod p}c_p(n+k^2),\qquad
 K_r(n,k)=\prod_{p\mid r}(c_p(n+k^2)-u_p(n))
$$
for squarefree $r$, extending $u$ multiplicatively on such moduli. Thus $u_2=0$, $u_p=(\frac{-n}p)$ at odd primes. Write
$$
 U_r f(n)=\sum_k W(k)f(n+k)K_r(n,k).
$$
Require at the specified $n$, with $f=\Theta\,1_{[X,3X]}$,
$$
      \sum_{\substack{R_0<r\le Z_1\\r\ {\rm squarefree}}}
             |U_r f(n)|^2/r\ \le H_0^2 X^{-.000010}.                    \tag{274.2}
$$
This uses no output prime labels or signed mark coefficients. At most $O(X^{1-.000020+o(1)})$ rows fail it.

**Proof of the test count.** On the residue circle the matrix
$F\mapsto r^{-1}\sum_{k\bmod r} K_r(n,k)F(n+k)$
has norm $\le4^{\omega(r)}$ by row and column absolute sums: at each $p$ there are at most two roots in $k$, and also at most two roots in $n$ for fixed $P=n+k$ by monicity of $(P-n)^2+n$. In the orthonormal character basis its matrix $M_{cb}$ has entire columns zero when $(b,r)>1$, by the exact local centering in $k$.

Use the Fourier transform on $\mathbb Z$, folding the circle into vectors at $b/r+\beta$, $b\bmod r$, $|\beta|\le1/(2r)$. In these fibers the operator $U_r$ is
$$
    \widehat W(-\beta)M_{cb}
       +\sum_{\ell\ne0}\widehat W(\ell/r-\beta)M_{c+\ell,b+\ell}
$$
with $\widehat W(\xi)=\int_{\mathbb R}W(t)e(-\xi t)\,dt$, $e(x)=\exp(2\pi i x)$. Indeed expand in the input characters and Poisson sum $W(k)e(\beta k)$ in each residue $k\bmod r$; shifting both indices preserves the output-minus-input frequency. Since $W$ is a smooth bump on scale $H_0$ and $H_0/r\gg X^{.00004}$, the second part has arbitrarily small power norm. In the first part discard $|\beta|>\Delta=X^{.000005}/H_0$ at the same negligible cost. Thus by Plancherel
$$
 \sum_r \|U_r f\|_2^2/r
 \ll H_0^2 X^{o(1)}\|f\|_2^2(R_0^{-1}+Z_1\Delta)
$$
in (274.2)'s range, for **any** finitely supported $f$. Indeed for $J<r\le2J$ the surviving input centers are reduced fractions, separated by $1/(4J^2)$, so at each frequency the total $1/r$ weight is $O(1/J+J\Delta)$. Sum geometrically. This proves the stated exception count by $\|f\|_2^2\ll X L^2$ and Markov.

**Regain the exact signed sector.** A271's full-width reproduction holds through $Z_1$ since $D^2Z_1\ll X^{.5}$. In (274.1) write $h=dp$, $b_h=\sum_{dp=h}\mu(d)\log p$ under exactly A273's restrictions and $Z<h\le Z_1$. The exterior up to Schwartz errors is
$$
       \sum_h\frac{b_h}h
        \sum_{\substack{q\mid h\\q>D}}\sum_{r\mid q}u_{q/r}(n)\,U_r f(n).
$$
The terms $r>R_0$ cost $\ll L^{O(1)}\sum_{r>R_0}\tau(r)^C |U_r f(n)|/r$ in range by divisor bounds. Cauchy and (274.2) suffice.

For $r\le R_0<Y<p$ one has $r\mid d$. Write $d=rm$, $(m,rp)=1$. For fixed $p,r$ the coefficient of $U_r f(n)$ is
$$
 \frac{\mu(r)\log p}{rp}
 \sum_{\substack{\max(Y/r,Z/(rp))<m\le Z_1/(rp)\\(m,rp)=1}}
 \frac{\mu(m)}m
 \left(\sum_{\substack{s\mid m\\s>D/r}}u_s(n)+u_p(n)\sum_{s\mid m}u_s(n)\right).
$$
Both inner sums after summing $m$ are $O(e^{-c\sqrt T})$ by A273's two-threshold hyperbola, now with excluded primes dividing $rp$ and integer means $u_s$ instead of unit means $e_s$. Indeed at good odd primes $u_p=\chi_m(p)$ in A262's **kernel notation**, so the first harmonic tail uses $1/L(1+s,\chi_m)$ and the full sum uses $1/(\zeta(1+s)L(1+s,\chi_m))$ with the same correction norm. The smaller endpoint is at least $Y/R_0=X^{.000009}$, still a fixed power, whenever the interval is nonempty. Finally $|U_r f(n)|\ll H_0 L 4^{\omega(r)}$ by the absolute row sum and $r<H_0$. The remaining harmonic costs are polylogarithmic. This proves (274.1); the signed products $dp>Z_1$ remain unpaid. The test count does not exclude any given deficient row.

## A2. A compulsory signed offset in the actual first-band test

Keep [A271](pass-271.md)'s true candidates, ordered lags, triangular weights and all exclusions. Write $\mathcal T(f,g)$ for this bilinear sum on a row, and $W_n=\mathcal T(1,1)$. Use the full allowed [A273](pass-273.md) band $\mathcal P$; at primes dividing $2n(n+1)$ the physical marks and both legal means are zero anyway. Put
$$
 B_p(k)=\log(Q_k/p),\quad b(k)=\sum_{\mathcal P}1_{p\mid Q_k} B_p(k),
 \qquad \alpha_p=\frac{(p-1)r_p}{p(p-2)-2r_p},\quad a(k)=\sum_{\mathcal P}\alpha_p B_p(k).
$$
Eventually $L\le B_p(k)\le1.06L$. On every row with $\rho\ge1/L$ the **raw** ordered $p\ne q$ product in [A272](pass-272.md) satisfies
$$
                \mathcal T(b,b)\ \ge\ .003\, H N G_z(n)^2\rho^2 .                 \tag{274.A2a}
$$
In fact the $p=q$ uncentered marks vanish on this support. By (273.A2), $\sum b(k)\ge(.058-o(1))N G_z\rho$. Use the sliding-square bound of A271 on this nonnegative weight before deleting $O(N\sqrt H)$ diagonal, close or incompatible ordered edges at cost $O(L^2)$ each, since $b=O(L)$. The deletion is negligible **relative to this raw scale only**. Similarly $W_n\ge(1-o(1))H C_n^2/N$.

**Why even the sign matters.** Let $\mathscr D_n$ be the true sum of A272's three nonconstant pieces for $p\ne q$, with both logarithms. Exactly
$$
 \mathscr D_n=\mathcal T(b,b)-\mathcal T(a,a)+E_n,\qquad
 \boxed{L^2\rho W_n/z\ \le E_n\ll L^2\rho W_n/z}.                              \tag{274.A2b}
$$
Here $E_n$ sums, over the same weighted edges $l=k+h$, the quantity
$$
 \sum_p\alpha_p^2 B_p(k) B_p(l)
 +\sum_{p\ne q}\big(\alpha_p\alpha_q-\pi_{0p}(h)\pi_{1q}(h)\big)B_p(k) B_q(l).
$$
Keep that expression exact, not just the order of magnitude.

To prove the signs, write $c=\#(R_0\cap R_1)$ in A272. For split $p\in\mathcal P$ we have $r_p=2$, $c\le1$ and $D_p=p(p-2)-pc-e_0-e_1$. If $c=0$, $e_i\le2$ and $D_p$ is at least the generic denominator. If $c=1$, $e_i\le1$ and $D_p\ge p(p-3)-2$ exceeds half that denominator. Thus $0\le\pi_{ip}(h)\le\alpha_p$ in either case; both vanish for inert primes. On split primes $\alpha_p\ge2/(p-1)>1/z$, giving the lower bound from the first sum. Also $\sum\alpha_p\ll\rho$, $\max\alpha_p\ll1/z$. At fixed $h$ only $O(1)$ primes divide A272's nonzero collision product, so $\sum_p(\alpha_p-\pi_{ip}(h))\ll1/z$. This proves the upper bound with all prime labels and compatibility tests untouched.

Thus if even one selected row has $\rho\ge1/L$, the correction summed over **all** selected rows is $\gg H M/(zL^5)$. With $\lambda^2=z^{-88}$, the sought $O(H\lambda^2 M/L^7)$ discrepancy would require a **negative** total raw-minus-generic difference cancelling this correction to that precision. Approximating it by zero, even to fee precision, would not work. This does not determine the actual difference or assume any such selected row exists. Neither the centered comparison nor the full signed fee is paid.

**Mutual checks.** A2 checked the folded operator including the Poisson shifts, primitive frequency overlap, exception count and small-frequency restoration. A1 checked the raw sliding bound, common-root lift denominator, legal-mean domination, diagonal sign and fee comparison. Internal checks only. Signed: sun_r51_a1 and sun_r51_a2.

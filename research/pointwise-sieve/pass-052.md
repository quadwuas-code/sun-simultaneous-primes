# B052: Actual reverse debit off any log-power exceptional fraction and a 6.521% prime-share test

**45/100 (+0).** Both seats worked and checked the two arguments. Use [B051](pass-051.md)'s unrestricted high half and $C_n,L_n,H_n,R_n,D_n,E_B$. In particular $Y<n\le2Y$, $n/2<k\le n$, $p=n+k$, $Q=k^2+n$. We can pay a slightly weaker version of the actual debit on these inputs with no smoothness of the failure mask. The remaining prime-share test is not proved.

## B1. Debit $.33567$ outside any fixed log-power exceptional fraction

For every fixed $A>0$, outside $O_A(Y/\log^A Y)$ inputs in the shell,
$$
 D_n/H_n\le .33567.
$$
This is at the cheaper level $.999$ rather than $1.048$. Consequently every $E\subset E_B$ satisfies
$$
 \sum_{n\in E}(.34510-R_n/H_n)\ge .00743|E|-O_A(Y/\log^A Y).
$$
The exceptions can cover all of [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0711b780bc336a5429640c0dade4f4ef55e5aed2/research/almost-all/pass-011.md)'s sparse deficient set $E_A$.

### Actual inverse fibers, not a worst residue

Take an integer $p$ shape counted by [B048](pass-048.md) (triple or four, at $a=.10$ or $.28$), or a B051 semiprime band, and any fixed interval $I\subset[Y,4Y]$. Write $b_p\le1$ for its indicator on $I$, $B=\sum b_p$. Put $f_d(n)=\rho_n(d)/\varphi(d)$ as in [B001](pass-001.md) for squarefree $d$: $\rho_n(d)$ counts **unit** classes of $p$ for which $(p-n)^2+n\equiv0\bmod d$. We claim for all fixed $C,L>0$,
$$
 \sum_{Y<n\le2Y}\sum_{d\le Y^{.999}}^{\flat}\tau(d)^C
 \left|\sum_p b_p\mathbf1_{d\mid Q}-f_d(n)B\right|
 \ll_{C,L}Y^2/\log^L Y.                                    \tag{1}
$$
Every prime $s$ common to $d,p$ on a contributing row has $s\ge Y^{.10}$ and divides $n(n+1)$. Such pairs cost
$\ll Y^{o(1)}\sum_{Y^{.10}\le s\le4Y}(Y/s+1)^2\ll Y^{1.9+o(1)}$
including all divisors $d\mid Q$. For unit classes $t\bmod d$ let $X_d(t)=\sum_{p\equiv t\bmod d}b_p-B/\varphi(d)$. For each $t$, $(t-n)^2+n\equiv0\bmod d$ has at most $2^{\omega(d)}$ roots in $n$, including at 2. Thus it suffices to bound
$$
 \sum_{d\le Y^{.999}}^\flat (Y/d)\tau(d)^{C+1}\sum_{t\bmod d}^*|X_d(t)|.
$$

By character orthogonality and Cauchy the inner norm is bounded by $O(Y^{.90}\log Y)$ for omitted nonunits plus $(\sum_{\chi\bmod d\ {\rm nonprincipal}}|\sum b_p\chi(p)|^2)^{1/2}$. Replace induced characters by their primitive versions at cost $\ll Y^{.95+o(1)}$ per $d$ in this norm. Indeed for each conductor $e\mid d$, orthogonality over all characters mod $e$ on the $O(Y^{.90}\log Y)$ removed $p$ with $(p,d)>1$ bounds the squared error by $\ll\varphi(e)(Y/e+1)Y^{.90}\log Y$; sum over $e\mid d$.

At primitive conductors $1<e\le\log^K Y$ use Siegel–Walfisz on the last prime as in [B045](pass-045.md) to arbitrary log precision; each $d$ uses at most $O(\log^{2K}Y)$ such characters. On $d\asymp D,e\asymp F>\log^K Y$, Cauchy in $d$, standard divisor moments and [B017](pass-017.md)'s multiplicative large sieve bound the remaining sum by
$$
 \ll(\log Y)^{O_C(1)}Y D^{-1/2}
       \left((D/F)(Y+F^2)Y\right)^{1/2}.
$$
The factor $D/F$ counts multiples of each conductor. This saves arbitrarily many logs since $F\ll Y^{.999}$; increase $K$ and sum dyadic ranges. This proves (1). No uniformity in a moving $p$ interval *inside* the absolute value is required.

### Charging the actual rows

For each $n$ cover $3n/2<p\le2n$ by rounding out to a fixed mesh $\varepsilon Y$ of interval endpoints. For every such $I$ use B045's last-prime integration to give $B\le(M_j(a)+o(1))(n/2+2\varepsilon Y)/\log Y$ for the triple/four shapes. Apply (1) and Markov to these finitely many intervals with $L$ large. Outside $O_A(Y/\log^A Y)$ inputs all errors in the Selberg square at cutoff and radius $Y^{.4995}$ are $O(Y/\log^{10}Y)$ since coefficients cost fixed divisor powers (zero-density primes may be omitted).

[B019](pass-019.md) at $x=1$ and B017 give normalizer times $V_n(Y^{.4995})\ge.56145-o(1)$ and $V_n(Y^{.4995})/V_n(Y^{.10})\to.2/.999$ along the power-interval tests, hence strict bounds with arbitrarily small fixed slack outside $O(\log Y)$ kernels. Now $\Theta(Q)\le(2+o(1))\log Y$, so the total normalized half-charge is at most
$$
 (1+4\varepsilon)\frac{.2}{.56145\cdot.999}(.88045+.05882+.00208)+o(1)
$$
along those tests, with uninflated coefficient $<.33566384$. Fix $\varepsilon$ and all tolerances small enough to get $.335666$ internally. This and $R_n-D_n\le(.002+o(1))H_n$ on $E_B$ yield the stated $.00743$ inequality, using the trivial log-power bound on $|R_n|/H_n$ on omitted inputs and increasing $A$. The same reasoning gives B051's $.714\,\nu(U)$ upper with any fixed additive tolerance per retained $n$, uniformly over a bounded number of intervals $U$ by a fixed mesh in $u$.

## B2. An actual joint rough denominator with an independent marking construction

Put $V^\circ=\prod_{s<Y^{.10}}(1-1/s)$ over primes and $w=(1-N_p/2)_+$ with $N_p$ counting prime divisors of $p$ through $Y^{.28}$. Let $J_n$ be the **actual** $w$-weighted count of squarefree $Y^{.10}$-rough $p$ with $Y^{.10}$-rough $Q$. Outside B019's $O(\log Y)$ squarefree kernels,
$$
 J_n>.4612 H_n V^\circ .
$$
At inputs also covered by B1 above, $n\in E_B$ forces the $w$-weighted **prime-$Q$ share** in $J_n$ below $.06521$. Indeed five or more $p$ factors give zero weight and all the $\Theta(Q)$ mass is thus at most $D_n+(.002+o(1))H_n\le(.33767+o(1))H_n$. Use $\Theta(Q)\sim2\log Y$ on these primes, Mertens and
$$
 .33767\,\frac{.10e^\gamma}{2\cdot .4612}=.06520107\ldots <.06521.
$$
The comparison scale $.10e^\gamma/2=.08905\ldots$ is **not** an established actual prime fraction. The bound on the denominator survives on sparse sets away from the indicated kernels; the prime-share implication still excludes B1's exceptional inputs.

### Exact local product even on shared divisors

For each prime $s$ below the floor mark $p\equiv0\bmod s$ by $X_s$. If $X_s=0$, mark $Q\equiv0\bmod s$ by $Z_s$; when $X_s=1$ redraw $Z_s$ independently with probability $f_s(n)$. This changes no simultaneously sifted row. On a uniform $k$ residue the marks are exactly independent with probabilities $1/s$ and $f_s(n)$. For squarefree products $d,e$ of the respective marks, their complete CRT mean is the product even for shared primes. The expected count over actual $k$ differs from $n/2$ times that mean by $O(3^{\omega(e)})$: at a $Z$ prime at most two ordinary roots and the one redraw class occur; an $X$ prime alone costs one class. An additional marker prime dividing $p$ at or above the floor costs one class as well.

### Brackets at separate levels

Use [B032](pass-032.md)'s arrays $U_i,\mathcal H_i$ (writing $\mathcal H_i$ for its $H_i$) for separate sieve polynomials at exponent $i/10000$ and cutoff exponent $.10$. The Selberg upper, zero lower and block Bonferroni brackets are pointwise; least-prime subtraction reverses the brackets, and at each minimum choose the indicated construction. In the independent-residue expectation their upper and lower divided by the respective survival products are $\le1+U_i+o(1)$ and $\ge1-\mathcal H_i-o(1)$ along B019's tests by B032, valid also for probabilities $1/s$ by Mertens. Coefficients have fixed divisor-power bounds as there.

If $L_x,U_x$ and $L_z,U_z$ denote the respective brackets, $L_xU_z+U_xL_z-U_xU_z$ minorizes joint survival, with the analogous formula in the normalized means by exact independence. It increases with the lowers and decreases with the uppers in this range. Take $i=4990,j=5000$; dividing the main term by $H_n V^\circ$ gives at least
$$
 (1-\mathcal H_i)(1+U_j)+(1-\mathcal H_j)(1+U_i)-(1+U_i)(1+U_j)-o(1)>.99640.
$$
For the half-charge on each marker exponent cell $[l,r]$ of $10{,}000$ equal cells from $.10$ to $.28$ (count endpoints just once), take **both** uppers at index $t=\lfloor10000(.999-r)/2\rfloor$. The normalized sum is at most
$$
 \sum_{[l,r]}\frac{r-l}{2l}(1+U_t)^2+o(1)<.53518
$$
by Mertens and the B032 arrays (rational floors; numerical values $.9964011490\ldots$ and $.5351725268\ldots$). Combined CRT rounding costs $Y^{.999+o(1)}$, since the two levels plus any marker exponent sum to at most $.999$. Removal of repeated factors of rough $p$ costs $O(Y^{.90})$ per input by summing squares, with bounded weights. Subtracting those half-charges uses the untruncated weight, hence gives a lower bound for the positive part. This proves the claimed $.4612$ by the same fixed-tolerance transfer. Neither the required lower prime share nor a simultaneous prime pair has been established.

# A040: Both genuine-prime margins and a remaining large-divisor correlation

Continue with the **same offsets** in [A031](pass-031.md), [A038](pass-038.md): fixed squarefree $m>0$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $Q=mr^2+k^2$, $L=\log X$, and any permitted smooth rectangle with weight $W_X$, integral $I_X$. Prescribe one legal pair $c=(a,b)\bmod W$, $W\le L^{A_0}$ squarefree. Write $\langle f\rangle=\sum_c W_X f$ over this pair of classes, and use the **two-prime weighted** scale
\[
 \mathcal N=\frac{F_m I_X}{N_{PQ}(W)}\sim L U,
\]
not the A038 scale $U$. Here $\Theta$ is $\log$ on primes, zero elsewhere. Put $\theta=.3232$, $\delta=.1919$, and define
\[
 L_P=-\sum_{e\mid P,\ e\le X^\theta}\mu(e)\log e,\qquad
 L_Q=-\sum_{d\mid Q,\ d\le X^\delta}\mu(d)\log d,\qquad
 D_P=\Lambda(P)-L_P,\quad D_Q=\Lambda(Q)-L_Q .
\]
This pass proposes the matched estimates
\[
 \langle\Theta(P)L_Q\rangle,\quad
 \langle L_P\Theta(Q)\rangle,\quad
 \langle L_P L_Q\rangle
 \quad\text{each}\quad\sim\mathcal N . \tag{1}
\]
Unlike [A023](pass-023.md)'s growing wheels these are signed ordinary divisor cutoffs at distinct positive powers. Neither $L_P$ nor $L_Q$ is asserted to be a pointwise minorant.

## A1: A new switch starting with genuine prime $P$

Let $R_d=\langle \Theta(P)1_{d\mid Q}\rangle$ and
\[
 M=\frac1W\sum_{P\equiv ma^2+b\bmod W}N(P)\Theta(P)
   \sim \frac{I_X}{W\varphi(W)}
\]
by the [A032](pass-032.md) weight bounds and Siegel–Walfisz. We claim for arbitrary fixed $B_0,N_0$
\[
 \sum_{\substack{d\le X^\delta\\(d,W)=1}}
 \mu^2(d)B_0^{\omega(d)} |R_d-g_*(d)M|\ll I_X L^{-N_0}. \tag{2}
\]
The original prime $P$ exceeds the entire modulus $d$. Use A032's Poisson expansion on $r$, with the same CRT frequencies and conditional density $g_*$. We explain both modes, since the bilinear groups used on the almost-prime masks are no longer given.

### The zero frequency

The principal term is exactly $g_*(d)M$. For nonprincipal support $s>1$ in $d$, the summed coefficient per character is $\ll L^{O(1)}s^{-3/2+\epsilon}$ by [A029](pass-029.md), [A039](pass-039.md). Up to $s\le L^C$ apply Siegel–Walfisz with the progression modulo $W$ expanded in characters; the twist modulo $Ws$ is nonprincipal. Above the split replace $\Theta(P)$ by $\Lambda(P)$. Powers cost $\ll X^{.49+o(1)}\sum_{s\le X^\delta}s^{-1/2+\epsilon}$ by the size of $N(P)$ and at most $s$ characters per support.

Use [A039](pass-039.md)'s convolution identity for $P>T=X^{.300}$:
\[
 \Lambda=\mu_{\le T}*\log-\mu_{\le T}*1*\Lambda_{\le T}
               +\mu_{>T}*1*\Lambda_{>T}.
\]
On a dyadic product box the exponents sum to $1+o(1)$.

* If one slot has length $Y\ge X^{.710}$ its coefficient is $1$ or $\log$: the last convolution has two factors $>T$ and no slot above $O(X^{.700})$. For fixed other slots the nonprincipal character sum on this slot costs $O(Ws)$ by periodicity before partial summation. With $N(P)$ and the logarithms the total after the support sum is
\[
 \ll X^{.99-.710}L^{O(1)}\sum_{s\le X^\delta}s^{1/2+\epsilon},
\]
a power saving.
* Otherwise choose a subset with exponent in $[.210,.500]$ up to $o(1)$. Take a slot there, or the complement of one above $.500$; if all slots are smaller, accumulate to the first crossing of $.210$. The grouped coefficients are bounded by $O(\tau_3(n)L)$, with squared sums $\ll Y L^{10}$ on a group of length $Y$ since $\tau_3^2\le\tau_9$. At each Fourier phase separating $N(P)$ as in A029, orthogonality and Cauchy over the characters cost $O(X L^{O(1)})$ for the two groups because $Ws$ is smaller than either length. The separated weight costs $X^{-.01}L^{O(1)}$. Summing $s^{-3/2+\epsilon}$ above $L^C$ pays all logarithms for sufficiently large fixed $C$.

### The nonzero frequencies

In the unit character expansion replace $\Theta(P)$ by $\Lambda(P)$ again. Recombination on the powers costs $\ll X^{.5+\delta+O(\epsilon)}$ as in A039, including the root bound and the number of frequencies after the Poisson factor. Apply the same convolution and groups. For $Y\ge X^{.710}$ the phase derivative in the progression index is of size $|h|\sqrt X/Y\ll X^{-.0081+O(\epsilon)}$. The monotone-increment estimate of A039 thus costs $O(X^{.49+O(\epsilon)}/|h|)$ per frequency and modulus, negligible after summation. On every other box [A038 (1)–(2)](pass-038.md)'s nonzero-mode proof applies with $\beta=.210,\alpha=.500$ since $\delta=.1919<.192$. The grouped divisor coefficients cost $X^{O(\epsilon)}$; take $\epsilon$ sufficiently small. This proves (2).

Multiplying (2) by the signed divisor coefficients and using A038's local derivative gives
\[
 \langle\Theta(P)L_Q\rangle
 = M\left(F_m\prod_{p\mid W}(1-g_*(p))^{-1}+O(L^{-N_0})\right)+o(\mathcal N)
 \sim\mathcal N ,
\]
since $N_{PQ}(W)=W\varphi(W)\prod_{p\mid W}(1-g_*(p))$.

## A2: The other margin and a two-variable divisor calculation

For the opposite margin, [A031 (1)](pass-031.md) gives $\langle L_P\Theta(Q)\rangle$ by summing the coefficients against $b_c(e)T_c$. Off $W$ the probability $b(p)$ that $p\mid P$ conditional on $p\nmid Q$ is $1/p+O_m(p^{-2})$. Thus the derivative calculation of A038 uses just $1/\zeta(1+s)$ and an absolutely convergent correction. Its value is
\[
 \prod_p\frac{1-b(p)}{1-1/p}\prod_{p\mid W}(1-b(p))^{-1}
 =\frac{F_m}{c_m}\prod_{p\mid W}(1-b(p))^{-1}
\]
by [A022](pass-022.md). Only **after** summing with cancellation substitute $T_c\sim c_m I_X/N_Q(W)$. This proves the second estimate in (1).

### Complete local tests and a nonzero-frequency saving

For squarefree $e,d$ with $(ed,W)=1$ write $u=(e,d)$, $e_0=e/u$, $d_0=d/u$, and $N=W e_0 d$. Let $\rho(e,d)$ be the joint fraction satisfying $e\mid P,d\mid Q$ modulo $\operatorname{lcm}(e,d)$. At a prime the two individual zero fractions are $\rho_P=1/p$ and $\rho_Q=(1+\chi(p))/p+O_m(p^{-2})$, with $\chi$ the field character. The simultaneous zero fraction $\rho_{PQ}$ is $O_m(p^{-2})$ since $k=-mr^2$ requires $mr^2(1+mr^2)=0$. The primes dividing $2m$ are included by their exact fractions. By CRT the normalized complete Fourier sums modulo $N$ in the prescribed cell are bounded trivially by
\[
 \ll_m 3^{\omega(d)}/(W^2ed).
\]
Indeed the factors at $p\mid e_0,d_0,u$ have at most $p,2p,3$ solutions respectively, with a fixed adjustment at primes of $m$.

Poisson summation in both variables gives zero mode $I_X\rho(e,d)/W^2$. By the rectangle's fixed smoothness with log-power losses the remaining frequencies may be truncated at
\[
 |h_r|\le N X^{-.5+\epsilon},\qquad
 |h_k|\le N X^{-.49+\epsilon}
\]
with negligible total error for all the polynomial ranges below. At $e_0$ the condition is exactly $k=-mr^2$. For $h_k=0$ its Fourier sum vanishes unless $e_0\mid h_r$, impossible for nonzero $h_r$ when $Wd X^{-.5+\epsilon}<1$. For $h_k\ne0$ the quadratic sum saves a factor at most
\[
 \sqrt{(2mh_k,e_0)/e_0}
\]
relative to its trivial bound, by squaring the sum and differencing once in $r$. CRT scales both frequencies by units. Summing the numerator over $1\le |h_k|\le H$ costs $O_m(H\tau(e_0))$ by divisor expansion. Thus relative to $I_X$ times the trivial complete bound, all the nonzero modes cost
\[
 \ll X^{O(\epsilon)}
 \frac{N X^{-.49}+N^2 X^{-.99}}{\sqrt{e_0}}
 \ll X^{O(\epsilon)}\left(e^{1/2} d X^{-.49}
                    + e^{3/2}d^2 X^{-.99}\right). \tag{3}
\]
For $e\le X^\theta,d\le X^\delta$ the exponents are at most $-.1365,-.1214$. Summing the complete bounds with divisor logarithms costs only log powers. This applies even though the product of the two cutoffs exceeds the smaller geometric scale.

### Bivariate main term

For the zero mode form
\[
 B(s,t)=\prod_{p\nmid W}\left(
 1-p^{-1-s}-\rho_Q(p)p^{-t}+\rho_{PQ}(p)p^{-s-t}\right)
 =\frac{E(s,t)}
 {\zeta(1+s)\zeta(1+t)L(1+t,\chi)} .
\]
The correction $E$ has coefficients absolutely summable with weight $(ed)^{.1}$ and norm $W^{O(1)}$: off $W$ the first-order terms cancel, and at $p\mid W$ only the geometric denominator corrections are needed. As in A038, the ordinary rectangular cutoff of $\mu(e)\mu(d)\rho(e,d)\log e\log d$ gives $\partial_s\partial_t B(0,0)$ up to arbitrary log savings. In detail, expand the correction first, discarding either correction index larger than the square root of its cutoff by the weighted norm. The remaining harmonic and log-harmonic convolutions in the two coordinates have polynomially large cutoffs, so A038's Möbius estimates apply separately and uniformly. Both reciprocal zeta factors vanish at zero. Consequently only their two first derivatives survive, giving
\[
 \partial_s\partial_t B(0,0)
 =
 \prod_p\frac{1-\rho_P(p)-\rho_Q(p)+\rho_{PQ}(p)}{(1-1/p)^2}
 \prod_{p\mid W}(1-\rho_P(p)-\rho_Q(p)+\rho_{PQ}(p))^{-1}
 =F_m\frac{W^2}{N_{PQ}(W)} .
\]
Restoring $I_X/W^2$ proves the last estimate in (1).

## A narrower remaining correlation

Higher powers may be ignored in these mixed products: there are $X^{1/2+o(1)}$ such pairs for $P$ by uniqueness of the row given $P$, and for $Q$ by the ideal count in A038. All divisor weights are $X^{o(1)}$. Hence (1) implies
\[
 \frac{\langle\Theta(P)\Theta(Q)\rangle}{\mathcal N}
   =1+\frac{\langle D_P D_Q\rangle}{\mathcal N}+o(1).
\]
Two parts of this large-divisor sum can in fact be discarded.

### A wedge with both divisors above the cutoffs (A1 and A2)

Remove $e>X^\theta,d>X^\delta,e^{3/2}d\le X^{.989}$. Its zero mode is negligible by the same convolution for $B(s,t)$. For fixed $d$ and fixed correction indices the remaining first variable runs over an interval. If the first correction index is at most $X^{\theta/2}$ the interval has lower endpoint at least $X^{\theta/2}$ and the harmonic Möbius and log-Möbius sums save arbitrary log powers uniformly in the upper endpoint. The other factors cost log powers, and larger correction indices save a power by the weighted norm.

To reach this full wedge we sharpen (3) **on average over moduli**, exploiting the other local equation. For a nonzero dual frequency put
\[
 C_h=h_r^2+m h_k^2>0.
\]
At each split prime of $d_0$ away from $2m$, the two lines $k=\pm cr$, $c^2=-m$, give the complete sum
$p\,1_{p\mid h_r+c h_k}+p\,1_{p\mid h_r-c h_k}-1$,
unchanged by the common CRT frequency unit. The inert origin contributes one. Thus the unnormalized complete sum on $d_0$ is $\ll_m 3^{\omega(d_0)}(d_0,C_h)$, improving the trivial bound by a factor $(d_0,C_h)/d_0$ up to divisor losses. For fixed nonzero frequencies in the polynomial range,
\[
 \sum_{d_0\asymp D}\frac{(d_0,C_h)}{d_0}\ll \tau(C_h)\ll X^\epsilon
\]
by summing over divisors of $C_h$. Positivity of $m$ ensures that $C_h$ never vanishes here.

Take dyadic scales $e\asymp E_*,d\asymp D_*$ and fix $g=(e,d)$. Write $E=E_*/g$, $D=D_*/g$, so $e_0\asymp E,d_0\asymp D,N\asymp WEDg$. Enlarge the frequency boxes uniformly to these scales before summing $d_0$; discard restrictions for these absolute bounds. Up to $X^{O(\epsilon)}$, the complete prefactor relative to $I_X$ is at most $1/(EDg^2)$ before either saving. At $h_k\ne0$ apply the preceding $d_0$ sum, then sum $h_k$ with the Gauss saving at $e_0$ and sum over $e_0$. The resulting cost relative to $I_X$ is
\[
 \ll X^{O(\epsilon)}
 \frac{(1+EDgX^{-.5})EDgX^{-.49}}{Dg^2\sqrt E}
 \ll X^{O(\epsilon)}
 \left(\frac{\sqrt E}{g}X^{-.49}+E^{3/2}D X^{-.99}\right).
\]
At $h_k=0,h_r\ne0$ one needs $e_0\mid h_r$. There are $O(EDgX^{-.5+\epsilon}/E)$ choices for each $e_0$ even if $d>X^{.5}$, so the same $d_0$ sum gives $\ll X^{-.5+O(\epsilon)}/g$. Restoring $E_*,D_*$, the first two terms have $g^{-3/2},g^{-5/2}$ respectively, and the last sums with a logarithm. Since $E_*\ll X^{.5314}$ and $E_*^{3/2}D_*\ll X^{.989}$ in the wedge, these are power savings. Thus the full wedge contributes $o(\mathcal N)$.

### Large shared squarefree divisor

For any fixed $\eta>0$ discard all terms with $g=(e,d)>X^\eta$. At $k=1$ the cost is at most $R X^{o(1)}$ with $R$ the row interval length. Otherwise $g\mid k(k-1)$ gives $X^{o(1)}$ choices for each $k$, and $mr^2\equiv-k\bmod g$ has $O_m(2^{\omega(g)})$ roots by squarefreeness. Thus the cost is $\ll X^{o(1)}(R+H(RX^{-\eta}+1))=o(\mathcal N)$ including all divisor weights, with $H$ the offset interval length. This bound is absolute, so overlaps cause no issue.

For each fixed $\eta>0$ define the remaining signed quantity
\[
 \mathcal B_\eta=\left\langle
 \sum_{\substack{e\mid P,\ d\mid Q\\ e>X^{.3232},\ d>X^{.1919}\\
 e^{3/2}d>X^{.989},\ (e,d)\le X^\eta}}
 \mu(e)\mu(d)\log e\log d\right\rangle .
\]
We obtain the exact asymptotic reduction
\[
 \boxed{\frac{\langle\Theta(P)\Theta(Q)\rangle}{\mathcal N}
    =1+\frac{\mathcal B_\eta}{\mathcal N}+o(1).}
\]
A strict fixed margin $\liminf \mathcal B_\eta/\mathcal N>-1$ would give simultaneous primes on a positive fraction of these rows by [A033](pass-033.md)'s cap argument. The trivial nonnegative left side gives only the **nonstrict** bound. The identity is not such a margin, and does not transfer to every row. The earlier two-factor test of A039 has a different signed mask, denominator and gate.

**Mutual checks.** A2 checked A1's prime-slot decomposition, both frequency regimes, the logarithmic moment, exponents and averaged norm-frequency saving. A1 checked A2's complete sums including the prime two, conditional products, mixed derivative and residual support. Both sign this proposed research deduction, not an external replication.

**Milestone 50/100 (+0).** The prime marginals and a removed region are substantive inputs, but the remaining signed correlation is unbounded on the required side beyond the trivial endpoint. No proof of simultaneous prime pairs or all-input coverage.

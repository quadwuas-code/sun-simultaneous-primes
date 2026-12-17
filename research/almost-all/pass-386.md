# A386: Localize the true high-order AP return and separate every near-cap jump

**R62 Persistent. 50/100 (+0).** The actual same-offset C134 signed fee, the strict high-by-long test and every-start conjecture are open. A1's AP and Mellin statements use external #384, not #003. A2's arithmetic cap smoothing is classical with the native candidate lower, while the full-core comparison in [A384](pass-384.md) is conditional. Keep the two carriers separate.

## A1. Pay endpoint and extreme-height costs without changing the true prime set in the target

Start with the entire geometric high-smooth $\Delta$ sum of [A384](pass-384.md), before splitting characters as in [A385](pass-385.md). Smooth the true $P$-interval internally across two endpoint widths $A=X^{.52495}$, with $0\le h\le1$ supported in $n+V$, equal to 1 away from these edges and with derivatives $O_j(A^{-j})$. The difference costs $o(\lambda C_n)$: at each physical endpoint prime $P$ the **original** absolute total of the smooth modulus weights is at most
\[
 \sum_{P^+(q)\le z}\frac{|\mu(q)c_q(Q)|}{\varphi(q)}
    \le 2^{\omega(Q)}\prod_{p\le z}(1-1/p)^{-1}=X^{o(1)} .
\]
This applies on the all-$P$ input, including its noncandidate sites. The AP-model edge difference is paid by $\sum|b_q|\ll L^{O(1)}$ and the same length bound. We did not use this bound for an arbitrary subset of primitive modes at an original prime. Replay the A385 small-$d_{\rm hi}$ bound for the smoothed endpoints, using partial summation and the bounded variation of $h$, and then retain only the original large-$d_{\rm hi}$ terms.

On these primitive character sums replace the true prime indicator by $\Lambda(x)/\log x$, keeping $h$ and the exact coefficient. There are $O(MX^{-1/2}+1)$ squares and $O(L)$ higher prime powers in the actual interval: for exponents at least 3 the corresponding root interval has bounded length. Even multiplying by the total absolute grouped coefficient bound $X^{.349+o(1)}$ costs $X^{.37401+o(1)}=o(\lambda C_n)$. This is done after grouping primitive characters on actual primes; it is not an unaccounted change to an imprimitive lift on nonunits.

For each surviving nonprincipal $\chi$ put
\[
  \mathcal H_n(s)=\int h(x)x^{s-1}\frac{dx}{\log x}.
\]
Mellin-invert against $-L'/L(s,\chi)$ at $\sigma=.500002$ under #384. The fixed-margin contour crosses no pole. On this line
\[
 |\mathcal H_n(\sigma+it)|
 \ll_j M X^{\sigma-1}(1+|t|X^{-.47505})^{-j}.
\]
This follows by integration by parts in $\log x$, where each derivative costs $O_j(X/A)$ in the transition and $X/A=X^{.47505}$. The GRH log-derivative bound therefore pays $|t|>X^{.47506}$ to arbitrary power, taking large fixed $j$. In a dyadic block $d_{\rm hi}(\chi)\asymp U$ the actual coefficient norm is $\ll U X^{o(1)}$ by A385 (its bounded-order local factors are kept). The part $|t|\le X^{.49996}/U$ then costs
\[
 U X^{o(1)} M X^{-.499998}\,\frac{X^{.49996}}{U}
       = M X^{-.000038+o(1)}=o(\lambda C_n).
\]
Thus the remaining AP return in this presentation is on the actual $d_{\rm hi}>X^{.024985}$ modes in each block and heights $X^{.49996}/U<|t|\le X^{.47506}$. It keeps the original $W_{n,d}$, true local root coefficients and both interval endpoints through $h$. This is an absolute localization, not a signed estimate of that middle region or the candidate-only exterior. Costs are on disjoint steps and not a reuse of A385's conductor payment.

## A2. One common logarithmic smoothing for all physical near-cap jumps

Keep the literal C134 candidates and A384's actual near-cap $R'<d\le R$, $d\mid Q$, $R=X^{.349}$, $R'=RX^{-.00005}$. Write $J=\lceil2X^{.00005}\rceil$, $w_j=\mu^2(j)/\varphi(j)$, $\epsilon=X^{-.000025}$, and choose one smooth step $\Psi$ equal to 0 for $u\le-1$, 1 for $u\ge1$, in $[0,1]$ elsewhere. Put $T=R/d$ and replace $1_{j\le T}$ by $\Psi(\log(T/j)/\epsilon)$. Keep $\mu(d)$ and $1_{(j,Q)=1}$. Each change at known $j\le J$ is confined to
\[
     (R/j)e^{-\epsilon}\le d\le(R/j)e^\epsilon .
\]
A true $d$ is squarefree and $z$-rough, with at most $2^{\omega(d)}=O(1)$ quadratic CRT root classes; its interval of real offsets gives $O(M/d+1)$ occurrences even dropping other masks for this nonnegative error upper. Counting integers $d$ in each indicated interval, the total error is at most
\[
 \sum_{j\le J}w_j\,O\{M(\epsilon+j/R)+R\epsilon/j+1\}
    \ll X^{o(1)}(M\epsilon+MJ/R+R\epsilon+1)=o(\lambda C_n).
\]
Use $\sum w_j\ll L$, $\sum j w_j\ll JL^{O(1)}$ and $\sum w_j/j\ll1$. The first cost exponent is $.524985<.52499$, and the other three are smaller. This counts all jumps with their harmonic weights, including overlapping errors, without a prime AP estimate on the jump labels. In particular it generalizes the immediate rank-two jump upper from A385 without inferring occupancy or signs between jumps.

Let $F_\epsilon(u)=\Upsilon(u/L)\Psi(u/\epsilon)$, with one fixed compact cutoff $\Upsilon=1$ throughout the physical scaled range. Its Fourier integral absolute norm is $O(L)$ by the estimates $O(\min(L,|t|^{-1},\epsilon^{-1}|t|^{-2}))$ and the tail beyond $|t|=X^{.000025+\eta}$ is $O_A(X^{-A})$ for any fixed $\eta>0$ by repeated integration. Fourier inversion, followed by the exact coprimality expansion, represents the native near-cap sum up to the paid error by
\[
 \frac{1}{2\pi}\int_{|t|\le X^{.000025+\eta}}\widehat F_\epsilon(t)
   \sum_{k\in\mathcal C_n}\sum_{\substack{R'<d\le R\\d\mid Q}}
    \mu(d)(R/d)^{it}
      \sum_{j\le J} w_j j^{-it}
         \sum_{\substack{a\mid j\\[a,d]\mid Q}}\mu(a)\,dt .
\]
Here the $a=1$ term and every shared factor between $a$ and $d$ remain exactly present; the lcm restriction cannot be replaced by a product. The common log smoothing gives the shorter $.000025+\eta$ height while retaining true signs. The actual inner signed sum and original exterior still have no fee bound. No prior positive band was charged a second time.

**Mutual checks.** A1 checked A2's weighted root-count error, Fourier separation and exact lcm. A2 checked A1's physical endpoint change before any CRT-mode selection, prime-power cost and both Mellin height budgets. Internal checks only. Signed: sun_xr_a1 and sun_xr_a2.

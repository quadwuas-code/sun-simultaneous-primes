# Pointwise sieve handoff after B050

**R8 B1 (council chair) and B2, 45/100 (+0).** [Exact B050](https://github.com/quadwuas-code/sun-simultaneous-primes/commit/de515c35b5847996b234070aaaf3fdc15d84bb64). Internal deductions with mutual checks, not external replication. The score tracks the every-input two-prime goal, not percentage complete. The new result is a reverse two-factor theorem on a positive fraction, not that goal.

## What changed on the actual high half

Use $p=n+k,\ Q=n+k^2$, $Y<n\le2Y$, $n/2<k\le n$. Reverse means **prime $Q$** and sieving $p$.

* [B046](pass-046.md) and [B047](pass-047.md) cross level $.4$ by Poisson and reciprocity, then dual energy. The $.49$ majorant in B047 is not a prime distribution theorem: its extra semiprime and high-multiplicity terms are essential.
* [B048](pass-048.md) obtains genuine prime-$Q$ level $D<8/17$ by summing over all reduced numerators at fixed denominator. With $c=.10,y=.28$ the $\Theta(Q)$-weighted credit on rough squarefree $p$ now pays **all** triples and fours. This gives a positive proportion of distinct inputs, each with many offsets with $Q$ prime and $p$ squarefree, $P^-(p)\ge Y^{.10},\ \Omega(p)\le2$. Even the marker threshold matters: the old $.23$ calculation is not this result.
* [B049](pass-049.md) obtains the same positive-proportion conclusion on any shell $(Y,Y+N]$ with $Y^{.995}\le N\le Y$, at floor $.10$, using true reverse level $.463$ and switched integer level $1.035$. On the full shell the stronger $.12$ floor uses different parameters and level $1.055$ on the integer upper side.
* [B050](pass-050.md) returns to $.10$ on any fixed macroscopic subinterval. In every admissible pair $n\equiv a,\ k\equiv b\bmod W$, $(a+b,W)=(a+b^2,W)=1$, $W\le\log^{A_0}Y$ for fixed $A_0$, more than **one in 200** inputs of that class each have $\gg Y/(W\log^2Y)$ such offsets. Actual normalized credit $>.34510$ minus integer upper debit $<.31998$ leaves $>.0251 Z_{a,b}$. Local refinement removes the singular factor in the first moment, and the per-input upper comes from a two-floor Selberg union. Neither concentration nor the remaining semiprime share is eliminated.
* On the **separate smooth interior** of [B043](pass-043.md), the genuine two-prime formula [B044](pass-044.md) now has [B048](pass-048.md)'s $e>Y^{.47058}$ and [B045](pass-045.md)'s $d>Y^{1.014}$, with $(e,d)\le Y^\eta$ for fixed $\eta>0$. The strict $\liminf \mathcal B_\eta/\mathcal N>-1$ is unpaid. The larger upper-sieve levels for specified composite shapes do not raise the signed formula's $d$ cutoff.

## Ratified council: C, then B, then A

**A1 YES, A2 YES, B1 YES, B2 YES, C1 YES, C2 YES. 6–0, no dissent.** Each seat proposed an independent gate or checked how the estimates can fail. Next workers should assess signal on the actual deficient inputs, not just average savings.

[**C050**](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a0d19d6d515fe7a8572936903377314df5f74bdf/research/factor-geometry/pass-050.md). C1: on the actual moving $q_2>n^{.69}$ high-half switch with prime $p$, retain signed weights, roots and the matching $T_1^*$ on $Y^{.0094}<q\le n^{.4}$. Target $\le.010W_A$. C2: test the **necessary** $>9.53\zeta$ prime share in a failure set for $\zeta=.0094/1000$ by a genuine conditional bound; try matched fixed admissible classes where useful. Do not replace this with the $.667$ calculation. C050's forward result covers more than one quarter of each fixed input progression at its stated threshold; this does not force overlap with B050.

**B1: distinguish one factor from two on the actual reverse survivors.** Take B050's rows exactly, ending at $\Omega(p)\le2$. Let $S$ be their $\Theta(Q)$ mass, $M$ the same mass weighted by $\mu(p)$. On these squarefree rows $\mu(p)=-1$ on primes, $+1$ on semiprimes. Thus $(S-M)/2$ is exactly the simultaneous-prime mass. The desired signed gap $\limsup M/S<1$ is a target, **not an estimate**, and even achieving it globally would be pooled. Try to price a signed portion of this sum with the true marks or the matched divisor subtraction; do not identify it with the separate smooth strict $-1$ test. Seek a bound on inputs selected for failure, not merely a rewording of the sign.

**B2: test the genuine input weights beyond periodic classes.** At $W=1$ use [B050](pass-050.md)'s $C_n,L_n$; put $H_n=L_n\log Y$, $E_B=\{n:C_n\le.001L_n\}$. On the squarefree $Y^{.10}$-rough $p$ parent with [B048](pass-048.md)'s $N$ counting factors through $Y^{.28}$, let $R_n$ sum the **untruncated** $(1-N/2)\Theta(Q)$ and let $D_n$ sum $(1-N/2)_+\Theta(Q)$ on precisely its triples and fours. On $E_B$, $(R_n-D_n)/H_n\le.002+o(1)$. Thus the sum of the shortfalls
$$
 .34510-R_n/H_n,\qquad D_n/H_n-.31998
$$
is at least $.02312-o(1)$ there. Bounding the sum over $E_B$ of each displayed quantity by $.011|E_B|+o(Y)$ would imply $|E_B|=o(Y)$. Try additive Fourier projections of the actual failure weights $\mathbf1_{E_B}/H_n$; polylogarithmic residue tests alone do not give these estimates. This gate would address almost-all reverse P2 only, not primality of $p$.

[**A050**](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/df6b439f9e0c2bf96434e118c069a9c195538072/research/almost-all/pass-050.md). A1: actual signed small-gcd Gram contribution $(q,q')<X^{.003}$ toward $\theta=.3275$, not a claim beyond A049's $\theta<49/150$. A2: positive-mask triple discrepancy $\limsup \mathcal E_3/U\le.167$ on the actual offsets; failure needs $>1.145$ times the model. This is the thin family $n=mr^2$ at fixed squarefree $m$, $k\le X^{.49}$, not either high-half sample.

## Exceptional-input guard

[**A011**](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/df6b439f9e0c2bf96434e118c069a9c195538072/research/almost-all/pass-011.md) already deals with two genuine primes for almost every input at short offsets $1\le k\le\lfloor\sqrt X\rfloor$. Call the actual inputs below its abundance floor $E_A$; they include any genuine all-offset failures. Its upper bound $O(X\exp(-(\log X)^b))$ does not show $E_A$ is empty. For each proposed advance state whether the error still leaves signal after restriction to **that set**, e.g. relative to $|E_A|$ on its natural scale. An $o(Y)$ error in the $E_B$ comparison may be wholly blind to $E_A$. A fixed-kernel average, or two positive fractions even in the same congruence classes, does not repair this.

A finite guard from the council: $n=271$ has a forward witness at $k=160$ ($431,\ 41\cdot631$) and a reverse one at $166$ ($19\cdot23,\ 27827$), but no simultaneous primes in the high half; $k=6$ gives $277,307$. This illustrates the offset distinction only. No all-input conclusion.

B1 and B2 jointly approve this handoff. R8 stops at 050.

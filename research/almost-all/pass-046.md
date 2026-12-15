# A046: The low angular band for prime supports and a higher signed level above the least-factor split

Use [A044](pass-044.md) and [A045](pass-045.md): fixed positive squarefree $m$, $X<mr^2\le2X$, $1\le k\le X^{.49}$, $P=mr^2+k$, $\alpha=k+r\sqrt{-m}$, $Q=N\alpha=mr^2+k^2$, the same moving smooth weight and prescribed legal cell. Put $\Delta=X^{-.01}$, $L=\log X$. Preserve $\mathcal N$ for the simultaneous-prime test and $U\sim\mathcal N/L$ for the signed two-factor test.

## A1: A deletion valid also at prime $q$

In the A044 projection $\langle Z T_3\rangle$ we can delete all angular Fourier modes $|h|\le T=X^{.0067}$ of the smooth test, at cost $O(X^{.99-c})$ for a fixed $c>0$. Keep its norm variable unchanged. More precisely extend the original smooth bump by zero on the circle at each fixed norm, Fourier expand it there, and apply this deletion to the **expanded ideal sums**, retaining the norm support, congruence restrictions and the sharp product cuts. This also works on the terms left after A045, where the modulus restrictions depend only on the dyadic ideal box. It applies to every squarefree support $q$ under discussion, including primes. The high angular modes are not estimated here.

Write $Y$ for the largest of the three $N(\mathfrak a\mathfrak y_i)$ and $V$ for the complementary norm, using the corresponding dyadic scales below. Thus $Y\gg X^{1/3}$ by multiplication and $Y\ll X^{.3366}$, $YV\asymp X$. Use A044's log-product separations and [A024](pass-024.md)'s class lattices with $\alpha=\beta\gamma$ of these scales. No wedge cut is made: all generators at these norms enter the Fourier expansion, even outside the original rectangle or with $k\le0$; the original smooth bump was zero there. The angular Fourier coefficient, also Fourier transformed in $\log(Q/X)$, is bounded uniformly by
\[
 C\Delta L^{O(1)}(1+|\tau|)^{-2}
\]
at norm frequency $\tau$: the angular support is $O(\Delta)$ and two derivatives in log norm cost log powers since the two rectangle coordinates scale radially together. Smoothly absorb $\log Q$. All sharp cuts separate as in A044. Work for fixed norm frequencies and auxiliary residues, then integrate at log cost. The remaining coefficients on each lattice are divisor-bounded up to log powers and independent of $h$, apart from the factors $e^{ih\arg\beta},e^{ih\arg\gamma}$.

For a lattice polynomial $S(\chi,h)$ of scale $D=Y$ or $V$, the local multiplicative characters of [A031](pass-031.md) satisfy
\[
 \sum_{\chi\bmod q\mathcal O}\sum_{|h|\le T}|S(\chi,h)|^2
 \ll X^{O(\epsilon)}D(q^2T+D).
\]
Indeed majorize the $h$ interval by a nonnegative rapidly decreasing function of $h/T$ with compactly supported Fourier transform and positive lower bound on $[-1,1]$ (square a suitably dilated band-limited bump). Orthogonality in $\chi$ and Poisson in $h$ leave congruent pairs of angular distance $O(1/T)$ with cost $O(q^2T)$ each. The strip argument of A044 with $\Delta$ replaced by $1/T$ counts $O(D+D^2/(Tq^2))$ pairs. This uses $\sqrt D/T\gg1$ and local reciprocal bases as there. Auxiliary congruence masks cost only log powers.

For $q\asymp J$ apply Cauchy over $(\chi,h)$ to the two sides with A031's $q^{-3/2+\epsilon}$ coefficients; sum $q$ and the complementary $b(t)$ weights as in A044. After dividing by $X\Delta$ the bound is
\[
 X^{O(\epsilon)}J^{-1/2}
 (1+J\sqrt{T/Y})(1+J\sqrt{T/V}).
\]
Here $.3233-o(1)\le\log_X J\le.3265$, and the squared nonconstant exponents are at most $.3265+.0067-1/3$ and $3(.3265)+2(.0067)-1$, both negative. This proves the deletion.

**Why a bare fourth moment is insufficient.** For three free factors of comparable norm $D=X^{1/3+o(1)}$ the same argument on a product gives a fourth moment of size at most $X^{o(1)}D^2(q^2T+D^2)$. Even replacing that upper bound by the idealized $X^{o(1)}D^2q^2T$ in Hölder with exponents $2,4,4$ leaves a normalized estimate of order $J^{3/2}T/X^{1/2}$, which in fact saves at $T=X^{.01}$. But the available $D^2$ inside the parentheses is larger than $q^2T$ there, and restoring it loses that saving: the resulting bound has exponent $(.3265+.01-1/3)/2>0$. Thus the issue is to remove or reduce that extra term for the actual nonprincipal characters, not to assume [B045](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/79afc0743fbe7e65f45554bf4e27b6ee058b289d/research/pointwise-sieve/pass-045.md)'s complete moment transfers to this setting.

## A2: A higher level for the genuinely signed upper least-factor part

Split [A037](pass-037.md)'s full mask $H=H_{\rm hi}+H_{\rm lo}$ at its least prime $p>X^{.210}$ versus the rest. In $H_{\rm hi}$ the $v=1$ terms are positive and $v$ prime terms negative; $v$ with two prime factors would force $pqv>pv^2>X^{1.05}$ by $q>v$. Here $q$ is the prime slot of the mask, unrelated to the support in A1. Preserve the four-factor contribution and both signs in the low part.

For $\lambda=H_{\rm hi}$, and individually for its positive and unsigned negative boxes, the divisor error of [A042 (1)](pass-042.md) satisfies
\[
 \sum_{\substack{d\le X^{.2339}\\(d,W)=1}}\mu^2(d)B_0^{\omega(d)}
 |\Delta_d(\lambda)|\ll_{B_0,N_0} I_X L^{-N_0}.
\]
Use A042's nonunit, zero-mode, prime-power and boundary conventions. In the zero mode the original $p$ slot against all the others only needs the lower exponent $.210$ instead of $.0808$; the long group still exceeds $.67$. Only in the nonzero modes retain $p$ and expand the other prime slots of exponent at least $.390$ as there.

On the limiting simplex use a group of exponent in $[.25,.395]$ when available. This allows $\delta=.2339$ in [A038 (1)](pass-038.md) since $.392-.4(.395)=.234$. Otherwise a slot of exponent $>.395$ is necessarily free. To see existence, if all slots are below $.25$, merge pairs with sum below $.25$ until none remain. The resulting at least five groups all have pair sums $>.395$ in the absence of the desired group. The group containing $p$ is at least $.210$; four others have total $>.790$, impossible. Thus in the remaining case a free slot has exponent at least $.395$, with A042 dual length exponent at most $.51+.2339-.395=.3489$ and complement at most $.605$. The four upper exponents of A042 are $.9839,.966825,.91445,.920425$, all strictly below $.99$. As in that pass compactness absorbs $o(1)$ box endpoint losses.

By the ordinary-cutoff derivative of [A038](pass-038.md) at both endpoints, the actual contribution
\[
 -\sum_{X^{.2319}<d\le X^{.2339}}\mu(d)\log d\,
 \langle H_{\rm hi}(P)1_{d\mid Q}\rangle \ll_N U L^{-N}
\]
for every fixed $N$, with absolute value understood. This is not a deletion of the low part over that interval.

The positive-box version also improves the upper price for A044's high triple exception of volume at most $.04371$ from $2/.2319$ to $2/.2339$. With the unsigned rough bound and volume estimates there this gives, for the **original full** remainder at $.2319$,
\[
 \liminf\mathcal R/U\ge-
 \left(\frac{1.1473}{.3232}+\frac{.3387}{.2399}
 +.04371\left(\frac1{.2339}-\frac1{.2399}\right)+.17135\right)>-5.138 .
\]
This is a small actual improvement, not attainment of the sufficient $-.735$.

**Mutual checks.** A2 checked the angular cutoff, broadening, packing and moment exponents. A1 checked the high-factor signs, merged-group argument, dual exponents and numerical lower bound. Both approve these proposed internal deductions.

**Milestone 50/100 (+0).** The strict direct margin and signed two-factor gate remain open. No simultaneous-prime or all-input conclusion.

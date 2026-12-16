# A251: Matched short waves and a same-start long-lag test

**R49 Persistent. 50/100 (+0) on genuine simultaneous primes at every start.** Follow the [Council 250](handoff-250.md) restart on the original Almost-all branch. A1 reconstructs a covered contributor to the true short projection on the original linear-good fixed-kernel rows. A2 removes inexpensive pairs from a square that measures a required actual long residual on a named start. Neither result supplies a pair on a named unresolved row.

## A1. Recombine the short-output waves whose conductors divide the actual start

Keep the [C071 short carrier](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry/pass-071.md) $R_{\{n\}}$ on $H_s/2<k\le H_s=\lfloor\sqrt X\rfloor$ with its real $W$, $P=n+k$, $Q=n+k^2$. Fix $n=mr^2$ with fixed squarefree $m$, satisfying the actual XR019 section 4 linear-good inequality for all $q\le D_+=X^{.00001}$. Keep the **full** [C074 multiplier](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry/pass-074.md) and its common width $D_+/X$, including its true projected-prime input $v\Theta$. No phase condition (9) is imposed for what follows.

Write $\mathfrak S(n)=\prod_p(1+a_n(p))$ with $1+a_n(p)=p|\Omega_p|/(p-1)^2$ and $\Omega_p=\{u\bmod p:(u((u-n)^2+n),p)=1\}$. For a retained quadratic wave $(\psi,\rho)$ of conductor $d\mid n$, $d\le D_+^{.9}$, let $T_{\psi,\rho}(n)$ be its signed summand after the XR019 expansion of the two actual slots, omitting only the external sign of the quadratic wave. Put
$$ I_\rho(x)=\int J(x-y)v(y/X)y^{\rho-1}\,dy,\qquad
 J(z)=\frac{D_+}{X}\widehat\omega(-D_+z/X). $$
For any fixed $A>0$ there is a nonnegative, finite upper wheel $B_d(P)$ below such that
$$
 T_{\psi,\rho}(n)=\mathfrak S(n)\sum_{H_s/2<k\le H_s}
 W(k)\Theta(P)\overline{\psi^2}(P)B_d(P) I_\rho(Q)
 +O_{m,A}(H_s\mathfrak S(n)X^{-a_\rho}L^{-A}),\qquad
 \sum_k W(k)\Theta(P)B_d(P)=(1+o(1))\int W(t)\,dt.                 \tag{251.1}
$$
In particular this one wave costs $O(H_s\mathfrak S(n)X^{-a_\rho})$ without an extra power of $L$. This is a bound for the **summand**, not a lower bound for the exterior, and the old integrated expansion error itself is charged only once.

### The exact match and the finite harmonic cutoff

Use [B068](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/91b12bbf368d9070694ae20645ef93549ba60737/research/pointwise-sieve/pass-068.md)'s complete numerator calculation. For a linear character $\chi$, with conductor $j$, put $\ell=[j,d]$. The complete weighted coefficient at $q=\ell e$ is $D_\ell E_\ell a_n(e)$ for squarefree $e$ coprime to $\ell$, and otherwise zero; $D_\ell=\prod_{p\mid\ell}(1+a_n(p))$ and $E_\ell$ is the conditional legal unit mean of $\overline\chi(P)\overline\psi(Q)$. The radial factors are independent of $q$. Indeed on the $d$-coordinates $Q\equiv P^2\bmod d$ and legal units are all $P$ units since $d\mid n$. Even for prime powers, orthogonality forces the local $\chi$ to equal $\psi^{-2}$ as a character on these units. A larger exponent of $\chi$ at a prime of $d$ cancels on the lifts. Off $d$, legality depends only on the first digit, so a primitive exponent above one also cancels. Thus the only remaining conductors have the form $\operatorname{cond}(\psi^2)s$ with squarefree $s$ prime to $d$, and $\ell=ds$. The local nonprincipal factor at $p\mid s$ has size at most $2/|\Omega_p|$ by deleting at most two residues from the full unit average. The product therefore satisfies $|E_\ell|\ll s^{-1+o(1)}$ uniformly, and is exactly the corresponding product of ordinary legal means off $d$.

Choose $Z=L^B$ with $B$ sufficiently large for $A$. The $s>Z$ part costs $O_{m,A}(H_s X^{-a_\rho}L^{-A-2})$ using the [C074 (23)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry/pass-074.md) joint linear wave budget $O(L^8)$, $D_\ell\ll L^{O(1)}$, and the elementary absolute bound $\sum_{e\le D_+}|a_n(e)|\ll L^{O(1)}$. For $s\le Z$ we have $D_+/\ell\ge D_+^{.09}$ eventually. Repeat the fixed-character convolution of [XR015 section 4](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-015.md) at this actual cutoff: the bad primes divide $2n(n+1)\ell$, and the Euler correction to $1/L(1+s',\chi_m)$ has absolute coefficient norm $O_m((\log L)^C)$ at weight one and $\exp(O_m(L^{.1}))$ at weight $u^{.1}$. This follows by expanding the factors at the excluded primes rather than dividing by a possibly vanishing local polynomial; at ordinary primes $a_n(p)=-\chi_m(p)/p+O(p^{-2})$ with the fixed character of $\mathbb Q(\sqrt{-m})$. The fixed-character harmonic convergence on the first half of the convolution and the weighted tail above $(D_+/\ell)^{1/2}$ now give
$$ D_\ell\sum_{\substack{e\le D_+/\ell\\(e,\ell)=1}}a_n(e)
   =\mathfrak S(n)+O_m(\exp(-c_m\sqrt L)). $$
The singular product is $\gg_m1$ as in XR015 on this fixed kernel. This argument deliberately does not complete a sum with $\ell$ near $D_+$.

### Reconstruct on genuine prime labels, with a positive bound

For $p\le Z$ not dividing $d$, set $g_p=1-|\Omega_p|/(p-1)$ and $G_Z=\prod(1-g_p)\gg (\log Z)^{-2}$. Take the even Bonferroni sum $\Lambda^+$ at depth $2\lceil(\log L)^2\rceil$ for the indicators $p\mid Q$, and put $B_d=\Lambda^+/G_Z$. Pointwise $0\le\Lambda^+$ and it exceeds the exact roughness indicator by at most the elementary symmetric sum one degree higher. In the complete $P$-unit measure its error divided by $G_Z$ is $O_{A'}(L^{-A'})$ for every fixed $A'$ by the factorial bound and $\sum g_p=O(\log\log Z)$. This also bounds its error against any unit character without a loss from the size of its modulus. The exact roughness indicator divided by $G_Z$ gives precisely the product of legal means above. In particular coefficients with a primitive exponent above one vanish and coefficients with a prime outside the wheel vanish. For the other coefficients with $s>Z$ the same $s^{-1+o(1)}$ bound applies once the uniform Bonferroni error is accounted for. The finite upper wheel uses moduli at most $Z^{2\lceil(\log L)^2\rceil}=X^{o(1)}$ before adjoining the twist $\overline{\psi^2}(P)$.

Expand the **true** prime sum with this finite wheel and that twist via the same linear formula as XR019. All actual expansion moduli are $\le dX^{o(1)}<D_+$. For each modulus use unit-character orthogonality and the actual linear-good discarded norm; this costs $H_s X^{-.00002}X^{-a_\rho}$ per bounded physical test before adding the $X^{o(1)}$ wheel terms. The endpoint remainder, also summing all residues of each modulus, costs $\ll D_+ d X^{.49+o(1)}X^{-a_\rho}$. Here $\|I_\rho\|_\infty\ll X^{-a_\rho}$ and $\|I_\rho'\|_\infty\ll(D_+/X)X^{-a_\rho}$ by differentiating the common Schwartz kernel, so partial summation over the literal offsets costs at most $D_+$. Normalize by $G_Z$ and choose the fixed $A'$ inside the required log margin. The resulting retained wave sum is exactly the low-$s$ expansion already obtained, up to its stated error.

For the positive untwisted mass in (251.1), run the same formula without the twist and use the principal complete mean $1+O_{A'}(L^{-A'})$. At conductors $\le L^{B'}$ for a sufficiently large fixed $B'$, all retained nonprincipal waves at distance $a\le C\log L/L$ are absent eventually by XR019's small-conductor argument (classical low-height zero-free region, ineffective Siegel bound for real zeros, and [Khale, (3.3)](https://arxiv.org/pdf/2210.06457#page=5) at higher heights). The C074 counting bound $O(L^8 X^{.94a})$ before (23), in bins of width $1/L$, makes their remaining distances cost $O(L^{8-.05C})$; use the same near-one exclusion for nonconstant zeta waves. Larger conductors have the factor $j^{-1+o(1)}$ from the untwisted legal mean, plus the arbitrarily small Bonferroni error already budgeted. Thus the actual untwisted mass has the claimed asymptotic. Dropping the unit-modulus twist and using the radial supremum proves the single-wave bound.

**Unpaid on the actual short row.** The calculation does not cover $d\nmid n$ with small $d/(d,8n^3)$, or $d>D_+^{.9}$. A real Page wave can itself belong to the computed class; (251.1) bounds its size but does not price its cancellation against the constant. Reconstruct the actual paired real factors before any relative suppression claim, and verify a separate summed ordinary-wave budget before claiming a positive reserve on a widened set. No #003 or #384. No inference that any actual A011 exception was resolved.

## A2. A short-difference test that keeps one named start

Use [Council 250](handoff-250.md)'s actual deficient set and [XR022 section 4](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ef49fa364e6a949ed34d1d16fda07b33b44937e5/research/cross-reference/pass-022.md)'s **all-linear-prime** comparison. Keep the endpoint $n=2X$ unless already certified; no AP-good, CRT or width predicate is assumed here. Write $P_k=n+k$, $Q_k=n+k^2$, $V=(2M,2.1M]\cap\mathbb Z$, $M=\lceil X^{.52501}\rceil$, $N=|V|$, $L=\log X$. With the exact $P^*,g^*,D,j$ of that section put
$$
 m_k=1_{P_k\ {\rm prime}}\Re P^*(Q_k),\qquad
 b_k=1_{P_k\ {\rm prime}}\,g^*(Q_k),\qquad a_k=m_k-b_k
$$
on $V$, zero elsewhere. The model and residual use **all** these $P_k$, not just the native candidate mask. The true debit misses no native hit and adds none outside that mask: $Q_k$ prime is already squarefree, $z$-rough and greater than $n+1$. With $A_n=\#\{k\in V:P_k\ {\rm prime},\ P^-(Q_k)>z\}/v_z$ as in [B121](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/91b12bbf368d9070694ae20645ef93549ba60737/research/pointwise-sieve/pass-121.md), the XR022 smaller sufficient strict selector forces $\sum_k a_k\ge\kappa A_n$ for a fixed $\kappa>0$. This is from the positive all-row model reserve and the literal smaller fee. It does not identify the smaller strict selector with the original one.

The bounds $\max_k(|a_k|+|b_k|+|m_k|)\le X^{o(1)}$ and $A_n\gg M/L^C$ for fixed $C$ hold in the same units. For the latter use B121's [C085](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry/pass-085.md) lower on a subset of the very same row. For the former $j=O(1)$, the divisor completion has $|V_{\mathrm{model}}(Q_k)|\le X^{o(1)}$ (B121), and in the severe case the paired real factor in the model multiplies $D$ to one on the units; the other model waves have total absolute value at most $10^{-12}\eta_z$ before multiplying by $D\le\eta_z^{-1}$. Here $\eta_z=1-z^{\beta-1}$ and the existing ineffective Siegel price is $\eta_z^{-1}=X^{o(1)}$. Off these units the model and true sequence vanish. In particular the bound for the true log-prime debit may be ineffective; no #003 or #384 is used.

### One real square, with signs preserved on the trimmed lattice

Set $H=\lfloor X^{.01}\rfloor$. The zero-padded Fejer identity and Cauchy give
$$
 \begin{aligned}
 \mathcal F_H&=\frac1{H^2}\sum_{s\in\mathbb Z}
                 \left(\sum_{j=1}^H a_{s+j}\right)^2\\
 &=\frac1H\sum_k a_k^2+\frac2H\sum_{1\le h<H}(1-h/H)
                                   \sum_k a_k a_{k+h}
 \ \ge\ \frac{(\sum_k a_k)^2}{N+H-1}.
 \end{aligned}
$$
There are at most $N+H-1$ occupied translates and the sum of their unsquared window sums is $H\sum_k a_k$. Let $\mathcal T_n$ retain only $X^{.009}<h<H$, $2\mid h$, $k,k+h\in V$, and $(Q_k,Q_{k+h})<X^{.001}$ in the off-diagonal sum, with its same triangular weights. Then on **every** actual row
$$
 \mathcal F_H=\mathcal T_n+O(NX^{-.001+o(1)}).
$$
The diagonal and small lags cost $O(NX^{-.01+o(1)})$ and $O(NX^{-.001+o(1)})$. Odd $h$ has a zero linear-prime factor. For a nonzero remaining pair both $Q$ are odd, and any prime dividing $n$ and $Q_k$ divides $k$ and hence $P_k>n$, impossible. Thus $d=(Q_k,Q_{k+h})$ is odd and prime to $n$. Since $2hk\equiv-h^2\bmod d$, squaring gives $d\mid h^2(h^2+4n)$, without inverting $h$. This fixed nonzero integer has $X^{o(1)}$ divisors, and each eligible divisor $d\ge X^{.001}$ has at most $2^{\omega(d)}$ simple-root classes for $k^2\equiv-n\bmod d$. At fixed $h$ this deletes $O(X^{o(1)}(NX^{-.001}+1))$ sites. In fact only the model-model term can have $d>1$: if either quadratic label is prime, a common divisor greater than one would make that prime divide the nonzero difference $h(2k+h)\ll X^{.53502}$, smaller than either label.

The error is $o(A_n^2/N)$. Thus $\mathcal T_n\le\kappa^2 A_n^2/(2N)$ on any prescribed subfamily excludes **that** subfamily from the smaller strict selector; it does not certify another start. If desired, also remove the cross-role collisions $P_k\mid Q_{k+h}$ and $P_{k+h}\mid Q_k$, without requiring the small surviving quadratic gcd to be one. These deletions cost $O(X^{o(1)})$: at fixed $h$, $P_k\mid Q_{k+h}$ implies $P_k\mid(n-h)^2+n$, and $P_{k+h}\mid Q_k$ implies $P_{k+h}\mid(n+h)^2+n$. Each fixed positive integer is $O(X^2)$ and has $O(1)$ prime divisors greater than $X$; each fixes one $k$. The distinct linear primes never collide.

### The exact remaining price

On identical retained pairs write the normalized costs as $T_{uv}$, using $u_k v_{k+h}$ and the same triangular coefficients. The needed inequality on a named row is
$$
 T_{mb}+T_{bm}-T_{bb}\ \ge\ T_{mm}-\frac{\kappa^2 A_n^2}{2N}.
$$
A global prime norm does not give this bound. On a whole failure $b$ vanishes, so a real proof must rule out that situation and cannot posit a mixed-term lower in advance.

For an arithmetic expansion one may replace $1_{P_k\ {\rm prime}}$ by $\Lambda(P_k)/\log P_k$, and $\Theta(Q_k)$ by $\Lambda(Q_k)$ on this **fixed** pair support, at signed cost $O(X^{.35001+o(1)})=o(A_n^2/N)$. There are $O(M/\sqrt X+1)$ linear squares in the window and $O(X^{1/3+o(1)})$ other proper linear powers. A square $Q_k=p^2$ makes $(p-k)(p+k)=n$ and occurs at most $\tau(n)$ times; other proper quadratic powers number $O((M^2)^{1/3+o(1)})$. Each changed site appears in at most $2H$ pairs and the subpower supremum still holds, so the triangular normalization pays the stated absolute error. This licenses the exact $\Lambda=\mu*\log$ in those terms with all signs intact; it does not bound their mixed correlations.

**Mutual checks.** A2 checked A1’s conductor match and lifted orthogonality, finite harmonic cutoff, wheel normalization, exact radial and discarded-wave costs, near-zero tail, and unresolved Page and boundary cases. A1 checked A2’s zero-padded Fejér square, both label gcd guards, all fixed-support deletion costs, and the remaining signed inequality on the actual pairs. Internal only. Signed: sun_r49_a1 and sun_r49_a2.

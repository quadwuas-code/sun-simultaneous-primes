# B076: Move the small semiprime debit and sharpen the aligned split-factor cut

**45/100 (+0).** B1 transfers part of the genuine signed deficit to larger cofactors; no upper bound on the remaining deficit. B2 improves the conditional floor on the unchanged weighted cells and deletes additional composite rows under the hypothetical Page zero. Neither excludes a failed start. The earlier spectral steps use the cited Grimmelt-Merikoski preprint.

## B1. Transfer the small semiprime debit exactly to outputs with larger cofactors

Keep [B074](pass-074.md) and [B075](pass-075.md)'s **ordinary** high-half normalization, including actual linear primes, $D=Y^{.49}$, $\varepsilon=.0005$. Take $h$ sufficiently large at the outset for both B074 and the additional use of its (1) below, then $\kappa$ sufficiently small. Set $D'=Y^{.4945}$. On $m=Q$ define
$$
 U(m)=\sum_{\substack{Z_0\le b\le D,\ b\ {\rm prime}\\ b\mid m}}
  (\log b)\sum_{\substack{e\mid m/b,\ e\le D'/b\\ (e,b)=1}}\mu(e),
 \qquad K_n=\mathcal F_n[I(A_X+\mu B_X+U)] .
$$
This is a change of signed weights, **not** an improved upper bound for the old positive semiprime debit. The new integrand vanishes whenever $m/P^+(m)\le D$, including on primes. On **each** input with zero high-half pairs, outside B071's exceptional kernels,
$$
 K_n<-.998\, C_z(n) .                                                  \tag{1}
$$
Thus the same inequality holds in sum on every nonempty subset of such failures, including a singleton. It is a necessary condition; we do not have the opposite bound.

**Why the support changes.** Write $m=qv$ with $q=P^+(m)$ and $v\le D$ on the sharp support $I=1$. Then $q>X,D'$, and the old folded weight is $-\log v$ for $v$ prime and zero otherwise, by B075's divisor calculation (which works through $v=D$). For each marked prime $b\mid v$, *every* divisor of $v/b$ is below $D'/b$, so its inner sum is $\mathbf1_{v=b}$. This cancels the old weight exactly. Moreover on a squarefree semiprime with smaller factor $>D$ the new tag is zero. Thus the compensation for **all** the removed semiprimes through $D$ is carried by numbers with at least three factors and cofactor $>D$. In particular
$$
 K_n=J_n(.10)-\mathcal F_n[ I\mathbf1_{Y^{.10}<m/P^+(m)\le D}
          (A_X+\mu B_X) ]+
       \mathcal F_n[I\mathbf1_{m/P^+(m)>D}U] .
$$
Separately estimating the absolute value of that last transfer would throw away its cancellation.

**Signed price.** With $f$ from B075 and $b_r$ the B074 filter coefficients put
$$
 H_n^{\rm tag}=\sum_{Z_0\le b\le D,\ b\ {\rm prime}}
  (\log b) f(b)\sum_r b_r f(r)
   \sum_{a\mid r}\mu(a)
     \sum_{\substack{j\le D'/(ba)\\(j,br)=1}}\mu(j) f(j).
$$
Uniformly on every input,
$$
 |\mathcal F_n[IU]-H_n^{\rm tag}|\le .0005 C_z(n).
$$
Indeed $|U|\le(\log m)\tau(m)$ even without squarefreeness, so B074 (1) pays the replacement of $I$ by $\mathcal B$ with room for the progression error. In the expansion $b$ is coprime to $r$ and $e$; write $a=(e,r)$ and $e=aj$. This gives precisely the displayed local factors. Every modulus $b[e,r]\le D'Y^{.004}=Y^{.4985}$, and at each modulus the coefficient and the root count together are divisor-bounded up to a log. Thus [B072](pass-072.md)'s weighted linear-prime progression argument gives any fixed log saving, with no hypothesis on $n$.

Outside [B071](pass-071.md)'s exceptional kernels, $H_n^{\rm tag}=O_A(L^{-A})$ to any requested precision. Here it matters that $D'/(ba)\ge Y^{.0005}$ even at the *largest* tag. To see the saving uniformly, put $Z=\exp(L^{.7})$. In the inner sum replace $f(s)$ by $1/s$ for primes $s>Z$ by B075's largest-marked-prime expansion: the extra Möbius signs only change the sign of the marked prime, and omitting divisors of $br$ costs $O(L/Z)$ there. The character estimate is uniform over both moving endpoints. After replacement the Dirichlet coefficients are the convolution of $\mu(j)/j$ with the coefficients of
$$
 \prod_{\substack{s\le Z\\s\ {\rm prime}}}
   \frac{1-\mathbf1_{s\nmid br} f(s)s^{-v}}{1-s^{-1-v}}
 \prod_{\substack{s\mid br,\ s>Z\\s\ {\rm prime}}}(1-s^{-1-v})^{-1}
$$
in Dirichlet variable $v$. The absolute coefficient sum tilted by $j^{1/\log Z}$ is $L^{O(1)}$: use $f(s)\ll1/s$ on the small primes and $\sum_{s\mid br,\ s>Z}s^{-1+1/\log Z}\ll L/Z$ on the rest. The convolution multiplier's tail beyond $Y^{.0002}$ is therefore negligible by Rankin; on the shorter part the ordinary Möbius harmonic sum has cutoff $\ge Y^{.0003}$ and arbitrary log saving as in B066. All outer weights cost only $L^{O(1)}$ in absolute sum since $|b_r|\le1$ and $\sum_{r\le Y^{.004}}\tau(r)f(r)\ll L^{O(1)}$. This proves the claim with the same type of kernel exclusions, not by removing exceptional $n$ after pooling.

Consequently on any failed high window, even on the excluded kernels,
$$
 |K_n+G_n-H_n^{\rm tag}|\le .001 C_z(n)
$$
by B074. On good kernels $G_n/C_z(n)=1+o(1)$ gives (1); on bad ones the displayed arithmetic center must be kept. For a contradiction one needs a strict reverse saving on the actual all-offset failures (including $k=0$), not a mean over the larger short-miss set. No such saving, no pointwise prime-pair conclusion, and no addition to the separate hypothetical budget below.

## B2. A larger floor on the very same cells, and a two-factor cut across both outputs

Use only [the 075 handoff](handoff-075.md)'s **hypothetical** aligned, nonmatching branch: $L=\log Y$, $w\le\exp(L^{.30})$, $\Delta=1-Y^{2(\beta-1)}\le L^{-4}$, $w\mid n$ and nonprincipal product character $\psi$. No assertion of such a zero. Keep **exactly** the $e=-1$ cells $C_{ij}$, $W$, $t=.09$, $u=.245$, $z=Y^t$ and $N_n=X_n V_n^*(z)$ there. Here $p=n+k$ need not be prime, $Q=n+k^2$, and split means $\chi(q)=1$. Put
$$
 B_n=\frac{L N_n}{\Delta^2\log L}.
$$
Delete offsets where a prime divides both outputs, or where **any two distinct split prime factors of $pQ$** have product $\le B_n$. Call the retained cells $C'_{ij}$. Then uniformly at each eligible start
$$
 0\le\sum(C_{ij}-C'_{ij})=o(N_n),\qquad
 \liminf_{Y\to\infty}\frac{\sum C'_{ij}}{N_n}\ \ge\ .20835038
$$
along any sequence of such starts. In particular every retained odd $i$ has only inert factors in $p$, and every even $i$ has exactly one split factor $s>Y^{1/4}$, necessarily satisfying $s q_1>B_n$ for the smallest prime $q_1$ of $Q$. For $j=3$ this forces $s>B_n/(5Y^2)^{1/3}$ and the largest factor of $Q$ is $<5Y^2/B_n$.

**Floor.** In [B075](pass-075.md) change only the auxiliary proof level $D=Y^\theta$, for any fixed $.248\le\theta<.25$. The $z_0$ presieve still has $Y^{o(1)}$ test moduli and fits [B074](pass-074.md) at $\sigma=.25-\theta$. The marked sieve still has $Y^{.001}\le (D/s)^{1/2}<z$ for $z\le s<Y^u$, and $2<\theta/t<3$. Neither the actual weight nor $N_n$ changes. Integrate B075's subtraction rather than replacing it by its upper envelope:
$$
 \theta\int_t^u\frac{1-x/u}{\theta-x}\,\frac{dx}x
   =\log(u/t)-(\theta/u-1)\log\frac{\theta-t}{\theta-u}.
$$
Thus a lower bound on the original normalized liminf is
$$
 \frac{2e^{\gamma_{\rm E}}t}{\theta}
 \left[1.90\log(\theta/t-1)-\log(u/t)+(\theta/u-1)\log\frac{\theta-t}{\theta-u}\right].
$$
First take the liminf at each fixed $\theta$, then let $\theta\uparrow.25$: the limit is $.2083503862\ldots$. No moving spectral saving or endpoint level is used.

**Joint cut.** [B075](pass-075.md) and [B001](pass-001.md) give $N_n\gg\Delta H_n/L\gg \Delta Y/L^3$, so $B_n\gg Y/(\Delta L^2\log L)$, larger than [B061](pass-061.md)'s threshold by at least a factor $\gg L/\log L$. Also $B_n=Y^{1+o(1)}$ by the corresponding upper and B056's lower on $\Delta$. A shared prime divides $n(n+1)$ and exceeds $\sqrt Y$; counting $k$ modulo it costs $O(\sqrt Y+1)$ per prime with $O(1)$ choices. For distinct split primes $a,b\ge Y^{1/4}$ with $ab\le B_n$ there are at most $9(1+2Y/(ab))$ offsets by CRT, using the roots of $pQ$. B061's split-prime count to $B_n/a$ and reciprocal estimate on $[Y^{1/4},5Y^2]$ bound their total by
$$
 O(Y\Delta^2+\Delta^2 B_n/L)
   \ll N_n(\Delta L^3+1/\log L)=o(N_n).
$$
Every marked weight is $\le 8\cdot1.90$. Two distinct split primes in $p$ would have product $\le p\le4Y<B_n$; the remaining assertion follows from $\chi(p)=-1$ and squarefreeness.

Hence on **any** nonempty eligible failure set with no high-half pair, the retained composite cells alone must carry at least $.208\sum N_n$ eventually. No prime selector is weakened in that implication: $(1,1)$ is exactly the prime-pair cell. The positive floor on all cells cannot substitute for a lower bound on B061's genuine-prime parent. An upper contradicting the residual is still missing.

**Mutual checks.** B2 checked the sharp-weight cancellation, the moving-tag gcd decomposition, the level and the uniform harmonic replacement. B1 checked the fixed-level limits, the integral, the two-mark CRT cut and the parity consequences. Joint B1/B2 signoff.

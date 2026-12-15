# B091: Resolve individual projected outputs and localize the conditional rough supply

**45/100 (+0).** B1 isolates where the ordinary signed residual is definitely negative on failure and removes pairs sharing large divisors. B2 proves a genuine split-prime supply on every specified short dyadic cell only under the hypothetical aligned, nonmatching zero. Neither result proves two primes.

## B1. Resolve the projector at individual outputs; remove large shared divisors on actual failed cells

Keep [B090](pass-090.md)'s high half, prime-log weight $\Theta$, kernel, $R=Y^\gamma$ and denominator cutoff. Write $\mathcal H$ for the primes of $2w$ when the exceptional zero is **active**, just $\{2\}$ otherwise. Let $\mathcal T=\mathcal H\cup\{s\le z:s\ {\rm prime}\}$, $z=R^a$, with $a$ sufficiently small as in [B069](pass-069.md). Say *clean* if $m$ is coprime to $\prod_{s\in\mathcal T}s$. This is a much weaker condition than the $.22$ roughness of the physical phases. Write
$$
 J_*=\prod_{s\in\mathcal T}(1-1/s)^{-1},\qquad
 J_\lambda=\sum_q\lambda(q)\frac{\mu^2(q)}{\varphi(q)},\qquad
 D_*(m)=1-\chi_*(m)m^{\beta-1}
$$
with $D_*=1$ unless active. Then $J_\lambda\asymp J_*\asymp L$. For **each individual clean** $m=n+k^2$ in the high half,
$$
 (\Pi\Theta)(m)>0,\qquad
 .9386<\frac{(\Pi F)(m)}{(\Pi\Theta)(m)}<.9388,\qquad
 (\Pi\Theta)(m)\asymp J_\lambda D_*(m).
$$
In particular on an actual failed start, at every clean output with genuine $p=n+k$ prime the signed remainder is strictly **negative**, even if its scale is suppressed. We do not yet infer total variation control on dirty outputs.

### Invert on just the quadratic side

Repeat [B088](pass-088.md)'s ordered-product replacement and [B089](pass-089.md)'s odd projection, with the common smooth cutoff of B090. This time hold the integer $m$ fixed instead of averaging the first variable. The replacement errors are still power-saving uniformly: the per-class $O(Y^2R^{-7}L^{O(1)})$ error costs at most $R$ classes and $O(R^3/Y^2)$ arc measure, the repeated-factor error costs $O(Y^{-.22+o(1)}R^3)$. These apply also to the prime term with no repetitions. For a surviving quadratic tuple let $\psi$ be the common inducing primitive character, of conductor $h$ (1 for constants). Its arithmetic factor at $h\mid q$ is
$$
 \frac1{\varphi(q)}\sum_{u\bmod q}^*\bar\psi(u)c_q(m-u).
$$
This vanishes unless $q=he$ with $(e,h)=1$, $e$ squarefree; otherwise it equals
$$
 \bar\psi(m)\frac{h}{\varphi(h)}
       \prod_{s\mid e} b_s(m),\qquad
 b_s(m)=
 \begin{cases}1/(s-1)&s\nmid m,\\-1&s\mid m.\end{cases}
$$
Indeed lifting cancels excess exponents. At the exact conductor power only the full equality in the Ramanujan expansion survives by primitivity. Off the conductor the first power gives $b_s$ directly.

Sum with $\lambda$ first. If $h$ fits the support, every prime of $\mathcal H$ off $h$ is free, since adjoining its first power changes neither cutoff. Thus any $m$ meeting $\mathcal H$ kills the modeled coefficient. At **all** $m$ the absolute coefficient is at most
$$
                  J_*\,2^{\#\{s\in\mathcal T:s\mid m\}}.             \tag{1}
$$
On clean outputs the constant coefficient equals $J_\lambda$; an active $\chi_*$ gives exactly $\chi_*(m)J_\lambda$ by completion at $\mathcal H$, including the dyadic power. The inactive exceptional character is absent as in B090. In the full product defining $J_*$ each free prime is selected with probability $1/s$; the mean log of the selected product off $\mathcal H$ is $O(\log z)$. Since the smooth cutoff is one through $R^{1/8}$, Markov gives $J_\lambda/J_*=1+O(a)$, and the bounded number of extra primes above $z$ is harmless.

On the compact support the convolution by B090's kernel costs bounded $L^1$ norm. For the principal and active densities it evaluates them at $m$ with $O(1/R)$ error by the first moment (the densities are smooth near these points). Thus on clean outputs the prime and phase projections divided by $J_\lambda$ are respectively
$$
 D_*(m)+O(\epsilon\eta^2)+o(\eta^2),\qquad
 [1-H_5(v/.22)-H_7(v/.22)]D_*(m)+O(\epsilon\eta^2)+o(\eta^2),
 \qquad v=\log_Y m.
$$
Here [B089](pass-089.md)'s nonexceptional tuple bound applies by (1), for arbitrarily small fixed $\epsilon$ upon shrinking $\gamma$; $\eta$ is [B068](pass-068.md)'s zero gap parameter. Since $D_*\ge\eta$ and $\eta\ge Y^{-o(1)}$ ineffectively, B089's numerical bracket proves the assertions. At arbitrary outputs (1) and the elementary divisor bound give $|\Pi\Theta|+|\Pi F|\le Y^{o(1)}$, replacing the crude $O(R^2 L)$.

### A uniform deletion before the signed pair test

Take the exact coefficients $a_{c,k}$ of [the 090 handoff](handoff-090.md), $N=H/D$. For any fixed $0<\delta<.1$ the absolute mass of **all ordered pairs** with
$$
 \gcd(p_k m_k,p_l m_l)>Y^\delta,\qquad
 p_k=n+k,\quad m_k=n+k^2,
$$
is $\le Y^{-\delta/2+o(1)}$ in each cell. This includes the diagonal. In fact $|a_{c,k}|\le Y^{o(1)}/N$. Fix a contributing $k$. A shared prime $s>Y^\delta$ allows at most three residue classes for $l$ modulo $s$, hence $O(NY^{-\delta}+1)$ offsets since $D$ is dyadic. Otherwise a shared divisor $d\in(Y^\delta,Y^{2\delta}]$ exists by successive multiplication, repeats allowed. It must divide $m_l$ since $p_l$ is genuinely prime and larger than $d$; it is odd. The congruence $l^2=-n\bmod d$ has $\le d^{1/2+o(1)}$ roots by prime-power lifting, allowing ramification, so this costs $O(Y^{o(1)}(NY^{-\delta/2}+Y^\delta))$ offsets per divisor. All choices divide $p_k m_k$ and number $Y^{o(1)}$. This proves the deletion by summing over $O(N)$ choices of $k$.

In particular for any nonempty selection of high-half failures, including a singleton or a subset of true all-offset failures, the remaining distinct pairs with gcd $\le Y^\delta$ still contribute
$$
             > .88096\sum_{n,c} M_c^2
$$
for sufficiently large $Y$, by B090, $.9386^2=.88096996$ and $M_c\ge Y^{-o(1)}$. A $.88$ upper there would suffice. This removes structured incidences, **not** the common negative mean; no such upper is proved. A short-window miss alone is not a high-half failure.

## B2. Localize the genuine rough supply, paying the last split layer explicitly

Only on [B085](pass-085.md)'s **hypothetical aligned, nonmatching** branch: $L=\log Y$, $w\mid n$, $w\le\exp(L^{.30})$, $\Delta=1-Y^{2(\beta-1)}\le L^{-4}$; no claim such a zero occurs. Take [B090](pass-090.md)'s high-half cells $c=(b,H,D,r)$ with $H\ge Y^{1-\eta}$ and $8\le D\le Y^\eta$ dyadic, $r$ odd, $\eta=10^{-8}$. Set $H_c=H V_n(Y^{.10})/\varphi(D)$. **Simultaneously in every such cell** there are
$$
                  >.000224\,\Delta H_c/L                              \tag{B}
$$
distinct $b<k<b+H$ with genuine split prime $p=n+k\equiv r\bmod D$, $Q=n+k^2$ squarefree, all its prime factors $\ge Y^{.334}$ and all split factors $>2Y^{2/3}$. This is unweighted. It is **not** a lower for the positive parent: inert factors are still allowed.

### Local level, including the factorable family

Use [B085](pass-085.md)'s surrogate with smooth minorant $0\le W((k-b)/H)\le1$ supported inside this interval, and the dyadic restriction. Its mass is
$$
       B_c\sim (H\int W)\Delta/(4L\varphi(D)).
$$
Its unit-root discrepancies satisfy B085 (D) relative to $B_c$ for all squarefree $q\le Y^{2/3-6\eta}$ and for [B090](pass-090.md)'s three extended families above $.6666$. Here are the details, since a full-interval error need not suffice.

In B085's presieve expansion $p=ejm=ejab'$ take $e,j$ odd, $j\mid e$, $ej=Y^{o(1)}$. Test moduli $q$ can be taken coprime to $2wej$: at 2 or conductor primes no unit root exists, and a presieve prime dividing $q$ is incompatible with the unit condition. Put $T=[w,D]$, $X=Y/(ej)$. With the induced odd class $m\equiv c'\bmod D$, the mean over unit classes modulo $q$ for $\lambda_\chi(m)$ with that smooth weight is
$$
 \frac{H\int W}{ej\,Dq}\,L(1,\chi)
      \prod_{\ell\mid Dq}(1-\chi(\ell)/\ell)
      +O_W(T\tau(q)\sqrt X/\varphi(q)).
$$
Indeed for $a\le\sqrt X$, $(a,Dq)=1$, sum $b'$ in one class modulo $D$ coprime to $q$, with density $\varphi(q)/(Dq)$ and rounding $O_W(\tau(q))$. Extend the harmonic sum in $\chi(a)$ by periodicity and inclusion-exclusion. For $a>\sqrt X$ sum first over $a$ for each $b'\ll\sqrt X$; the required class has zero character mean over $T$ because the odd part of the primitive conductor is nontrivial (by [B056](pass-056.md)'s lower for $\Delta$ it must grow). This costs $O_W(T\tau(q))$ per $b'$. Divide by $\varphi(q)$. B085's adjacent presieve brackets now give the same relative unit factors $f_q$, including the negligible large-prime replacement, with the same arbitrary log precision. At $q=1$ the factor for 2 is $(1-\chi(2)/2)/D$ instead of $(1-1/2)(1-\chi(2)/2)$, giving $1/\varphi(D)$ relative to the full-window main density in B085. This proves the mass formula without a prime estimate in a short dyadic class.

For the discrepancy use [B088](pass-088.md)'s common-root CRT and double Poisson in boxes $a\asymp A_1,b'\asymp A_2$, $A_1A_2\asymp X$. Fix both residues $a\equiv i,b'\equiv j'\bmod T$ satisfying $ij'\equiv c'\bmod D$, with weight $\chi(i)$. Now both periods are $qT$. For frequencies $h,k'$ the multiplier besides $A_1A_2/(qT)^2$ and the scaled Fourier transform is
$$
 e_T((hi+k'j')\bar q)
 \left[S(h\bar T,a_0 k'\bar T;q)
       -c_q(h)c_q(k')/\varphi(q)\right],
$$
with B088's common unit $a_0$ and notation. The axes vanish. For $q\asymp U$ truncate at $|h|\le UT Y^{1.1\eta}/A_1$, $|k'|\le UT Y^{1.1\eta}/A_2$ up to constant factors: each derivative in the smooth box costs $O_W(Y^\eta)$, so the tails are negligible to any fixed power by integration by parts. Paying even $T^2$ residue choices cancels the $T^{-2}$ prefactor. The frequency area has inflated by at most $Y^{4.2\eta+o(1)}$. B088's Weil estimate after splitting $f\mid(h,k',q)$ thus costs
$$
        \ll Y^{4.2\eta+o(1)}\sqrt q\sum_{f\mid q} f^{-3/2}
$$
per modulus, and its Ramanujan term costs $\ll Y^{4.2\eta+o(1)}/q$. The sum through $Y^{2/3-6\eta}$ saves a power against $H/D\ge Y^{1-2\eta}$, also after divisor weights and the presieve.

On the extended families the same bound for $f>Y^{.02}$ retains B088's $Y^{-.03}$ gain. For smaller $f$, split the varying short prime by $q\bmod T$ at cost $\le T$ so the extra additive phases are fixed in each frequency rectangle. The common root becomes $a_0\bar T^2$ modulo $q/f$; use the same CRT construction. Apply [Grimmelt and Merikoski, Cor. 3.2](https://arxiv.org/pdf/2508.17979v2#page=9) exactly as in B088. The grouped length inflation costs at most $Y^{4.2\eta+o(1)}$ since the powers of that length are at most one. Two-variable partial summation costs at most another $O_W(Y^{2.2\eta})$: in the Fourier variables scaled to $UT/A_i$ the rectangle has sides $O(Y^{1.1\eta})$, and the Fourier transform and its first and mixed derivatives are bounded by compact support, uniformly in $q/U$. The resulting loss $\le Y^{7.4\eta+o(1)}$ fits B090's smallest margin $.0014$ even after division by eight in the exponent and the $2\eta$ local scale loss. This only extends the **specified** factorable tests, not arbitrary larger moduli.

### Remove contaminants and pay the boundary

At $z_0=Y^{1/(\log L)^3}$ the local nonprime surrogate mass is $o(\Delta H_c/L)$. Indeed for prime squares $s^2\mid p$, $s\ge z_0$, use $\tau(p)\le3\tau(p/s^2)$ and the divisor hyperbola in the induced odd class, costing in total $\ll HL/(Dz_0)+\sqrt Y L$. On squarefree nonprimes of positive weight mark a split $s\le\sqrt p$ and sum $\lambda_\chi(p/s)$ by the preceding mean at $q=1$ in the induced dyadic class. By [B080](pass-080.md)'s $L(1,\chi)\ll\Delta L^{-.4}$ and [B075](pass-075.md)'s split reciprocal upper this costs
$\ll(H/D)\Delta^2 L^{-.4}\log L+TY^{3/4}$.
Use $V_n(Y^{.10})\gg L^{-2}$, $\Delta\le L^{-4}$ and B056's lower. Make this deletion **only after** B090's least-hit subtraction on bounded counts. Its same three gains and grid lower with $Z=.10 B_c V_n(Y^{.10})$ give limiting lower coefficient
$$
             (3.70031-3.72566+.02223+.00797+.00420)/40=.00022625
$$
in units $\Delta H_c/L$ as $\int W\uparrow1$. [B073](pass-073.md)'s square removal on genuine primes costs $Y^{2/3+o(1)}$ here. Split marks from $.334$ through $2/3-6\eta$ cost $O(B_c\Delta)+o(Z)=o(Z)$ by the local level.

One **cannot** now send the remaining exponent width to zero at fixed $\eta$. For a split prime $q$ in the layer up to $2Y^{2/3}$ and each root of $Q$ modulo $q$, sieve $pQ$ by odd primes $<Y^{.05}$ in the prescribed progression modulo $Dq$. Use [B075](pass-075.md)'s upper square at radius $Y^{.15}$, with local densities $\nu_s/s$. The independent product's mean log is $(.10+o(1))L$: use [B077](pass-077.md)'s weak law for the unit roots plus the linear prime density, with the initial band bounded by $\nu_s\le3$ and Mertens. Hence by Markov at least $1/3-o(1)$ of its mass is in the radius. The normalizer identity of B085 gives upper
$$
 (3+o(1))\frac{H}{Dq}\,2 P_\nu(Y^{.05})+Y^{.30+o(1)}
 \le 68\,H_c/(qL)+Y^{.30+o(1)}
$$
using B077's product, $3e^{-\gamma_{\rm E}}(.10)/.05^2<68$, and CRT rounding. [B079](pass-079.md)'s split-root reciprocal law prices the sum of root counts divided by $q$ on this fixed layer at $(6\eta/4+o(1))\Delta$. The rounding sums to $Y^{2/3+.30+o(1)}$. Thus the limiting coefficient lost is at most $.00000102$, proving (B) with slack.

On a failure in the cell the same alternatives as B090 hold. Each surviving split pair contributes $(4+o(1))L$ to [B061](pass-061.md)'s actual split-linear-prime composite debit $D_{+,c}$, which can only be larger if other rows are included. Thus
$$
                       4L I_c+D_{+,c}>.000896\,\Delta H_c
$$
where $I_c$ counts the rows under (B)'s conditions with any inert factor. This is a **necessary lower**, not the council's sought upper. No transfer of a full-window error to a thinner cell is used.

**Mutual checks.** R17 B2 checked B1’s conductor powers, compulsory-fiber completion, ordered-product errors, individual clean signs and gcd deletion. R17 B1 checked B2’s unit means, CRT phases, frequency lengths, level margins, contaminant removal and the final layer price, including the net .00022523 floor. Joint B1/B2 signoff.

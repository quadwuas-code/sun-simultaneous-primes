# A263: The true unweighted short exterior and a sharper literal native mark price

**R50 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A262](pass-262.md). A1 signs the short exterior with all weights through $R$ fully assigned on the covered ordinary profiles. A2 prices genuine marked-root incidences before the central band. A necessary sign and an upper on part of the composites do not prove a hit.

## A1. Actual short projection at the sharp denominator boundary

Use [A261](pass-261.md)'s $T=\log R$, $D=D_+$, $W$, $V_s$, $I=\int W\asymp H_s$. Require its primitive-short test **on the actual row**. Then without yet restricting the kernel, for every fixed $A>0$,
$$
 \langle R_{\{n\}},\Pi_{R;D}(v\Theta)\rangle
   =I F_R(n)+D_w F_{R/w}^{(w)}(n)\int W(t)(G_w(t)-1)\,dt
                         +O_A(H_s L^{-A}).                     \tag{263.1}
$$
The second term is absent unless the [A258](pass-258.md) real wave $(\psi,w,\beta)$ occurs with $w\le R$ and $1-\beta<1/(50T)$. In that case $D_w=\prod_{p\mid w}(1+a_n(p))$ and $G_w(t)$ is the exact mean on offsets $k\bmod w$ with $P_k,Q_k$ both units of
$$
 (1-\psi(P_k)(n+t)^{\beta-1})(1-\psi(Q_k)(n+t^2)^{\beta-1}).
$$
In particular no bound on $1-\kappa_w$ from the damped calculation is being used.

**Both genuine slots.** Apply [C074](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4524ec239ff1c8d74f5083b4b7b3b2d07b4b62a0/research/factor-geometry/pass-074.md)'s explicit formula for the projected output, height $D^6$, truncation distance $.00016$. Its per-class error $O(XD^{-5}L^2)$, at most $D$ classes per center and total arc length $O(D^3/X)$ give physical error $O(D^{-1}L^2)$, hence $O(H_s D^{-1}L^3)$ after the true linear-prime pairing. This uses no smoothing in $q$. The period-$q$ numerator sum on the output slot, normalized by $\varphi(q)$, has absolute bound $2^{\omega(q)}$: sum $|c_q(Q_k-u)|$ over all residues $u$ to get $2^{\omega(q)}\varphi(q)$. Even $q^{O(1)}=X^{o(1)}$ would suffice here. Each output radial multiplier $I_\rho$ of [A251](pass-251.md) has supremum $O(X^{-a_\rho})$ and variation in $t\in V_s$ at most $O(DX^{-a_\rho})$ by differentiating the convolution kernel, $a_\rho=1-\Re\rho$.

Now expand the actual linear prime at that period $q$, height $X^{.51}$. The primitive test and character orthogonality bound the integrated discarded sum per output wave and period by $H_s X^{-.00002+o(1)} X^{-a_\rho}$: use Cauchy in $t$ and the unit-residue Fourier norm of the bounded periodic coefficient. At a given $q$ each primitive occurs at most once. The endpoint and prime-power remainders before summing periods are $O(2^{\omega(q)}qD X^{.49}L^{O(1)} X^{-a_\rho})$, allowing the periodic bound in the $X^{o(1)}$ loss. Summing over all $q\le R$ and using C074's retained output mass $O(L^8)$ leaves power savings.

**Complete first, then price the waves.** For joint conductor $h$ of a retained pair (constant allowed), the reduced numerator mean is zero unless $q=he$ with $(e,h)=1$, $e$ squarefree. It is then $D_h E_h a_n(e)$, with $E_h$ the joint character mean on the legal offsets, by [B068](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0e414fbc26553dd6a180b0e7afa1d7e811c4a9aa/research/pointwise-sieve/pass-068.md)'s complete divisor identity, including higher conductor powers. The radial factor is common across $q$. Thus each pair costs at most
$$
 O(H_s X^{-a_1-a_2})D_h \sum_{e\le R/h}|a_n(e)|\ll H_s X^{-a_1-a_2}L^{O(1)}
$$
and vanishes for $h>R$. Here $D_h\ll\prod_{p\mid h}(1-1/p)^{-1}$ and $|a_n(p)|\le1/p+O(p^{-2})$ for $p\ge5$.

Apart from the possible real wave, both lists have total nonconstant weight $O(\exp(-c(\log L)^2))$: as in A258 use [Khale (3.3)](https://arxiv.org/pdf/2210.06457#page=5) and the zeta region for heights above ten, A261's product argument below, hence $a_\rho\gg1/T$. Sum the joint C074 count $\ll L^8 X^{.94a}$ in $1/L$ bins from there. The polynomial-log price above is absorbed, not a power of $R$. For the constant and possible real waves the true plateau gives $I_1(Q)=1+O(D^{-1})$, $I_\beta(Q)=Q^{\beta-1}+O(D^{-1})$. The constant pair yields the first term of (263.1); the three other pairs all have the same coefficient before their legal mean, with respective signs minus, minus, plus, giving the second.

**Ordinary conclusion.** On the no-active-real-wave branch with A262's kernel strip and $q_m\le R^{1/1024}$ the projection equals $I\mathfrak S(n)+O_A(H_sL^{-A})\gg H_s/T$. Any actual A011 deficiency, tested directly even at $n=2X$, has true score $O(H_s L^2 e^{-4L^{3b}})$. Therefore on each such covered deficient row
$$
 \langle R_{\{n\}},(1-\Pi_{R;D})(v\Theta)\rangle
       =-I\mathfrak S(n)+O_A(H_sL^{-A})\le -.9 I\mathfrak S(n)
$$
eventually. This is the necessary **undamped** exterior with the same width, not a proof that any selected row is deficient, an opposite upper, or a result at every denominator through $D$. The omitted fraction of the A258 centers, relative suppression in (263.1) when active, and genuine nonlinear witnesses are not inferred. No #003 or #384.

## A2. The true marked progression price fits the requested constant

Keep [A261](pass-261.md)'s exact native sample and notation, $N=\#(V\cap\mathbb Z)$, $\delta=1/2200000$, $L=\log X$ and **fixed** $0<\eta<.01$. Let $B_{\rm low}$ count composites there whose least prime divisor is at most $M X^{-\eta}$. Uniformly in the original start,
$$
 B_{\rm low}\le (36 I'_\eta(n)+o(1))\,N G_z(n)/L .               \tag{263.A2}
$$
This proves the requested leading allowance 200, with slack. We do **not** change the council's acceptance threshold or put a candidate-frequency model in place of the true sites.

For each prime $z<p\le M X^{-\eta}$ off $n(n+1)$, mark all reduced roots of $Q$ at $p$. Charge their union from above by incidences. Set $v=\log_X p$, $b=(s-v)/16$, $b_Q=\min(b,\delta)$, $D_p=X^{(s-v-\eta/2)/2}$. In each marked progression retain all true candidates by sifting the integer $P$ through $X^b$ and $Q$ through $X^{b_Q}$, omitting the marked prime. For $\ell\ne p$ the exact survival probability at $\ell\le X^b$ is
$$
 1-\rho_\ell=(1-1/\ell)
       (1-1_{\ell\le X^{b_Q}} g_n(\ell)),
$$
where $g_n$ is the full reduced-root fraction in $G$, **including** the original one legal root at odd $\ell\mid n+1$; the additional coprimality condition discards sites only. Thus $0<\rho_\ell<1$ and $\rho_\ell\le 3/\ell$. All estimates are uniform with $\eta$ fixed.

Use [B137 (A1) and its square](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02748fc2907bdd43c929bc3ae454c4393f5f60fc/research/pointwise-sieve/pass-137.md)'s diagonalization with these local probabilities, not its different determinant densities. The full normalizing product has local weights $\rho_\ell/(1-\rho_\ell)$ on squarefree divisors. In its probability law the mean log divisor is $\le3b L+O(1)$ by Mertens, while $\log D_p\ge4bL-o(1)$, including $M$ rounding. Markov retains at least $1/4-o(1)$ of the normalizer at $D_p$. The square has leading coefficient one, divisor coefficients bounded by one before squaring, and mean at most $(4+o(1))\prod(1-\rho_\ell)$. The omitted mark costs at most $(1-1/p)^{-1}$ since $p>z$. Its exact integer root density is $(1-1/p)g_p(n)$ in the notation of Council 260. Hence the main term after summing the actual root classes is at most
$$
 (64e^{-\gamma}+o(1))\frac{N}{L}\,
       \frac{g_p(n)G_{X^{b_Q}}(n)}{s-v}.
$$
In particular if $b<\delta$ one must **not** replace the survival by $G_z$.

By CRT on each progression the rounding for a pair of square indices $d,e$ costs at most $3^{\omega([d,e])}=X^{o(1)}$ per root. Summed over marks this costs
$$
 \ll X^{o(1)}\sum_p D_p^2
   \ll X^{s-\eta/2+o(1)}=o(N G_z/L),
$$
using $G_z\gg L^{-2}$. Since $64e^{-\gamma}<36$ this gives (263.A2) with the exact ratio from the handoff. No lower on marked prime progressions was invoked. The central region $(M X^{-\eta},\sqrt Q]$ still needs its own uniform constant over all dyads; neither (263.A2) nor [A262](pass-262.md)'s uniqueness supplies a qualifying start.

**Mutual checks.** A2 checked A1's full numerator and radial expansion, treatment of the possible real wave and scope of the exterior sign. A1 checked A2's joint integer square, retained normalizer, omitted mark and rounding exponents. Internal only. Signed: sun_r50_a1 and sun_r50_a2.

# B243: Local ratio cylinders and both tails of the partner profile

**R47 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B242](pass-242.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Large common lists on just part of the ratio

Start before the local lists in [B240 (130)](pass-240.md), still paying $v\ge Q$ there. For each exact $v<Q$ choose any $t>1$ dividing $b=d/v$ and any list $\mathcal L$ of primitive local ratios modulo $t$ of size at most
$$
 \boxed{\displaystyle
 K(t,v)=\frac{t^{1/3}(vY)^{2/3} X^{-.02714}R^{16/3}}
                  {(1+Y^2/(tv^2))^{1/3}} .}                       \tag{133}
$$
Classically one may delete **every primitive completion** modulo $b$ of each listed local ratio, at total cost $\ll\mathcal W X^{-.00004}$ on all moduli. Take absolute values per block, $v$ and listed ratio, not per completion. In particular at $t\asymp X^{.55}$, $v=R=1$, one may take $\lfloor X^{.3395}\rfloor$ local labels rather than the previous $Y/Q\asymp X^{.31403}$. The list is common across slices. One may instead use (130)'s list if larger, then in either case use [B242 (132)](pass-242.md) on any remaining full ratios. The dense (J) test is open.

### Keep the free coordinate fixed through the local fourth moment

Use [B241 (131)](pass-241.md) on $s\mid v$, $c=d/s$. Put $P_s(z)=|\widehat F_2(sz)|^2$ on units modulo $c$. Orthogonality gives
$$
           D_s(\rho)=\frac c{\varphi(c)}\sum_z^*P_s(z)\rho(-z).
$$
In particular this representation has **positive mass**. Write $u=b/t$. To insist on primitivity at $u$ use inclusion-exclusion over $e\mid u$, imposing principality at $e$. Now $c=tjm$ with $j=ve/s$, $m=u/e$, and the ratio modulo $c$ is a listed $\lambda$ at $t$, principal at $j$, arbitrary at $m$. At fixed $z$ the sum over those arbitrary components in $\rho(-z) M_s(\rho)$ equals $\lambda(-z_t) N_z(\lambda)$ with
$$
       N_z(\lambda)=\frac{\varphi(m)}c
                \sum_{\substack{y\bmod c\\(y,c)=1\\ y\equiv z\ (m)}}
                           V(sy)\bar\lambda(-y_t).
$$
Here subscripts denote CRT components. Thus it suffices to bound $\sum_{\lambda\in\mathcal L}|N_z(\lambda)|$ **uniformly at one $z$**, with no sum of separate maxima.

Open $V$. The $t$ coordinate contributes a Gauss factor of magnitude $t^{-1/2}$ times $\lambda(h)$ and a common unit phase depending on $\lambda$; the $j$ coordinate contributes $c_j(h)/j$, bounded in modulus by $(h,j)/j$. The fixed $m$ coordinate contributes $\varphi(m)/m$ times a phase depending on $h,z$ but not $\lambda$. Shift zero vanishes. Thus B242's fourth-moment proof, now splitting by $(h,j)$, gives
$$
 \|N_z\|_4\ll X^{o(1)}t^{-1/4}Y^{-1/2}j^{-1/2}(1+Y^2/(tj^2))^{1/4}
     \le X^{o(1)}t^{-1/4}(vY)^{-1/2}s(1+Y^2/(tv^2))^{1/4}.
$$
Multiplication by $K(t,v)^{3/4}$ gives $\ll sX^{-.020355+o(1)}R^4$.

Finally $\sum_z^*P_s(z)\le\sum_{s\mid q_\chi}|b_\chi|^2$ on retained characters by the Gauss calculation in (131). After summing divisors the needed weight is now $q_\chi$ to the **full first power**. Summing [B237](pass-237.md)'s conductor tail dyadically costs
$$
 \sum_{r,d,\chi:\ q_\chi<Q} q_\chi|b_\chi|^2
 \ll (T/D)S_*^2\big[QD+S_*^2(1+Q/(BP))\big]X^{o(1)}
 \ll (T/D)S_*^2 X^{.70545+o(1)}
$$
for $Q>1$, and otherwise the sum is empty. Since $.70545-.020355=.685095$, this proves (133).

## B2. Both tails of the partner counts on actual Sun hits

On #003 use the full [B242](pass-242.md) range and power exceptions. Take $k$ uniform on the retained central Sun hits there (both profile estimates, trims and bad-partner deletions); just $O(HX^{-\epsilon})$ genuine hits are omitted, decreasing $\epsilon>0$ as needed. Let $Y$ be **either** retained partner count times $\log n/(D F_n)$, or the minimum or maximum of these two normalized counts. Write $L=\log X$, $t_*=L/(\log L)^2$. Uniformly for real $1\le |t|\le t_*$,
$$
 \boxed{\displaystyle
 \mathbb E Y^t=(1+O(L^{-6}))\prod_p\mathbb E_p J_p(x)^t,
 \qquad J_p(x)=\frac{1-\chi_{N+4x^2}(p)/(p-1)}{1-1_{p\mid N}/p}.}  \tag{B}
$$
Here $N=4n+1$, $\mathbb E_p$ is uniform on the residues $x$ with $p\nmid(n+x)(n+x^2)$, using $J_2=2$. This is a row-dependent model, not a claim of mutual independence of actual primes.

### Conditional moments on the legal classes

First use $Y_0=\mathcal S(Q)/F_n$ on **all** genuine Sun hits; $Q=n+k^2$. By [B218](pass-218.md), every legal residue modulo squarefree $q\le X^\xi$ has probability
$$
        \prod_{p\mid q}(p-\nu_{+,p})^{-1}+O(X^{-2\xi}),
$$
where $\nu_{+,p}$ counts excluded residues. Take one sufficiently small common $\xi$ throughout. Illegal residues are absent since the primes exceed $q$. With $z=L^{100}$ the primes above $z$ in $Y_0$ cost $O(L^{-8})$ in logarithms by [B198](pass-198.md) as in B242, including the prime divisors of $N$.

For $p\le z$ put $g_p=J_p^t-1$ on allowed residues. Always $|\log J_p|\le C/p$. Expand $\prod_{p\le z}(1+g_p)$; with $\alpha=1/\log z$ the sum of sup norms weighted by the squarefree index $q^\alpha$ is at most
$$
 \prod_{p\le z}(1+\exp(1)\cdot(\exp(C|t|/p)-1))\le\exp(O(|t|\log\log z)).
$$
Thus the terms $q>X^\xi$ cost $\ll\exp(-\xi L/(2\log z))$ in either average. On the rest sum the probability errors over at most $X^\xi$ residues **per index**, costing $X^{-\xi+o(1)}$ in all. The main terms factor by CRT.

For odd $p\nmid N$ the sum of $\chi_{N+4x^2}(p)$ over all $x$ is $-1$ by counting $(y-2x)(y+2x)=N$; only $O(1)$ residues are excluded. At $p\mid N$ the character is $1$ except possibly at zero, so division by $1-1/p$ cancels the first-order drift. Thus $\mathbb E_p\log J_p=O(1/p^2)$ in all cases. Jensen gives a product lower $\exp(-O(|t|))$, absorbing the preceding additive errors. For $p>|t|$ Taylor gives $\log\mathbb E_p J_p^t=O(t^2/p^2)$, so completion past $z$ costs $O(t^2/z)$ in logarithms. This proves the formula for $Y_0$. Its positive and inverse powers here are $X^{o(1)}$ by B242 and Mertens, so the discarded hits cost a power. On the retained sample $Y/Y_0=1+O(X^{-\epsilon/2})$ after shrinking $\epsilon$, proving (B). Negative moments are **not** asserted across possible zero counts on the discarded sample.

### Almost every hit with a slowly decreasing constant

For $1\le t\le t_*$, both $\|Y\|_t,\|1/Y\|_t\le C_1\log(2t)$. Indeed above $t$ use the Taylor bound. At odd primes $p\le t$, $J_p\le(1-1/p)^{-1}$ (if $p\mid N$ the numerator is at most one), and $J_p^{-1}\le(1-1/(p-1))^{-1}$. Both products cost $O(\log(2t))$ by Mertens. Thus except for a fraction $\le 2^{1-t}$ of retained hits, both normalized counts are in
$$
       [(2C_1\log(2t))^{-1},\ 2C_1\log(2t)]
$$
by applying Markov to the minimum and maximum. In particular **any** $\delta(X)\downarrow0$ works as a lower multiplier of $D F_n/\log n$ on both sides at all but $o(T_n)$ hits (even $t=1$ and the inverse moment suffice). This does not give a fixed multiplier with that quantifier or cover any prescribed start.

**Mutual checks.** B2 checked the full-ratio restriction, free-coordinate projection, uniform fourth moment and first-power budget. B1 checked the CRT moments, truncation at growing order, character means and retained-hit tail estimates. Internal review only. Signed: sun_r47_b1 and sun_r47_b2.

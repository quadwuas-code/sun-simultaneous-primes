# B094: Calibrate fixed phases and extract simultaneous primes on a double-suppressed box

**45/100 (+0).** B1 gives a zero-centered ordinary test with a quantitative six-factor obstruction on every failed input. B2 gets an asymptotic for genuine simultaneous primes pooled over varying starts, in a different square-root box and only under the hypothetical close zero. This is not a prescribed-start theorem or payment of the high-half debit.

## B1. Two fixed phases, explicit calibration and a genuine six-factor floor

The radius in [B093](pass-093.md) could shrink with the exceptional zero, then be raised to an enormous power. Here we instead use the **same two completely multiplicative functions for all cells and all inputs of the shell**, at fixed
$$
        t=.0464,\qquad N=43,\qquad\theta=\pi/42,\qquad r=.18,
        \qquad g_\pm(q)=\pm r e^{i\theta}\mathbf1_{q>Y^t}
$$
on primes. Use B093's $B_j,T_j,b_j$ and [B090](pass-090.md)'s principal multiplier $P$, with sufficiently small powers for this new $t$. For each cell a positive scalar $d_c$ determined by projections alone gives
$$
 G_c(m)=-\frac{\log m}{r\sin(\theta/2)}
      \Im\left(e^{-3i\theta/2}
      \frac{(1+d_c)g_+(m)+(d_c-1)g_-(m)}2\right),\qquad
                    \mathcal L_c[\Pi G_c]=0.                           \tag{1}
$$
Write $S_c=\mathcal L_c[\sum_{j=1}^6 B_j]$, on genuine linear primes. On **every failed cell**
$$
              \mathcal L_c[G_c]\le -.0001\, (M_c/P)\,S_c.              \tag{2}
$$
Unlike B093, this gives an explicit comparison with a much larger actual sample. For the four full-length dyadic cells below, at least one has $S_c>.023 L V_D$ at **every sufficiently large input** with no excluded kernels. This last floor is not asserted for every short cell.

### Calibrate the even counts, rather than suppress the radius

Let
$$
 O=M_c-\sum_{\substack{3\le j\le43\\j\ {\rm odd}}}
            b_jr^{j-1}T_j,\qquad
 E=\sum_{\substack{2\le j\le43\\j\ {\rm even}}}
            b_jr^{j-1}T_j,\qquad d_c=O/E .
$$
The shape calculation in B093 applies at $2/t=1250/29$, away from integer boundaries. In particular $T_j>0$; for odd $j$, $T_j/M_c$ is arbitrarily close to $H_j(2/t)$, and for even $j$, $T_j/P\le4H_j(2/t)+\epsilon$ by the two real factors. As throughout, first choose fixed small $\epsilon$, then the projection powers, then take sufficiently large $Y$. Also $M_c/P\le4.01$ and $T_2/P\gg\eta^2$.

For $h=j-1\ge1$, $b_j\le 2h-1$ by the sine formula, and $H_j(2/t)\le\log^h(2/t-1)/h!$ by dropping the joint sum cutoff inside the bounding box. With $x=.675>r\log(2/t-1)$, summing the even and odd powers of $x$ gives
$$
 O/M_c\ge\cosh x-2x\sinh x-O(\epsilon)>.25,\qquad
 E/P\le4(2x\cosh x-\sinh x)+O(\epsilon)<3.80 .
$$
The unrounded bounds before the error are $.25455\ldots$ and $3.76786\ldots$; these follow e.g. by summing through order 12 and bounding the exponential tail geometrically. Hence $\min(1,d_c)\ge.065\,M_c/P$ and $d_c\ll\eta^{-2}\le Y^{o(1)}$. Odd counts in (1) have multiplier one relative to B093, even counts have multiplier $d_c$, proving the zero identity. On failures all nonzero terms are negative, and for counts $2$ through $6$,
$$
 b_j r^{j-1}\ \ge\ b_6 r^5>.00166 .
$$
Indeed the successive ratios are at most $3r$ by the decrease of $\sin u/u$ here; the endpoint follows from $\sin u\ge u-u^3/6$ at $u=9\theta/2$ and $\sin(\theta/2)\le\theta/2$. This proves (2), including repeats and either real sign. The absolute constants are deliberately rounded down.

### Restore a real supply, not a model count

Use $b=H=n/2$, modulus 8, each odd linear class, with the unweighted interval $n/2<k\le n$ in place of the smooth taper. The projection proof here permits this bounded-variation weight: B090's linear partial summation uses only bounded variation, and after the arithmetic average the smoothed convolution remains on the quadratic side. The final normalized integral uses only its nonnegative unit mass. The right endpoint never contributes a linear prime.

Put $X'$ equal to the number of prime $p$ on this interval, and use [B025](pass-025.md)'s cutoff $D_0=(X')^{1.3/28}$ and $V_D=\prod_{s\le D_0}(1-f_s)$. Since $1.3/28>.0464$, $D_0>Y^t$ eventually. B025 gives more than $.012 X' V_D$ squarefree rows with at most six factors and this stronger roughness on every sufficiently large input. Thus averaging $S_c$ over the four classes, with the normalization $\varphi(8)/H$, gives at least $(.024-o(1)) L V_D$ since $X'\sim H/L$. Choose a maximizing class. Every high-half failure therefore forces in at least one of these four cells
$$
               \mathcal L_c[G_c]<-2.3\cdot10^{-6} (M_c/P)\, L V_D .
$$
The sign is reversed from a desired lower. This uses the original individual-input sieve, not a pooled success theorem. By [B091](pass-091.md)'s deletion at exponent $t/2$ the corresponding ordered coprime pair sum is at least the square of this scale up to relative $o(1)$, since the coefficient growth remains subpower. We still lack the lower for the raw phase or the upper for its pair sum.

## B2. Genuine simultaneous split primes in the square-root box, at the double-suppressed scale

Keep [B093](pass-093.md)'s separate **pooled** box and hypothetical Page zero, $\Delta\le L^{-4}$. For **every** unit $b\bmod w$ with $\chi(b)=+1$, the number of genuine pairs $p,Q$ both prime there is
$$
 (1+o(1))\,\frac{.01\,C_w\Delta^2Y^{3/2}}{4\varphi(w)^2L^2},
 \qquad C_w=\prod_{s\nmid w}\left(1+\frac1{(s-1)^2}\right),              \tag{B}
$$
over primes $s$, including 2 if $w$ is odd. These are actual simultaneous pairs at the **same** $k$, with $n=p-k$ **varying**, $K=\sqrt Y$, $1.4Y<p\le1.5Y$, $K<k\le1.1K$, $p\equiv k\equiv b\bmod w$. No excluded kernel, no assertion the zero exists, and no deduction for a specified $n$ or the high half. The two sign suppressions are both paid; [B065](pass-065.md)'s inert-linear lower was a different population.

### A character-divisor switch on the genuine linear primes

Use B093's $N_0$ and $g$. Set $\lambda_\chi=1*\chi$, $z_0=Y^{1/(\log L)^3}$ and
$$
  A_s=1+\sum_{i\ge1}\chi(s)^i g(s^i),\quad
  A=\sum_{d\ge1}\chi(d)g(d),\quad
  u_s=1-\frac{1-g(s)}{A_s}\quad(s\nmid 2w).
$$
Then $0\le u_s\ll1/s$: $A_s$ is the expectation of $\lambda_\chi(s^v)$ for $\Pr(v\ge i)=g(s^i)$, with contribution $1-g(s)$ at $v=0$. The sum $A$ is defined by ordinary convergence, or by $L(1,\chi)$ times the absolutely convergent product of $A_s(1-\chi(s)/s)$. Its factors differ from one by $O(s^{-2})$.

We claim
$$
 \sum_{\text{box},\ P^-(Q)\ge z_0}\lambda_\chi(Q)
   =(1+o(1))\,2 N_0 A \prod_{\substack{s<z_0\\s\nmid2w}}(1-u_s)
   \sim N_0 \frac{C_w w\Delta}{\varphi(w)L}.                           \tag{C}
$$
For the first equivalence use adjacent Bonferroni brackets through orders $\asymp(\log L)^2$ on $\lambda_\chi(Q)\ge0$. All squarefree tests $e\mid Q$ have $e=Y^{o(1)}$, $(e,2w)=1$. For $M=Q$, $X=Y$ take a fixed smooth $V$ equal to one below one and zero above two. Because $\chi(M)=1$,
$$
 \lambda_\chi(M)=\sum_{d\mid M}\chi(d)
       \left(V(d/\sqrt X)+1-V(M/(d\sqrt X))\right).
$$
Only $d\ll\sqrt X$ occur. Replace the hit $[e,d]\mid Q$ by $g([e,d])$ with B093 (B): the weights have bounded first and mixed variations on the scaled $(p/Y,k/K)$ rectangle (the varying second term is supported or transitioning only at $d\asymp\sqrt X$). Two partial summations therefore use the rectangle supremum. At each modulus the allocations are divisor-bounded. The exponential saving there absorbs the second $\Delta^{-1}$.

For clarity the arithmetic replacement extends the smoothed sum to twice
$$
       \sum_d\chi(d)g([e,d])=A\prod_{s\mid e}u_s
$$
up to a power saving per test. Indeed divide by $g(e)$ and factor the series as the convolution of $\chi(j)/j$ with a squarefree correction whose prime coefficient is $\chi(s)(h_s-1)/s$, where $h_s=s g(s)$ off $e$ and $h_s=s$ on $e$. Its absolute sum weighted by the square root of the argument is $\ll\prod_{s\mid e}(1+\sqrt s)=Y^{o(1)}$. Periodicity bounds the harmonic character tail after $t\ge1$ by $O(w/t)$; hence the convolved tail after $t$ is $O(wY^{o(1)}/\sqrt t)$, also using $L(1,\chi)\ll w$. Both smoothed pieces equal one initially and transition at $d\asymp\sqrt X$, giving the claim by partial summation. The displayed main term follows prime by prime. The bracket width relative to $A$ is at most $(O(\log L))^j/j!$ at the last order $j$, negligible compared to the product $\gg L^{-O(1)}$.

For the constant, [B085](pass-085.md)'s **one-variable** surrogate evaluation gives
$$
    L(1,\chi)\prod_{s<z_0}(1-1/s)(1-\chi(s)/s)\sim\Delta/(2L).
$$
Indeed its presieved mass is half the left density times the smooth length; the genuine split-prime density averaged over all classes is $\Delta/(4L)$, with negligible nonprime mass by [B079](pass-079.md). This step concerns $\chi$ alone and needs no kernel condition. In $A\prod(1-u_s)$ the local factors below $z_0$ are replaced by $1-g(s)$, with $A_s=1$ at $s\mid 2w$. Above $z_0$ the absolute corrections multiply to $1+o(1)$. Now
$$
 \prod_{s<z_0}\frac{1-g(s)}{1-1/s}
       \sim (w/\varphi(w)) C_w
$$
by the prime-power formula and $w<z_0$. This proves (C).

### Pay the composite debit without losing either rare sign

Nonsquarefree rough $Q$ cost $\ll KYL/z_0$ even by allowing all integer $p$: for each $k$ use $\lambda_\chi(Q)\le\tau(Q)$, $\tau(s^2j)\le3\tau(j)$ and sum over $s\ge z_0$. This is negligible against (C). Every remaining positive composite is a product of split primes. Fix $0<\sigma<.01$.

* For a split prime $z_0\le q\le Y^{1/2-\sigma}$ dividing $Q$ use $\lambda_\chi(Q)\le2\lambda_\chi(Q/q)$ and drop other restrictions on $Q$. Apply the same switch at $M=Q/q$, $X=Y/q$, still with $\chi(M)=1$. The test now is $qd\mid Q$, where $qd\ll\sqrt{Yq}\le Y^{3/4-\sigma/2}$. B093 with margin $\sigma/3$ covers all such tests together; the smooth variation and divisor multiplicity are unchanged. The density series $\sum_d\chi(d)g(qd)$ is $\ll g(q)A$: after division by $g(q)$ the preceding $h_q$ is replaced by **one**, with all other factors unchanged. Its tail estimate now costs $O(wg(q)/\sqrt t)$, summable over the marks at the transition $t\asymp\sqrt{Y/q}$. Hence by [B075](pass-075.md)'s split reciprocal bound and [B080](pass-080.md)'s $L(1,\chi)\ll\Delta L^{-.4}$ the price, apart from negligible errors, is
$$
           \ll N_0 A\Delta\log L\ll N_0\Delta^2 L^{-.4}\log L,
$$
which is $o(1)$ times (C).
* Otherwise the least factor $q$ lies in $(Y^{1/2-\sigma},2\sqrt Y]$, and $Q$ is a split pair, so $\lambda_\chi(Q)=4$. On $q\mid Q$ apply the upper Selberg square of [B075](pass-075.md) with radius $Y^{.1}$ to divisors supported on primes $s<Y^{.01}$ away from $2w$. These are all avoided. The expanded tests $q[d_1,d_2]\ll Y^{.70}$ have divisor-bounded allocations and B093 pays the errors together. The main upper per mark is $\ll N_0 g(q) w/(\varphi(w)L)$: the independent product with probabilities $g(s)\le1/s$ has mean log at most $(.01+o(1))L$ by Mertens, so its probability inside the radius is bounded below by Markov; use the normalizer identity in [B085](pass-085.md) and the same product comparison as in (C). The split reciprocal mass on this layer is $O(\Delta(\sigma+1/L))$ by [B073](pass-073.md)'s Page argument. The implied constant is independent of $\sigma$.

Thus the composite share tends to zero by taking the limsup at fixed $\sigma$ and then $\sigma\downarrow0$. Every prime $Q$ here has weight two and automatically survives the presieve. Divide (C) by two and insert B093's $N_0$ to get (B). This pays a **pooled** composite debit in the shorter window, not the pointwise debit left by B091.

**Mutual checks.** R17 B2 checked the even/odd calibration, hyperbolic bounds, endpoint coefficient and four-class transfer from B025. R17 B1 checked the harmonic convolution and repeated marked divisor, mixed variation, local product including 2, both distribution margins and the double-suppressed coefficient. Joint B1/B2 signoff.

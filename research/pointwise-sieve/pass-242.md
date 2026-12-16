# B242: Recombined ratio lists and the local partner profile

**R47 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B241](pass-241.md). B1 is classical. B2 uses the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. Recombine the matched coordinates and enlarge common lists by $v^{1/3}$

After [B240 (130)](pass-240.md), take an exact ratio class $v<Q$ in [B241 (131)](pass-241.md), $b=d/v$. Identify the full ratio with its primitive part $\lambda\bmod b$. One may now delete **any** further common list of
$$
         \boxed{K_v=\lfloor(dv)^{1/3}Y^{2/3}X^{-.02714}R^{16/3}\rfloor}       \tag{132}
$$
ratios or fewer at each $v$ in each block at total absolute cost $\ll\mathcal W X^{-.0001}$ after recombination. This gains $v^{1/3}$ over the [B237 (127)](pass-237.md) uniform graph threshold and requires no exceptional moduli. It does not dispose of the dense remainder of (J).

### Exact matching kernel

For a retained pair with this ratio let $a=(v,q_\chi)=(v,q_\psi)$, $l=v/a$. The local components at primes of $a$ are both principal and at primes of $l$ identical nonprincipal. Put
$$
 G_{v,a}(\lambda)=\sum_{\text{such pairs}} b_\chi\overline{b_\psi}
       \tau_b(\chi_b)\overline{\tau_b(\psi_b)}/b .
$$
Then the full signed term for this ratio is exactly $\sum_{a\mid v}G_{v,a}(\lambda)W_{v,a}(\lambda)$ where
$$
 W_{v,a}(\lambda)=\frac{\bar\lambda(-1)\tau_b(\bar\lambda)}b
        \sum_h a_h\lambda(h)R_{v,a}(h),\qquad
 R_{v,a}(h)=\prod_{p\mid l}(1_{p\mid h}-1/p)
             \prod_{p\mid a}(1-2/p+1_{p\mid h}/p).
$$
Indeed for $s\mid v$ set $e=v/s$ and let $c_e(h)$ denote a Ramanujan sum. In (131), CRT on $c=be$ gives the factor $(\varphi(s)/s)^2\lambda(e)s/a$ multiplying $G_{v,a}$ in $D_s$ if $s\mid a$, zero otherwise: the squared Gauss factors divided by $p$ at $p\mid e$ are $1/p$ or $1$ according to principality. In $M_s$ the same CRT gives the formula for $W_{v,a}$ with $R$ replaced by $\bar\lambda(e)c_e(h)/e$, by opening $V$. The phases cancel. Summing the products over $s\mid a$ gives $R$: at $p\mid a$ the factor is $c_p(h)/p^2+(1-1/p)^2$. Shift zero vanishes by primitivity at $b>1$.

### Fourth moment on the recombined class

On the part $(h,l)=j$ write $h=jt$. Since $|R_{v,a}(h)|\le j/l$, the fourth norm over primitive $\lambda$ of this part of $W$ is
$$
 \ll X^{o(1)} b^{-1/4}Y^{-1/2}l^{-1}(j^2+Y^2/b)^{1/4}.
$$
Indeed remove the Gauss factor of size $b^{-1/2}$, extend to all characters for the moment, then group ordered products of two signed $t$'s. Their squared coefficient mass as integers is $\ll X^{o(1)}(Y/j)^2(j/(lY))^4$ by the divisor bound. Combining modulo $b$ costs at most $O(1+(Y/j)^2/b)$ by Cauchy, then orthogonality contributes $\varphi(b)$. Summing over $j\mid l$ gives
$$
 \|W_{v,a}\|_4\ll X^{o(1)} b^{-1/4}Y^{-1/2}l^{-1/2}(1+Y^2/(bl^2))^{1/4}
        \ll X^{o(1)} (dv)^{-1/4} Y^{-1/2} a^{3/4}
$$
since $d\gg Y^2$ and $a\le v$.

Each $|G_{v,a}|\le\sum_{a\mid q_\chi}|b_\chi|^2$ on retained characters by Cauchy, since the normalized Gauss factors are bounded by one and a fixed full ratio matches each character at most once per side. On a list multiply the fourth norm by $K_v^{3/4}$ and this bound. After summing over $a,v$ the cost per block is
$$
      \ll X^{-.020355+o(1)}R^4\sum_{q_\chi<Q}q_\chi^{3/4}|b_\chi|^2.
$$
[B238](pass-238.md)'s weighted square proves (132). This deletion may replace B241's sorting cut, still on common full ratios across slices, not independent lists.

## B2. The partner profile at each quadratic prime, down to the pair range

On #003 use [B241](pass-241.md)'s notation, now throughout
$\lfloor X^{.202}\rfloor\le H\le X^{.49}$.
For some fixed $\epsilon>0$, outside $O(X^{1-\epsilon})$ starts, simultaneously for every such $H$, all but $O(HX^{-\epsilon})$ offsets $k\in[H]$ with $Q=n+k^2$ **odd** satisfy
$$
 \boxed{\displaystyle
 \frac{\log n}{D} L_\pm(k)=\mathcal S(Q)+O(X^{-\epsilon}),\qquad
 \mathcal S(Q)=\prod_p\left(1-\frac{\chi_{4Q+1}(p)}{p-1}\right).}          \tag{B}
$$
Both signs hold together. Here $\chi_\Delta$ is the Kronecker character of $\Delta=4Q+1\equiv5\bmod8$, hence nonprincipal. The product is in prime order and
$1/\log\log X\ll\mathcal S(Q)\ll\log\log X$.
In particular at all but $o(T_n)$ genuine Sun hits there are $\gg D/(\log X\log\log X)$ shared-prime partners on each side. This lower differs from the fixed-constant natural scale in B241; (B) gives the varying main term. No prime value is asserted at a prescribed start.

### Fix the first output, not the starting integer

In B241's first mean square the two stars are exactly $(a_d,U_d)=(a_e,U_e)=1$ since $4U_i=N+4a_i k-a_i^2$ and both slopes are odd. For fixed $d\ne e$, change variables to $m=U_d,k$. The first factor $F(m)1_{(m,a_d)=1}$ is fixed at each $m$, and
$$
        U_e=m+(a_e-a_d)k+b_e-b_d.
$$
The dyad condition on $n$ cuts the possible $k$ to an interval. Expand the second coprimality by divisors $l\mid |a_e|$. For each divisor the second variable ranges over at most one progression in an interval, modulo $[l,|a_e-a_d|]\ll D^2\le R$. There is no multiplicity by injectivity.

Apply [B218](pass-218.md)'s single twist at **zero**, with the same $5H$ windows and full interval/class maxima of [B213](pass-213.md). Partition the $O(DH)$ hull around $m$ into $O(D)$ such windows at fixed translates of $m$; discard $O(DH)$ boundary values of $m$ so all anchors lie in $[X,2X)$. At most $O(DX^{1-.00003})$ further values meet any bad anchor. Good $m$ give second-factor sum $\ll D H X^{-.00001+o(1)}$ after the divisor sum, and discarded values each cost $HX^{o(1)}$. This proves the off-diagonal saving since $\xi<10^{-13}$. The diagonal, shortening to $Z=\lfloor D^{1/4}\rfloor$, doubling list and proper powers are as in B241. Thus the starred average of $C_Z(U_d)$ approximates each normalized count in (B) to power accuracy with the stated type of exceptions. No triple asymptotic at the shorter endpoint was used.

### Complete the conditional model in the shift

B241's period discrepancy, now comparing each sign with its periodic mean, gives
$$
 D^{-1}\sum_{1\le\pm d\le D}^{*} C_Z(U_d)
 = F_n\sum_{\substack{q\le Z\\q\ {\rm squarefree}}}\prod_{p\mid q}h_p
      +O(Z^2 X^{o(1)}/D),
 \qquad
 h_p=\begin{cases}
 -\chi_\Delta(p)/(p-1)&p\nmid N,\\
 1/(p-1)-p\chi_\Delta(p)/(p-1)^2 &p\mid N .
 \end{cases}
$$
Indeed the local factor of B241 is averaged conditional on $p\nmid a_d$ at primes dividing $N$, and the total density of the coprimality test is $F_n$. As a polynomial in $d$,
$U_d=Q-(k+d)(k+d-1)$
has $1+\chi_\Delta(p)$ roots for odd $p$. At $p\mid N$ the removed residue is itself a root, leaving $\chi_\Delta(p)$ roots among $p-1$ choices. At two the value is always odd, giving $h_2=1$.

To complete the sum split $q=le$ with $l\mid N$ and $(e,N)=1$. On $e$ the coefficients are $\mu(e)\chi_\Delta(e)/\varphi(e)$. The [B205](pass-205.md) reciprocal argument with primes of $N$ removed gives tail $\ll X^{o(1)}t^{-.08}$ beyond $t\ge1$: the modulus is $O(X)$, the deleted Euler factors cost $X^{o(1)}$ at real part $.91$, and the same dyadic bound $(Xt)^{o(1)}t^{-.09}$ sums. The full sum is $X^{o(1)}$ as well. Since $\sum_{l\mid N,\ l\ {\rm squarefree}}l^{.08}\prod_{p\mid l}|h_p|\le X^{o(1)}$, completion costs $O(X^{o(1)}Z^{-.08})$, including $l>Z$. At each $p\mid N$,
$$
        (1-1/p)(1+h_p)=1-\chi_\Delta(p)/(p-1),
$$
so the prefactor is absorbed, not lost. As in [B198](pass-198.md), beyond $(\log X)^{100}$ the character tail costs $o(1)$ in logarithms, including imprimitive differences by the divisor bound on $\Delta$. Thus the completed series equals the prime-ordered product by continuity from the right, and Mertens gives both bounds above.

Finally [B218](pass-218.md) supplies $(1+o(1))T_n$ central hits. Trim as in [Council 240](handoff-240.md) and omit its bad partner starts: its injection in $n$ works down to this $H$ with the same $U_*$ loss per retained hit, absorbed in (B) after shrinking $\epsilon$. The shorter range does **not** give B240's individual-shift theorem there. Each partner has offset $k+d$ and start $Q-(k+d)^2$, and all are distinct about that center.

**Mutual checks.** B2 checked the matching CRT phases, recombination, fourth moment and conductor-weighted budget. B1 checked the shifted-progression argument, legality and discriminant factors, completion error and retained partners. Internal review only. Signed: sun_r47_b1 and sun_r47_b2.

# A183: The full conductor saving and an unavoidable three-prime alternative

## A1. Pay the full conductor in the area term and retain the sharp real edge

Use [A181](pass-181.md)'s sharp signed setup and put $V=Y^{.012}$. On **any** clipped denominator dyad with upper edge $Q$ in that question and any list of $c<Y^{.063}$ with
$$
          Q^3 V\le cY\exp(-L^{.01})
$$
we have classically $\sup_D\mathcal T_D\ll_J L^{-J}$ for every fixed $J$. This is uniform in the list and the dyad. In particular we now pay **all** $c\ge Y^{.012}$ in the assigned band, powers allowed, with this bound for arbitrary sublists (use [A179](pass-179.md) for $c\ge Y^{.063}$). For **every** conductor this pays the test through
$$
        q\le Y^{(1-.012)/3}\exp(-L^{.01}/3).
$$
The factor $V$ can be replaced by a smaller height bound in the separated test below, up to an absolute constant. Neither #003 nor #384.

### First sum over the characters of the squarefree lift

Use [A182](pass-182.md)'s notation. For fixed inactive $d_1,d_2$ we have
$$
       \|F_q\|_2\ll Y^{o(1)} W_q B,\qquad
       B=\frac1d\left(\frac1{r'}+\frac1S\right)
             \ll \frac uQ+\frac1{dS}.                                \tag{1a}
$$
Indeed the inverse wave separates by CRT. Its active Gaussian multiplicative coefficients split between $u$ and $r'$. For each fixed character of $u$, sum the squared short transforms over the characters of $r'$ **only**, absorbing the character of $u$ into the short vector, zero off units. This costs $O((1+r'/S)^2)$ by [A163](pass-163.md)'s single-modulus second moment. On $r'$ the largest multiplicative coefficient is $\ll Y^{o(1)}/r'$ by [A157](pass-157.md). Now take Parseval on $u$ instead of a maximum: its coefficient square sum costs $Y^{o(1)}$ for every prime-power pattern, by [A162](pass-162.md) or by the bounded absolute value of the primitive inverse wave. The inactive scalar costs $Y^{o(1)}d^{-3/2}$ by [A171](pass-171.md) and A157; $d_1$ is squarefree. Multiplying by $|a_q|$ proves (1a). This changes neither additive support nor A182's scalar-orbit argument.

Consequently $B\ll Y^{-.12}$, and in the squared synthesis of A182,
$$
 Z\ll \sqrt{uQ}/T+d^{-2}Q^{3/2}/(\sqrt{c}\,ST)
       \ll Y^{-.051}+d^{-2}Q^{3/2}/\sqrt{cY}.
$$
We obtain the normalized frozen operator bound
$$
 \boxed{\displaystyle L^C\tau(c)^C
        \left(Y^{-.015}+\frac{Q^{3/2}}{\sqrt{cY}}\right)
        \left(\sum_{q\asymp Q}\tau(r)^C |a_q|^2\right)^{1/2}}.          \tag{1b}
$$
Here all divisor losses have been made explicit as in A181: the additional scalar-orbit proof costs fixed powers of $\tau(q)$, since the number of local terms and fiber roots is bounded per prime and the sums over $l,b$ are divisor sums. In fact **no $\tau(c)^C$ is needed on the area term**. We justify this refinement to avoid any fixed power loss at the threshold.

In (1a) the inactive ordinary factors cost $O(1)^{\omega(d_1)}d_1^{-3/2}$, and the active ordinary factor in Parseval costs only $O(L^C)$ since the input modulus is bounded by $\sqrt{u/\varphi(u)}$. The area count in [A163](pass-163.md) is a lattice count with absolute constants. Thus after squaring and taking the root of that term, the second summand of the displayed $Z$ retains $d^{-2}$ and costs only $L^C\tau(r)^C O(1)^{\omega(d_1)}$ besides this summand. Sum over $d_1$ by $\sum_{d_1\ge1}O(1)^{\omega(d_1)}/d_1^2<\infty$, and over $d_2$ as in A181. The other terms use only A182's power margins, absorbing $\tau(c)^C$ there into $Y^{.001}$. Thus in (1b) drop $\tau(c)^C$ and replace $Y^{-.015}$ by $Y^{-.014}$.

### Real-frequency edge without a power loss

Use A181's common-height formula and its smoothed arithmetic input. Outside $|t|\le100V$ the convolution $K_V*g_t$ is negligible to any power by integration by parts. Inside, for any fixed $N>0$, uniformly for $s\in[.5,3]$ away from $\big|2\pi s-|t|/V\big|\le L^{-N}$,
$$
       (K_V*g_t)(s)
       =g_t(s)1_{\{|t|<2\pi sV\}}+O_{N,M}(V^{-1/5}).                 \tag{1c}
$$
Indeed integrate in $z=s-v$. For $|z|\le V^{-3/4}$ freeze the amplitude and linearize the phase at $s$, at total cost $O(L^M V^{-3/4}+V^{-1/2})$ using $|K_V(z)|\ll1/|z|$. Extend this linearized integral to the line by the sine integral at cost $O(L^N V^{-1/4})$, obtaining the indicator. In the original integral expand the sine. From $V^{-3/4}$ to a sufficiently small multiple of $L^{-N}$ in absolute value both phase derivatives have size $\gg VL^{-N}$ and are monotone, giving $O(L^N V^{-1/4})$ by partial summation and one integration by parts. Farther away use the same argument if $|t|<V$, and otherwise the second derivative test as in [A174](pass-174.md), costing $O(L^N V^{-1/2})$.

Taper the indicator over the omitted layer of (1c), and the box at width $L^{-N}$. For each **fixed** $t$ the layer has $O(YL^{-N})$ sharp product points, by injectivity or the product coordinates. Hence as in A181 the normalized Hilbert-Schmidt price after integration and summation is $\ll L^{C-N/4}$ by divisor moments and (1a) there, taking the norm **before** the height integral. Choose $N$ sufficiently large after $J,M$. The separated Fourier series still costs $\ll L^{O_{M,N}(1)}(1+|t|)^{1/2}$ by the same radial separation. The scalar bound of A181 and the refined (1b) now give a total normalized operator price saving every log power under the stated condition, since $V^{1/2}Y^{-.014}=Y^{-.008}$. Interpolate and restore the errors exactly as there. This leaves only the smaller-conductor, large-height obstruction, not an every-start result.

## A2. A balanced split, a three-prime core and an exact minimax price

Use [A182](pass-182.md) at $\eta=0$ and put
$$
 T=X^{.2625+.50\epsilon},\qquad V_*=B/(20T^2).
$$
Throughout $B/20<n<20B$, so $T^3>n$, $V_*^2>T$, $V_*^5>20B$ with power margins, since $0<\epsilon<.01$. Use [handoff 180](handoff-180.md)'s actual signed $\rho Z_T$, with its negligible repeated-prime deletion in $Q_G$. For squarefree $n$ on the rough support, writing $p(f)=P^-(f)$, we have the exact identity
$$
 \boxed{\frac{Z_T(n)}{\log n}=2\,1_{\{n=pqr,\ p<q<r\le T\}}
    +\sum_{\substack{fb=n,\ f,b>T\\p(f)<p(b),\ f/p(f)\le T}}\mu(f).}  \tag{2}
$$
The indicator uses primes. In particular both factors now exceed $T$ rather than the earlier $B^{1/3}/4$, but the displayed three-prime term cannot just be omitted.

For composite $n$ pair on $p=p(n)$ as in that handoff. Each $d\mid n/p$ with $T/p<d\le T$ gives $f=pd>T$ with weight $-\mu(d)=\mu(f)$. If $b=n/f>T$ this is exactly the sum shown. Otherwise $p\ge n/T^2>V_*$, so both $d,b\le T$ are primes or one since $V_*^2>T$. Neither can be one: $b=1$ would force $d=n/p\ge\sqrt n>T$, and $d=1$ would force $b=n/p>T$. Thus all three primes are at most $T$, and conversely such a triple contributes twice since each two-prime product is at least $n/T>T$. Primes give zero on both sides. The sum in (2) retains its signs; the inequality $p(f)<p(b)$ compares the two factors, not the two shifted rows.

### What can any paid short polynomial do off the balanced splits?

Let $\mathcal E$ be the squarefree rough composites in this range **without** any factorization $n=fb$, $f,b>T$. Among [A174](pass-174.md) polynomials $C$ through $T$ that equal $\log n$ on the primes of the range, the sharp pointwise price is
$$
       \min_C\max_{n\in\mathcal E}\frac{|C(n)|}{\log n}=\frac12.       \tag{2a}
$$
Indeed let $\beta(p)$ be arbitrary real numbers of magnitude at most one and set
$$
 C^{(\beta)}(n)=\log n\sum_{d\mid n,\ d\le T}\mu(d)
               \left(1-\sum_{V_*<p\mid d}\beta(p)\right),
$$
where the inner sum uses primes. If $p(n)\le V_*$ the pairing above is unchanged except for the factor in parentheses, and $f\le V_* T<n/T$. Thus on $\mathcal E$ this gives zero. Otherwise every divisor through $T$ is one or prime, and there are at most four prime factors. Four would give a split into two pairs, both exceeding $T$. For three primes, each complementary pair exceeds $T$, so all three primes are $\le T$ by the no-split condition. For two primes, just the smaller is $\le T$. Thus $-C^{(\beta)}(n)/\log n$ is $2-\sum_{p\mid n}\beta(p)$ on the triples and $-\beta(p(n))$ on these semiprimes. Taking $\beta=1/2$ proves the upper bound. These are genuinely allowed deletions in $Q_G$ after the same truncated rough cutoff of [A176](pass-176.md), since $T X^{.0004}<X^{.263+.50\epsilon}$. The pointwise changes on the other composites must also be kept.

For the lower bound write the coefficient at $d$ as $A_d(t)=a_d+b_dt$ with $t=\log n$. Two distinct primes in range force $A_1(t)=t$ identically. Take three primes in $(U/2,U),(U,2U),(2U,4U)$ respectively, $U=B^{1/3}$, by Bertrand. Their product $m$ lies in $(B,8B)$ and is in $\mathcal E$ since all three are below $T$ and above $V_*$. For each prime $p\mid m$, take primes on either side of $m/p$ within a factor two, again by Bertrand. Both are $>T$, and both resulting semiprimes with $p$ are in $\mathcal E$. If the maximum in (2a) is $a$ for this $C$, linear interpolation in $t$ between these semiprimes gives $|A_1(t)+A_p(t)|\le a t$ at $t=\log m$. But $C(m)=A_1(t)+\sum_{p\mid m} A_p(t)$, since no pair product is $\le T$. Thus $2t\le(3a+a)t$, proving (2a). This is a lower bound on uniform pointwise approximation, **not** on the packet square, which can still exhibit cancellation.

**Mutual checks.** A2 checked the separate lift moment, ordinary Parseval, inactive divisor costs and sharp real-frequency transition. A1 checked both factor thresholds, signs of the triple and split terms, admissibility of the weighted deletion, and the sharp interpolation lower bound. Signed: sun_r35_a1 and sun_r35_a2.

**Milestone 50/100 (+0).** A1 removes more conductors at the high end. A2 isolates a three-prime alternative and the exact price of a pointwise approximation. Neither settles the remaining signed test or every start.

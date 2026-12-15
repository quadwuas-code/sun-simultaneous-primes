# A095: Finite norm-order tests on two actual composites

## A1. A signed test with just four norm orders and no norm root

Use [A090](pass-090.md)'s first **unchanged** linear response $S_P^*$ and $dB$ in the square box. For $z>0$ let
$$
 T_j(z)=\int_{\substack{\rm cc\\ P^-(Q)\ge Y^z,\ \Omega(Q)=j}}
                       S_P^*\,dB,\qquad T(z,k)=\sum_{j=2}^{k}T_j(z).
$$
Here $P^-(Q)$ denotes the least prime factor, and $k$ in $T(z,k)$ is an order cutoff, **not** the offset. In particular, $T$ uses neither an actual prime on either side nor a signed norm root. There is no averaging over multiple offsets for one product. We obtain three separate transfers from the **original** signed bill $C$:
$$
                   C\ge T(z,k)-e-o(1).
$$

| $z$ | $k$ | $e$ | sufficient $\liminf T(z,k)$ | then $\liminf x$ above |
|---|---:|---:|---:|---:|
| $.066$ | 5 | $.836858$ | $-.15$ | $.01314$ |
| $.057$ | 6 | $.232916$ | $-.75$ | $.01708$ |
| $.042$ | 8 | $.014789$ | $-.97$ | $.01521$ |

Indeed $x=1+C+o(1)$. On failure $x\to0$, **all three** signed deficits must therefore occur. The first forces a net negative bill of at least $.163142-o(1)$ among just orders two to five, hence at least one of those orders contributes $\le-.040785+o(1)$ at each such scale. The order can vary. Every negative term has at least two visible linear factors with visible product above $Y^{.087}$, by A090. These gates are open; the three populations overlap and their bills cannot be added.

### Exact transfer on each norm order

Write $v_j(z)$ for the unordered $j$-factor volume on the simplex of total exponent one with floor $z$. Let $p_j(z)$ be the actual $dB$ mass with the same norm shape but **prime** $P$. Then
$$
                  T_j(z)=v_j(z)-p_j(z)+o(1).                    \tag{1}
$$
Importantly, this is a discrepancy identity, not independence. A signed lower on a particular order asks how much prime $P$ can be overrepresented there.

To check (1), first allow prime $P$ and use the unclipped $S_P=U_PV_P$. Apply the underlying completed Gaussian distribution of [A075](pass-075.md)–[A076](pass-076.md) on the norm shapes at level $.3332$ in $P$, before its upper sieve. The same proof at this level has strict slack ($1.5(.3332)<.5$, $.3332<1/3$); all norm slots have fixed floor and the long-slot argument of A076 covers the unbalanced ones. Expand the mixed linear root of level $.087+.246=.333$, with room for [A090](pass-090.md)'s signed pre-sieve. The small-prime product for $P$ has multiplier $(1+o(1))F_1 V_w/(4/\pi)$ under the conditional $b_0$ law of A075. Above $w$ use A069's coupling to the $1/p$ law, for which $LV_w\,\mathbb E(U_PV_P)\to1$. The norm shape supplies $(4/\pi)v_j$ before the common normalization, leaving exactly $v_j$. Repeated prime factors are removed as in [A069](pass-069.md).

For clarity about the signed passage, every rough norm here has $H_{Q,.04}=1$. Thus
$$
 \int_{Q\ {\rm rough}} V_P^2\,dB
       \le\int V_P^2 H_{Q,.04}^2\,dB=O(1)
$$
by A090's **unconditioned** mixed levels: $1.5(.492)+2(.08)=.898<1$ and $.492/2+.08<.5$. The same applies to $U_P$. Hence one may replace $\log P/L$ by one at negligible cost. If using smooth approximations to the shape cuts, squeeze their boundary errors by Cauchy with this $V_P^2$ bound and the $U_P^2$ integral of the boundary strips. The latter tends to zero with the strips by A076's nonnegative transfer at level $.174+o(1)$; take the approximants with all norm factors above $.04$ in exponent. No $V_P^2$ is inserted in a conditional distribution at level $.492$.

Clipping costs $o(1)$ by A090's argument restricted to the linear side: on the norm-rough set insert the majorant $H_{Q,.04}^2$. Both mixed squares have room for a single tiny linear tag, giving $O(\epsilon)+o(1)$ leakage through $Y^\epsilon$. On the remaining deleted or clipped shapes one linear root is $O_\epsilon((\log L)^{O(1)}/L)$; the other has bounded square integral above and the majorant alone has mass $O(L)$ by A069. Send $\epsilon$ to zero. Subtracting the prime-$P$ mass proves (1) since the response there is one.

### A one-sided tail price, not a sum of absolute errors

Let $m(z)$ be the usual lower sieve price for prime $P$ with $Y^z$-rough $Q$ at level $.2499$, in $dB$ units. By [A067 (2)](pass-067.md) and [A031](pass-031.md)'s linear sieve with the conditional $g_*$,
$$
       x+\sum_{j\ge2}p_j(z)\ge m(z)-o(1),
       \qquad p_j(z)\le(2/.333)v_j(z)+o(1)\quad (j\ge2).
$$
The second uses A076's reverse prime upper, not a conditional estimate for $p_j/v_j$ close to one. Repeats cost a power on every fixed floor. Therefore
$$
 x\ge T(z,k)+1-
 \left(\sum_{j=1}^k v_j(z)+\frac2{.333}\sum_{j>k}v_j(z)-m(z)\right)-o(1).
$$
The parenthesis is bounded by the third column. This attacks the signed numerator: [A094](pass-094.md)'s strategy of improving $A$ alone could not certify $.4945$ from $C\ge-1+o(1)$ since that would need $A\ge1/.011>89.321$.

### Outward replay

Use [A053](pass-053.md)'s lower delay and upper simplex recursions; $B$ includes the unit prime volume. All prices are scaled by $10^{12}$.

~~~python
N,S=200000,10**12
up=lambda a,b:-(-a//b)
l=[0]*(7*N+1);h=l.copy();A=[S]*len(l);H=A.copy()
for j in range(2*N+1,7*N+1):
 i=j-N;l[j]=l[j-1]+A[i-1]//i;h[j]=h[j-1]+up(H[i],i-1)
 if j>3*N:A[j]=A[j-1]+l[i-1]//i;H[j]=H[j-1]+up(h[i],i-1)

t=49980
def price(z,k):
 L=2*N*l[t*N//z]//t
 Z=[0]*(N+1)
 for j in range(z,N+1):Z[j]=up(N*S,j)
 V=[S]
 for i in range(2,N//z+1):
  U=[0]*(N+1);a=0
  for j in range(i*z,N+1):
   a+=Z[j-z]
   U[j]=up(a,j)
  Z=U;V.append(U[N])
 B=sum(V[:k]);T=sum(V[k:]);cost=B+up(2000*T,333)-L
 return L,B,T,cost
assert price(13200,5)==(8201154889963,8401265752047,106018363768,836857791622)
assert price(11400,6)==(9766511987002,9820868354367,29730064647,232915314194)
assert price(8400,8)==(13366433237166,13366413104486,2465596300,14788253507)
~~~

## A2. A nonnegative test with no prime on either side

Return to [A090 A2](pass-090.md)'s exact $.499$ legal cell and middle-product grid. Keep $x,G,H$ unchanged on genuine prime $Q$ and write $E=H-.98G$. Here is an alternative target with **no primes as values, no signed roots and no tail hypothesis**. It uses only fixed exponent patterns, up to 18 factors on $P$ and eight factors on $Q$.

On squarefree **composite** $P$ of least factor $\ge X^{.055}$ put
$$
 F(P)=.98+C(P),\qquad C(P)=W_P(f-.98),\qquad f=h-2B/3,
$$
taking $C=0$ off the original marked support as in [A091](pass-091.md); put $F=0$ elsewhere. Thus $.98\le F\le5$ on this new support. Write $v$ for its unconditioned linear volume. Let $Y$ be the ordinary $J_r$-unit mass of $F(P)$ on **squarefree** $Q$ of least factor $\ge X^{.042}$ with $2\le\Omega(Q)\le8$. Then
$$
 \liminf Y/v>11.839,\qquad
 \boxed{\liminf Y/v\ge12.3642\quad\Longrightarrow\quad
       \limsup E<-.00222,\quad\liminf x>.05211.}
$$
For comparison the unconditioned product of volumes gives $Y/v>12.36482$ **as a benchmark only**. The test asks for near-full retention of that benchmark. The size of the normalized numbers does not measure proximity to proving such retention. No count from the square-box test above is used.

### Gross minus the two excluded populations

Let $V_y$ be the sum of the unordered prime simplex volumes at floor $y$ and total exponent one, including the unit prime term. By [A092](pass-092.md)'s $g_0,r$ and the replay below,
$$
 v=.98 V_{.055}+g_0(r-.98),\qquad 9.94178<v<9.94459.
$$
Indeed the composite part $C$ has volume $.98+g_0(r-.98)$. Let $T$ be the genuine-prime-norm mass of all squarefree $.055$-rough $P$, **including primes**. Let $Z$ weigh $F(P)$ on all squarefree $.042$-rough $Q$ and $R$ the part with nine or more factors. Exactly
$$
                   Z=Y+R+.98T+E .                             \tag{A2.1}
$$
In fact the prime-$Q$ part of $Z$ is $.98(T-x)+H-.98(G-x)$. This is why the correction $C$ and the constant on the new rough shell have the given coefficients.

The two dimension-one sieves give, up to $o(1)$,
$$
 \begin{aligned}
  l_P=10.207365596950&\le T\le 10.209355759103=u_P,\\
  l_Q=13.366315309875&\le Z/v\le 13.369871872801=u_Q .
 \end{aligned}
$$
For $T$ apply [A087](pass-087.md)'s genuine norm distribution at $.3319$. For $Z$ apply [A092](pass-092.md)'s direct $.2489$ distribution to each nonnegative $F$ pattern. Lowering the floor in the extra linear composite shapes to $.055$ is legitimate: for three or more factors split off the least as in A087. In [A057](pass-057.md)'s grouped estimates the first $B/S$ exponent is now at most $.945+.001<1$, and the upper exponent of the small slot is still at most $1/3+o(1)$. The zero-mode short-slot saving is strict, and the semiprime split uses the same smaller cutoff change on the short-slot part only; nothing changes in the balanced semiprime argument. The missing square factors cost $O(X^{1-.042+o(1)})$ or less by the representation bound and linear injectivity, against ambient mass of order $X^{.999}$ up to logs. For all these physical counts the per-row bound $5(2/.042^2)+o(1)$ in row units follows from [A071](pass-071.md)'s two-label square, so A092's ordinary extraction applies.

Nonnegativity of $R$ already proves the implication since
$$
         9.94459(u_Q-12.3642)-.98l_P<-.00222,
$$
and $x\ge.02G-E$ by A090. Thus no estimate on a tail of unknown sign enters the proposed target.

### Price the high norm orders for an unconditional lower

Write $T_9$ for the norm volume from nine factors on at floor $.042$. Then
$$
 \limsup R\le T_9(.98u_P+4.02\cdot6.090693)<.08504.
$$
Indeed $F$ is bounded by $.98$ times the $.055$-rough indicator plus $4.02$ times the $.103$-rough indicator. Apply [A057](pass-057.md)'s wider switched estimate at $.3319$ to the high norm orders and upper-sieve the linear side, with A087's upper for $.103$. In [A055](pass-055.md)'s ordered ideal majorant all slots now have norm at least $X^{.042}/3$ and the first product is at most $3X^{.958}$. The convolution length still fits the $.976$ allowance, and the fixed-ray estimate uses angular and relative radial mesh $X^{-.001}L^{-C}$ with $.001<5(.042)/24$. There are at most 23 slots. Crucially the largest has exponent at most $1-8(.042)+o(1)=.664+o(1)<2/3$, so every dyadic block admits the balanced split; [A056](pass-056.md)'s nonunit completion costs $O(X^{.999-.042+o(1)})$. Thus A057's five large-support exponents and its levels apply without a giant-slot argument.

By [A093](pass-093.md), $\limsup E\le .52(6.01308)+1.96666=5.0934616$. Now (A2.1) gives the promised actual lower
$$
       l_Q-\frac{.08504+.98u_P+5.0934616}{9.94178}>11.839.
$$
The benchmark for $Y/v$ is $V_{.042}-1-T_9$, not a second lower on actual $Y/v$.

### Integer replay

Use [A053](pass-053.md)'s two delay recurrences, [A092 A1](pass-092.md)'s total-volume enclosure and A053's upper shape recursion with no marker. Values are scaled by $10^{12}$.

~~~python
N,S=200000,10**12
up=lambda a,b:-(-a//b)
l=[0]*(7*N+1)
h=l.copy()
A=[S]*len(l)
H=A.copy()
for j in range(2*N+1,7*N+1):
 i=j-N
 l[j]=l[j-1]+A[i-1]//i
 h[j]=h[j-1]+up(H[i],i-1)
 if j>3*N:
  A[j]=A[j-1]+l[i-1]//i
  H[j]=H[j-1]+up(h[i],i-1)
def sieve(t,z):return 2*N*l[t*N//z]//t,up(2*N*H[up(t*N,z)],t)
assert sieve(66380,11000)==(10207365596950,10209355759103)
assert sieve(49780,8400)==(13366315309875,13369871872801)
def total(z):
 a=b=0
 p=[0]*(N+1)
 q=p.copy()
 for j in range(z,N+1):
  if j>=2*z:b+=q[j-z]
  p[j]=(N*S+a)//(j+1)
  q[j]=up(N*S+b,j)
  if j>=2*z:a+=p[j-z]
 return p[N],q[N]
assert total(11000)==(10207890248143,10208818280351)
assert total(8400)==(13367287262314,13368878700764)
def tail(z):
 Z=[0]*(N+1)
 for j in range(z,N+1):Z[j]=up(N*S,j)
 s=0
 for i in range(2,N//z+1):
  U=[0]*(N+1);a=0
  for j in range(i*z,N+1):
   a+=Z[j-z]
   U[j]=up(a,j)
  Z=U
  if i>=9:s+=U[N]
 return s
assert tail(8400)==2465596300
~~~

**Mutual checks.** A2 checked A1's conditional shape identity, clipping, mixed levels, tail costs and all twelve replay integers. A1 checked A2's cancellation, extended small-slot and balanced norm ranges, normalizations, tail and replay. Both approve.

**Milestone 50/100 (+0).** The new signed and unsigned tests use distinct windows and weights. Neither establishes the requisite joint bound or any all-start conclusion. Stop at 095 for the shared council.

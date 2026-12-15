# A131: Charge the signed square-grid deficit and recover the true plateau asymptotic

## A1. A signed sufficiency test for the six percent on the original grid

Use the full square box of [A125](pass-125.md) and the **same** $M_5$ as in [A130 (2)](pass-130.md), with $z=.062475$, $b=.2499$. Write $D=\int AB\,d\mu-.060M_5$. We give a one-sided test for $D$ involving only **two composites**, with a separately priced sixth-order term. Use [A090](pass-090.md)'s $dB$ (the unrooted log mass, not the bit $B$) and its first clipped linear response $S_P^*$. Let $R_j$ mean $P^-(Q)\ge Y^z,\ \Omega(Q)=j$. With $J=J_{b'}(Q)$ the original grid's initial norm root, set
$$
 T=\int_{\rm cc} S_P^*(.94+.06J^2)\sum_{j=2}^5 1_{R_j}\,dB,\qquad
 T_6=\int_{\rm cc} S_P^*1_{R_6}\,dB .
$$
Then simultaneously for $0\le h\le1$,
$$
 \boxed{\quad D\ \ge\ T+.94h T_6+.3448-.5609(1-h)-o(1).\quad}          \tag{1}
$$
For instance $\liminf(T+.47T_6)\ge-.064$ would suffice. On omitting the sixth-order reading altogether the corresponding sufficient floor for $T$ is $+.2161$. Retaining it in full permits $-.3448$. **None of these signed floors is proved.** Changing $h$ only changes how the external sixth-order cost is estimated. Order six is never admitted into $M_5$. No inference of independence from the donor construction is used.

### Recover the actual weighted deficit

For a bounded norm weight $F$ let $p_j(F)$ be the $dB$ integral of $F1_{R_j}$ with $P$ prime. By [A125 (1)](pass-125.md) and exact contraction at those primes,
$$
 D=.94x-.06\sum_{j=2}^5p_j(J^2)+o(1).
$$
Both failed screens cost $o(1)$ here on the **physical square**. Write $v_j(F)$ for the unordered exponent-simplex integral of $F$ at order $j$, floor $z$, and omit argument $1$. For $J^2$ in this notation use the limiting square
$$
    \left(1-\sum_i(1-t_i/b')_+
               +\sum_{i<k}(1-(t_i+t_k)/b')_+\right)^2,
       \qquad t_i=\log_Y p_i .
$$
Indeed $3z>b'$ and [A069](pass-069.md)'s harmonic coefficient estimate gives uniform error $o(1)$ on these fixed orders. The $dB$ mass of the indicated orders with $P$ prime is bounded by [A076](pass-076.md). Against $|S_P^*|$ it is bounded by [A095 (1)](pass-095.md)'s two Cauchy square bounds (all norm factors are above $Y^{.04}$). Thus that signed identity applies also with $F=J^2$: approximate its limiting continuous weight in fixed exponent boxes before refining, using the same Gaussian switch for each box. This gives
$$
 T=\sum_{j=2}^5[.94(v_j-p_j)+.06(v_j(J^2)-p_j(J^2))]+o(1),
 \qquad T_6=v_6-p_6+o(1).
$$
Here the subtraction is on the linear-prime coordinate; no signed distribution is claimed on arbitrary subpopulations.

By A129's unmarked lower at $b/z=4$,
$x+\sum_{j\ge2}p_j\ge 2\log(3)/b-o(1)$.
Use $p_6=h(v_6-T_6)+(1-h)p_6+o(1)$ and A076's $p_j\le c v_j+o(1)$ with $c=2/.333$ only on the unpaid tail. Thus the constant in (1) before rounding is at least
$$
 .94\left(\frac{2\log3}{b}-\sum_{j=2}^6v_j-c\sum_{j>6}v_j\right)
       -.06\sum_{j=2}^5 v_j(J^2)-.94(1-h)(c-1)v_6.                  \tag{2}
$$

### Outward calculation on the same five orders

There are at most four slots below $.125$ on orders two to five. Replacing $1/b'$ by $8$ changes each singleton by at most $.000125$, and each pair term is at most $1-16z=.0004$. Hence the limiting root is within $.0029$ of $1-\sum_i(1-8t_i)_+$, whose absolute value is at most $1.0008$. Squaring costs $<.006$. Use [A130](pass-130.md)'s outward check through its function `cells`, including `F,N,S,Z`. Convolve the two ranges on the total-exponent-one face as there, now taking the maximum squared response at the two ends of each small-sum cell by convexity. No all-small case can sum to one. The bound $2\log(3)/b>8.79241$ follows from A129's log replay.

~~~python
W,V=cells(Z,5000),cells(5000,N)
A=cells(Z,N)
v=[0]+[F(x[N],S) for x in A[1:]]
q=F(0)
for m in range(5):
 for n in range(6-m):
    if not 2<=m+n<=5:continue
    if not m:q+=F(V[n][N],S)
    elif n:
        q+=F(sum(W[m][i]*V[n][N-1-i]*
                max((5000*(1-m)+i)**2,(5000*(1-m)+i+1)**2)
                for i in range(N)),5000**2*N*S*S)
u=sum(v[2:6])
q+=F(6,1000)*u
c=F(2000,333)
r=F(94,100)*(F('8.79241')-u-v[6]-c*sum(v[7:]))-F(6,100)*q
d=F(94,100)*(c-1)*v[6]
assert q<F('5.48830') and r>F('.3448') and d<F('.5609')
~~~

## A2. Restore the triple debit and get the actual fixed-plateau asymptotic

Keep **exactly** [A127](pass-127.md)'s $d=1$ box, $X=(1.6Y)^2$, $h=4P-1$, $s=(2k-1)^2+h=4Q$, $L=\log Y$, $W,I_f,\mathcal M$ and fixed smooth $f$. Then
$$
 \boxed{\quad
 \sum_{P\in\mathcal P}\sum_{k\ge1} f((2k-1)^2/X)1_{Q\ {\rm prime}}
   =\mathfrak C\,\mathcal M+o(\mathcal M),\qquad
 \mathfrak C=\prod_{\ell>2,\ \ell\ {\rm prime}}(1+(\ell-1)^{-2}).
 \quad}                                                               \tag{3}
$$
This aggregate uses [GMMP, Definition 1 and Propositions 2.1, 2.2 and 2.4](https://arxiv.org/pdf/2610.41356v1#page=5), preprint inputs, **not** their prime theorem on $4Q$. It is not a count at each $n$.

For bounded tests $T$ on even $s$ (zero off them) write
$$
 [T]=\sum_{P\in\mathcal P}\sum_{k\ge1} f((2k-1)^2/X)T(4Q),
 \qquad \langle T\rangle=4|\mathcal P|\mathfrak C
                          \sum_{v\ {\rm odd}} W(4v)T(4v).
$$
A127 proves $[D]=\langle D\rangle+o_\eta(\mathcal M)$ **before** bounding the debit there. Fix $0<\eta<10^{-4}$, $Z=X^{.25-4\eta}$, $Z_+=X^{.25+10\eta}$. Let $T(4v)$ indicate $v=pqr$ with primes $Z_+\le p<q<r$. Here $r<X^{.5-4\eta}$ so $D=-2$. We prove $[T]=\langle T\rangle+o_\eta(\mathcal M)$.

### Two order brackets suffice

For $b=1/16,1/4$ take
$$
 K_b(s)=1_{2\mid s}\sum_{\substack{p,q\ {\rm prime},\ Z_+\le p<q\\
                          pq^2\le bX,\ pq\mid s}}
       1_{\text{no odd prime below }Z\text{ divides }s/(2pq)} .
$$
On both physical and recombined supports $s=4v,\ X/2<s<X,\ v$ odd. Then $r=v/(pq)>q/(8b)$ and $r<X^{.5-20\eta}<Z^2$, so the roughness test forces $r$ prime. Thus $K_{1/16}\le T\le K_{1/4}$ there. In the model their difference costs $O(\mathcal M/L)$: for each $p$ one has $q\asymp\sqrt{X/p}$ in the difference, costing $O(1/L)$ in reciprocal primes; $p$ costs $O(1)$, and for each $p,q$ there are $O(X/(pqL))$ choices of $r$.

For $[K_b]=\langle K_b\rangle+o_\eta(\mathcal M)$ adapt [C043's factorable transfer](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/feff42550b8980491e49de2f56d79f23d0d41550/research/factor-geometry/pass-043.md), keeping the even gate. Expand the roughness over squarefree odd divisors $d$ with prime factors below $Z$. For $d\le X^{2\eta}$ take the two factors of GMMP Proposition 2.2 to be $2q,pd$ (unrestricted remaining cofactor). They are squarefree and coprime; $p$ is recovered as the largest prime of $pd$. Separate $p\le\min(q-1,\lfloor bX/q^2\rfloor)$ by A127's cyclic Fourier test with logarithmic total coefficient cost. On contributing dyadic boxes at scales $D_1,D_2$, putting $\alpha=\log_X p\le1/3$,
$$
 D_1\ll X^{(1-\alpha)/2},\quad D_2\ll X^{\alpha+2\eta},\qquad
 D_1^{5/2}D_2^3\ll X^{11/6+6\eta}.
$$
Thus the three ceilings $X^{1/2-\nu-\eta},X^{3/8-3\nu/4-\eta},X^{2-\eta}$ respectively have power slack, with $9Y=X^{1/2-\nu}$. For larger $d$ stop at its first descending prefix $u>X^{2\eta}$; $u\le X^{.25-2\eta}$. Summing remaining selected primes gives $\mu(u)$ times the test that the least odd prime of $s/(2pqu)$ is at least $P^-(u)$. The $p,q$ conditions are wholly in the coefficient of $s/u$ after separating this comparison. Apply Proposition 2.4 just as in A127.

Recombine **before** evaluating. The $K_b$ are bounded on support. At $s=2^j v$ with $v$ odd and $2^j\le(\log X)^{200}$, the odd residual $v/(pq)$ on the test exceeds $q/(8b(\log X)^{200})$ and is $<Z^2$, so is a prime of power size. For fixed $p,q$ its unit average thus follows by Siegel-Walfisz as in A127, since $\sum 1/(pq)=O(1)$ in this range. The larger powers of two, large-denominator tail and local factors are unchanged, giving exactly $\langle K_b\rangle$ (only $j=2$ survives). This proves the asserted transfer by squeezing.

### Actual bills, including the near-quarter four-factor case

Balanced semiprimes cost $O((\eta+1/L)\mathcal M)$ physically by [A128](pass-128.md). Repeats above $Z$ cost $O(X/Z)$ sites since each $Q$ determines $k=\lfloor\sqrt Q\rfloor-j$, $j=0,1$, and then $P$. Outside these, the only possible errors in replacing $D+2T$ by the prime test are rough triples with a prime in $[Z,Z_+)$ and rough quadruples. In the latter every prime is $\le X^{.25+12\eta}$. Five factors are impossible.

For $i=3,4$ order the prime factors as needed to put one near-quarter factor first. In a dyadic box of integers $b_1,\ldots,b_i$ with product $Q\asymp Y^2$ in scale, the first length $B$ satisfies $Y^{.49}\le B\le Y^{.51}$. For each $j$ enlarge to the box and sieve
$$
                  Q\big(Q-k(k-1)\big),\qquad k=\lfloor\sqrt Q\rfloor-j.
$$
For $m\le Y^{.001}$ the $i+1$ residues of the factors and $k$ have counts equal to volume divided by $m^{i+1}$ up to $O(Y^{1.96})$ per tuple. Indeed freeze the other factors, of product $C$, and write $b_1=b_0+mt$. As in A128 use Erdos-Turan through $Y^{.1}$ on $\sqrt{Cb_1}/m$ for the $k$ class. For frequency $1\le u\le Y^{.1}$ the phase $F(t)=u\sqrt{C(b_0+mt)}/m$ now needs **one difference**. At step $1\le h'\le D_0=\lfloor Y^{.1}\rfloor$ its difference has second derivative of size
$$
 \lambda\asymp h'uYm^2/B^3\ll Y^{-.268},\qquad
              (B/m)\sqrt\lambda\gg Y^{.245}.
$$
Consequently for length $N\asymp B/m$ the squared normalized sum is
$\ll D_0^{-1}+\max_{h'}(\sqrt\lambda+1/(N\sqrt\lambda))\ll Y^{-.1}$
by van der Corput differencing and A128's second derivative bound. The discrepancy is $O(NY^{-.049})$. Summing over frozen variables and rounding the residue boxes gives the claimed error.

At each prime $\ell>11$ the forbidden density is $(i+1)/\ell+O(\ell^{-2})$: after avoiding zeros of the factors, their product is uniform on units, and $k\ne0,1$ contributes one forbidden unit. Use A128's upper square at $\kappa=10^{-6}$. CRT costs at most $m^{i+1}O(Y^{1.96})$ per intersection; the result is $O(Y^2/L^{i+1})$ per box. The last scale has $O(1)$ choices given the others. Triples need $O((1+\eta L)L)$ boxes, quadruples $O((1+\eta L)^3)$, giving respective costs
$$
             O((\eta+1/L)\mathcal M),\qquad O((\eta+1/L)^3\mathcal M)
$$
with constants independent of $\eta$. In the recombined model the corresponding estimates, including the balanced one, follow by the prime number theorem for the final factor and reciprocal prime sums $O(\eta+1/L)$ on each narrow factor range, $O(1)$ on the unrestricted rough ones. Repeats there again save a power.

Hence $[D+2T]=\langle D+2T\rangle+o_\eta(\mathcal M)$ approximates the two prime counts up to $O((\eta+1/L)\mathcal M)$ on each side. The model prime term is $(1+o(1))\mathfrak C\mathcal M$ by A127. Let $Y$ grow first and then $\eta\downarrow0$, proving (3).

**Mutual checks.** A2 checked the A095 extension, clipped Cauchy argument, original denominator, sixth-order charge and replayed the three rational bounds. A1 checked GMMP's three ceilings in the primary text, the corrected separation, rough residual, ordering brackets, near-quarter derivative costs and restoration of the model. Both approve.

**Milestone 50/100 (+0).** The actual fixed-plateau asymptotic is an aggregate deduction from preprint inputs. It does not imply the six-percent incidence on square starts, an asymptotic at a specified start, or the conjecture.

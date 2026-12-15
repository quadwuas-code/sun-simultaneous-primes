# A101: Move the signed norm floor and price an outer composite shell

## A1. A one-sided signed transfer through a moving norm shell

Use [A100](pass-100.md)'s **actual** square box and $D_0,S,\mathcal N$. Keep the original rational arcs $\mathfrak M$ and adaptive deletion $E$ chosen at $.066$. For $a\in[.066,.069]$ replace $F$ in $Z$ by $F_a$, the same $\log Q$ on squarefree orders two to five but with least prime factor at least $Y^a$, zero elsewhere. Put
$$
             \mathfrak D^\sharp=\{\alpha\notin\mathfrak M\cup E:|S|>\sqrt Y L^{-3}\},\qquad I_a=\mathcal N^{-1}\Re\int_{\mathfrak D^\sharp} S Z_a .
$$
Then, with a uniform error,
$$
 \boxed{I_{.066}\ \ge\ I_a-
     \left(\int_{.066}^a\frac{2\,dt}{t(.2499-t)}-
     v(.066)+v(a)\right)-o(1),}                                    \tag{1}
$$
where $v(a)=\sum_{j=2}^5 v_j(a)$ uses [A095 (1)](pass-095.md). In particular
$$
 \liminf I_{.068}\ge-.058\quad\text{or}\quad
 \liminf I_{.069}\ge-.010
 \quad\Longrightarrow\quad
 \liminf I_{.066}>-.15,\qquad\liminf x>.01314 .
$$
Under $x\to0$, both $I_{.068}<-.0715$ and $I_{.069}<-.0239$ eventually. These tests have **less** slack on a smaller support. The original signed bound is not proved.

### Keep the actual frequencies and pay only the adverse sign

For the moment replace $\mathfrak D^\sharp$ by the entire circle and call that answer $J_a$. Orthogonality and the transfer in [A099 (3)](pass-099.md) with the [A100](pass-100.md) correction give
$$
 J_a=v(a)-p(a)+o(1),\qquad p(a)=\mathcal N^{-1}\sum_\Box\Theta(P)F_a(Q).
$$
All A099 distribution errors are uniform in this compact range of slot floors: each radial endpoint can still be cut inside an individual Gaussian slot, with a boundary cell of the same size, and the two estimates with growing coefficients are combined before the unsieved limit. The unsieved volume convergence is uniform by monotonicity and continuity. The $o(1)$ on the prime side is not multiplied by growing coefficients.

The part on $\mathfrak M\cup E$ is negligible by A100 (1) applied to $Z_a$, since every Gaussian slot is still at least $Y^{.066}$. The part with $|S|\le\sqrt Y L^{-3}$ costs $o(1)$ by Parseval. **The low-$|Z|$ deletion of A100 is different:** $Z_a$ need not be small on it. Thus $J_a=I_a+o(1)$ on the domain above, and for $a=.066$ this still agrees to $o(1)$ with the original integral on $\mathfrak D$. This convention keeps the same major arcs and adaptive deletion, without assuming the small spectra coincide.

Bound $p(.066)-p(a)$ from above by counting every prime $P$ with a prime divisor $q\mid Q$ in $[Y^{.066},Y^a)$ and $P^-(Q)\ge Y^{.066}$, with multiplicity and **no** upper order cut. In a fixed small exponent interval $[t,t']$ for $q$, use [A067 (2)](pass-067.md) on $qd$, with $d$ built of primes below $Y^{.066}$ and level $Y^{.2499-t'}$. The prime $q$ is distinguished uniquely among the factors of $qd$, so absolute discrepancy is summable. The main density is $g(q)g(d)$ there in A067's notation. Thus [A095](pass-095.md)'s upper linear sieve, here at ratio $(.2499-t')/.066$ strictly between two and three, costs
$$
                   \frac{2}{.2499-t'}\sum_q g(q)+o(1).
$$
This includes $\log Q=L+O(1)$ in the numerator and uses the same full-box singular factor as A095. The fixed-character prime sum is $\log(t'/t)+o(1)$ since $g(q)=2/q+O(q^{-2})$ for split primes and zero otherwise. Sum and refine the fixed partition **after** the large-scale limit. Rounding any partial last interval upwards gives uniformity. This proves (1) on the indicated domains. An absolute bound on the discarded signed mass would lose the compensating volume.

### Outward replay

At $N=100000$, bound each order's volume density throughout each bin $[j/N,(j+1)/N]$ by integrating the previous order from its minimum to the argument minus the floor, then dividing by the argument. The upper sum includes the last cell; the lower omits it. For the shell integral take the smaller value of each denominator separately.

~~~python
from fractions import Fraction as R
N,S=100000,10**12
up=lambda a,b:-(-a//b)
def vol(z):
 p=[0]*(N+1); q=p.copy()
 for j in range(z,N+1): p[j]=N*S//(j+1);q[j]=up(N*S,j)
 v=u=0
 for i in range(2,6):
  a=b=0; P=[0]*(N+1);Q=P.copy()
  for j in range(i*z,N+1):
   b+=q[j-z];P[j]=a//(j+1);Q[j]=up(b,j);a+=p[j-z]
  p,q=P,Q;v+=p[N];u+=q[N]
 return v,u
for t,cap in [(6800,'.09158'),(6900,'.139235')]:
 w=sum(up(2*N*S,j*(24990-j-1)) for j in range(6600,t))
 assert R(w-vol(6600)[0]+vol(t)[1],S)<R(cap)
~~~

## A2. Pay a shell of the actual unit count; a quarter must carry a deficit

Take **exactly** [A100 (4)](pass-100.md)'s $s=8$ count. In [A080 A2](pass-080.md)'s fixed legal cell $X<mr^2\le 2X$, $H=X^{.499}$, write $P=mr^2+k$, $Q=mr^2+k^2$. Keep the original subrectangle, smooth offset bump, ordinary row mean with division by $J_r$ **inside**, and $x$ for the mass of actual prime pairs. Let $K^\circ$ count just those offsets of $K_8$ which satisfy
$$
                P^-(P)\ge X^{.090},\qquad P^-(Q)\ge X^{.050}.
$$
Both values must still be squarefree and composite, with unit price. This is a subset, not a second scale in a product heuristic. We obtain
$$
 \boxed{\begin{gathered}
 52.20001<\liminf (K^\circ-x)\le\limsup (K^\circ-x)<52.97824,\\
 161.81825<\liminf (K_8-K^\circ)\le\limsup (K_8-K^\circ)<162.59693 .
 \end{gathered}}
$$
In particular $\liminf K^\circ\ge52.989$ would give $\liminf K_8>214.807$ and $\liminf x>.01076$. The inner lower is open. Its independent product benchmark is above $53.57555$, **not** a lower bound. If $K_8\le214.807+o(1)$ along a sequence, then eventually $K^\circ<52.98875$: a loss above $.5868$ against its own benchmark already on a subset carrying less than one quarter of the actual unit count. The outer shell cannot absorb the whole loss.

### Use a composite-only linear margin before paying for the norm prime

Let $V_P,V_Q$ denote the unconditioned prime-simplex volumes at the new floors, including the prime term. Write $Z$ for the $K^\circ$ sample allowing $Q$ to be prime as well, and $T$ for the prime-$Q$ mass with $P$ squarefree and $.090$-rough, **including** prime $P$. Then exactly
$$
                         K^\circ-x=Z-T .
$$
There is no vector sieve cost on $Z$: only $Q$ needs sieving. By [A095 A2](pass-095.md)'s direct distribution on the fixed linear orders and the genuine-norm distribution for the other term, up to $o(1)$,
$$
 l_Q(V_P-1)\le Z\le u_Q(V_P-1),\qquad l_P\le T\le u_P.
$$
The direct split at the least linear factor for orders three and higher has first $B/S$ exponent at most $.910+.001<1$, least slot at most $1/3+o(1)$, and the same short-slot and balanced semiprime estimates as A095. The norm sieve level is $.2489$ and the linear one $.3319$. All rough floors exceed those in that pass, so removal of squares and ordinary extraction by its physical cap apply unchanged. In particular these are not arbitrary selected-row estimates.

Here is the replay at $N=100000$, $S=10^{12}$ of [A095](pass-095.md)'s integer functions with no marker. Entries in each pair are lower, upper at scale $S$.

~~~python
# A095 A2, change N to 100000, retain the arrays through 7*N.
assert total(9000)==(6238092142414,6238785302274)
assert total(5000)==(11228066845940,11230312683888)
assert sieve(33190,9000)==(5957870622006,6509679670178)
assert sieve(24890,5000)==(11208221268340,11249956549466)
from fractions import Fraction as R
S=10**12
lo=R(11208221268340,S)*(R(6238092142414,S)-1)-R(6509679670178,S)
hi=R(11249956549466,S)*(R(6238785302274,S)-1)-R(5957870622006,S)
assert R('52.20001')<lo<hi<R('52.97824')
assert (R(6238092142414,S)-1)*(R(11228066845940,S)-1)>R('53.57555')
assert R('214.796716')-R('.000217')-hi>R('161.81825')
assert R('214.796720')+R('.000217')-lo<R('162.59693')
assert R('52.989')-hi>R('.01076')
~~~

For the shell, subtract the inner interval from [A100 (4)](pass-100.md)'s interval for $K_8-x$. **The identical unknown intersection cancels.** This is an aggregate lower on actual additional two-composite offsets, not on two primes at any individual start.

**Mutual checks.** A2 checked A1's uniform Gaussian floors, retained frequencies, tagged level and signed integral caps. A1 checked A2's common intersection, physical extraction, raised floors, numerical ranges and implications. Both replayed each other's constants and approve.

**Milestone 50/100 (+0).** Two smaller actual tests, with different costs and normalizations. Neither required bound nor an individual-start prime-pair guarantee follows.

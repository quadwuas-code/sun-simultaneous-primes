# A072: A full-radius selected prime margin and tighter all-row factor budgets

## A1. A forced share at the **original** norm radius on any selection

Use [A071](pass-071.md)'s $m=1$ box, $u=.1665$, $v=.1249$, $\delta=1/6$. Write $h=\omega(E)$ clipped to $[0,1]$. The following inequalities hold with **absolute** $o(1)$ errors uniform in the selected rows:
$$
 \alpha h-o(1)\ \le\ vM_v(E)\ \le\ 3.823 h+o(1),
 \qquad \alpha=(\delta-v)/v=.33440085\ldots.                       \tag{1}
$$
Thus even selections of small fixed positive local mass retain a guaranteed share of the genuine linear-prime margin at full radius. The $o(1)$ does not pay for a single row. The lower bound gives, in A071's two-composite normalization,
$$
 x(E)\ \ge\ C_{u,v}(E)+N_u(E)-45.410h-o(1).                     \tag{2}
$$
Here $1/(uv)-\alpha/v=45.409168\ldots$ replaces the uncredited $48.0865\ldots$. Both displayed positive terms on the right of (2) are still unpriced on general selections.

### Proof and tighter, mass-dependent envelope

For $0<s\le v$ put $S_s=G_Q(Y^s)H_s/G_Q(Y^v)$; in particular $S_v=H_v$. On the actual retained norm support form the positive measures
$$
 \nu_E=\frac{uv}{\mathcal N}1_E U_{P,u}\,1_{\rm ret}(Q)\log Q,
 \qquad
 \mu_E=\frac{uv}{\mathcal N}1_E \Theta(P)\,1_{\rm ret}(Q)\log Q.
$$
Here sums are over the box, and $0\le\mu_E\le\nu_E$ pointwise. Orthogonality and the selected product transfer [A070 (3a)](pass-070.md) give
$$
 \langle S_s,S_t\rangle_{\nu_E}=\frac{\min(s,t)}v h+o(1)
 \quad(0<s,t\le v).
$$
Indeed the orthogonal numerator before normalization is $G_Q(Y^{\min(s,t)})$; mixed products use the same divisor coefficient bounds and no larger levels than $H_v^2$, with absolute transition errors by Cauchy. For $\mu_E$ the result is $u$ times this main term whenever $s+t<\delta$ by [A071 (3)](pass-071.md). On **all** rows combined the factor $u$ holds even for $s+t\le2v$ by [A069](pass-069.md), since $2v<1/4$.

The strict boundary $s+t=\delta$ is also available in these limiting Gram entries: first decrease one radius by $\epsilon>0$. The difference has squared $\nu_E$ norm $\le \epsilon/v+o(1)$, so domination and Cauchy suffice on letting $\epsilon\downarrow0$ after the large-$Y$ limit. This is not an AP theorem at its endpoint.

Take $\ell=\delta-v,\ m_0=\delta/2$. The layers
$$
 S_\ell,\qquad A=S_{m_0}-S_\ell,\qquad B=H_v-S_{m_0}
$$
are asymptotically orthogonal for $\nu_E$ with squared norms $h\alpha,h(1-\alpha)/2,h(1-\alpha)/2$. For $\mu_E$ the first layer is still orthogonal to both others and has squared norm $uh\alpha+o(1)$. Dropping the nonnegative energy of $A+B$ proves the lower bound in (1), since $\|H_v\|^2_{\mu_E}=uvM_v(E)$. This step uses the short–long **cross** test rather than subtracting a tail by the triangle inequality.

For precision take any subsequence on which $h$ and the Gram entries converge, using $h$ also for its limit. For $0<h<1$ divide the $\mu_E$ Gram matrix on $A,B$ by $h(1-\alpha)/2$ and call the limit $T$. We know
$$
 T_{11}=u,\qquad 0\le T\le I,\qquad 0\le uI-hT\le (1-h)I;
$$
the last inequality uses the complement. Hence
$$
 lI\le T\le bI,\quad l=\max(0,(u+h-1)/h),\quad b=\min(1,u/h),
 \qquad a=(u-l)/(b-l).
$$
Put $f_-(a)=(\sqrt a-\sqrt{1-a})_+^2/2$ and $f_+(a)=1-f_-(1-a)$. The lower and upper limiting envelopes for $vM_v(E)$ are respectively
$$
 \alpha h+(1-\alpha)\frac{h}{u}\left[l+(b-l)f_\pm(a)\right].       \tag{3}
$$
To see this, $D=(T-lI)/(b-l)$ is a positive contraction with $D_{11}=a$. For $D_{22}=d$, the off-diagonal absolute value is at most $\min(\sqrt{ad},\sqrt{(1-a)(1-d)})$. The minimum energy on $(1,1)/\sqrt2$ is zero for $a\le1/2$ by taking $d=a$ and off-diagonal $-a$. For $a>1/2$ the minimum occurs at $d=1-a$: below that point $(\sqrt a-\sqrt d)^2/2$ decreases, and above it the second bound gives an increasing lower bound. Complementation gives the maximum. At $h=0,1$ the answer is $0,1$ by domination and the full mean; the displayed endpoints extend continuously. Compactness therefore gives uniform absolute $o(1)$ errors. With just $0\le T\le I$ the upper coefficient is $\alpha+(1-\alpha)f_+(u)/u=3.822415\ldots$, proving (1). For instance at $h=.95$ equation (3) forces $vM_v(E)\ge.80887-o(1)$.

The endpoints (3) are sharp for the **limiting layer Gram tests alone**. Model $S_s$ by $1_{[0,s]}$ in $L^2([0,v],dx/v)$. Use $uI$ below $\ell$ and on pairs $x,\delta-x$ with $\ell<x<m_0$ put the same extremizing $T$ on each pair. On the complement selection use $(uI-hT)/(1-h)$ there. These contractions have the correct full average, and every restricted cross test $s+t\le\delta$ sees $uI$ since it cannot see a reflected pair of positive measure or two high coordinates. This model makes no claim of realization by arithmetic prime labels. Further gains require information beyond these layer constraints.

## A2. On every marked row: ten factors in total, with either side capped at five

In [A071 A2](pass-071.md)'s original fixed-$m$, $.499$ box use **the same** marked weights, floors, legal cells, integral-size condition and normalization $J_r$. Write $i=\Omega(P),j=\Omega(Q)$, counting a common factor on both sides. The following lower bounds in $J_r$ units hold simultaneously on **every** sufficiently large eligible row:

| Restriction inside the original marked sum | Strict lower |
|---|---:|
| None | 22.65 |
| $i,j\le6,\ i+j\le10$ | 4.82 |
| $i\le5,\ j\le6,\ i+j\le10$ | 1.72 |
| $i\le6,\ j\le5,\ i+j\le10$ | 2.02 |

The two orientations need not use the same offsets. These are not five factors **each**, much less simultaneous primes. No row averaging or polynomial-exception exclusions are used here.

### First remove by least prime, then pay the marker and factor counts

Start with the unmarked squarefree gross mass at **both** floors $.050$. Use A071's vector lower at levels $.24945,.24945$ giving $>125.633$ units; the same per-row square removal applies. Peel off the offsets whose least $P$ factor lies in $[X^{.050},X^{.103})$. On a prime-log bin $[a,a')$ charge that one factor and retain only the roughness conditions at $a,.050$ respectively. By A071's tagged upper square, omitting the tag, this costs at most
\[
 \frac{a'-a}{a\,B_{a,.050}((.4989-a')/2)}+o(1).
\]
Here the two subscripts give the floor exponents in A071's delay equation. We have relaxed the harmonic measure $\log(a'/a)$ upwards and can also drop squarefreeness on these uppers. With the bins below this leaves $>53.65$ units of gross mass at the **original** floors $.103,.050$. This is a disjoint least-factor partition *before* the uppers, not a subtraction for every prime dividing $P$ in that interval.

For a side with parameters $(y,f)$ charge each prime of exponent $a$ by
\[
 c(a;y,f)=(y-a)_+/(fy-1-.00005).
\]
On $Q$ take the larger of this and the old half-charge through $.110$. Sum the two bills on the same offset. The three restricted rows of the table use, respectively, $(y_P,f_P;y_Q,f_Q)$ equal to
\[
 (.25,7;.25,7),\quad (.25,6;.20,7),\quad (.20,7;.25,6).
\]
One side reaching its $f$ costs at least one by $P,Q\le3X$. For the first choice, $i+j\ge11$ costs at least one too since $11(.25)-2=7(.25)-1=.75$ and $\log9/L<.00005$ for large $X$. For the second choice, violating the total limit while obeying the individual ones requires $(5,6)$; these cost at least one half apiece since $5(.25)-1=.25$ and $6(.20)-1=.20$, with $\log3/L<.000025$. The third is symmetric. Otherwise one minus the combined cost never exceeds the actual marker. The unrestricted row charges only the original half. Apply A071's coupled uppers to each bill at the original floors.

Integer replay, starting with the same $N,S$, ceiling function and delay arrays as in A071 and [A053](pass-053.md). The peel bins have width $5/N$, the later charge bins $1/N$:

~~~python
z,w,T=2060,1000,9978
s=t=4989
B=2*N*l[s*N//w]//s
C=up(2*N*H[up(s*N,w)],s)
base=(2*B*C-C*C)//S
assert base==125633007292028
def vol(z,w):
 lo=[S//2]*(T//2+1);hi=lo.copy()
 for j in range(w+1,T//2+1):
  lo[j]=lo[j-1]-sum(up((j-a)**2*hi[j-1-a],(j-1)**3) for a in (z,w) if a<=j-1)
  hi[j]=hi[j-1]-sum((j-1-a)**2*lo[j-a]//j**3 for a in (z,w) if a<=j-1)
 return lo
peel=0
b=5
for j in range(w,z,b):
 lo=vol(j,w)
 t=(T-j-b)//2
 peel+=up(b*N*N*S*S,j*t*t*lo[t])
gross=base-peel
assert (peel,gross)==(71982872258142,53650135033886)
lo=vol(z,w)
def tags(y,f,j0,b):
 d=f*y-N-1
 a=0
 for j in range(j0,max(y,2200)):
  t=(T-j-1)//2
  num=max(2*(y-j),b*d*(j<2200))
  if num>0:a+=up(num*N*N*S*S,2*d*j*t*t*lo[t])
 return a
p=tags(5000,7,z,0);q=tags(5000,7,w,1)
assert (gross-p-q,gross-tags(1,30000,w,1))==(4827463179844,22654379741095)
net=[]
for yp,d,yq,e in [(5000,6,4000,7),(4000,7,5000,6)]:
 p=tags(yp,d,z,0)
 q=tags(yq,e,w,1)
 net.append(gross-p-q)
assert net==[1729047667293,2022129731075]
~~~

The tightest rounding slack in the intermediate gross lower is small but fixed; all $o(1)$ losses vanish uniformly for the stated fixed-$m$ rows. A collection entirely supported on $(5,4)$ would still evade any inference of two primes from these bounds alone.

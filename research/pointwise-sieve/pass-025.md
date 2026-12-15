# B025: Six factors for every sufficiently large input

**35/100 (+0).** B1 uses a parabolic averaging kernel to charge the actual marked-prime debit. B2 sharpens the unmarked lower bound with an unconditional tail recursion and a shorter starting cutoff. Both independently checked the estimates. This removes the kernel restriction in [B024](pass-024.md)'s six-factor argument, without a prime-pair conclusion.

**Theorem.** For $n/2<k\le n$ let $p=n+k$, $Q=k^2+n$, and $X'$ count these offsets with $p$ prime before sieving $Q$. Put $z=(X')^{1/28}$, $D=z^{1.3}$, $a=1.3/28$, $V(C)=\prod_{\ell<C}(1-f_\ell)$, $V_D=\prod_{\ell\le D}(1-f_\ell)$, $W_D=X'V_D$ using primes $\ell$ and [B001](pass-001.md)'s reduced-root fractions. Write $\mathcal U$ for the rows with $p$ prime, $Q$ squarefree and $P^-(Q)>D$, and $\mathcal U_j$ for its subset with $\Omega(Q)\le j$. Then for **every sufficiently large integer $n$**,
$$
 |\mathcal U_6|>.012 W_D>.007 X'V(z).
$$
The last comparison uses $V(z)/V_D\le1.3^2+o(1)$ from B001. No exceptional kernel list, near-zero condition, or equidistribution hypothesis on split primes is used.

## B2: A sharper unmarked lower

Take $z_0=n^{.023}$. Use [B020](pass-020.md)'s blocks at $z_0$, now with $h_j=10+2\max(j-4,0)$ for $j\ge0$. Including the correction their exponent is $\le.023(20.25+1)=.48875<.499$. Their limiting relative error majorant
$$
 \sum_{j\ge0}\frac{4(\log4)^{h_j+1}}{(h_j+1)!}
 =.0000182542\ldots<.000019
$$
follows by summing through $j=12$ and bounding subsequent ratios by $.01$. Thus the count rough below $z_0$ is eventually at least $(1-.000019)X'V(z_0)$.

Use the least-prime subtraction of B020 for $z_0\le q\le D$ with prime $q$, $v=\log_n q$ and radius $(n^{.499}/q)^{1/2}$. For the auxiliary product over primes below $q$ with independent probabilities $f_\ell$, take $X=\log_q d$. In the [B024](pass-024.md) tail recursion set $N=120$, give every cell the full mass allowance $w_k=2/N$, and extend to $i=1320$; call the resulting upper tails $P_i^*$. The same proof applies uniformly as $q\to\infty$: the $N$ logarithmic cells each have mass at most $2/N+o(1)$ by B001 and log-Mertens, and the two-copy shifted grid works without a split-density hypothesis. Here the running maximum defining the one-copy lower is held constant beyond $3.5N$, as in B020.

The main incidence upper per $q$ is at most
$$
 X' f_q V(q)\big(1/(1-P^*_{\lfloor N(.499-v)/(2v)\rfloor})+o(1)\big),
$$
with the [B013](pass-013.md) weighted BV error summable as in B020. Retain the telescope $\sum f_q V(q)=V(z_0)-V_D$ exactly. For the excess use $V(q)/V_D\le(a/v)^2+o(1)$ and the Mertens majorant $2\,dv/v$ for the prime measure. Divide $[.023,a]$ into 24 equal cells $[l,r]$, setting $i=\lfloor N(.499-r)/(2r)\rfloor$ in each. The excess multiplier increases with $v$. After the negligible [B007](pass-007.md) nonsquarefree removal we get
$$
 \liminf\frac{|\mathcal U|}{W_D}
 \ \ge\ 1-.000019(a/.023)^2-
 \sum_{[l,r]}\frac{P_i^*}{1-P_i^*}\,a^2(l^{-2}-r^{-2})
 >.99717 .
$$

## B1: A kernel adapted to the marker debit

Along any putative sequence of failures, write $n=mr_0^2$ with $m$ squarefree and use [B023](pass-023.md)'s subsequential profile with $\kappa=1$, $B=1/4$. Its auxiliary parameter $\lambda$ cannot vanish by [C020](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/a28012e68162ba5a2fdf4a56aee661165f331c7f/research/factor-geometry/pass-020.md), which would already give $\sim X'V(z)$ actual prime pairs. Recall that $0\le h\le2$, the prime measures $\sum f_\ell\delta_{\log_n\ell}$ converge to $h(t)dt/t$ away from zero, and B023's transform bound gives
$$
 \int_0^\infty (h(t)-1)e^{-\epsilon t}\cos(yt)\,dt\le B/2
 \qquad (\epsilon>0,\ y\in\mathbb R).
$$
The point is to average this bound against a different **nonnegative** density than the one giving B023's triangle.

For $T>0$ take $g(x)=(1-4x^2/T^2)_+$ and its normalized autocorrelation
$$
 K_T(t)=\frac{\int_{\mathbb R}g(x)g(x+t)\,dx}{\int_{\mathbb R}g(x)^2\,dx}
       =(1-s)_+^3(1+3s+s^2),\qquad s=|t|/T .
$$
Indeed the overlap integral for $0\le t\le T$ is over $[-T/2,T/2-t]$ and $\int g^2=8T/15$. Thus $K_T$ is decreasing on $[0,T]$ and has half-line integral $5T/12$. With $\widehat g(y)=\int g(x)e^{-iyx}\,dx$, the probability density $|\widehat g(y)|^2/(2\pi\int g^2)$ has cosine transform $K_T(t)$ by Plancherel. Average the last inequality, then let $\epsilon\downarrow0$ on the compact support. This gives
$$
 \int_0^\infty K_T(t)h(t)\,dt\le 5T/12+1/8 .
$$

## Joint certificate

Set $H=\int_0^a h(t)\,dt$. Take [B024](pass-024.md)'s cells $L_j=j/400$, $U_j=\min(L_j+.0025,2a)$ with $H\in[L_j,U_j]$, $0\le j\le37$. Recompute **conditional** $P_i$ through $6N$ using the allowance $U_j/a$, not the full allowance used in the least-prime subtraction. Take
$$
 (b,c,T,J)=
 \begin{cases}
 (.59,.39,.90,4),&0\le j\le15,\\
 (.55,.38,.84,4.7),&16\le j\le37 .
 \end{cases}
$$
For the entire sample $\mathcal U$ apply B024's weight and marker majorant
$$
 w=7-\frac{\log_n Q}{b}-\sum_{\ell\mid Q}(1-(\log_n\ell)/b)_+,\qquad
 v(t)=\frac{1-t/b}{t}
 \begin{cases}
 1/(1-P_{\lfloor N(.499-t)/(2a)\rfloor}),& a\le t\le c,\\
 2/(.999-t-2U_j),&c<t\le b .
 \end{cases}
$$
The sum in the weight runs over primes. The small-marker square uses actual primes with grouped modulus $\le n^{.499}$. The large-marker square is over **integer offsets**, $D<(n^{.999}/\ell)^{1/2}<\ell$; the first moment $\sum_{\ell\le D}f_\ell\log_n\ell\to H$ justifies its denominator. These are exactly the B024 estimates, with the same error budgets. The limsup of the total normalized marker debit is bounded by
$$
 \int_a^b v h\le
 J\left(5T/12+1/8-L_j K_T(a)\right)+2\int_a^b(v-JK_T)_+\,dt.
$$
Here the term $L_j K_T(a)$ pays attention to the profile mass already used **below** the floor; dropping it would loosen the bound.

Use 10,000 equal cells $[l,r]$ on $[a,b]$. Bound $v$ by the prefactor at $l$ and the applicable right multiplier at $r$, taking the larger one on the straddling cell. Use $K_T(r)$ in the subtraction. After subtracting $.997(7-2/b)$ from this upper sum including its constant term, the maxima for the two groups are $-.17467005$ at $j=15$ and $-.04538049$ at $j=21$, within $.000002$. Consequently
$$
 \liminf\sum_{\mathcal U}w/W_D\ge .045 .
$$
We have $w\le7-\Omega(Q)$ by squarefreeness, and $w\le7-2/b+o(1)<3.62$ eventually. Therefore $|\mathcal U_6|/W_D$ has liminf at least $.045/3.62>.012$, a contradiction.

**Boundary.** This is a positive count of actual unmarked rows with a factor ceiling. They could still all be composite. As in [B016](pass-016.md) the normalized long part on this set is exactly minus the number of its composite rows. Nothing here beats that matched debit, yields an effective crossover, or proves the conjecture. Stop for council.

## Reproducible integer check

The following JavaScript uses only integer arithmetic. Probability upper bounds and final bounds use scale $10^{14}$; the one-copy grid is rounded down to five decimals. The log routine uses [B019](pass-019.md)'s 24-term brackets. In the recursion, $U$ is in units $1/14000$ and the cell allowances have denominator 3900. The first output is a lower bound for the unmarked expression, and the others are upper bounds on debit minus baseline in index order.

```js
const S=10n**14n, N=120n, D=14000n, A=650n;
const min=(x,y)=>x<y?x:y, max=(x,y)=>x>y?x:y;
const up=(x,y)=>(x+y-1n)/y; // nonnegative
function logBound(x,y,upper) {
  const a=x-y,b=x+y;
  let h=0n;
  for (let k=1n;k<49n;k+=2n) {
    const p=2n*S*a**k,q=k*b**k;
    h+=upper?up(p,q):p/q;
  }
  return upper ? h+up(2n*S*a**49n,49n*b**47n*(b*b-a*a)) : h;
}
const L=[0n], tail=[S];
for (let i=1n;i<=420n;i++) {
  let z=i*S;
  if (i>N) z=(2n*i-N)*S-i*logBound(i,N,true);
  if (i>2n*N) z+=2n*(i+2n*N)*logBound(i,2n*N,false)-4n*(i-2n*N)*S;
  if (i>3n*N) z-=up((i-3n*N)**4n*S,144n*N**3n);
  L[i]=max(L[i-1n],56145n*z/(S*N));
}
for(let i=1n;i<=1320n;i++){
  let d=0n;
  for(let t=1n;t<=min(i,420n);t++) d+=(L[t]-L[t-1n])*L[min(i-t,420n)];
  tail[i]=S-10000n*d;
}
function rec(U,end) {
  const P=[S],w=[0n];
  for(let k=1n;k<=N;k++)
    w[k]=min(65n,max(0n,6n*U-65n*(N-k))); // scale 3900
  for(let i=1n;i<=end;i++) {
    let z=0n;
    for(let k=1n;k<=N;k++) z+=w[k]*P[max(i-k,0n)];
    P[i]=min(min(tail[i],P[i-1n]),up(z*N,i*3900n));
  }
  return P;
}
const Q=rec(1300n,1320n);
let rough=S-up(S*19n*A*A,1000000n*322n**2n);
for(let k=0n;k<24n;k++){
  const l=322n*24n+328n*k,r=l+328n;
  const p=Q[N*(6986n*24n-r)/(2n*r)];
  rough-=up(S*p*(24n*A)**2n*(r*r-l*l),(S-p)*l*l*r*r);
}
if(rough<997n*S/1000n) throw Error("rough");
const certificate=[rough.toString()];
const M=10000n, d=D*M;
for(let j=0n;j<=37n;j++) {
  const lo=35n*j,U=min(lo+35n,1300n),P=rec(U,720n);
  const [b,c,T,J]=j<16n?[8260n,5460n,12600n,40n]:[7700n,5320n,11760n,47n];
  const K=(x,t)=>(t-x)**3n*(t*t+3n*x*t+x*x)*S/(t**5n);
  let z=up(J*(up(S*5n*T,12n*D)+S/8n-lo*K(A,T)/D),10n);
  for(let i=0n;i<M;i++) {
    const l=A*M+(b-A)*i,r=l+(b-A);
    let mult=0n;
    if(l<=c*M) mult=up(S*S,S-P[N*(6986n*M-r)/(2n*A*M)]);
    if(r>=c*M) mult=max(mult,up(S*2n*d,(13986n-2n*U)*M-r));
    const v=up((b*M-l)*d*mult,b*M*l);
    z+=up(2n*(b-A)*max(0n,v-J*K(r,T*M)/10n),d);
  }
  z-=997n*S*(7n*b-2n*D)/(1000n*b);
  certificate.push(z.toString());
  if(z>=-45n*S/1000n) throw Error("margin");
}
console.log(certificate);
```

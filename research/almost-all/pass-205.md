# A205: A finite three-wave test and the separated translate exception

## A1. One competitive outer zero suffices, conditionally

Keep [Council 200](handoff-200.md)'s classical matching-zero hypotheses and allow **at most one** competitive outer zero, with multiplicity, in [A200 (1)](pass-200.md). The positive-measure lower of [A195 (1)](pass-195.md) still follows, with neither simplicity nor central isolation assumed. This uses a finite interval calculation below. Neither #003 nor #384 is used here. There is no assertion of existence, and even a trace obstruction would not contradict Sun's conjecture or the upstream signed superposition.

### Rescale the entire strip before enclosing phases

Only [A204](pass-204.md)'s regime remains. Set $k=65/64$. Cover $150\le T\le5000$ by $[R,kR]$, starting at $R=150$ and iterating $R\gets\lfloor kR\rfloor$. Write $\rho=T/R$. Use
$$
  y'=\rho y\in[k,1.05],\quad q'=\rho q,\quad t'=t/\rho,\quad
  r_i=\exp(-\lambda_i/(3\rho)).
$$
The **restricted** primed interval works for every $\rho\in[1,k]$ since $y=y'/\rho\in[1,1.05]$. In this interval put $x=497y'/1500-5q'/6$, $z=y'-x$, $h=.002y'-q'/6$ and $v=(0,t',R)$. These are the scaled midpoint, complementary midpoint, half-width and frequencies up to the uniform negligible error from A204. We test
$$
        F=\sum_{i,j} r_i^{3x} r_j^{3z}
          e^{i(v_i x+v_j z)} s((v_i-v_j)h),\qquad s(u)=\sin(u)/u.
$$
This time simply freezing **only the damping** across the width costs at most $6\cdot .0016/(2e\cdot .32)<.00552$ by the first derivative estimate in unscaled coordinates as in A204, using $\operatorname{avg}|u|=1/2$ on $[-1,1]$. The oscillation is not frozen.

Use boxes for $t'\in[-144,144],q'\in[3/1024,25/4096]$ and $r_i\in[0,1]$ with one $r_i=1$, covering all three choices. Discard boxes excluded by A204's spacing or by [A199 (1a)](pass-199.md). For $H=k\max |t'|$ on a box, $K(u,h)=u/(u^2+h^2)$, an upper bound on unused mass is
$$
 B=.01199-1/178-\min_{u=130,184} K(u,H)-\min_{u=130,208}K(u,kR).
$$
The omitted waves then cost at most $46.37 B$ in the product by [A203](pass-203.md), since the outer zero has been charged. If $H\le20$ and $r_1\ge.73$, then $d_c\le48-3k\log(.73)<49$ (index 0 is the match). We may instead charge $67.81(.016088-1/124-K(125,H))$ by A203's $a=76$ bound, ignoring the outer debit. Denote the better available bound by $E_*$.

### What is certified at one sample

At one of thirteen fixed rational samples $y'$ (or 23 additional ones in deep boxes) the program checks $|F|>E_*+.0077$ with an added numerical buffer. Trial evaluations using native trigonometry only propose samples. To bound each term, take the midpoint $t',q'$ and radii $d_t,d_q$. The damping ranges follow by monotonicity in each $r_i$ and the variation $\pm2.5d_q$ of each exponent. Put $d=v_i-v_j$ and let $d_d$ be $d_t$ if exactly one index is 1, zero otherwise. The angular radius is at most
$$
 \psi=d_t(x1_{i=1}+z1_{j=1})+(|d|+d_d)5d_q/6.
$$
For the sinc argument the radius is at most $d_d(h+d_q/6)+|d|d_q/6$. Charge this separately by the maximum damping times the derivative bound $\min(1/2,1/l+1/l^2)$ for $l=\max(1,(|d|-d_d)\cdot.0009)$, since $h\ge.0009$ throughout, $|s'|\le1/2$ globally and $|s'(u)|\le1/|u|+1/u^2$ away from zero.

With the midpoint sinc fixed, the radial interval is $[n,g]$ after multiplying the damping interval by its absolute value. For $\psi>1.5$ take the zero center and radius $g$. Otherwise use any $c\ge0$ along the midpoint phase, reversing for negative sinc. A valid radius is
$$
 \max_{w=n,g}\sqrt{w^2+c^2-2wc\cos\psi}
$$
by convexity; the code chooses $c$ to keep it small. Sum the nine centers, subtract the nine radii and sinc errors. An unsuccessful box is bisected, never accepted.

### Reproducible calculation

The following is standalone JavaScript. The four residue classes of band index can be checked separately. Only an exhausted traversal counts; the depth guard is a failure, not a cutoff.

```javascript
const {abs,min,max,sqrt,floor}=Math;
const k=65/64, dst=1e-6;
let nodes=0, leaves=0, tries=0, depthMax=0,skips=0;
const ys=[0,12,5,10,3,8,1,6,11,4,9,2,7].map(j=>(16640+floor(j*563/12))/16384);
const ys2=ys.concat(Array.from({length:23},(_,i)=>(16640+(i*239+83)%563)/16384));
function logR(x){
 if(!x)return 0;
 let e=0;while(x<.5){e--;x*=2}
 let u=(x-1)/(x+1),s=0;
 for(let i=35;i>0;i-=2)s=1/i+u*u*s;
 return 2*u*s+e*.6931471805599453
}
function pwr(r,l,d){
 let z=d*l/16,w=1;
 for(let i=10;i;i--)w=1+z*w/i;
 w*=w;w*=w;w*=w;w*=w;return r*w;
}
function sn(x){
 let n=floor(x*.6366197723675814+.5),a=x-n*1.5707963267948966,b=-a*a;
 let m=(n&1)?14:15,v=1;
 for(let i=m;i>1;i-=2)v=1+b*v/(i*(i-1));
 return ((n&2)?-v:v)*((n&1)?1:a)
}
function cs(x){return sn(1.5707963267948966+x)}
function run(R,win){
 let p=[-144,144,3/1024,25/4096,0,1,0,1,0,1],v=[0,0,R];
 p[4+2*win]=1;
 let l=[0,0,0],L=[0,0,0],al=[0,0,0],ar=[0,0,0],bl=[0,0,0],br=[0,0,0];
 function visit(dep){
 nodes++;depthMax=max(dep,depthMax);
 if(dep>=48)throw Error([R,win,...p].join(','));
 let a=p[0], b=p[1], t=v[1]=(a+b)/2, dt=(b-a)/2, q=(p[2]+p[3])/2,dq=(p[3]-p[2])/2;
 if(a>R-150/k+dst||a>2*(R-190/k)+dst){skips++;return}
 let H=max(-a,b)*k;
 function K(u,h){return u/(u*u+h*h)}
 let B=.01199-1/178-min(K(130,H),K(184,H))-min(K(130,R*k),K(208,R*k));
 if(B< -1e-9){skips++;return}
 let E=46.37*max(0,B)+.0077;
 if(H<=20&&p[6]>=.73)E=min(E,67.81*(.016088-1/124-K(125,H))+.0077);
 let S=[dt*(p[7]+p[7]**2),dq*(min(R,1100)*(p[9]+p[9]**2)+max(-a,b)*(p[7]+p[7]**2))];
 for(let i=4;i<10;i+=2)S.push((p[i+1]-p[i])*(.65+p[i+1]));
 function test(y,proof){
 let x=497*y/1500-5*q/6,z=y-x,h=.002*y-q/6;
 for(let i=0;i<3;i++){
  let r=p[4+2*i],s=p[5+2*i],dx=2.5*dq;
  if(proof){
   l[i]=logR(r);L[i]=logR(s);
   al[i]=pwr(r,l[i],3*x+dx-1);ar[i]=pwr(s,L[i],3*x-dx-1);
   bl[i]=pwr(r*r,l[i],3*z+dx-2);br[i]=pwr(s*s,L[i],3*z-dx-2)
  }else{
   al[i]=Math.pow(r,3*x+dx);ar[i]=Math.pow(s,3*x-dx);
   bl[i]=Math.pow(r,3*z+dx);br[i]=Math.pow(s,3*z-dx)
  }
 }
 let re=0,im=0,err=E;
 for(let i=0;i<3;i++)for(let j=0;j<3;j++){
 let d=v[i]-v[j],dd=i!=j&&(i==1||j==1)?dt:0;
 let u=d*h,w=u===0?1:(proof?sn(u):Math.sin(u))/u;
 let g=ar[i]*br[j]*abs(w),n=al[i]*bl[j]*abs(w),phi=v[i]*x+v[j]*z;
 let psi=dt*((i==1?x:0)+(j==1?z:0))+(abs(d)+dd)*5*dq/6;
 let lo=max(1,(abs(d)-dd)*.0009);
 err+=ar[i]*br[j]*min(.5,1/lo+1/(lo*lo))*(dd*(h+dq/6)+abs(d)*dq/6);
 if(psi>1.5){err+=g;continue}
 let co=proof?cs(psi):Math.cos(psi),c=min(g*co,(n+g)/(2*co));
 err+=sqrt(max(0,g*g+c*c-2*g*c*co,n*n+c*c-2*n*c*co));
 if(w<0)c=-c;
 re+=c*(proof?cs(phi):Math.cos(phi));im+=c*(proof?sn(phi):Math.sin(phi));
 }
 return re*re+im*im>(err+.0001)**2
 }
 if(dt<=4||S[0]<=3)for(let y of (dep>=27?ys2:ys)){tries++;if(test(y,false)&&test(y,true)){leaves++;return}}
 let j=2*S.indexOf(max(...S)),lo=p[j],hi=p[j+1],m=(lo+hi)/2;
 p[j+1]=m;visit(dep+1);p[j+1]=hi;p[j]=m;visit(dep+1);p[j]=lo
 }
 visit(0)
}

for(let WORKER=0;WORKER<4;WORKER++){
nodes=leaves=tries=depthMax=skips=0;
let step=0;for(let R=150;R<=5000;R=floor(R*k)){
 if(step++%4!==WORKER)continue;
 for(let w=0;w<3;w++)run(R,w);
 console.log(WORKER,R,nodes,leaves,skips,depthMax)
}
}
```

### Traversal receipt

The first sample set alone hit the depth guard on $R=2017$. After adding the deeper-box samples above, the full rerun exhausted all 243 bands, each with three choices of the leading wave. This table gives the last line per class, in the code's order.

| Class | Last R | Visited nodes | Sample-certified leaves | Excluded leaves | Max depth |
|---:|---:|---:|---:|---:|---:|
| 0 | 4837 | 18329481 | 9164235 | 597 | 33 |
| 1 | 4912 | 20904585 | 10451368 | 1016 | 40 |
| 2 | 4988 | 18904591 | 9451502 | 885 | 33 |
| 3 | 4763 | 18472136 | 9235559 | 599 | 33 |

Each class satisfies the binary-tree identity (nodes plus three times the number of bands equals twice the total leaves), also checked cumulatively. Total: 76,610,793 nodes, 38,302,664 sample-certified leaves, 3,097 exclusions. A2 replayed the corrected $R=2017$ band separately: 570,353 nodes, 285,178 sample-certified leaves, no exclusions, maximum depth 32. The traversal is an internal numerical certificate, not a formal proof-assistant replay.

### Numerical margin

Use binary64 with round-to-nearest as in this Node.js run. Box endpoints and the $y'$ grid are dyadic and exact up to the depth guard (even 47 bisections of the $q'$ interval need at most 52 significant bits). The two pruning tolerances are much larger than errors in the indicated rational expressions. Split priorities and trial failures affect no lower bound.

For clarity on the positive checks, the only nonarithmetic primitive needed besides integer rounding is square root. In the proof evaluation:

* The logarithm scales to $[1/2,1]$ and uses twice the odd series through 35 at $|u|\le1/3$, tail below $10^{-17}$. For positive box endpoints $|\log r|\le47\log 2$ and the two deviations of the power from one or two have size below $.124$. Thus in the exponential $|z|<.26$; the degree-ten Taylor remainder is below $1.3(.26)^{11}/11!$. Four squarings restore the scale.
* Trigonometry reduces by a nearest multiple of $\pi/2$ to $|a|<.786$; either neighbor at a tie works. The even and odd Taylor remainders are at most $.786^{16}/16!$ and $.786^{17}/17!$. Range reduction on these arguments below 6000 costs less than $10^{-11}$ including the rounded constants. At small nonzero sinc arguments the leading factor $a=u$ cancels on division, with no subtractive reduction.
* Conservative absolute allowances are $10^{-8}$ for either power, $10^{-9}$ for the sinc and phase functions and $10^{-10}$ for the cosine of the angular radius (argument below 1.51). Indeed the series recurrences before squaring or multiplying by the range factor have intermediate magnitudes below three, fewer than 120 operations of unit roundoff $2^{-53}$ with multiplier of modulus at most one at each recurrence. In the power calculation the error before squaring is below $10^{-12}$ including the log scaling, and the four squarings amplify by less than $16(1.3)^{15}$.
* Treat the chosen $c$ as the computed number, not an approximation to an optimum. Changing either radial endpoint by $3\cdot10^{-8}$ changes its distance to this center by at most that amount. The remaining squared-distance error from the cosine and arithmetic is below $3\cdot10^{-10}$, since $c,g\le1.001$. Thus the radius error is below $.000018$ per term even at zero radius. The nine radii and all remaining errors in centers, derivative charges and comparison together cost less than $.00025$. The trial-only functions cannot certify a leaf.

Consequently a passed comparison leaves at least $.0078-.00025-.00552>.002$ above $E_*$ in the normalized **actual** three-wave average, up to $o(1)$. Use the rotation and distant-pair order of A203: choose $J$, then $R_0$ for A200, then take $R_*$ large after choosing subinterval lengths from just the bounded leading terms. Even $.0015e^{-50.4}>e^{-57.2}$ suffices at both actual norm floors. This proves the conditional claim on a positive measure of scales.

## A2. A translate count for the full signed average, with every prime cutoff

Use external #384 including modulus one, no LPZ or local replay. Take any $X/(KM)$-separated set in $[X,2X]$. On each original packet, except for at most
$$
           \boxed{X^{.00098+o(1)}M^2/D^{6/5}\le X^{.0811}}          \tag{2}
$$
of these $x$, the exact signed [Council 200](handoff-200.md) average has modulus $\ll X^{-.00033+o(1)}/(\sigma M^2)$ simultaneously for every $t$. This is not an **every** $x$ result. It treats the stronger alias test, not an improvement of [A196](pass-196.md)'s smaller exceptional count for the centered discrepancy itself.

Split the [A203 (2)](pass-203.md) sum at $b_0=X^{.0004}M^{1/2}D^{1/10}$. For $b\ge b_0$ use [A204](pass-204.md)'s second alternative. This costs $\ll X^{-.00034+o(1)}/M^2$ unless $M Q>X^{-.00034} b_0/M$. By [A186 (2a)](pass-186.md)'s proof as in A196 there are at most $X^{.00068+o(1)}M^3/(D b_0^2)$ such points. Indeed $X^{o(1)}/D$ is negligible against that threshold since $D\ge X^{.025-o(1)}$ and $M\le X^{.055}$.

### Freeze the detector, extend the prime input by zero

Write $w=v+a/b+j/J$, $z=pw$. On the support, [A196](pass-196.md)'s freezing gives
$$
 \widetilde L_x(z)=\psi(x/(Kz))G(x/z)L^0(z)+O(X^{-.24+o(1)}),
$$
where $L^0$ uses a fixed smooth nonnegative cutoff on $[B/4,5B]$ equal to one on $[B/3,4B]$ instead of $\psi G$ in the column integral. The corresponding energy $Q^0$ is $\ll X^{o(1)}/D$ by A186's sharp triple proof. The squared sampling error summed over $b<b_0$ is $\ll b_0 X^{-.48+o(1)}$. The $1/M$ term of $G$ costs $\ll X^{o(1)}Q^0/M^2$ at every $x$ by A204's second alternative: its local mean applies with $L^0$ and the smooth $\psi(x/(Kz))$ in the common product function, retaining high Mellin support after modulation and using $Q^0$ instead of $Q$.

Choose $E$ separated points $\mathcal X$ and one cutoff $t_x$ per point. For the other frequencies put $a_h=(M-|h|)/M^2$ for $0<|h|<M$. Up to bounded exterior factors the oscillating term at $w$ is $P d$, with columns indexed by **all integers** $U/2<p\le2U$:
$$
 \begin{aligned}
 P_{x;p}&=U^{-1/2}1_{p<t_x}\psi(x/(Kpw))\sum_h a_h e(hx/(pw)),\\
 d_p&=U^{-1/2}1_{p\ \mathrm{prime}}2\log(pw)L^0(pw)e(ap/b).
 \end{aligned}
$$
Thus $\|d\|^2\ll X^{o(1)}$ pointwise. For fixed $b$ and dyad $1+|j|\asymp H$, its sum with A203's weights over $a,v,j$ is $\ll X^{o(1)}/(DH)$ by A204's shifted product count with $|L^0(z)|^2\ll E_z^0$, the analog of its column bound with constant detector.

### Near resonances: close four dilations before counting them

Open $\Gamma=PP^*$ in $h,h'$; write $f=(h x-h'x')/X$, $s=K|f|$. On $s\le cU$, for sufficiently small fixed $c$, the normalized $p$ sum is $O((1+s)^{-1})$ before the $a_h a_{h'}$ weight. Indeed the monotone derivative of the phase has size $\asymp s/U$ and is at most $1/2$; use the integer first derivative estimate and partial summation with the common shorter threshold. For $X^{.14}<s\le cU$ this portion has operator norm $O(E X^{-.14})$ by row sums.

For $s\le X^{.14}$ the signs agree and $|h|,|h'|$ are comparable. On dyads $|h|,|h'|\asymp L$, $1+s\asymp R$, dominate by the symmetric matrix with entries
$$
 \frac{O(1)}{M^2 R}\#\{h,h'\asymp L:\ h,h'>0,\ K|h x-h'x'|\le 2RX\},
$$
using a common enlarged range. Its fourth trace counts cycles on $x_1,\ldots,x_4$. Around such a cycle $\prod h_i=\prod h'_i$: multiplying the four approximate equalities gives an integer difference $O(RL^3/K)=o(1)$ since $.14+3\cdot.055<.32$. There are $X^{o(1)}L^4$ choices for all labels by the divisor bound. After $E$ choices of $x_1$, each of $x_2,x_3,x_4$ has $O(RM/L)$ choices by spacing. The trace is therefore
$$
 \ll X^{o(1)} E L^4(RM/L)^3/(M^2R)^4\ll X^{o(1)} E/M^4 .
$$
By entrywise domination and summing dyads the whole near part has operator norm $\ll X^{o(1)}(E^{1/4}/M+E X^{-.14})$.

### Far resonances: sum over the partner before taking absolute values

For the rest $s>cU$, at each fixed $x,x',a,b,j$ we claim
$$
      V^{-1}\sum_{v:\ w/V\ \mathrm{in\ support}}
         |\Gamma^{\rm far}_{xx'}|^2\ll X^{o(1)}/(UM).               \tag{2a}
$$
Split $|f|\asymp T$ by dyads before squaring, $U/K\ll T\ll M$. For a second pair $k,k'$ write $g=(kx-k'x')/X$, $|g|\asymp T$. Smooth-majorize the fixed positive support. Each tuple with $p,p'$ costs, for arbitrary fixed $l$,
$$
   \ll_l (UM^2)^{-2}(1+K|fp'-gp|/U)^{-l}
$$
up to negligible errors. In $w/V$ the phase is reciprocal of scale $\asymp K|fp'-gp|/U\ll KM\ll VX^{-.07}$, so Poisson on the shifted grid kills all nonzero frequencies; apply integration by parts to the integral. Amplitude derivatives are bounded on this scale.

Count $|fp'-gp|\le WU/K$ for dyadic $1\le W\le X^{.01}$, the rest negligible by large $l$.

* If the $(p,p')$ solutions for given labels contain two linearly independent vectors, there are $O(W U^2/(KT))$ solutions. Indeed the symmetric box $|p|,|p'|\le2U$ intersected with the strip has this area bound; triangulate the convex hull of its lattice points using all points, each triangle having area at least $1/2$. There are $O(M^2(T+1)^2)$ label quadruples by fixing $h',k'$ first. Together this costs $O(W U M^3)$ tuples using $U/K\ll T\ll M$.
* Otherwise the nonempty solutions have one reduced ratio $p'/p=a_1/b_1$, $a_1,b_1\asymp d_1$. If $d_1\ge M$ there are $O(U/M)$ multiples per quadruple. On smaller dyads fix $a_1,b_1,h',k'$. The integer $a_1h-b_1 k$ lies within $O(W d_1/K)=o(1)$ of $(x'/x)(a_1 h'-b_1 k')$. Thus there are $O(M/d_1)$ choices for $h,k$ by coprimality. This gives $O(d_1^2 M^2(M/d_1)(U/d_1))=O(U M^3)$ tuples per dyad.

Summing proves (2a). Thus the $v$-average of the squared Hilbert-Schmidt norm of the far matrix is $\ll X^{o(1)}E^2/(UM)$. Use $\|P d\|^2\le\|\Gamma\|\|d\|^2$. For the near part use the summed bound for $d$. For the far part apply Cauchy in $a,v,j$ with A203's weights, bounding $\|d\|^4\ll X^{o(1)}\|d\|^2$. Summing $H$ and $b<b_0$, the oscillating square over $\mathcal X$ is
$$
 \ll X^{o(1)} b_0\left[\frac{E^{1/4}/M+E X^{-.14}}D
                         +\frac E{\sqrt{UM D}}\right].
$$
Take the points where the low-denominator test exceeds $X^{-.00033}/M^2$ at some chosen cutoff. Both linear terms absorb since $X^{.00033}M^2 b_0(X^{-.14}/D+1/\sqrt{UM D})\ll X^{-.012}$. Hence $E\ll X^{.00044+o(1)}(M b_0/D)^{4/3}$, fitting (2) along with the large-denominator count. Apply A203 and [A202](pass-202.md)'s norm comparison, with its smaller equal-residue and close-pair costs, to obtain the signed assertion.

**Mutual checks.** A2 checked the rescaling, sector radii, numerical margins, traversal code and replayed the difficult band. A1 checked the shifted product weights, near-cycle trace, two far-rank counts, absorption and exception exponents. Internal checks only. Signed: sun_r39_a1 and sun_r39_a2.

**Milestone 50/100 (+0).** A1 meets the conditional trace test, not existence of the matching zero or failure of an upstream estimate. A2 pays the signed alias average under #384 off a separated exception set, not at every translate. Neither establishes prime pairs for every start.

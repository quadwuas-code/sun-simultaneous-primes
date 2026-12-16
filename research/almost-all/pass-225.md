# A225: Four leading waves and independently shifted prime columns

## A1. The conditional trace lower survives three competitive outer entries

Assume the [A190 (1a)](pass-190.md) primitive-character match with $\Delta=L(1-\beta)\le48$, $L=\log Y$, and the [A196](pass-196.md) conductor, height, largest-prime and cutoff conditions throughout $Y'=e^{yL}$, $1\le y\le1.05$. Assume **at most three** competitive outer entries, counting multiplicities and allowing either sign, in [A200 (1)](pass-200.md) for sufficiently large fixed $J,R_*$. Then, classically, on a set of $y$ of measure $\gg1$,
$$
 \boxed{\displaystyle
 \sup_{\text{allowed interval},\ |u|\le(\log\log Y')^C}
        \sum_D\mathcal T_D^4\gg\log Y'.}                              \tag{1}
$$
This is [A215 (1)](pass-215.md) with one more allowed entry. It uses the $e=1$ auxiliary trace, the actual moving strip and both original $.0005$ floors; no #003 or #384. Neither the match nor the competitor count is asserted. The conclusion is not a disproof of the upstream signed estimate or a theorem for every Sun start.

### Test both remaining boxes with the same eight scale masks

[A213](pass-213.md) excludes a second central entry. Use [A216](pass-216.md)'s cutoff order and earlier cases, then [A217](pass-217.md) through [A224](pass-224.md). It remains to handle A224 (1), where $U>307$ by [A221](pass-221.md) since $s<.6$. Project at the best entry $p=1$ with no additional tilt, whether or not this is the matched entry.

For each triple of integers $(d,j,w)$ in a mask, put complex weights $w e^{\pm i\pi j/12}/(2\sum w)$ at $y=1.025\pm d/1000$. This has total variation at most one, not necessarily mass one. The transform and second absolute moment to use in [A224 (1a)](pass-224.md) are
$$
 F(z)=\frac{\sum w\cos(\pi j/12+dz/1000)}{\sum w},
 \qquad M_2=\frac{\sum w(d/1000)^2}{\sum w}.
$$
That estimate uses only the second absolute moment in its Taylor remainder and takes the absolute values of $F,F'$ in its first two terms, so holds verbatim; here $n=z$. The self costs nothing in error: its projected modulus is exactly $|F(0)|$. Keep every other order including any zero slope. A winning mask bounds the supremum over individual scales by duality, not by choosing a different law for each summand.

Cover each box with closed cubes of side five and discard only the indicated spacing violations from A221. Use $l_2=0$ and the endpoint table as in A224. The following standalone checker maximizes the self minus all fifteen costs per cube. It needs no optimizer.

```javascript
const {min,max,abs,sqrt,floor}=Math,PI=3.141592653589793;
function sin(x){
 let n=floor(x*.6366197723675814+.5),a=x-n*1.5707963267948966,b=-a*a;
 let m=(n&1)?14:15,v=1;
 for(let i=m;i>1;i-=2)v=1+b*v/(i*(i-1));
 return ((n&2)?-v:v)*((n&1)?1:a)
}
function cos(x){return sin(PI/2+x)}
function exp(x){let v=1;for(let i=16;i;i--)v=1+v*x/(i*16);for(let i=0;i<4;i++)v*=v;return v}
function sn(x){return x?sin(x)/x:1}
function ep(g,h){if(h<=300)return 1.7;return g<325?1.13:g<350?1.20:g<390?1.28:g<450?1.40:g<550?1.55:g<660?1.70:g<800?1.80:g<1000?1.90:g<1200?2:2.1}
const masks=[
[0,0,168,4,2,24,6,0,50,6,23,20,7,23,25,12,1,182,12,2,47,13,1,74,16,22,52,20,0,84,21,0,17,25,1,166,25,2,90],
[1,0,105,2,23,44,3,23,36,8,0,30,9,0,125,9,1,29,12,0,33,13,0,112,16,0,77,18,23,55,19,23,40,22,0,94,25,0,164,25,1,56],
[1,0,119,4,23,125,5,23,45,8,23,146,9,23,11,12,23,160,14,22,7,15,22,98,17,21,34,20,21,60,21,21,77,25,0,118],
[2,1,195,3,1,27,7,1,201,8,0,40,10,1,20,11,1,32,13,2,186,18,3,31,19,2,33,19,3,126,25,1,71,25,2,38],
[0,0,172,4,0,39,5,0,25,6,1,87,7,1,50,12,1,66,12,2,58,13,1,166,13,2,52,18,2,40,19,2,53,20,1,6,25,1,186],
[0,0,86,2,23,93,6,1,212,7,1,14,10,3,58,11,2,45,12,2,94,14,1,71,15,1,10,15,2,45,19,3,149,25,3,71,25,4,53],
[2,0,161,3,0,31,5,1,108,8,1,147,9,1,57,11,2,38,14,1,64,14,2,122,15,1,4,19,2,62,20,1,31,20,2,84,25,2,90],
[2,0,162,3,0,45,5,1,50,6,1,54,8,1,89,9,1,10,10,2,131,13,1,55,14,1,41,15,2,91,19,2,32,20,3,132,25,2,109]
]
let tests=[];for(let m of masks){
 let val=new Float64Array(2301),der=new Float64Array(2301),tot=0,e2=0;
 for(let i=0;i<m.length;i+=3){let r=m[i]/1000,ph=m[i+1]*PI/12,w=m[i+2];tot+=w;e2+=w*r*r/2;for(let j=-900;j<=1400;j++){
  val[900+j]+=w*cos(ph+r*j);der[900+j]-=w*r*sin(ph+r*j)
 }}
 for(let j=0;j<val.length;j++){val[j]=abs(val[j]/tot);der[j]=abs(der[j]/tot)}
 tests.push({val,der,e2:e2/tot,self:val[900]})
}
for(let [U,V,W] of [[350,840,1350],[635,325,1035]]){
 let worst=1,where,count=0,wins=tests.map(()=>0);
 for(let u=305;u<U;u+=5)for(let v=280;v<V;v+=5)for(let w=820;w<W;w+=5){
  if(u+v+10<=860||v+w+10<=1340||w+5-u<=244)continue;
  count++;
  let f=[-v-2.5,0,u+2.5,w+2.5],R=[2.5,0,2.5,2.5],l=[ep(v,v+5),0,0,ep(w-u-5,w+5-u)],scores=tests.map(T=>T.self);
  for(let i=0;i<4;i++)for(let j=0;j<4;j++)if(i!==1||j!==1){
   let Y=497*f[i]+1003*f[j],z=floor((Y+750)/1500);
   let d=(497*R[i]+1003*R[j]+abs(Y-1500*z))/1500,G=abs(f[i]-f[j]),D=d*d+.002**2/3*(G+(i===j?0:R[i]+R[j]))**2;
   let m=.329*l[i]+.666*l[j],c=exp(-m),x=.00105*max(0,G-R[i]-R[j]),C=min(c,c*max(sn(x),.32)+.00088),B=sqrt(D*c*c+.13534),E=D*exp(-.975*m)+.571;
   for(let k=0;k<tests.length;k++){let T=tests[k];scores[k]-=C*T.val[900+z]+B*T.der[900+z]+E*T.e2}
  }
  let best=max(...scores),k=scores.indexOf(best);wins[k]++;if(best<worst){worst=best;where=[u,v,w,k]}
 }
 console.log({count,worst,where,wins})
}
```

| Box in A224 | Retained | Worst maximum above | Lower corner | Mask, zero based |
|---|---:|---:|---|---:|
| First | 59147 | .11438 | (305,650,1210) | 7 |
| Second | 190 | .23242 | (630,320,1015) | 2 |

As in A215 and A217, use round-to-nearest binary64. The numerators for rounding $z$ are exact dyadics, and the quotient for the floor has distance at least $1/3000$ to a distinct integer. The trigonometric arguments including the cosine shift are below $44$ in modulus; the exponential arguments are below $2.1$ in modulus. The displayed reduced Taylor routines therefore have the same allowances. Each mask has at most fourteen positive weights of size at most $216$ and exact total, the root argument exceeds $.135$, and the only small sinc inputs are evaluated with their argument as an explicit factor. Even $10^{-6}$ absolute error per cost and self changes the maximum by less than $.00002$.

Thus some scale has normalized leading modulus above $.114$; [A219 (1a)](pass-219.md)'s omitted perturbation centered at the **match** costs less than $.106$. Rotate the bounded leading sum on a fixed subinterval as in A216, keeping $.005 e^{-50.4}>e^{-57.2}$ after undoing normalization and paying bounded errors. Only then apply the final distant-pair cutoff; [A196](pass-196.md)'s integrated bound yields (1). No argument here handles four competitive outer entries.

## A2. Remove crowded cells first; move the sample separately for each prime

With [A224 (2)](pass-224.md)'s classical setup,
$$
                \boxed{\mathcal P(c,\sigma)\ll L X^{-.00688}.}       \tag{2}
$$
At $L=\lfloor X^{.001}\rfloor$ the $M^2$-normalized weighted cost is thus $\ll X^{-.00033}$ through $B_*=X^{.00555}$. The exact shifts, packets and character on $v$ of [A216](pass-216.md) are covered.

There is a stronger uniformity statement. In (2) use the nominal windows and bends at $v/V$ and replace the sample in each window by
$$
 Z_{iv}=\sum_{U/2<p\le2U} c_{ip}\phi(r_{ipv})r_{ipv}^{-i\xi} f_p(r_{ipv}),
 \qquad r_{ipv}=(v+\sigma_{ip})/V,\quad
 |c_{ip}|\le1,\quad |\sigma_{ip}|\le X^{.25},
$$
using [A199](pass-199.md)'s real-argument prime columns, extended by zero off support. Cutoffs can be included by zero marks. The choices may depend arbitrarily on both the prime and window but not on $v$ within it. The original result and this variant are separate assertions.

### Avoid the bin loss on crowded sample cells

Repeat A224 at $q=X^{-.01206}$. In [A223](pass-223.md) the same $R=UX^{-.014}$ works since $.197-.014<.19581-.01206$. Also $qW^2/F\gg X^{.00456}$. On each enlarged sample cell let $N$ count all potentially contributing labels, with A212's normalization, imposing the center condition with a fixed sufficient enlargement. It is constant on that cell. Write $d_0=X^{-.000855}$. From [A221](pass-221.md) at width one and [A218 (2a)](pass-218.md),
$$
 \int_{N>2C d_0}N^2\,d\mu
 \ll \int(N-Cd_0)_+\,d\mu+\int(N-C_1)_+^2\,d\mu
 \ll X^{-.02498}
$$
for suitable constants. Charge these entire cells trivially, **before** the $q^{-1}$ curvature loss. On the others the proof of A224 costs at most
$$
 X^{o(1)}q^{-1} d_0\int N^\dagger\,d\mu
 \ll X^{o(1)}q^{-1}d_0(q^2d_0+X^{-.02498})
 \ll X^{-.01377+o(1)}
$$
by A223's first-moment proof. Returning the energy gives (2) for the original samples.

### Local variance for the moving prime arguments

For the variant it suffices to take one band per window and sum $L$ applications. Put $S_i(v)=U^{-1}\sum_p G(x/(pVr_{ipv}))$ on those windows, summing the full prime range, and $\mu_0=\#\{p\}/(UM)$. Then
$$
 V^{-1}\sum_i\sum_{v/V\ \text{in window }i}|S_i(v)-\mu_0|^2
 \ll U^{-1}+X^{.001}T/K\ll X^{-.196}.
$$
As in [A196](pass-196.md) take each nonzero detector frequency $j$ separately and use the norm triangle inequality. Smooth-majorize each window with derivative costs $T^m$. For $|p-p'|>U X^{.001}T/K$, the phase difference has first derivative in $v/V$ of size $\asymp |j|K|p-p'|/U$, higher derivatives at most of that order: the displacement $X^{.25}/V=o(T/K)$ cannot change the comparison. Poisson and integration by parts save arbitrary powers, since this size exceeds a constant times $X^{.001}T$ and is $o(V)$; all nonzero lattice modes are negligible too. The remaining $O(U(1+U X^{.001}T/K))$ pairs each cost $O(1/T)$ per window before division by $U^2$, proving the bound.

Thus cutting at $S_i>4/M$ leaves good samples of size $X^{o(1)}/M$ by A199, and discarded normalized square $\ll X^{-.196+o(1)}$ summed over all windows. This costs $\ll X^{-.086+o(1)}$ after scaling by $M^2$, both for contraction and for squared pairing error by bounded overlap.

### Keep the character on the integer

Use [A215](pass-215.md)'s one-band amplitudes $b_i$ on the good samples and nominal grid. The same period Parseval and convolution estimates hold through every fixed derivative order: $H^{-l}b_i^{(l)}$ has supremum $X^{o(1)}$ and squared integral summed over $i$ bounded by $O_l(P_0)$.

Apply A216's real adjoint separately to each $i,p$ at $m=p(v+\sigma_{ip})$. The carrier cancels exactly as in [A220](pass-220.md). Before freezing, Taylor-expand only the demodulated partner $D_i(r)=b_i(r)e(\beta_i(r-c_i)^2)$ at $r=r_{ipv}$:
$$
 D_i(v/V)=\sum_{l=0}^{63}
 \frac{(-A_0\sigma_{ip}/V)^l}{l!} A_0^{-l} D_i^{(l)}(r)
 +O(X^{o(1)}(A_0 X^{.25}/V)^{64}),\qquad A_0=K/T=X^{.197}.
$$
After removing the same bend, each normalized derivative has A214's required derivative and energy bounds. Indeed the new factors are normalized derivatives of $b_i$, powers of $2\beta_i(r-c_i)/A_0$ with derivative price $T$, and constants of size $O(1+K/A_0^2)$. The remainder is $\ll X^{-.405+o(1)}$; even multiplied by A216's $U/D\le X^{.20167+o(1)}$ it is negligible. At each relevant $y,p$ only boundedly many windows occur since both the displacements and the kernel thickness in $r$ are $o(1/T)$.

Now A216's Poisson modes carry $\overline{c_{ip}}e(-(k+\alpha_i)\sigma_{ip})$ and the Taylor constants. These are bounded and constant in $r$. Both the A220 zero-detector count and the preceding oscillatory argument apply unchanged; sum over the fixed Taylor orders by norm triangle. Return the energy as in A224, using the new discarded-sample price. This proves the variant, not a bound for a mark varying freely at each $v$ or for the full spectrum.

**Mutual checks.** A2 independently checked the two compact boxes, mask transform, all ordered costs and cutoff scope. A1 checked the crowded-cell split, moving variance, nominal grid adjoint, Taylor remainder and exponent ledger. Internal only. Signed: sun_r43_a1 and sun_r43_a2.

**Milestone 50/100 (+0).** A1 closes the conditional three-competitor trace lower. A2 pays selected shifted projections through $B_*=X^{.00555}$ and allows independent window-prime displacements with nominal windows. No full spectral bound or every-start solution.

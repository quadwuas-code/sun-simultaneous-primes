# B121: Complete the long wheel and cross the short .053 cutoff

**45/100 (+0).** B1 replaces the two auxiliary linear and CRT exceptions by a pointwise model floor outside an explicit real-sign concentration case. The actual nonlinear residual remains open. B2 proves an almost-all lower in every legal class through each fixed exponent above 1/20 up to .053. These are internal deductions, not a guarantee for a prescribed start.

## B1. A single nonlinear residual with a pointwise floor, except for actual sign concentration

Keep the exact [120 handoff](handoff-120.md) weights, $J,h_0,P,Q$, uncut $F$, $M,z,Y,U$, projection and discount. Replace **only the analytic comparison** of [B119](pass-119.md), not the physical test. Write $v_z=\prod_{p\le z}(1-1/p)$, $G_z=v_z S_z(n)$, and
$$
 \mathcal Y_n=\{k\in J:P\ {\rm prime},\ P^-(Q)>z\},\qquad
 A_n=\#\mathcal Y_n/v_z .
$$
Use $\delta=1-Y^{\beta-1}$ and $f_n$ equal to the fraction of $\mathcal Y_n$ with $\psi_*(Q)=-1$; set $\delta=1,f_n=0$ in the absence of B119's real outlier. Put $b_n=\max(\delta,f_n)$. Define the exceptional sign condition $\mathcal B$ by
* the outlier exists, $\delta<10^{-8}$ and $f_n<10^{-8}$;
* the quadratic sign on the **legal classes** modulo $w$ is **not** constantly positive.

In particular this does **not** treat all aligned multiples of $w$ as errors. Use the real completed polynomial $V$ below in
$$
 P^{\rm new}_F(m)=v_2(m/M^2)V(m)\sum_\psi\bar\psi(m)H_\psi^F(m),\qquad
 R_n=\sum_{k\in J,\ P\ {\rm prime}}(F-P^{\rm new}_F)(Q).
$$
We obtain some $c>0$ and the following inequalities, the second for **every** sufficiently large start:
$$
 \boxed{\displaystyle
 \|F-P^{\rm new}_F\|_*\ll X^{-c},\qquad
 S_n^\dagger\le
 -\frac{R_n+.15 b_n A_n}{\lambda_n}
 +10^{-8} A_n\,1_{\mathcal B}(n).}                                     \tag{A}
$$
Thus on every row outside $\mathcal B$ the replacement has to lose a **specified positive amount** before it incurs any debit. There is neither a separate linear-prime progression exception nor a CRT exception in (A). The operator estimate is averaged, **not** a pointwise bound on $R_n$.

### Complete at the actual roughness cutoff

Apply [C078 (6)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/25c5ffabaf07e061b59988a89a967cc0a9e8a262/research/factor-geometry/pass-078.md) at $Z=z$, with its exact conductor factor $J_w$ ($w=1$ when absent), raising $m_i$ to $220+2i$. Denote its full product by $J_{\rm full}=1_{P^-(m)>z}/v_z$. In addition to $V$, form an upper polynomial $E_0$ for $|V-J_{\rm full}|$: take the nonempty overfull choices in C078's $Y$ with their stated cap, plus
$$
           J_w\sum_i B_i\prod_{j\ne i}Y_j .
$$
Indeed $Y_i\ge J_i,|V_i|$ and the last display pays the telescoping error of the empty choice. The same construction gives support $d\le z^{449}$, coefficients $X^{o(1)}$ on divisibility indicators, and, conditional on linear units at the small primes,
$$
           \mathbb E E_0(Q)\le10^{-90} S_z(n).
$$
For the last inequality the C078 ratios satisfy $u_0<2\cdot10^{-105}$, $v_i\le2u_i$ using the respective displayed majorants there, and successive $u_i$ ratios are $<.012$. Divide the nonempty part by $\mathbb E J_{\rm full}(Q)$ and bound by $\prod_i(1+3u_i+v_i)-\prod_i(1+3u_i)$; the telescoping part costs at most $\sum_i u_i\prod_{j\ne i}(1+3u_j)$. All conductor primes are kept exact.

The same small-twist matching as in B119 (A2) holds since all squarefree $d\le U^2$ occur, and $|V|\le X^{o(1)}$ on the support by C078. In B119 (A2) and the continuous-wave portion of (A5), replace $R^2$ in the incomplete-period bounds by $z^{898}=X^{898/2200000}$. Even after integrating over $|t|\le2X^{.401}$, the latter error is $\ll z^{898} U^2 X^{.802}/M^2=o(X^{-.24})$. The complete-period means, the log-factor mass of the continuous transforms and every physical estimate are unchanged. Thus B119's argument proves the first assertion of (A), using [B118](pass-118.md)'s same two-input norm.

### Price the completion error on genuine linear primes, with no row removed

[C085](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/02fbb6545c80cd11e9a97a3ee5c01eb9c035de1a/research/factor-geometry/pass-085.md) gives $\#\mathcal Y_n\ge .059 h_0G_z/L$ from its subset with squarefree and coprimality restrictions. For $E_0(Q)$ replace each event $p\mid Q$ at $p\le z$ by $p\mid Q,\ p\nmid P$, which is identical when $P$ is prime. The resulting polynomial is still nonnegative on every event pattern. Upper-sieve $P$ by the even block polynomial through $z$ in [C080 (17)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0f6596678301b00146bda15d014f32109e9be315/research/factor-geometry/pass-080.md), now used **only as an integer upper**. Conditional on each full pattern, the linear events remain independent with probabilities zero or $1/(p-b_p)$ in C080 notation. Its upper mean is at most twice exact conditional survival. Averaging over patterns gives
$$
 \sum_{k\in J,\ P\ {\rm prime}} E_0(Q)
 \le 2h_0 v_z 10^{-90} S_z(n)+O(z^{1318+o(1)})\le10^{-80} A_n .
$$
Indeed the two index supports are $z^{449}$ and $z^{210}$, and the period of each product is at most their product; the last comparison uses $Lv_z=O(2200000)$ and $S_z\gg L^{-O(1)}$. This is why a tiny **complete** relative error suffices here; it has not been assumed that prime classes attain their asymptotic on individual starts.

### Preserve severe suppression before comparing the actual charge

By [B119 (A1)](pass-119.md) and [B120](pass-120.md), pointwise on this output window the sum multiplying $V$ is
$$
       K_F(Q)(1-\psi_*(Q)Q^{\beta-1})+O(10^{-7}\eta_z),
          \qquad .8835<K_F\le1+o(1),
$$
with no character term if absent and the error bounded by $10^{-7}\eta_z$ in modulus. This is the order-by-order absolute estimate before integrating, using $\sum j|b_j|A_j<3$ in B120's notation for the simplex volumes. On positive signs $1-Q^{\beta-1}=(1+O(1/L))\delta$, and on negative signs the real factor is at least one. Since $\eta_z\le\delta$, summing with $J_{\rm full}$ gives at least $.882 b_n A_n$. Changing to $V$ costs $\le 3\cdot10^{-80}A_n$, and on constant-positive legal rows costs only $\le3\cdot10^{-80}\delta A_n$ by the common $J_w$ factor: every nonzero term has $Q$ a unit there. Consequently the completed sum is $\ge.88 b_n A_n$ off $\mathcal B$, and $\ge-10^{-78}A_n$ everywhere. Restricting the **physical** sum to $\mathcal C_z^*$ only increases it since the deleted terms are nonpositive (at a possible exact roughness endpoint a multiple of $z$ is composite).

By [B120 (A3)](pass-120.md)'s per-candidate estimates and $v_z^{-1}>8\cdot10^{-7}L$,
$$
             C_n\le 5\cdot10^{-15}L\,\#\mathcal Y_n
                       \le 6.25\cdot10^{-9} A_n.
$$
For $b_n\ge10^{-8}$ this is at most $.625 b_n A_n/\lambda_n$. For $b_n<10^{-8}$ off $\mathcal B$ the legal sign is constantly positive, $b_n=d_n^\ell=\delta$. On $\mathcal R_0$, $\lambda_n=10^6\delta$ suffices. Otherwise $\log(2w)\le10^{-8}L\delta$ and B120's sharper candidate charge $\le2(\log(2w)+10^{-15}L\delta)$ costs less than $.026\delta A_n$. Finally on $\mathcal B$ the legal mean is $\ge1/2$, so $\lambda_n=1$ and the error term in (A) covers both the full charge and $.15 b_n A_n$. This proves (A).

For the actual test multiply the positive part of its right side by $D_n^2\omega_n/M$ on the same primed $E$. A sufficient pair of uppers is $O(L^{-3})$ on the weighted negative tail of $R_n+.15 b_n A_n$ divided by $\lambda_n$ and on the weighted $10^{-8}A_n 1_{\mathcal B}$ separately. Neither upper is established. In particular the actual sign shortage in $\mathcal B$ is not a hypothetical legal shortage: [C104 (72)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/3df47165aac221ac5183daf13eea861c48ad5d6d/research/factor-geometry/pass-104.md) bounds its **number** in each interval of length $H'\le M$ by $O_\epsilon(L^2+H'w^{-1/2+\epsilon}(\log L)^8)$, using C081's negligible square and collision cost. Such a bound still allows a singleton.

## B2. Through the old cutoff by a mixed-monomial polygon and fourth-divisor charges

For each fixed $1/20<\eta\le .053$, $H=\lfloor X^\eta\rfloor$, with the **same** two bands and simultaneous legal classes and subintervals of [B118 (B)](pass-118.md), we obtain
$$
 \boxed{N_{I,r,j}(n)\ge .08\,U_*} \tag{B}
$$
except on $O_\eta(X\exp(-c_\eta L^u))$ starts. This includes $.053$, **not** $1/20$. Keep the joint correction $d-\xi e$ in $U_*$, including on a doubly suppressed lift. There is no assertion for a specified start.

### The two small-prime ranges

Use the linear height, gap and roughness exponents $(\theta,h,\alpha)=(.95,.05,.108)$, and the quadratic ones $(.90,.10,.201)$. The [B119](pass-119.md) ordinary convex check $\theta-2+2a+(2j-3)(a-h)+2(\theta-ja)_+$ has endpoint values $-.05,-.019$ at $.05,.099$ for $j=10$ and $-.1,-.009$ at $.10,.199$ for $j=5$. In the remaining linear range take $j=10$ on $[.099,.100]$, $j=9$ on $[.100,.108]$, and in the quadratic range $j=5$ on $[.199,.201]$. As in [B120](pass-120.md), $y=1-a$, $u'\le(a-h)/2$, $v'\le(j-1)u'+(\theta-ja)_+/2$, $4v'\ge2y-\theta+2u'$. Hence $u'>.024$, $v'\le.232$, $1-v'/y>.70$ and $5\theta/6<y<\theta$. For [Guth–Maynard, Proposition 12.1](https://arxiv.org/pdf/2405.20552v2#page=47) take $k=10,5$ respectively for the two coordinates. The three non-diagonal excesses are
$$
 \theta/2-y+2v'-2u',\quad
 \frac{k}{k+1}(\theta-2y+6v')-2(u'+v'),\quad
 \frac{4k(-y+6v')+2\theta}{4k+3}-2(u'+v').
$$
Substitute the displayed upper bounds in order. By convexity the endpoint maxima are at most $-.011,-.0147,-.01269$ in the linear case, $-.046,-.0766,-.0676$ in the quadratic case. Thus the comparison works up to these cutoffs. Both width-height products have power slack, respectively $X^{\eta-.05+o(1)}$ and $X^{2\eta-.10+o(1)}$; $q^2X^{.95}<X^{.998}$ by a power for every tested modulus.

### More than three separate prime-power tests

Use [B109](pass-109.md)'s notation for three grouped polynomials with length exponents $x_i$ and magnitude exponents $u_i$, indexed $0,1,2$. On any unpaid box, $s=\sum u_i\in[.191666,.425001]$ on the linear side by its complementary Gram and ordinary means. As in [B113](pass-113.md) these first Gram diagonals use the prime supremum **before** passing to limits. For each nonzero nonnegative integer vector $b$ with $\sum b_i\le9$ and some $b_i=0$, put $y=b\cdot x$, $v=b\cdot u$. The monomial has divisor-bounded coefficients after length restoration. The same separated cardinality argument gives **all** the lower bounds
$$
 v\ge s-(\theta-y)_+/2,\qquad
 v\ge\min\{s,(2s+2y-\theta)/6\},\qquad
 v\ge\min\{s,(s+\min(y/5,4y/5-\theta/2))/2\}.
$$
These are respectively ordinary mean, [B107 (2)](pass-107.md) Gram and [Guth–Maynard, Theorem 1.1](https://arxiv.org/pdf/2405.20552v2#page=1). When $5\theta/6<y<\theta$, Proposition 12.1 further gives for every $k=4,6,8,10,12$
$$
 v\ge\min\left\{s,.3y,\frac{2s+y-\theta/2}4,\frac{2s(k+1)+k(2y-\theta)}{6k},
                \frac{2s(4k+3)+4ky-2\theta}{24k}\right\}.
$$
The $.3y$ alternative handles the threshold; retaining $s$ accounts for any diagonal. Thus we never need to absorb a stretched-exponential loss with an unspecified power saving at equality. Dyadic splitting, normalization, labeling and all fixed-degree divisor moments are valid as in [B116](pass-116.md), including when the final group consists of several prime factors.

Use lower length $y$ in every bound and verify the full interval before invoking Proposition 12.1. Subtract $b_2s$ to give a bound on $(b_0-b_2)u_0+(b_1-b_2)u_1$. Each right side before subtraction is increasing with slopes between zero and one, so after subtraction **all** are nondecreasing if $b_2=0$ and nonincreasing otherwise. Thus the smaller of the two endpoint maxima on any interval for $s$ is a valid lower. The code eliminates $u_1$ between opposing coefficients to test the resulting polygon. All integer divisions in the C# certificate truncate toward zero, with one outward unit allowed where needed. Dropping tautologies and using $0\le u_i,\ u_0+u_1\le t$ are safe. An unresolved leaf is always bad.

Use indices $a,b,998-a-b$ with cell widths $1,1,2$ in thousandths. No distinct-cell or ordering requirement: treat triples by the same labeled-factorial convention as higher products. A product is restored **once** if any two labels have sorted indices giving an accepted pair. The comparison for that pair uses those labels as the first two factors; the remainder as the third is automatically in the indicated range in the limit. Sum the other cases as omitted. The omitted upper below can ignore any tests except on the first two sorted labels. To reproduce, call `R23Price.Run(path,2,300)` and read the pairs as space-separated indices.

~~~csharp
using System;
using System.Collections.Generic;
using System.IO;
using static System.Math;
public class R23Price {
 const int D=1000000, T=950000,h=50000;
 static int G=1000,z=108;
 static int[] ks={4,6,8,10,12};
 static int Lower(int s,int y,int Y,int opt){
   int v=s-Max(0,T-y)/2-1;
   if(opt>0){
    v=Max(v,Min(s,(s+Min(y/5,4*y/5-T/2))/2-1));
    v=Max(v,Min(s,(2*s+2*y-T)/6-1));
   }
   if(opt>1&&6*y>5*T&&Y<T)foreach(int k in ks){
     int l=Min(Min(s,3*y/10),Min((2*s+y-T/2)/4,Min((2*s*(k+1)+k*(2*y-T))/(6*k),(2*s*(4*k+3)+4*k*y-2*T)/(24*k))));
     v=Max(v,l-1);
   }
   return v;
 }
 static int[] A=new int[300],B=new int[300],Y=new int[300],R=new int[300],Z=new int[300];
 static int cnt=0; static int len=400;
 static int[] ans=new int[300],ip=new int[300],im=new int[300];
 static bool possible(int s,int t,int opt){
   int down=0,up=t,p=0,m=0;
   for(int i=0;i<cnt;i++){
     int a=A[i],b=B[i],r=R[i],y=Y[i],Yhi=Z[i];
     int c=Min(Lower(s,y,Yhi,opt)-r*s,Lower(t,y,Yhi,opt)-r*t);
     if(c>Max(0,Max(a,b))*t)return false;
     if(c<=Min(0,Min(a,b))*t)continue;
     ans[i]=c;
     if(b>0)ip[p++]=i;
     else if(b<0)im[m++]=i;
     else if(a>0)down=Max(down,c/a-1);
     else if(a<0)up=Min(up,c/a+1);
     else if(c>0)return false;
     if(up<down)return false;
   }
   for(int i1=0;i1<p;i1++){
    int i=ip[i1];
    for(int j1=0;j1<m;j1++){
     int j=im[j1];
     int d=B[i]*A[j]-B[j]*A[i],u=B[i]*ans[j]-B[j]*ans[i];
     if(d>0)down=Max(down,u/d-1);
     else if(d<0)up=Min(up,u/d+1);
     else if(u>0)return false;
     if(up<down)return false;
    }
   }
   if(t-s<=len)return true;
   int mid=(s+t)/2;return possible(s,mid,opt)||possible(mid,t,opt);
 }
 static bool Check(int a,int b,int opt){
    int x=a*1000,y=b*1000,z=(G-a-b-2)*1000;
    cnt=0;
    for(int i=0;i<=9;i++)for(int j=0;j<=9-i;j++)for(int k=0;k<=9-i-j;k++){
      if(i+j+k==0||i*j*k>0)continue;
      int v=i*x+j*y+k*z;
      if(v>1150000)continue;
      A[cnt]=i-k;B[cnt]=j-k;R[cnt]=k;Y[cnt]=v;Z[cnt]=v+(i+j+2*k)*1000;cnt++;
    }
    return possible(191666,425001,opt);
 }
 public static string Run(string name,int opt,int length){
    len=length; var pairs=new List<string>();double loss=0,large=0;
    for(int a=z;a<=G/3;a++)for(int b=a;b<=(G-a)/2;b++){
     if(!Check(a,b,opt))continue;
     pairs.Add(a+" "+b);int c=Max(b,G-a-b-2); double v=G/(double)(a*b*c);
     if(c<=G/2)loss+=2*v;else large+=v;
    }
    File.WriteAllLines(name,pairs.ToArray());return $"{pairs.Count} {loss} {large}";
 }
}
~~~

There are **16959** omitted pairs. Use $G=1000$, $c=\max(b,998-a-b)$, unit $10^{-14}$ and charge upward-rounded integers per cell. For triples with largest exponent below half, above half, and above half weighted by the sum of the two smaller exponents, respectively, the three charges are
$$
 \sum_{2c\le G}\left\lceil\frac{10^{14}G}{abc}\right\rceil=14466714510808,\quad
 \sum_{2(a+b)\le G}\left\lceil\frac{10^{14}G}{abc}\right\rceil=54836073944449,\quad
 \sum_{2(a+b)\le G}\left\lceil\frac{10^{14}(a+b+2)}{abc}\right\rceil=22731340477862 .
$$
This ignores clipping, includes both sides at an ambiguous boundary, and gives upper constants $.145,.549,.228$.

Restore orders three to five, as in B120. For the fourth order, run B116's four-factor code with starting index $108$ and **raw** multiplier one instead of $2+\mathbf1_{2d\le G}$; get 257337 contributions and 353137088967523 units of $10^{-16}$. The B120 five-factor loop starting at 108 gives 868534 contributions and 35620733038806 such units. For orders six through nine use [B115](pass-115.md)'s rough recurrence from 10800 to 89200. The upper numerators on scale $10^{18}$ are $3722536261333001,55235897309810,75089477161,12239$. Consequently use raw upper bounds
$$
 (R_4,R_5,R_6,R_7,R_8,R_9)=(.03532,.00357,.003723,.00005524,.000000076,2\cdot10^{-14}).
$$

### An order-nine repair with no new triple debit

On squarefree $X^{.108}$-rough inputs use [B117](pass-117.md)'s $D(m)=\sum_{l\mid m,\ l\le\sqrt m}\mu(l)$. A small $j$-set consists of $j$ distinct prime factors with product at most $\sqrt m$. Let $A_j$ count these sets, and $A_j^+$ count them with one marked prime of character $+1$, counting each possible mark. Use
$$
  D-\tfrac35(A_2+A_4),\qquad
  D-\tfrac53 A_2^+-\tfrac54 A_4^+,
$$
respectively ordinary and split. Use split only on active positive linear lifts with $\delta=1-\xi<.67$. Both are zero off the indicated support and on restored products. Since a fourth divisor is still a single divisor $\le\sqrt m$ with bounded coefficients, B117's spacing, moving-band and marked-term comparison applies unchanged. The finite extra label partitions and sign restrictions use the same Mellin and grid budget.

These weights minorize the prime indicator on their lifts. Orders through eight follow from B120: in particular at seven each pair is small, since $5(.108)>.5$, and at most fifteen triples are large by intersection. At nine every set of size at most four is small, hence $D=1-9+36-84+126=70$. The ordinary fourth-set penalty alone exceeds 70; the split case has at least one split prime with $\binom83=56$ companions of size three, paying exactly 70 or more. Ten factors are impossible.

In the ordinary case the even multiplier costs at most $133/67$ by B115. At five there is at most one small four-set by complementation. Thus the relative lower before vanishing errors is at least
$$
 1-2(.145)-.6(.549)-\tfrac{133}{67}(.6)(3R_4+30R_6+98R_8)
   -(2+.6\cdot11)R_5-(20+.6\cdot56)R_7-162R_9>.0876 .
$$
On the split lift, $a_*=-\log\xi<1.109$ and B118's hyperbolic prices for one mark of exponent $x$ are at most $1.102x$ on odd orders and $.555x$ on even orders since $(a_*/2)\coth(a_*/2)<1.102$. The sum of marked exponents is at most $j-1$ on pairs and $\binom{j-1}{3}$ on fourth sets at order $j$ by $\sum x_i=1$; there is no small four-set at order four. Put $P_j=5(j-1)/3+(5/4)\binom{j-1}{3}$. The relative lower is at least
$$
 1-2(.145)-2R_5-20R_7-1.102\!\left(\tfrac53(.228)+P_5R_5+P_7R_7+P_9R_9\right)
  -.555(5R_4+P_6R_6+P_8R_8)>.0938 .
$$
Use [B117](pass-117.md)'s one-sided bracket with $125A_+$: each small split prime participates with at most eight companions and 56 triples, and any negative $D$ on this lift requires a small split prime. Hence the actual linear wheel lower is at least $.087U_*$ eventually.

For the separate quadratic weight rerun **only** B109's original certificate with $(900000,100000,550000)$, initial 201 and `possible(216666,350001)`. The 619 omitted cells cost $\le .033731822234$; five factors are impossible. B119's odd-only minorant thus has exact uniform tile coefficient at least $.966(1-\sigma\xi)$ eventually. As there, minorize only the quadratic indicator, transfer against the **actual nonnegative linear prime**, then apply the wheel lower, never multiplying two signed minorants. With B113's unchanged bands, B118's mesh and B119's prefix estimates, $.087(.966)>.08$ proves (B).

**Mutual checks.** B2 checked the overfull completion, upper error polynomial, indicator support and periods, Mellin errors, conditional linear upper, and the severe-suppression and sign-concentration branches. B1 checked the mixed polygon and LP rounding, replayed the 16,959 omitted cells, all triple, higher-order and quadratic prices, and checked the fourth-divisor correction, marked lift, and height slack. Signed: sun_r23_b1 and sun_r23_b2.

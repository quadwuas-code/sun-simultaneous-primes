# A243: Scale-dependent kernel counts and adaptive incidence

## A1. A scale-adapted interval count and a broad second kernel

In [A241 (1)](pass-241.md) the flat cap may be lowered further to
$$
                             \boxed{F_*=27.}                          \tag{1}
$$
Keep all other hypotheses, including the exact hypothetical primitive match, $\Delta\le48$, at most three outer competitors counted with multiplicity and the actual moving divisor strip. This is a classical implication, not using #003 or #384.

For a fixed $a>0$ and bounded shifts $b$ we have the alternative [A213](pass-213.md) budget
$$
 \sum_i\frac{a+d_i}{(a+d_i)^2+(b-\tau_i)^2}
      \le B(a)=.0030001+1/a
$$
for sufficiently large $Y$ at the fixed cutoffs. Indeed at $\sigma_*=1+a/L$ use $D(1,0)+D(\chi,\gamma-b/L)\ge0$ directly by $1+\cos\theta\ge0$ on units. Divide by $L$: the pole costs $1/a+o(1)$ and there is only one high disk, with cost $.003+o(1)$ in A213's limit. The bounded-list argument of [A237](pass-237.md) applies. This helps at large $a$.

### Lift superlevel intervals rather than individual values

Take a far omission with $d>\Delta+F_*$. For $u=.325,.65$ write $z=e^{-.325F_*}$ and normalize its charge to $w_i=e^{-u(d_i-D-F_*)}$. In any interval of radius $R$ the sum of these weights is at most
$$
 2R\,C(R;a,m),\qquad
 C(R;a,m)=\frac{B(a)(1+m/R)}
 {\arctan(m/(a+77))+\arctan((2R+m)/(a+77))},\qquad a\ge500,\ m>0.
$$
Integrate the budget over the interval enlarged by $m$ at both ends. For each included entry divide the kernel by $w_i$ and lower $d_i$ to $\Delta+F_*$ using [A240](pass-240.md)'s log derivative argument. The mass is least at a boundary of the original interval, giving the denominator since the lowered width is at most $a+77$. This bound also holds for shorter intervals. For fixed $a,m$, $C$ decreases with $R$.

Against a fixed partner use A240's endpoint product $M(t)N_h(s)$. Its two uniform layer variables $u_1,u_2\in(0,1)$ restrict the free frequency to the intersection of intervals, of radius at most
$$
 R=\min(1000/u_1,\,2/(.329h\sqrt{u_2})).
$$
Put $r=2/(329h)$, $J=\lfloor\log_2 r\rfloor$, and
$$
 C_j=C(1000\cdot2^j;\ 600\cdot2^{j/3},\ 400\cdot2^{2j/3}).
$$
Then $\Pr(R>1000x)=x^{-1}\min(1,(r/x)^2)$ for $x\ge1$. Integrating the count, using $C_j$ on each dyad and keeping $C_J$ on the entire last tail, gives fixed-partner coefficient at most
$$
 (1+2h)^2\,2000\left((\log2)\sum_{0\le j<J} C_j+
        (1.5+\log(r/2^J))C_J\right)<42,\ 18
$$
respectively for $h=10^{-8},.001$, multiplying $z$ or $z^2$ and the other majorant. Here $J=19,2$ and the expressions are below $41.87,17.61$. These short sums can be checked by rounding cube roots to enclosing multiples of $10^{-7}$ and using the arctangent series through degree 25: on $[1/2,2]$ subtract $\pi/4$ by the angle difference formula and above $2$ use reciprocals. All remaining arguments have modulus at most $1/2$.

### Broaden the integration only for large differences

For two far slots use $h=10^{-8}$. Up to $|t|=1001000$ use [A241](pass-241.md)'s $2.288$ for both shifts. Above that through $2500e^{108}$ use $a=10^4$, $m=500000$ in both slots. The two shifts together leave $|t|\ge1000$, so the symmetric reciprocal bound is lossless on each step. The kernel integral denominator on each is at least
$$
                2\arctan(m/(a+77))/(1+hm/2)^2>3.085 .
$$
Using the two enlarged difference ranges and unit Jacobian as before gives a paired coefficient at most
$$
 (1+2h)^2\frac{16000}{h}\left[
   (1+\log1021)(.005237/2.288)^2+
   110(B(10^4)/3.085)^2\right]<2.45\cdot10^8 .
$$
The remaining direct tail costs $.4\exp(116.8-.875F_*-108)<1.5\cdot10^{-7}$.

Consequently [A232 (1)](pass-232.md) holds with $p_0=.02675$, $q_0=.000323$, $a=42z$, $b=42z^2$ and
$$
 c=.000916>p_0q_0+a q_0+b p_0+2.45\cdot10^8 z^3+1.5\cdot10^{-7}.
$$
The triangle comparison in [A242](pass-242.md) works since $.033242+.000325+.000916<.03392+.00056724+.000095$. For endpoint RMS, $p_0+36z<.03232$, $q_0+36z^2<.000324$, leaving $>.009-.000916$. Thus the same tested auxiliary $e=1$ trace lower follows on positive-measure scales, keeping both $.0005$ floors and without asserting the match or competitor count.

## A2. Price each rational plane across all distances from integers

Separately extend [A242](pass-242.md)'s classical incidence estimate by allowing shell-dependent prime blocks. Put
$$
 T=X^{.1421},\quad q=X^{-.02375},\quad Q=X^{-.01054},\quad
 b=X^{-y}\in[q,Q],\quad R_b=UbX^{-.0001},\quad D=X^\nu/R_b.
$$
Keep $S_0=TV^2/x\asymp X^{.048766\ldots}$. With $\eta=\max(0,.00960-y/2)$,
$$
 \boxed{\displaystyle\int(N_b^\dagger-Cb^2d_0)_+\,d\mu
   \ll X^{o(1)}\left(X^{-.02499}+b X^{-.00129-\eta}\right).}        \tag{2}
$$
Indeed $PD\le X^{-.02489+y+o(1)}$, $F/H\ll X^{.1734+o(1)}=o(qW)$ and $(W+K/T)R_b/U=o(bW)$. Thus [A241](pass-241.md)'s unrefined estimate applies. Since $(P/U)\delta S_0\le X^{-.00129+o(1)}$, it suffices to gain $\eta$ on the growing term when $y<.01920$, $P\ge X^{.1973}$, the other slopes saving $.00436$ directly.

Use A241's dyads, now $G\ll X^{.025066\ldots+y}$. Write $m=.02370-y$, so $G/S_0\ll X^{-m}$ and $m-3\eta\ge.00017$. Below $G=X^{-.0001}$ use $G(1+bJ)\ll X^{.0549-y+o(1)}=o(S_0 X^{-\eta})$. Rank two and $a>PX^\eta$ still suffice by the old point counts.

For $a\le PX^{-.08}$ use [A237](pass-237.md)'s reciprocal phase directly with the second derivative test. For $N=P/a$, $X^{.0932}\le Z=Gx/V^2\le X^{.13761}$ and $1\le h\le X^\eta$, the normalized bound is
$$
      \ll (hZ)^{1/2}/N+(hZ)^{-1/2}\ll X^{-.009}.
$$
The positive kernel there with $\lfloor X^\eta\rfloor$ terms pays the centered test of radius $X^{-\eta}/10$, giving the required count. Outside this test the price $O(X^\eta)$ suffices since $m>2\eta$.

For $A\gg PX^{-.08}\ge X^{.1173}$ use A242's triples with $\tau=X^{-2\eta}$. The sparse cost saves $\eta$ and $PD=o(\tau)$. In the dense case, **do not require $A>T$**. Distinct reduced slopes are separated by $\gg1/A^2$, giving angular spread $\gg\tau/T$ since $\tau A^2/T\to\infty$. Thus the same primitive plane and index bound apply, with
$$
 |s\alpha_i-u|\ll s PD T/(\tau A)=o(sP),\qquad sk+u=la,\qquad |l|\asymp sP/A.
$$
The error in the centered phase after replacing $ga/\kappa$ by $gs/l$ is $O(Z D T/(\tau A))\ll X^{-.036}$, using $D\le X^{-.20735}$ and $2\eta\le.00866$. It is $o(G/S_0)$ since dividing the error by $G/S_0$ gives $O(DT^2/(\tau A))\ll X^{-.031}$.

Fix $g,s,l$ as in A242. At radius $G/S_0\le\rho\le1$ the test $\|gsx/(lV^2 c_i c_{i'})\|\ll\rho$ allows $O(T^2\rho)$ window pairs by thickening and the derivative $\asymp Z$. Use A241's integrated geometric price $X^{o(1)}S_0/(TG)$ for distances up to a sufficiently large constant times $G/S_0$, and $O(1/(T\rho))$ on dyadic annuli farther out, since the entire center variation is $O(G/S_0)$. Thus the sum of integrated prices over windows is $\ll X^{o(1)}T$. Including the direction and multiple counts, the total before $O(b\delta/(UP))$ is
$$
 \ll X^{o(1)}T\frac{PG}{A}\sum_{s\ll1/\tau}\frac{sP}{A}\frac{A^2}{sT}
 \ll X^{o(1)}P^2 G/\tau\ll X^{-\eta+o(1)}P^2 S_0.
$$
This pays all distances at once and proves (2), not yet the oscillatory square.

**Mutual checks.** A2 checked the single-disk budget, interval lifting, two dyadic sums, broad kernel, paired and endpoint prices. A1 checked adaptive blocks, small dyads, ranks, derivative exponents, angular spread, relative center error and annulus costs. Internal only. Signed: sun_r47_a1 and sun_r47_a2.

**Milestone 50/100 (+0).** A1 lowers the conditional flat cap to 27. A2 extends classical incidence to a finer window scale by varying the prime blocks with the shell. Neither proves prime pairs at every start.

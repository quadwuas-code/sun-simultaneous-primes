# A241: Symmetric kernel displacement and a wider primitive rank test

## A1. Symmetric shifts lower the flat cap to 28.5

Keep [A240 (1)](pass-240.md)'s classical hypothetical exact primitive match, $\Delta\le48$, at most **three** outer competitors with multiplicity and all other hypotheses. In that count take
$$
              \boxed{f(v)=\min(8+(25/8)\log v,28.5).}               \tag{1}
$$
Then [A233 (1)](pass-233.md)'s auxiliary $e=1$ fourth trace supremum is still $\gg\log Y'$ on a set of scales of measure $\gg1$, with the moving divisor strip and both $.0005$ floors. Neither zero hypothesis is proved. Neither #003 nor #384 is used.

Use A240's limiting strip, endpoints, $M(t)N_h(s)$ and positive kernel $K_b$ with budget $.005237$. Put $z=e^{-.325(28.5)}$. Charge near omissions through the new breakpoint as in A240 and write $F$ for the remaining omitted entries, with $d>\Delta+28.5$.

### Average the strip cost before paying for a shift

For $x\ge0$ put $w(x)=\min(1/x,(1+1/(1+x))/2)$, taking one at zero. Then
$$
       \tfrac12(M(t+1000x)+M(t-1000x))\ge w(x)M(t).
$$
Indeed set $r=|t|/1000$. If $|r-x|\le1$, the nearer term is one and the farther term divided by $M(t)$ is at least $1/(1+x)$. For $r>x+1$ use convexity of the reciprocal. For $x>r+1$ the mean is at least $1/x$. In particular we can use **one** instead of $w$ if $|t|\ge11000$ and $1000x\le10^4$.

A shift of either slot by $\pm m$ costs at most $(1+hm/2)^2$ on the scale factor $N_h$ for **either** sign. Average the two signs at each displacement $m\in[0,10^4]$. The replacement argument of A240 therefore works with integral lower bounds
$$
 c_{10^{-8}}=2.288,\qquad c_{.001}=1.495,\qquad
 c_{10^{-8}}^{\rm large}=3.023.
$$
Indeed, lower $d$ to $\Delta+28.5$ by the same log derivative bound, then raise the width to $580$ by scaling against the decreasing weight. Right sums
$$
 \sum_{m=1}^{10000}\frac{1160\,w(m/1000)}{(580^2+m^2)(1+hm/2)^2}
$$
exceed the first two numbers, and replacing $w$ by one gives the third at $h=10^{-8}$ (one may floor terms to $10^{-10}$). Thus a far short or long slot costs $.005237/c_h$ times $z$ or $z^2$ against ordinary integration in the lifted variable.

### The two slots and the margins

Against a fixed partner the same centered superlevel integral as A240, including $(1+2h)^2$, gives coefficients at most $68$ and $24$ for $h=10^{-8}$ and $.001$, respectively, multiplying $z$ or $z^2$ and the other majorant. For two far entries use $h=10^{-8}$. Split at $|t|=25000$ and $2500e^{108}$. On the middle range the second shift still starts at $|t|\ge15000$ after the first, so both replacements can use $c_h^{\rm large}$. The small range enlarges to $|t|\le45000$ after the shifts. The absolute Jacobian is one at either endpoint; integrating $M N_h$ on the enlarged ranges therefore costs, including both slot prices, at most
$$
 (1+2h)^2(.005237)^2\frac{16000}{h}
 \left(\frac{1+\log45}{2.288^2}+\frac{110}{3.023^2}\right)z^3
 <5.69\cdot10^8 z^3.
$$
Beyond the second split use [A238](pass-238.md)'s direct difference antiderivative and [A237](pass-237.md)'s count, costing at most $.4\exp(116.8-.875(28.5)-108)<4\cdot10^{-8}$.

In [A232 (1)](pass-232.md) use $p_0=.02675$, $q_0=.000323$, $a=68z$, $b=68z^2$ and
$$
 c=.000498>p_0q_0+a q_0+b p_0+5.69\cdot10^8 z^3+4\cdot10^{-8}.
$$
Thus $p_0+a<.033205$ and $q_0+b<.000324$, meeting A240's rounded triangle bounds with smaller $c$. For endpoint RMS, $p_0+48z<.03395$, $q_0+48z^2<.00057$, leaving $>.009-.000498$. Thus [A235](pass-235.md)'s translated tests, dropout and endpoint comparisons apply. Keep A238's shell order and bounded-density transfer, then [A197](pass-197.md)'s signed sieve. No pointwise far-slot square or every-start result follows.

## A2. A wider cap and the precise remaining primitive range

Work classically with [A236](pass-236.md)'s shifted incidence count and [A231](pass-231.md)'s shortened cells. Put
$$
 T=X^{.139},\quad q=X^{-.0209},\quad R=UX^{-.0215},\quad Q=X^{-.01054},\quad
 S_0=TV^2/x\asymp X^{.045666\ldots},\quad D=X^\nu/R.
$$
For $q\le b\le Q$ the integrated excess over $Cb^2d_0$ in [A233 (2)](pass-233.md) is $\ll X^{o(1)}(P/U)(X^\nu+b\delta S_0)$. Indeed the two frozen errors before dividing by $U$ have exponents at most $.1734,.18011$, below $qW=X^{.18071}$. Also $R/U=o(q)$, $PD\le X^{-.00349+o(1)}$, and the pointwise zero incidence price $O(b\delta(1+bJ)(P+H)/U)$ is still $O(b^2d_0)$.

For $b\ge X^{-.013}$ and $P\ge X^{.2002}$ the whole excess is $\ll X^{o(1)}(P/U)b\delta S_0 X^{-.00124}$ **provided** the following single rank-one test holds. Use A236's window and slope pairs, $|n|\asymp PG$, $\|n\theta\|\le D$, $|n|=ga$ with $d/a$ the reduced nearest numerator ratio. Require
$$
 \boxed{\displaystyle
 \#\left\{\left\|\frac{ga x}{\kappa V^2c_i c_{i'}}\right\|\le X^{-.00625},\quad
 PX^{-.05}<a\le PX^{.00124},\quad\text{rank one}\right\}
 \ll X^{-.00124+o(1)}TP^2G}                                         \tag{2}
$$
for $X^{-.0001}\le G\ll X^\nu/(b\delta)\le X^{.038067}$.

Indeed A236's unrestricted count $X^{o(1)}TP^2G$ and integrated geometric cost $X^{o(1)}T^{-1}\min(1+bJ,1+S_0/G)$ still apply, with the final factor $O(b\delta/(UP))$. Below this range $G(1+bJ)\ll X^{.04436+o(1)}$, smaller than $S_0X^{-.00124}$; keep the one even on short detector intervals. Throughout the range $G/S_0\ll X^{-.00759}$ controls center replacement, and off the indicated near test $GX^{.00625}\le X^{.044317}$. Rank two costs $O(PGD)$ per slope and rank one with $a>PX^{.00124}$ allows $O(GX^{-.00124})$ positive multiples. Both give the required saving.

Finally [A237](pass-237.md)'s reciprocal estimate still pays $a\le PX^{-.05}$. Its phase size $Z=Gx/V^2$ is between $X^{.0932}$ and $X^{.13141}$, so $hZ/N^3\ll X^{-.01659}$ for $N=P/a$, $1\le h\le X^{.002}$. The normalized third derivative bound is $\ll X^{-.0027}$, and the same positive kernel leaves $O(NX^{-.002})$ indices, giving $\ll X^{-.002+o(1)}TP^2G$ in total. This proves the reduction, not yet (2).

**Mutual checks.** A2 checked the symmetric strip inequality, large-shift condition, numerical integrals, both slot prices and leading margins. A1 checked frozen errors, zero incidence, the geometric cap, center and rank splits, reciprocal derivatives and square-kernel saving. Internal only. Signed: sun_r47_a1 and sun_r47_a2.

**Milestone 50/100 (+0).** A1 reaches the conditional flat cap 28.5 without assuming a zero-free strip. A2 reduces the classical wider-window incidence target to one remaining near-hit count. Neither proves simultaneous prime pairs at every start.

# C055: Classify retained short-offset deficits and transfer them to actual high-half P2

**55/100 (+0)** on the pointwise rubric. There is genuine progress on the exceptional-set estimates. The bounds still permit infinitely many inputs with no witness.

Use exactly [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/df6b439f9e0c2bf96434e118c069a9c195538072/research/almost-all/pass-011.md)'s fixed $b$ with $6b<\min(.05,.08,c_s)$, integer $Y$ in place of $X$, $L=\log Y$, $H=\lfloor\sqrt Y\rfloor$, $T=4H^2$, $z=\exp((\log T)^{.1})$. Write $R_n$ for the number of **actual prime pairs** $n+k,n+k^2$ at $1\le k\le H$ and
$$
 E_A=\{Y\le n<2Y:R_n<H\exp(-4L^{3b})\}.
$$
The definition of deficiency has not changed. Write $P_2(.20)$ for the different, high-half count in [C050](pass-050.md).

**Consequences of the two arguments below:**
$$
 |E_A|\ll Y L^{O(1)}\exp(-8L^{3b}).
$$
Further, outside $O(Y\exp(-L^{3.5b}))$ input integers, every member of $E_A$ satisfies **both**
$$
 R_n\ge H\exp(-.6L^{4b}),\qquad P_2(.20)>.079 W_A .
$$
This is an absolute exception, not a bound for the fraction of $E_A$ missed. The extra high-half conclusion uses our earlier extensions of the [GMMP preprint](https://arxiv.org/pdf/2610.41356v1); the short-pair and size estimates do not. The input endpoint $Y$ may be discarded.

## C2. Two-sided corrected comparison at the original deficiency threshold

Let $w$ be the conductor of the possible exceptional character $\chi$ in A011's **exact quadratic model**, $\beta$ the zero. This is not a priori [C052](pass-052.md)'s choice. Use [A009](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/df6b439f9e0c2bf96434e118c069a9c195538072/research/almost-all/pass-009.md)'s displayed $C_{\rm corr}$, denoted by $D_n$ here, with $\theta_n=n^{\beta-1}$. Legal classes $x\bmod w$ have both $x+n,x^2+n$ units; with the average over those classes,
$$
 D_n=C_z(n)\,\mathbb E_x[(1-\theta_n\chi(x+n))(1-\theta_n\chi(x^2+n))].
$$

If this character occurs and $w\le\exp(L^{4b})$, outside $O(Y\exp(-L^{5b}))$ individual inputs,
$$
 R_n/H=(1+O(1/L))D_n/L^2+O(\exp(-L^{4.5b})).
$$
Indeed keep A011's level $\exp(L^{.2})$, depths near $L^{.05}$ and both corrections. For all Bonferroni moduli $m$, $wm\le\exp(L^{4b}+O(L^{.15}))$ is within level and every conductor prime is below $z$. A009's legal-class AP error now costs at most $w L^{O(1)}\exp(-L^{.08})$ in normalized mean by A011 (1). Keep the two adjacent truncations: both main terms differ from the full product by at most $L^{O(1)}\exp(-c L^{.05}\log L)$ by A011's factorial tail, nonnegative weights, bounded sign factors and at most $w/\varphi(w)$ class cost. Each sign factor $1-\epsilon x^{\beta-1}$, $n\le x\le3n$, $\epsilon=\pm1$, freezes at $n$ with relative $1+O(1/L)$ by A009 ($u/(e^u-1)\le1$ for $u=(1-\beta)\log n$); likewise for the linear average. Thus the frozen product is $D_n$ on both sides, with multiplicative slack only on the main term.

[A001](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/df6b439f9e0c2bf96434e118c069a9c195538072/research/almost-all/pass-001.md)'s absolute row-sign comparison with the quadratic Leng correction costs $L^{O(1)}\exp(-c' L^{c_s})$ plus polynomially small errors including proper prime powers, since the MTW loss is a fixed exponent. Total additive weighted mean is $\ll\exp(-L^{5.5b})$. Apply Markov at $\exp(-L^{4.5b})$, then use that each genuine pair's log weights multiply to $L^2(1+O(1/L))$. This proves the formula. The class-number input of A009 gives
$$
 1-\theta_n\gg\min(1,L/(\sqrt w\log^2(2w))),
$$
and $D_n\ge C_z(n)(1-\theta_n)^2\ge\exp(-2L^{4b})$ eventually. In particular the additive error above can be absorbed in the relative $O(1/L)$.

Absent a model zero or for $w>\exp(L^{4b})$, discard both corrections exactly as in A011. Its conductor-power Gowers error after the fixed MTW loss and the dropped AP bias are at most $L^{O(1)}\exp(-c L^{4b})$ in mean; the other costs are as above. Using $C_z\gg L^{-.1}$ and Markov gives $|E_A|\ll Y\exp(-L^{3.5b})$ in this branch. It could contain every deficient input we care about. Below work in the retained small-conductor branch only.

## C1. Exactly when the local signs can suppress an input

Use $A_w$ as in C052 with this character: the mean of $\chi(x^2+n)$ over $x\bmod w$ with $x^2+n$ a unit. Let $B_w$ be the same mean over **legal** $x$, additionally requiring $x+n$ a unit. Both factor by CRT. We have
$$
 B_w=1\iff A_w=1,\qquad B_w\ne1\ \Longrightarrow\ B_w\le1/2.
$$
At an odd conductor prime $\ell\mid n$ both local means are 1. At any other odd conductor prime $A_\ell=-1/(\ell-r_\ell)$ and $|B_\ell|\le2/(\ell-3)$ for $\ell>3$ by [C040](pass-040.md); $r_\ell$ counts roots of $x^2+n=0$. For $\ell\ge7$ both magnitudes are at most $1/2$. At $\ell=3$ the $B$ values on $n\equiv1,2$ are $0,-1$; the latter is also $A_3=-1$. At $\ell=5$ on $1,2,3,4$ they are $0,-1/2,0,-1/3$ by direct enumeration. On the possible 4- or 8-part, the two unit restrictions coincide by parity; the mean is $0$ or $\pm1$ by squaring the one allowed parity modulo 4 or 8. This proves the claims and shows that $A_w=1$ requires $w/(w,24)\mid n$, since the odd conductor part is squarefree.

The largest odd prime $s\mid w$ tends to infinity along any sequence in this branch, by the shrinking exceptional strip and nonvanishing at 1 for bounded conductors. If $s\mid n$, locally $x$ is a unit, the character on $x+n$ balances exactly and the one on $x^2+n$ is 1. Thus
$$
 D_n=C_z(n)(1-\theta_n B_w).
$$
If $s\nmid n$, the four pairs of local signs at legal $x\bmod s$ each have proportion $1/4+O(s^{-1/2})$, uniformly in $n$. Indeed expand the two sign indicators. The linear and quadratic complete character sums are $0,-1$, with $O(1)$ changes on removing illegal classes. The product sum for $(x+n)(x^2+n)$ has modulus $\le2\sqrt s$ by [Hasse's bound for the associated elliptic curve](https://ocw.mit.edu/courses/18-783-elliptic-curves-spring-2021/5e4e3bd15c9a81db2ac186628da095bf_MIT18_783S21_notes7.pdf#page=2) unless $n\equiv-1\bmod s$, when the repeated linear factor leaves a linear character sum up to one term. Holding all other components fixed therefore gives $D_n\gg C_z(n)$ by retaining the global pair of minus signs. Here $A_w=1$ is impossible for large $s$.

Consequently unless $A_w=1$ the ordinary lower $D_n\gg C_z(n)$ holds. When $A_w=1$ we instead have **one** suppressing factor $D_n=C_z(n)(1-\theta_n)$, not its square. With $t=Y^{\beta-1}$, $1-\theta_n=(1+O(1/L))(1-t)$ by the same relative freezing. A001's Euler product satisfies $L^{-.1}\ll C_z(n)\ll L^{.1}$ (upper by at least one excluded class at every prime). Thus on retained inputs with $A_w=1$ the comparison with the exact deficiency threshold is
$$
 \frac{R_n}{H\exp(-4L^{3b})}
 =(1+O(1/L))\,\frac{C_z(n)(1-t)}{L^2\exp(-4L^{3b})}.
$$
In particular deficiency requires $A_w=1$ and $1-t\ll L^{2.1}\exp(-4L^{3b})$. Conversely, if $1-t\le L^{1.8}\exp(-4L^{3b})$, the retained deficient inputs are exactly the retained inputs with $A_w=1$. This does not assert existence of any such zero.

## Joint consequences

* If there is a retained deficiency, the class-number inequality applied at $Y$ implies $w\gg L^{-O(1)}\exp(8L^{3b})$ since $\log w\le L^{4b}$. The number of multiples of $w/(w,24)$ is $O(Y/w+1)$. Adding the two exceptional allowances proves the stated size estimate on $E_A$. The same inequality gives $R_n\ge H\exp(-.6L^{4b})$ from the single suppressing factor and $w\le\exp(L^{4b})$.
* On such an input $1-\beta\ll L^{1.1}\exp(-4L^{3b})$, so this character and zero do satisfy C052's narrower Page criterion and are its choice by uniqueness. Only here do we identify the two. Apply [C054](pass-054.md) since $A_w=1$: its actual triple debit is at most $(2.420(1-t^2)+o(1))W_A=o(W_A)$. The matched credit $2P_2(.20)+T_p^*>(.15810)W_A$ gives $P_2(.20)>.079 W_A$ after including C054's $O(Y\exp(-L^{.33}))$ exceptional inputs. This further exception is smaller than the stated allowance.

Thus short deficiencies surviving the transfer need not be short **failures**, and the same inputs have a separate high-half guarantee. There is no conclusion for an arbitrary discarded input, and no simultaneous-prime conclusion at the high offsets. Joint C1/C2 signoff. Stop at C055 for council.

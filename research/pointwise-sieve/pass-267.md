# B267: Remove low-order primitive labels and isolate four-factor overdraw

**R50 Persistent. Team B 45/100 (+0) on every-start prime pairs.** [B266](pass-266.md), [Council 260](handoff-260.md). The first result concerns actual prime progressions on one whole cell. The second uses the separate, deeper short-cell hypothesis. Their signs are not added.

## B1. Low-order characters cannot carry the named-row obstruction

On the actual whole high cell and coefficients of [B266](pass-266.md) (167), a classical pointwise deletion is possible **even if every moving-root test at that name was bad**. A label is a primitive character, counted once at its own conductor $r=tg$. On a dyad $R\le r<2R$ keep the tiny-prime split at $X^\epsilon$ fixed in that pass. Write $g=g_0g_1$, $g_0$ comprising those primes below $X^\epsilon$. Then $g_0\le X^{.0004}$ and $\omega(g_1)\le .6484/\epsilon$. Write $\chi_1$ for the component of $\chi$ on $g_1$, with order one if $g_1=1$.

**Sparse labels, with arbitrary selection.** On each dyad the absolute contribution of any $N$ distinct labels to (167) is
\[
 \ll X^{o(1)}\frac{\sqrt N}R
         \left(\frac{X+R^2}{X}\right)^{1/2}
 \ll X^{o(1)}\sqrt{N/X}. \tag{169}
\]
Indeed $|H_g|\le\tau(g)$, $|B_g|\le X^{o(1)}$ by B266, and $\varphi(g)^{-1}\ll X^{o(1)}/R$ since $t\le L^J$. The normalized true full-cell sequence has squared mass $O_W(L^2/H_C)=X^{-1+o(1)}$; apply the ordinary primitive large sieve from [B017](pass-017.md) and Cauchy. The last inequality uses $R\gg\sqrt X/L^K$, not a lower cutoff at a fixed power below $1/2$. This also bounds arbitrary bounded modifications of these labels, even when chosen after seeing their contributions.

**Count the orders instead of postulating zero locations.** For a positive integer $h\le X$ the number of **all** characters on a prime $p$ of order dividing $h$ is $(p-1,h)$. For $U\ge2$,
\[
 \sum_{p\le U}(p-1,h)
   =\sum_{d\mid h}\varphi(d)\#\{p\le U:p=1\bmod d\}
   \le U\tau(h)
\]
by counting the positive integers $(p-1)/d$. Consequently for products of at most $.6484/\epsilon$ distinct primes with product $\le Y$, summing the product of these multiplicities costs at most $Y X^{o(1)}$ for $1\le Y\le X$. Split each prime into dyads, note that a nonempty box has product of upper endpoints $\le2^{O_\epsilon(1)}Y$, and use $\tau(h)^{O_\epsilon(1)}L^{O_\epsilon(1)}=X^{o(1)}$. Include the empty product. This bounded-factor step is why the size of the entire tiny-prime block was recorded before estimating anything.

For fixed $t,g_0$ allow all $\varphi(t)\varphi(g_0)$ choices there. Taking $Y=2R/(t g_0)$ for $g_1$ and summing over $t\mid D$ and $g_0\le X^{.0004}$ gives at most $R X^{.0004+o(1)}$ labels for each $h$. In particular those with
\[
                     {\rm ord}(\chi_1)\le X^{.9995}/R
\]
number $\le X^{.9999+o(1)}$ per dyad. By (169) one may discard their whole contribution at $O(X^{-.00005+o(1)})=o(V_D)$ on **each original name**. This includes every real character and every character of total order at most $X^{.351}$ because $R\le X^{.6484}L^J$. No hypothesis about an exceptional zero was used or excluded in the arithmetic model.

Thus a row meeting both hypotheses of (166) still needs the negative correlation below $-.0076V_D$ on the retained high-order labels alone (below $-.0236V_D$ with the additional whole high failure). It cannot be concentrated on $X^{1-\delta}$ labels for any fixed $\delta>0$. This is a necessary property of the signed discrepancy, not a proof that high-order characters cancel or that such a row is impossible.

## B2. Exactly when the two-factor dropout overdraws the genuine site

Use the **weighted alternative** (168) on its own upgraded cells. Let $\mathcal A_4$ be the genuine squarefree four-factor outputs on that support with at least one eligible two-prime $v$. Write $M_4(Q)$ for the part of $D_5$ at such a site before applying $\mathcal L_I$. Put $D_{3:5}$ for the rest of $D_5$, indexed by the number of quotient factors. Compare the *unchanged* [B251](pass-251.md) signed site debit $R$ with $M_4$, not with a single prime-divisor mark.

Each eligible $v$ uses two primes $\le X^{.502}$. At least one remaining prime exceeds this threshold since $\log_X(Q/v)>1.459$. If there are just two small primes, $M_4=R=\log(Q/v)$ since both quotient factors exceed the penalty cutoff. Otherwise write the three small prime exponents as $A\le B\le C$ and $N=\log_X Q$. Let $i$ count pair sums $\le.502$ and $j\ge1$ pair sums in $(.504,.540]$. Then
\[
 \boxed{\quad M_4>R\quad\Longleftrightarrow\quad i+j=3
         \quad\text{on the three-small part of }\mathcal A_4.\quad}       \tag{170}
\]
All these $R$ are strictly positive. Indeed $R/L$ is $2N-A-B-C,\ N-C,\ A$ respectively for $i=0,1,2$. If $i+j<3$ and $i=0$, two selected sums together contain all three logs at least once, and one alone also costs less than $R/L$ after taking the complementary log. If $i=1$ and $j=1$, its selected sum contains $C$, proving the bound as every $\lambda\le1$.

For a mark with sum $x$ and omitted small log $u$, the other factor is above $.502$, so with $\beta=.889-x$ its exact weight is
\[
  \lambda=1-\frac{(\beta-u)_+}{5\beta-1.1111}
    \ \ge\ .5+.45u.
\]
For $u<\beta$ the expression increases in $u$ with slope $>1.22$; at $u=.0464$ its minimum over $\beta\in[.349,.385]$ occurs at $.349$ and is $>.522$. For $u\ge\beta$ the inequality is immediate. If $i+j=3$, the excess $M_4/L-R/L$ always exceeds $.014$:
* At $i=2$, the one term is at least $.522(1.459)$ and $A\le.251$.
* At $i=1$, the two weights on $N-A-C$ and $N-B-C$ use omitted logs $B,A$. Their excess over $N-C$ is at least $(.45(1.459)-.5)(A+B)>.014$.
* At $i=0$, all three $u\ge(2(.504)-.540)/2=.234$, hence $\lambda\ge1-(1-.234/.385)/1.816>.783$. The three terms total at least $3(.783)(1.459)$ while $R/L\le 2(2.001)-3(.504)/2$.

Consequently on the **extended physical union** with genuine four-factor sites counted just once, (168) gives
\[
 W_I+\mathcal L_I[1_{\mathcal A_4}R]
   >.0080LV_D-D_{3:5}-\mathcal L_I[1_{\mathcal A_4}(M_4-R)_+].
\]
The last term is supported exactly as in (170), not on every composite quotient. This is **not** a price for the original $W_I$ alone. The four-factor sites are disjoint from that true prime-quotient sector and retain the original high taper and loss sign; one cannot credit overlapping marks twice. No density of these exceptional configurations is inferred.

**Mutual checks.** B2 checked the conductor grouping, sparse-label energy and count of small orders on the non-tiny component. B1 checked the actual four-factor terms, endpoint margins, omitted-prime factor and distinction between the two physical lists. Internal checks only. Signed: sun_r50_b1 and sun_r50_b2.

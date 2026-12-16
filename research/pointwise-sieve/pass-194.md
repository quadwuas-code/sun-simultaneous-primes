# B194: A shorter high test and exact reflected prime patterns on genuine hits

**R37 Persistent. Team B 45/100 (+0) on every-start prime pairs.** Both lanes use the [external #003 Dirichlet strip including zeta](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28), not #384 or a local replay. Notation is separate.

## B1. An adaptive high test entirely below exponent .85

Keep [B193](pass-193.md)'s $T,L_0$ and true prime rows. Form $J$ just like $H_{.420}$ except allow the stop for $Y(s)$ to depend on the grouped tiny factors. At [B185](pass-185.md)'s first successful level write $m$ for the whole tiny pattern. Choose $v_*$ by these rules:

* At the top level with $m=1$, round $s$ up to the first of $.491,.501,.511,.521,.531$ (only needed for $Y(s)\ne0$).
* At the top level with $m>1$ take $.546$ if $\log_n m\le.015$ and $.561$ otherwise.
* At later levels take $.5635$.

Set $c=.850-v_*$ in the prefix test. The choice does not vary with the tiny **subset** or middle selection. In every contributing second term, $s\le v_*$, so the retained total is at most $.850-b=.84875$. First terms are unchanged. Every first failure has middle total $>c-a\ge.2065$ and changes no low term. Therefore $J$ still requires a selected middle prime and $\beta<r\le.84875$. On #003,
$$
 \boxed{\limsup_{\epsilon\downarrow0}\limsup_{n\to\infty}|T-L_0-J|<.000875.} \tag{82}
$$

Indeed repeat B193 with $D=.9999-v_*$ since $v_*$ also covers the pre-middle **prescribed** exponent in [B189](pass-189.md), including any witness. For each $v_*$ in the given order, B193's same $N=16000$ recurrence at this pair $(D,c)$ gives upper bounds
$$
\begin{array}{c|rrrrrrrr}
 p=0&.07890&.10818&.14713&.19852&.26594&.40777&.61959&.66393\\
 p=1&.07710&.10548&.14398&.19624&.26728&.42163&.64837&.69461
\end{array}
$$
Use B193's parity maximum and triangle areas in the first five columns and combined costs on the last three as there. The four expenses are $<.000380,.000488,.0000022,10^{-8}$ respectively. Rounding by the *selected* $s$ with $m>1$ would generally spoil the translated-difference argument.

Thus $.00231$ on this **shorter, different** signed $J$ would suffice for the non-gap target by [B191](pass-191.md), not automatically for Council 190. For the latter, (81) and (82) give $\limsup_{\epsilon\downarrow0}\limsup_n|H_{.420}-J|<.001026$ after signed summation; $.00128$ on $J$ would suffice, but is more stringent than the original model benchmark suggests. Neither bound on $J$ is established.

## B2. Genuine pairs with the reflection a product of prescribed primes

Keep [B193 (B)](pass-193.md)'s parameters. Write $M=n-k$, $P=n+k$, $Q=n+k^2$. A prime on a sum means $k\in I\subseteq[H]$ an interval test of length $\ge H/R$, $k\equiv c\bmod r$, $r\le R$, and **both** $P,Q$ prime. Require
$$
                  ((n+c)(n+c^2)(n-c),r)=1.
$$
Let $N_w$ be this hit count restricted to $P^-(M)>w$. Fix B152's source parameter $z$ sufficiently large once and for all. Use the **same** reference on every target factor box for the row and test:
$$
 \mathcal U=\frac1{V_w}\sum_{P^-(M)>w}' Z(M)/\mu,\qquad
 Z(M)=\#\{p\mid M:p\in\mathcal S\}.
$$
By [B191](pass-191.md) and [B192 (B1)](pass-192.md) through the full $.119$ cutoff,
$$
     \mathcal U\asymp N_w/V_w\gg H/(R^2L^{O(1)}).
$$
Indeed the primes dividing $2n(n+1)$ are absent automatically, the remaining primes of $r$ are excluded by the test, and the mean of $Z/\mu$ differs from one by $\ll z^{-1/2}+o_z(1)$. In particular this is not an assumed asymptotic for $N_w$.

Use $J_i$ for B193's prime intervals and $m_i=\sum_{p\in J_i}1/p$. For every fixed $D>0$, off $O(XR^{-D})$ starts, simultaneously over the tests above and any $R^{O(1)}$ prescribed boxes satisfying B193,
$$
 \boxed{\displaystyle
  \sum_k'\ \sum_{\substack{M=p_0\cdots p_j q,\quad p_i\in J_i\\
                  p_0,\ldots,p_j,q\ \text{distinct primes}}}
     \log q
         = \mathcal U\left(\prod_{i=0}^j m_i\right)(1+O(R^{-D})).}       \tag{B}
$$
These are ordered representations. Overlaps of tag intervals do not warrant counting each hit just once. The fixed parameter bounds in B193 can be taken from any fixed finite list.

### Why the full harmonic argument transfers

For either $f_i$ from B193 divide by a common $R^{O(1)}$ bound on the enlarged shell, giving a one-bounded input $f$. We justify using [B190](pass-190.md)'s unlabelled conclusion afresh. The only arithmetic step needed in the [B186](pass-186.md) first-large-order argument is that the dual
$$
 D_0(x)=\mathbb E_{k\in[H]} A(x-k^2)u(x-k^2+k)f(x-k^2-k)
$$
has negligible Fourier supremum (every fixed power saving in $R$), uniformly for arbitrary one-bounded $A,u$ on the same padded tile. This follows by [B167](pass-167.md)'s linear-output calculation: use
$Q=n-n^2+P^2/2+M^2/2$, $P+M=2n$. In chunks of $H$ to $2H$ starts, the interval cutoff on $k$ costs $O(\log H)$, the two unrestricted transforms cost $O(H)$ together by Cauchy, and the $M$ transform is $O(HW_0^{-F})$ for any fixed $F$ by B193's degree-two estimate at $Y=5H$. The $M$ interval has length at most $3H$, so one good anchor among its preceding $H$ starts suffices by the subprogression convention. An exceptional chunk thus consumes $H$ bad anchors. By bounded overlap, chunks missing such an anchor cover at most $O(XW_0^{-4})$ starts taking the anchor saving large enough; delete tiles with more than $W_0^{-1}$ exceptional fraction. Elsewhere the total normalized Fourier cost is $O(W_0^{-1})$ for $F\ge2$.

If the correlation with any bounded quadratic output is not negligible on those tiles, [B184 (B1)](pass-184.md) at modulus one tested against the dual itself forces a large fixed-order norm while $U^2$ is negligible. The first-large-order argument of B186, graph construction [B187](pass-187.md) to [B189](pass-189.md) and eight-variable contradiction of B190 use only those two facts, the displayed form of $D_0$ and boundedness of the three inputs. In particular **no** multiplicative identity for their old $f_{d,z}$ is invoked. The deletion here remains negligible since $R^{O(1)}=W_0^{o(1)}$. Undoing the normalization costs only another fixed power of $R$.

Take the actual prime indicators. The interval and label insertion, sign alignment and grid argument of B190 now give $\sum_k' f_i(M)\ll H R^{-F}$ for an arbitrarily large fixed $F$, simultaneously off $O(XR^{-D})$ starts. Explicitly use mesh $\lfloor H/R^G\rfloor$ with $G$ larger than $F$ plus the input bound exponent plus two, and Markov at $H/R^G$ with a saving sufficient for all $O(R^{2G+2})$ grid tests and the prescribed boxes. Since extraction primes exceed $w$, $(A_s*\mathcal R)(M)=1_{P^-(M)>w}Z(M)/(\mu V_w)$. Adding the two centered comparisons therefore gives (B) with possible repetitions and $\Lambda_w(q)$ in place of the prime weight.

### Removing prime powers is cheap on starts, not assumed pointwise

Put $\sigma=\sum b_i<1$. Each terminal cofactor is $\gg X^{1-\sigma}>w$. With $\xi=\min(a_*,(1-\sigma)/2)/2$, repeated prime tags or a repetition of a prime terminal factor force $p^2\mid M$ at $p>X^\xi$. But for a terminal power $q=p^h$, $h\ge2$, the base need not exceed $X^\xi$ when $h$ is large. We therefore **separate** terminal powers instead. Counting tagged products $t\le X^\sigma$ with bounded multiplicity and summing $O(L\sqrt{X/t})$ powers per $t$ costs $O(LX^{(1+\sigma)/2})$ integers. After removing those powers the terminal factor with nonzero weight is prime, contributing $\log q$. For repetitions among the remaining prime factors, $\ll X^{1-\xi}$ integers suffice by summing $2X/p^2$. Each integer belongs to at most $H$ starts, and all weights and multiplicities are $R^{O(1)}$. Thus even after Markov at $H/R^F$ and union over boxes the exceptions are absorbed. Taking $F>D+4$ after any normalization losses proves (B).

For example, choose the first prime in $(X^{.011},X^{.019}]$ and either no other tag or one in $(X^{.2},X^{.3}]$. The last prime is larger than the tags, and each representation is unique. Mertens gives positive limiting reciprocal masses, so **each** of the two exact orders, two and three, occurs on $\gg\mathcal U/L$ true-hit offsets with $P^-(M)>X^{.01}$. This supplies both signs on an even rougher population, not a claim that all such hits split equally, that $M$ itself is prime, or that any exceptional start is covered.

**Mutual checks.** B2 checked the adaptive cut, invariance under grouping, all eight prefix recurrences and triangle costs. B1 checked the normalized convolutions, bounded-overlap anchor deletion, harmonic transfer, simultaneous test costs, terminal power debit and uniqueness in the examples. Internal only. Signed: sun_r37_b1 and sun_r37_b2.

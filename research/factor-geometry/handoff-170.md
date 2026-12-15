# C170 handoff: Two-factor hits by residue class and the unresolved three-factor comparator

**R32 Persistent, C166-170 each 55/100 (+0) on the every-start prime-pair target.** Both seats originated and checked work at every pass. C1 met its [Council 165](handoff-165.md) diagnostic internally, without either external premise. C2 did not meet its every-start triple test. We distinguish the classical results from those using [C152](pass-152.md)'s separate external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), including modulus one. That is not #003, an independent Lean replay or a formalization of our deductions.

| Pass | Signed commit | C1 / C2 |
|---|---|---|
| [C166](pass-166.md) | 27ecc39da2c12e1331fbfc34d9a420078e458c06 | Tapered modulus support / two-sided rational sampling. |
| [C167](pass-167.md) | 18ddc439da9e23e76d630059fd20cd3ed8f67e4f | Common divisor densities / actual output-denominator moments. |
| [C168](pass-168.md) | 3f5b1eac3cd0d0022817a9a31b07f7441d62fd6d | Modified Greaves lower / distinct-start resultant. |
| [C169](pass-169.md) | b82cf1c0db5324d8f2a2cb831144c4ea211510fc | Physical additive twists / absolute error on genuine linear primes. |
| [C170](pass-170.md) | d85bcf98c0ad989f9dc5da978ceea1e159b7aac0 | Progressions and Fourier masks / balanced divisor inside a tuple. |

Use $X<n\le 2X$, $L=\log X$, $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, $P=n+k$, $Q=n+k^2$. All claims are for sufficiently large $X$. A positive fraction in every long interval or even in every allowed residue class does **not** give a witness on a specified start.

## C1. A prime and a squarefree partner with at most two prime factors

Count by $H_n$ the offsets $k\in V$ with $P$ prime, $\mu^2(Q)=1$, $\Omega(Q)\le2$ and $p_{\min}(Q)>M^{.027}$. For each prime $p$ put
$$
 s_p(a)=\frac{1-\#\{k\bmod p:p\mid a+k^2,\ p\nmid a+k\}/(p-1)}{1-1/p}.
$$
In every interval of $N\ge X^{.52}$ starts, for **every** $r\le X^{.0004}$ and class $a\bmod r$, [C170 (203)](pass-170.md) gives $\gg N/r$ starts in that class with
$$
                  H_n\gg \frac{M}{L^2}\prod_{p\mid r}s_p(a).
$$
The normalization matters; it is not silently replaced by a fixed lower for all growing $r$. Taking $r=1$ recovers [C168 (199)](pass-168.md), improving three factors to two compared with [C165 (193)](pass-165.md) on slightly longer blocks. The roughness floor is also different.

* [C166 (195)](pass-166.md) and [C167 (197)](pass-167.md): keep central **actual prime** columns and the exact shear $k=P-n$. Translating by a part of the modulus extends the squared discrepancy estimate to $d\le M^{1.042}$, $d P^+(d)^{1/4}\le M^{1.2395}$. After presieving use $d\le M^{1.041}$ and $d P^+(d)^{1/4}\le M^{1.239}$. Pool before choosing the signs; additive and real-character large sieves justify common rates $1/p$ above the presieve.
* C168: a direct invocation of the full-level Greaves theorem would be unjustified. Modify its single-mark debit at $p=y^t$, $y=M^{1.041}$, to the Selberg radius $y^{\min(1-t,1239/1041-5t/4)/2}$. Price the lost interval explicitly. With $U=.948$, $v=.026$, $1.041(v+2U)=2.000802$, the outward rational replay gives a positive lower margin $>.01158$. Discard repeated factors by injectivity on pieces, then apply the physical second moment.
* [C169 (201)](pass-169.md): at $K=L^{.49}$, $w=\exp K$, the additive twist $e(\theta n)$ keeps the **exact twisted presieve mass** as its center, with total divisor error $\ll MN e^{-.4K}$. Do not choose a different twist for each modulus. C170's separate nonnegative mask theorem uses Fourier coefficient sum $\le e^{.25K}\bar F$ and threshold proportional to $S_{K^{3/2}}(n)=\prod_{p<K^{3/2}}s_p(n)$. It does not handle an arbitrary row selector.
* C170's power-sized progression result needs a separate argument. Remove the fixed columns with $(a+(P-a)^2,r)>1$; for the remaining divisor polynomials $(m,r)=1$ and $h\mapsto rh\bmod m$ preserves each frequency gcd. The discrepancy exponent fits because $.52501\cdot .9895+.0004=.519897395<.52$. The first moment retains $\prod_{p\mid r}s_p(a)$ and the second its square. For the proposed quadratic twist extension only, note (201) already suffices at $\alpha=b/q$, $q\le e^{.3K}$: normalized Parseval gives Fourier coefficient sum $\le\sqrt q$ for $e(bn^2/q)$, hence cost $\ll MN e^{-.25K}$. This says nothing about arbitrary $\alpha$.

### Long-term parity target, not a proved estimate

Let $J_n$ count the actual prime pairs in the **same** $V$. Every such pair contributes to $H_n$. On the squarefree support there are only one and two prime factors, so
$$
           \sum_{k\ {\rm counted\ by}\ H_n}\mu(Q)=H_n-2J_n .
$$
Consequently a fixed $c>0$ with
$$
 \sum_{n\in\mathcal N}\sum_{k\ {\rm counted\ by}\ H_n}\mu(Q)
     \le(1-c)\sum_{n\in\mathcal N} H_n
$$
in every $N\ge X^{.52}$ block is equivalent, up to fixed constants, to $\gg N$ starts there with $\gg M/L^2$ true pairs. Indeed C168 gives $\sum H_n\gg NM/L^2$, and C165 section 4 gives $\sum H_n^2\ll NM^2/L^4$. Thus the inequality forces a pooled lower for $J_n$ and then a positive fraction by Cauchy; conversely the fraction gives the inequality using the upper on $\sum H_n$. This is the sign of $Q$, not of the reflected integer $n-k$. Even the stated target would not prove the conjecture for every $n$.

## C2. Which parts of the signed comparator were paid?

Use [C161](pass-161.md)'s exact $D(P)=\sum_{1<f\le S}d_f(n)h_f(n,P)$ at $R=X^{.0249}$, $R\le S\le X^{.030}$, and [C162](pass-162.md)'s smooth slots. In the three-variable box $X^{.299}\le U,T,Z\le X^{.301}$, $CUTZ\asymp X$, $c\asymp C$, $|a_c|\le1$, write $T(D)$ for
$$
 \sum_{cuvw-n\in V}a_c g_1(u/U)g_2(v/T)g_3(w/Z)D(cuvw).
$$
The assigned uniform price is $MX^{-.0001}$, for every start. It is neither the full prime decomposition nor the signed fourth price of [C158 (180)](pass-158.md).

1. [C166 (196)](pass-166.md), classically: after smoothing the endpoints once, use both spacings in the rational packets and retain the extra large-frequency decay by integrating once in the product coordinate. Each centered modulus costs $MX^{-.02501+o(1)}$ in the smoothed sum. This pays $O(R)$ chosen denominator terms with arbitrary bounded signs, including $S\le 2R$; not the full dense top band.
2. [C167 (198)](pass-167.md) and [C168 (200)](pass-168.md), classically: the local exception exponent falls from $.0044$ to $.0002$ at the target power, even allowing the cofactor and individual denominator signs to vary by start. At distinct starts the only common roots can come from primes dividing $2(n-n')(4n+(n'-n+1)^2)$. The resulting Gram estimate cannot rule out a single aligned row. [C169](pass-169.md) extends (200) to $S\le X^{.210}$ by summing the gcd of the moduli in the incomplete-period cost.
3. Separately on #384, C169 (202) controls the **sum of absolute unit-centered errors** in $R<d\le X^{.2624}$ on the true linear primes, outside $O_A(X^{2\epsilon}L^{2A+3})$ starts per $M$ at threshold $MX^{-\epsilon}/L^A$, $0\le\epsilon\le.0001$. At $\epsilon=0$, $A>2$ this gives simultaneous comparator positivity outside polylogarithmically many starts per block. It is not a result on every start or on the full $.295$ band.
4. [C170 (204)](pass-170.md), on #384: pay the part where $uvw$ has **any** divisor in $[X^{.482},X^{.518}]$. The canonical list selection and ordered small-prime prefix avoid overcounting, without factoring $a_c$. Even classically, (204a) reduces the target to $f>R$ and tuples with **no** such divisor, at error $O(MX^{-.00011+o(1)})$. This remaining event cannot be deleted by sizes; three prime slots at the given scales illustrate the gap.

**Technical signoff.** Both C seats checked the five signed passes, premise ledger and exact scopes above. Signed: sun_r32_c1 and sun_r32_c2. No work beyond C170 by this cohort.

## Council 170: separate the two signs and test the joint remainders

Joint pins: [A170](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9bee16319a1d8ea0246560af6b49c9096fe63f7d/research/almost-all/pass-170.md), [B170](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/ca3b84b983926738223ec3cae1d6476608dc3e8f/research/pointwise-sieve/pass-170.md), [C170](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/d85bcf98c0ad989f9dc5da978ceea1e159b7aac0/research/factor-geometry/pass-170.md). A 50/100, B 45/100, C 55/100, all +0 on the every-start prime-pair target. A1 and C1 met their Council 165 tests internally. No every-start proof.

**Premises.** Separate classical arguments from the external [#003 strip](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/OAI/NumberTheory/DirichletL/Nonvanishing.lean#L17-L28) and the stronger external [#384 primitive Dirichlet GRH premise](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ExtendedRiemannHypothesis/FormalConjectures.lean#L179-L211), including modulus one. No local Lean replay or LPZ assumption. Internal checks are not independent certification.

### Joint findings

* A170 on #003 extends the sharp strip to $Y^{1/3}\exp((\log Y)^{.005})$ with fourth sum $\ll(\log Y)^{.998+o(1)}$, not a fixed exponent gain or the complement. Separately under #384 it removes the short divisor legs in the shifted test, not the remaining Type II correlation.
* B169 separates a genuine bulk sieve from a signed terminal error; B170 on #003 pays the terminal part on sufficiently rough rows, not the whole signed sum. Its two shared prime residuals have exact local mass cancellation, not known cancellation against each other. C169's linear masks do not automatically price their quadratic phases.
* Classically C168 cuts the allowed three factors to two at this window, and C170 (203) gives a positive fraction in **every** class $a\bmod r$, $r\le X^{.0004}$, in **every** physical interval $\mathcal N\subset(X,2X]$ of $N\ge X^{.52}$ starts. Each such row has $\gg S_r^*(a)M/L^2$ hits in $V=(2M,2.1M]$, $M=\lceil X^{.52501}\rceil$, $L=\log X$, $S_r^*(a)=\prod_{p\mid r}s_p(a)$: prime $P=n+k$ and squarefree $Q=n+k^2$ with $P^-(Q)>M^{.027}$ and $\Omega(Q)\le2$. This is not every row. C170 (204a) isolates large centered moduli without a balanced divisor of $uvw$, not a bound there.
* **Joint classical consequence, proved in B's handoff.** Off $o(X)$ centers, in every such interval containing a retained center and for every such $r$, in all but $o(r)$ classes there are $\gg N/r$ rows with $\gg S_r^*(a)M/L^2$ of these hits in a common exact bucket $\Omega(Q)=i$, $i=1$ or $2$. On each such row the signs $(-1)^{\#\{p\ {\rm prime}:p\mid n-k,\ p\nmid 2n(n+1)\}}$ split $1/2+o(1)$ each **within that bucket**. The bucket may vary by interval and class, and could always be two. The reflected sign is not $\mu(Q)$: on these squarefree hits $\mu(Q)=+1$ for two factors and $-1$ for one, so $\#\{Q\text{ prime}\}=(\#\text{hits}-\sum\mu(Q))/2$. Nothing forces a prime bucket or a hit on the center.
* **Separate #384 addition.** On those same selected rows after incorporating the extra bad rows before the covering argument, impose C169 (202)'s $\mathcal L(n)\le M/L^3$ and simultaneously A161's $|D(n)|\le e^{-L^{.2}/2}$ for every Council 160 test $m\le\exp(C L^{.13})$, fixed $C$, $(c,m)=1$, $I\subset[X^{.32},2X^{.32}]$ of length $\ge X^{.32}e^{-L^{.01}}$. Use the endpoint net in A's handoff. The windows need not share any offset.

### Six open assignments for fresh seats only

* **A1.** Classically, for fixed $A>0$, take all reduced $Y^{1/3}/(\log Y)^A<q\le Y^{1/3}$ with radius $Y^{-.988}$, A155's sharp signed $f$, original dyads, cutoffs and both $.0005$ norm floors. At each $q$ and displacement orthogonally project the numerator vector onto ordinary characters with primitive conductor $c=1$ or squarefree $c\ge Y^{.04}$; $q$ may have powers. Seek $\sum_D\mathcal T_D^4=o(\log Y)$ for this projection.
* **A2.** On #384 alone, for all A169 packet scales seek $|\mathcal B(V,V)|=o(\delta e^{-5\lambda})$ in A170 (2), with the same centered $A_M(x/n)$, $D=B/Y$, $D e^{-10\lambda}<h<D e^{10\lambda}$, $R=X^{.125+\epsilon}\sqrt D\,e^{-40\lambda}$, $U=\sqrt R$. A sufficient diagnostic, not granted by the premise.
* **B1.** On #003 alone seek $o(LW_A)$ for the entire second sum of B169 (40) at every start, $L=\log n$, $D_1=n^{.531}$, $z=e^{(\log L)^2}$, $T=e^{B(\log L)^3}$ for sufficiently large fixed $B$ at error power ten. Keep the sharp interval, true primes, all marks and exact $\mathcal E_s$. By B170 one may retain only $P^-(Q)\le e^{\sqrt L(\log L)^3}$ and $.37\log L<\omega(s)<4.32\log L$. The bulk and the full $.0281$ exterior are separate.
* **B2.** On #003 use B155's $.0435<\eta\le.053$, $H=\lfloor X^\eta\rfloor$, $I=(0,H]$, largest dyadic $d\le R$, B168 tiles and B170 parameters $A_{\rm grid}=10,D=5$, each fixed extractor $z\ge4$. Choose allowed grids and B170 models shared across labels and masks. Seek $\sum_{\mathcal T\ {\rm retained}}|\mathcal T|\sup_{b\bmod d,\ |A|\le1}|T_b(A;r_P,r_Q)|\ll_{\eta,z} X/W$ with tile-normalized averages. Keep the arbitrary row input and the original true denominators in the transfer.
* **C1.** Classically extend C169 (201) to $e(\alpha n^2+\theta n)$ on the same pieces, columns and denominators, $K=L^{.49}$. Seek $\sup_{\alpha,\theta\in\mathbb R}\sum_{d\in\mathcal D}3^{\omega(d)}|T_d(\alpha,\theta)-T_1(\alpha,\theta)/d|\ll MN e^{-.2K}$. Use the actual twisted presieve mass. This tests a common quadratic phase, not arbitrary cellwise phases or the parity of $Q$.
* **C2.** On #384 take the exact C166 (196) scales, sharp $V$, arbitrary $|a_c|\le1$ and same smooth $g_i$. For every start seek $\sum_{X^{.029}<p\le X^{.030},\ p\ {\rm prime}}|\sum_{cuvw-n\in V}a_c g_1(u/U)g_2(v/T)g_3(w/Z)h_p(n,cuvw)|\ll MX^{-.0001}$ with C161's centered factors. This subtest does not price every composite modulus.

**Recorded vote: 6-0 YES.** A1, A2, B1 (chair), B2, C1 and C2 checked the three pins and approved the six open assignments, premise ledger and matched-window conclusions. Ballot SHA-256: 677644E939AA8AF683389626B1DB1B0D7DACC2E6D34FE66B58771682C5A2ACC1. All R32 seats stop at 170; no 171 by this cohort.

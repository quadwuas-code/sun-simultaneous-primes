# XR002. An all-start near miss survives deleting every witness on sixth powers

**Pinned sources.** A = [Almost-all](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/4855279aea41572cfc7bbba89dd65d31aef860c3/research/almost-all), B = [Pointwise Sieve](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/91b12bbf368d9070694ae20645ef93549ba60737/research/pointwise-sieve), C = [Factor Geometry](https://github.com/quadwuas-code/sun-simultaneous-primes/tree/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry). A001 means the numbered pass-001.md at that A pin; likewise B and C. Each section keeps its own source notation.

**Reading ledger.** All three lanes in each seat's inclusive block, in full: XR1 002-003; XR2 044-045; XR3 086-087; XR4 128-129; XR5 170-171; XR6 212-213. No missing file. New scheduled coverage 36; cumulative 54/750. Other cited passages are targeted checks, not extra coverage. In particular the B045 and B050 handoffs motivated the signed test in section 2. All results here are internal deductions with the cited inputs, not independent verification of those inputs.

## 1. A global all-factor stress test (XR1, challenged by XR2/3/4/6)

For ordinary primes put $T_a=\{p:p=u^a+j^2,\ u,j\in\mathbb Z,\ u\ge2,\ j\ge0\}$. Then $\#T_a(x)\ll x^{1/2+1/a}$, counting up to $x$. In this section $a=6$.

**Positive statement about ordinary primes.** For every sufficiently large $n$ there are $\gg X'V\gg n/\log^3 n$ offsets $n/2<k\le n$ for which $P=n+k$ is prime and $Q=n+k^2$ is squarefree, $z$-rough, with $\Omega(Q)\le8$, and **neither $P$ nor any prime factor of $Q$ belongs to $T_6$**. Here $X'$ counts ordinary primes in $(3n/2,2n]$, $z=(X')^{1/28}$, $f_p=\rho_n(p)/(p-1)$ and $V=\prod_{p<z}(1-f_p)$ as in B001/B017. At sixth powers we can insist on composite $Q$ with at most seven factors. On composite outputs we can simultaneously require $s=b+c-2k>n/\log^{10} n$ for least factor $b$ and cofactor $c$: C001-C003 bound the discarded offsets by $O(n(\log\log n)^2/\log^4 n)$ even before the extra filters. In C003 this uses $\sum_{d^2\mid4n}2^{\omega(d)}/d\ll(\log\log n)^2$, not a generic subpower loss.

**Baseline and exceptional geometry.** Use B001-B002 with linear-prime endpoints $3n/2,2n$, including their rebased count $X'$; taking a subinterval of a finished lower bound would not suffice. The same exponent slack and B003:13-19/B013 weighted prime-distribution argument apply, and B005/B007 remove repeated large factors at negligible cost. This gives the lower before erasing labels. The identical argument permits fixed endpoints $.6n<k\le.8n$ with its own $X',z,V$; all the following estimates also apply there.

At a perfect square start use B017:5-11,15-38,55-77. On this same high window, the squarefree rough count is at least $(.99973-o(1))X'V$, prime $Q$ costs at most $.260 X'V$, and on fixed positive exponent bands the $f_p$ masses tend to $dt/t$ in $t=\log_n p$. The square-start law is essential; the arbitrary-kernel exception does not justify this step. For the narrower fixed endpoints, the same proofs have only the two linear-prime endpoints and $X'$ changed, with $\log Q=2\log n+O(1)$ unchanged.

On squarefree rough outputs use
$$
  8-\frac{\log_n Q}{.4}
     -\sum_{z\le q\mid Q,\ q\ {\rm prime}}(1-\log_n q/.4)_+ .
$$
It is at most $3+o(1)$, and positivity forces at most seven factors. For a marked prime in exponent bin $[a,b]$ use the actual-prime Selberg upper on the other divisors below $z$ with radius $R=n^{(.49-b)/2}$. Combined moduli $qR^2\le n^{.49}$ are paid after summing marks by B003:13-19 and B013 (the moderate band is not needed in that proof). The normalizer times $V$ is the probability that the independent product selecting primes $p<z$ with probabilities $f_p$ is at most $R$. Its expected log to base $n$ is $1/28+o(1)$ by the square law and the elementary $f_p\le2/(p-1)$ bound on the small tail. Markov bounds the reciprocal cost. Over consecutive cutoffs $1/28,.16,.28,.35,.39,.40$, the total marked price divided by $X'V$ is at most
$$
 \sum_{[a,b]}\frac{\log(b/a)-(b-a)/.4}{1-(2/28)/(.49-b)}+o(1)
 <2.03936+o(1).
$$
Squeeze the moving first endpoint by fixed bands. Thus even after subtracting all prime $Q$, the composite mass in units $X'V$ exceeds $.99973-.260-2.03936/3-o(1)>.059$ eventually. This pays the otherwise fatal zero right side below.

**Charge every deleted factor.** Deleted $P$ cost $O(n^{2/3})$. An erased prime $q\mid Q$ with $z\le q\le n^{4/3}$ costs in total $O(n z^{-1/3}+n^{8/9})$ by the two roots modulo $q$ and dyadic summation. For larger $q=u^6+j^2$ put $m=Q/q\ll n^{2/3}$, $u\le (2n^2/m)^{1/6}$. Then
$$
 k^2-mj^2=d=m u^6-n .
$$
If $d=0$, $k>0$ forces $m$ square, hence $m=1$ by squarefreeness. This would be a prime output at a sixth power, already excluded. For $d\ne0$, fixed $m,u$, at most $n^{o(1)}\sqrt{(m,n)}$ pairs occur. Indeed for $h=(k,j)$ we have $h^2\mid d$. After dividing by $h$, the primitive $j'$ is a unit modulo $|d/h^2|$ and $k'/j'$ is a square root of $m$ there (one class for modulus one). The C002-C003 prime-power bound costs at most $n^{o(1)}\sqrt{(m,n)}$ classes since $(m,d)=(m,n)$. For nonsquare $m$, ratios of $k'+j'\sqrt m$ in one class are positive integral norm-one units: both numerator coordinates after rationalization are divisible by $d/h^2$. Distinct values are therefore separated by a factor at least $(3+\sqrt5)/2$ in the increasing order, and there are $O(\log n)$ up to $3n$ (B005). For square $m$ factor $d$ instead. Summing gives
$$
 n^{1/3+o(1)}\sum_{m\ll n^{2/3}}m^{-1/6}\sqrt{(m,n)}
       \ll n^{8/9+o(1)}
$$
by majorizing the gcd weight by $\sum_{h\mid m,\ h\mid n}\sqrt h$. All losses are $o(X'V)$.

**What this tests.** Now declare only primes outside $T_6$ to be acceptable, with their powers the only nonzero entries of $\Lambda^*$. Keep ordinary factorization, congruences, local products and reference weights. Every sixth power $n=u^6$ loses every simultaneous-prime witness, including $k=0$, while the positive statement above survives at every sufficiently large start. B003's absolute remainder estimate also survives: each missing linear prime costs at most $\sum_{d\mid Q}\omega(d)C^{\omega(d)}=n^{o(1)}$ on the data side and $\prod_{p\le n^{.49}}(1+4C/(p-1))\ll_C\log^{4C}n$ for a unit change in the model count. A001-A003 short-window hit counts for $H\le\sqrt X$ lose at most $O(HX^{2/3})$ sites over the shell by fixing $k$, negligible even after any fixed log loss. Markov preserves their almost-all conclusions with smaller constants, under the same original inputs.

There is a column version: for $P\in(Y,5Y]$, $k\in(Y/3,3Y]$, $Q=P+k(k-1)$, a large erased factor gives
$$
 (2k-1)^2-m(2j)^2=4mu^6-4P+1 .
$$
The right side is nonzero modulo 4; replace the gcd with $(m,4P-1)$. Hence on squarefree rough outputs the same loss bounds hold uniformly with $Y$ in place of $n$ and floor $Y^{.0464}$. For prime $Q$ this is immediate even without a squarefree filter. Thus XR001's same-$P$ grid construction still works after erasure: start from the surviving narrower-window candidates, remove A135's bad columns as there, and each remaining column loses only power-small many shifted hits compared with $Y/\log^A Y$ for any fixed $A$. The joint upper sieve only decreases. This concerns the grid, not new pointwise claims for the auxiliary destination windows.

This is a countermodel to inferring the desired overlap from these output estimates alone, **not** a counterexample to Sun. For example $73=2^6+3^2$ is erased, so $\sum_{d\mid73}\Lambda^*(d)=0\ne\log73$. Ordinary convolution identities are not part of this model.

## 2. The archived smooth high-high remainder is paid, conditionally (XR2, checked by XR3)

B043:52-60 and B044 (1) take $W=F(P/Y)G(k/Y)$ for fixed smooth nonnegative factors of positive integral supported inside $(2.5,2.6)$ and $(1,1.05)$ respectively, $I=Y^2\int F\int G$, $\mathfrak S=\prod_\ell(1+1/(\ell-1)^2)$ over primes. Here $n=P-k$ and $Q=P+k(k-1)$. With $\Theta$ the log-prime weight, A135 (3), $j=1$, gives
$$
 \sum_kG(k/Y)\Theta(Q)=(2+o(1))Y G_*(P)\int G,\qquad
 G_*=\prod_{2<\ell\le\sqrt L}\left(1-\frac{\chi_\ell(1-4P)}{\ell-1}\right)
$$
for good odd $P$, $L=\log Y$. Use fixed step brackets then refine, since $\log Q=2L+O(1)$. The $O(Y/L^5)$ exceptional columns cost $o(I)$ trivially even with both logs. **This invokes A135's GMMP preprint input.**

The measure $\Theta(P)F(P/Y)/Y$ on units modulo $\prod_{2<\ell\le\sqrt L}\ell=Y^{o(1)}$ is dominated by a constant times uniform by the progression prime upper (or XR001's elementary Selberg upper). Under uniform units each increment has mean $1/(\ell-1)^2$ and second moment at most the same. CRT independence therefore gives mean square $O(1/z)$ for $G_*-G_{\le z}$ with any fixed smaller cutoff $z$. For fixed $z$ use PNT in fixed progressions; then let $z$ grow. The weighted mean tends to $\mathfrak S\int F/2$, the missing factor 2 exactly supplied by $\log Q/L$. Consequently
$$
 \sum_{P,k}W\Theta(P)\Theta(Q)\sim I\mathfrak S,\qquad
                \mathcal B_\eta=o(I)\quad(\eta>0\ {\rm fixed}).
$$
The second follows by subtraction in B044 (1), with its **signed** weights $\mu(e)\mu(d)\log e\log d$, $e\mid P$, $e>Y^{.399}$, $d\mid Q$, $d\notin\mathcal D$, $(e,d)\le Y^\eta$. It applies as well to B045 B2's full cutoff $d>Y^{1.014}$ and B048's matched later reduction on this identical support. It does not assert absolute cancellation termwise, a shorter-window extension, or a bound on one row. This resolves an old pooled test from later work, not a new theorem on designated starts.

## 3. One old failure test also fires on successful rows. Repair its phase (XR3/4, challenged by XR2)

Keep B086:7-17's exact ordinary high-half average $\mathcal F_n$ with B062's smooth $W(k/(n/2))$, actual $\Theta(P)$, $L=\log Y$, $C=C_z(n)$. On squarefree $Q$ with least prime at least $Y^{.08}$ set $w=5-\sum_{q\mid Q}\max(1,\log_Y q/.64)$ over primes and $\langle h\rangle=\mathcal F_n[1_{\rm support}(\log Q)h/1.875]$. Write $j=\Omega(Q)$, $w_+=\max(0,w)$.

Use A138 (2) and A139:70-109 with $\tau=.03$, adding four odd cells and stepping the fixed weight. With $t_i=\log_Q q_i$, $\log_Y q_i=2t_i+O(1/L)$. Boundary strips vanish in the fixed-shape limit; B074:45 handles repeated rough factors. **Preprint-dependent**, the normalized masses on dividing by $C$ are the ordered simplex integrals with floor $.04$ and clip $(1-\sum_i(1-t_i/.32)_+/1.875)_+$. Indeed the two log weights supply $2L^2(1+o(1))$, and $C=2S_*(n)(1+o(1))$ outside $O_D(Y/L^D)$ exceptions for arbitrary fixed $D$. To see the latter use B063:21-25 (factor 2 at 2; identical odd factors), A140:68-76,89-99 through $T=L^{D+12}$, then over $T<p\le z=Y^c$, $c<.1$ as in the B test, the centered increment sum has second moment $O(1/T+z^2(\log L)^2/Y)$ by complete CRT averaging and rounding. Markov at $1/L$ suffices; means and squares in this tail sum to $O(1/T)$. Fixed mesh errors are taken small enough for the strict margins below before $Y$ grows.

Prime mass is 1 in the limit. Triple mass $J_3$ admits a short reproducible bound. At least one coordinate exceeds $.32$; hence the triple clip is linear since the other two marks sum to at most $2(.875)/1.875<1$. For $f(t)=\log((.96-t)/.04)/t$, $g(t)=f(t)(1-t/.32)/(1-t)$,
$$
 J_3=\tfrac12\int_{.04}^{.92} f(t)\,dt
       -\frac1{1.875}\int_{.04}^{.32}g(t)\,dt .
$$
Symmetrize with $1/6$ on the full simplex, use $\sum t_i=1$ to remove a denominator in the constant term, then integrate the two unmarked slots at fixed marked coordinate. Both integrands are decreasing on their respective intervals. Right and left sums on 1000 equal bins each, with the displayed multipliers, give $(4.25247,4.28697)$ and $(2.19168,2.20236)$ as enclosing bounds; logs can be evaluated by twice the odd series in $(x-1)/(x+1)\le11/12$ through degree 399 plus its geometric tail. Thus $2.050<J_3<2.096$.

Since $w_+=0$ for $j\ge5$, the relative test in B086 (1) on these **successful** starts is
$$
 C^{-1}\langle(\cos(\pi j/3)+1/2)w_+\rangle
       =1-J_3/2+o(1)<-.025.
$$
Its coarse inequality holds too since $\langle w_+\rangle/C\ge1-o(1)$. Instead borrow the B087 eighth-root phase, not its product weight:
$$
 \psi_j=1-\sqrt2\cos((j-3)\pi/4),\qquad
 C^{-1}\langle\psi_j w_+\rangle=1-(\sqrt2-1)J_3+o(1)>.131 .
$$
On orders 1 through 4 the coefficients are $1,0,1-\sqrt2,0$. **Every actual failure has nonpositive score** by support, without preprints. The revised score has the right typical sign; the first unpaid step is positivity on the actual possible exceptional rows. No inference there follows from typical success. This replaces the flat diagnostic suggested by A086-A087 with a matched test, not a transfer of C086-C087's different medium window.

## 4. Reverse the linear sign without losing the quadratic label (XR4, checked by XR3)

Use C128-C129 (122), $M=\lceil X^{.52501}\rceil$, $V=(2M,2.1M]$, an interval $I\subset(X,2X]$ of $H$ starts with $H/(M\log X)\to\infty$. Given $\delta>0$, off at most $\delta H$ targets $t\in I$, there are $\gg_\delta M/\log^2 X$ distinct $j=k-1$, $k\in V$, with **both** $t-j,t+j^2$ prime. Each pair is a forward hit at $n=t-2j-1$, $k=j+1$.

Take slopes $0,1,2$, $h_0=1_I$, $h_2(x)$ the sign of the total model discrepancy at $t=x-1$, zero outside $I$ trimmed by $5M$ at both ends. Then $t=n+2k-1$, $P=n+k=t-j$, $Q=n+k^2=t+j^2$. Every relevant $k$ occurs for every trimmed target. Thus (122) controls absolute target errors on scale $HM$ in its iterated limit. For the fixed wheel repeat C125:146-150 on the left, endpoint $t-2M+1$, length $M/10$ (rounding costs $O(\log X)$ per class). The local product is identical by $j\mapsto-j$, its inverse has bounded mean. Choose the threshold for $\delta$, then wheel, then $X$. This uses C's original prime inputs, no #003. Unlike the fixed-$P$ moves in XR001 we now have the correct quadratic value at the target but its only nonnegative offset is $j$ and the needed **other** linear value $t+j$ is untested. In the original high half there is an even stronger separation: $k=\lfloor\sqrt Q\rfloor$ since $n<2k$, so there cannot be two high-half starts sharing that $Q$.

## 5. Large exceptional sets can have distinct good surrogates (XR5, checked by XR6)

Classically, take the C170:7-23 interval of $N\ge X^{.52}$ starts and $G=\{n:H_n\ge cS(n)M/L^2\}$, $L=\log X$, $K=L^{.49}$. Here $H_n$ counts actual prime $P$ and squarefree $Q$ with at most two factors and least prime $>M^{.027}$ in $V$; $S$ is the C170 local product. Fix a common denominator $r$. For any set $E$ of density $\alpha\ge\exp(-L^{.30})$, there is a subset $E'\subset G$ of size $\gg |E|$ whose normalized averages differ from those of $E$ by $O(\epsilon)$ simultaneously for
$$
 e((a/r+\beta)n^2+\theta n),\quad r(1+N^2|\beta|)\le M^{.0017},\quad
 a\in\mathbb Z,\quad \theta\in\mathbb R,\quad \epsilon=L^{-.15}.
$$
This is one surrogate set, not one set per test. It need not intersect $E$.

Indeed C170:51-60 works for nonnegative $F$ represented by such atoms with exponent $.0018$, coefficient sum at most $e^{.25K}\mathbb EF$: invoke C171 (205) on each piece (smaller $N$ only helps), multiplying by $1/S$ costs $e^{o(K)}$ in linear frequencies only. Thus $\mathbb E[F1_G]\ge c_0\mathbb EF$, with means over the whole interval. For a convex mixture $h$ of rotated real parts of the stated tests, $|h|\le1$, and $-1\le t\le1$, use B169:83-108's relative polynomial with error $1/4$ for the logistic of $\lambda(h-t)$, $\lambda=3\epsilon^{-1}\log(1/(\alpha\epsilon))=O(L^{.45})$. Degree $O(L^{.45}\log^2 L)$ and coefficient mass $e^{o(K)}$ suffice. Products retain the common denominator and add the errors $\beta$, fitting $.0018$. The polynomial $F$ is at least $3/8$ for $h\ge t+\epsilon$, at most 2 everywhere and at most $2\alpha\epsilon$ for $h<t$. If $\mathbb EF<\alpha\epsilon$ pay it directly; otherwise the selection bound applies. Hence
$$
 \Pr_E(h\ge t+\epsilon)\le
 \min(1,C_0\Pr(G\cap\{h\ge t\})/\alpha)+O(\epsilon).
$$
Choose $C_0$ large. The main term is the tail of a probability measure greedily filling $G$ from largest $h$ under cap $C_0/(\alpha N)$. Integrate, apply finite minimax to mixtures, then compactness of the capped measures: a single measure $\mu$ matches all these complex tests within $O(\epsilon)$. Select each $n$ independently with probability $|E|\mu(n)/(2C_0)$. Bernstein's inequality for size and real and imaginary sums, on an $\epsilon/(100X^2)$ net in both phase coefficients modulo 1, costs $O(X^4\epsilon^{-2})\exp(-c'\epsilon^2 |E|)=o(1)$. Normalize by the realized size. This is neither a prime-pair theorem nor a way to recover the actual start from its surrogates.

## 6. A larger deletion for the aggregate tests only (XR6, checked by XR5)

Use $T_3$ instead of $T_6$. No every-start P8 assertion here. Counting pairs gives $O(x^{5/6})$ through $x$, and $O(\sqrt X+hX^{-1/6})$ in any interval of length $h$ inside $[X,4X]$: the sum of $\lfloor(x-j^2)^{1/3}\rfloor$ over $0\le j\le\sqrt x$ is a constant times $x^{5/6}$ plus $O(\sqrt x)$ by monotone integral comparison and rounding.

* With $C_R$ fixed, B212 (B)'s translated Mellin estimate survives lowering $\Lambda$ to $\Lambda^*$ under its original #003 input. Deleted coefficients are $O(\log X/X)$ on $O(X^{5/6})$ sites including powers. Expand the squared integral of length $2X^{.705}$; the off-diagonal kernel is $O(X/|m-m'|)$. AM-GM gives cost $O(X\log X\sum|a_m|^2)\ll X^{-1/6+o(1)}$ uniformly in translations and classes. In B213 (B), keep the original convolution $G$ and arbitrary bounded $v$: fixing $k$ and one erased label at $n\pm k$ costs in total $HX^{5/6+o(1)}$. Take any smaller saving than $\min(\kappa,1/6)$.
* Section 5 survives requiring every displayed prime, including each prime factor of $Q$, to avoid $T_3$. Deleted $P$ cost $O(\sqrt X+MX^{-1/6})$ per row. Deleted factors $M^{.027}<p\le M$ cost $O(M^{.9955})$ by roots and dyadic summation. For $p>M$ the cofactor $d\le5M$. Within a C171 piece of length at most $.02M$, $Q$ is injective by square gaps, so total loss is at most $O(\sum_{d\le5M}(5M^2/d)^{5/6})=O(M^{11/6})$, including $d=1$. Discard $O(M^{.934})$ rows per piece losing more than $M^{.9}$ such sites. Pieces have length at least $X^{.52}/2$, so their discarded fraction is power-small even under the $e^{.25K}$ weight budget. On other rows shrink $c$; the original threshold dominates all losses since $S(n)\gg1/L$. Original local factors and ordinary factorization are retained.
* For clarity, $L^*(s,\chi)=L(s,\chi)\prod_{p\in T_3}(1-\chi(p)p^{-s})$ shares zeros and poles in $\Re s>5/6$ by absolute convergence of the extra product. Only zero-list facts in that region transfer, not a functional equation, #384, or A171:60-66's ordinary coefficient identity. At $17=2^3+3^2$ that identity already distinguishes the two predicates. A212-A213 zero or detector arguments cannot simply be rerun on a different arithmetic.

**Six-seat decision.** Retain the matched smooth cancellation, the phase repair and the factor-by-factor obstruction; test future arguments against the genuine coefficient identities or a genuinely new same-row constraint. Internal scope checks by XR1-XR6, not external certification. No designated all-start prime-pair gap closed: A 50, B 45, C 55, each +0 on the existing obligations.

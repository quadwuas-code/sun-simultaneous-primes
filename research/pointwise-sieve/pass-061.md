# B061: Exact sparse-mask diagonal and a relative split-composite reduction

**45/100 (+0).** Each worker derived and checked a separate argument. The first locates a loss in a specific method, not a large signed error. The second is conditional on a very close exceptional zero, whose existence is not asserted. Neither proves the conjecture.

## B1. Recenter at the exact local product; a sharp diagonal obstruction on the failure mask

Use [B060](pass-060.md)'s $H=\lfloor Y/L^{1700}\rfloor$, $R=L^{1700}$, $D=L^{800}$, $L=\log Y$, $W_k=W(k/H)$, $W_0=\sum_k W_k$, $W_2=\sum_k W_k^2$ (both sums $\asymp H$). Write $p=n+k$, $Q=n+k^2$. In $Y<n\le2Y$ let $F_s$ denote starts with **no** pair at $1\le k\le\lfloor\sqrt Y\rfloor$, and $F_{\rm all}\subseteq F_s$ those with no witness anywhere. For any fixed $A$, **every** start, and
$$
 J_R(x)=\prod_{\ell\le R}(1-1/\ell)^{-1}\mathbf1_{P^-(x)>R}
$$
(the product is on primes, the indicator applied once), one has
$$
 \sum_k W_k\Theta(p)J_R(Q)
 =W_0 C_R(n)+O_A(HL^{-A}),\qquad
 \sum_k W_k J_R(p)J_R(Q)
 =W_0 C_R(n)+O_A(HL^{-A}).                                      \tag{1}
$$
This is a **change of projector**, not pointwise control of the sharp $M_DM_R$ truncation in B060. It pays both the model error and the linear-prime replacement against this rough quadratic model *on the exact mask*, even for a singleton.

Indeed in the first sum apply Bonferroni through consecutive orders near $\log L$ to the primes $\ell\le R$ dividing $Q$, in the second to those dividing $pQ$. In the complete model their probabilities are respectively $\rho_n(\ell)/(\ell-1)$ and $\nu_n(\ell)/\ell$, using [B001](pass-001.md)'s reduced roots and B060's union roots. The total is $O(\log\log R)$; the consecutive bracket difference at order $h$ is at most $(O(\log\log R))^h/h!$, smaller than any inverse power of $L$. All moduli are $\le R^{O(\log L)}=Y^{o(1)}$. In the second sum rounding costs $Y^{o(1)}$ in total by $3^{\omega(d)}$ roots and smooth partial summation. In the first sum use the arbitrary-log weighted Bombieri-Vinogradov estimate of [B013](pass-013.md) with $\le2^{\omega(d)}$ unit roots and partial summation in the smooth weight. Equivalently, average its endpoint bounds against the absolute derivative of the weight, of bounded total mass; $Y/H=O(L^{1700})$ is absorbed by increasing the fixed saving. Restoring Mertens normalizers gives (1) since $\nu_n(\ell)=1+\rho_n(\ell)$. In particular $1/\log R\ll C_R(n)\ll\log R$ uniformly.

Write $Z_E=W_0\sum_{n\in E}C_R(n)$ for $\varnothing\ne E\subseteq F_s$. If $E\subseteq F_{\rm all}$, either the genuine quadratic sum with rough linear weight $\sum_{n\in E,k} W_k J_R(p)\Theta(Q)$ is $<Z_E/2$, or the mixed residual
$$
 \sum_{n\in E,k} W_k(\Theta-J_R)(p)(\Theta-J_R)(Q)
 \le -(1/2-o(1))Z_E.
$$
This alternative follows by expansion, **not** by a new prime lower bound. A global saving may miss both alternatives on $E$.

**Why the original Cauchy bound fails even before bounding off-diagonals.** For either $f=\Theta-M_D$ as in B060 or $f=\Theta-J_R$, and arbitrary $|b_n|=1$ on $E$, zero elsewhere, we have the asymptotic
$$
 \sum_m\left|\sum_k W_k b_{m-k^2} f(m-k^2+k)\right|^2
 =(1+o(1))|E| L W_2.                                             \tag{2}
$$
The diagonal has that size by the prime number theorem with log savings on the linear interval, since $\log p=L+O(1)$, $J_R\ll\log R$, and $\sum_k W_k^2|M_D(n+k)|^2\ll H\log D+D^4$. The last bound follows by completing two Ramanujan sums: the diagonal complete contribution is $W_2\sum_{d\le D}\mu^2(d)/\varphi(d)\ll H\log D$, and each of the $O(D^2)$ normalized products costs at most $O(D^2)$ in rounding. Cross terms are smaller by Cauchy.

For each ordered **distinct** pair $n,n'\in E$, the equation $n'-n=(k-k')(k+k')$ gives $|k-k'|\le Y/(2H)$ and at most one solution per signed difference. Thus at most $O(R|E|^2)$ ordered off-diagonal collisions occur. Their total is $O(R|E|^2 D^2)=o(|E|H)$ even with the trivial $|f|\ll D$: [A011](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0711b780bc336a5429640c0dade4f4ef55e5aed2/research/almost-all/pass-011.md) gives $|F_s|\ll Y\exp(-L^b)$ (a possible endpoint costs one). This proves (2). In particular the full-interval Cauchy **budget**, multiplying (2)'s square root by $\|\Theta\|_{\ell^2[H^2,5H^2]}\asymp H\sqrt L$, exceeds $Z_E$ by a factor $\gg (L/\log R)\sqrt{H/|E|}$. This is a lower bound on the budget, not on the signed error. Almost every slot on this exact sparse population is alone at its quadratic output. Cancellation between different starts at the same output cannot rescue this Cauchy step.

## B2. A pointwise reduction of the aligned positive composite debit

Use [the council](handoff-060.md)'s hypothetical Page character and $\Delta=1-t^2$, with $\Delta\le L^{-4}$, $w\mid n$. No assertion of such a zero. In the high half retain **actual prime** $p=n+k$ and **squarefree** $Q=k^2+n$ with $P^-(Q)\ge Y^{.10}$. Put
$$
 M_n=\sum \lambda_\chi(Q)(\log Q)/2,\qquad
 D_n=\sum_{Q\ {\rm composite}}\lambda_\chi(Q)(\log Q)/2
$$
on these rows. Then $M_n-D_n=T_n$: at every retained row $k$ is a unit modulo $w$ since $p>w$, so $\chi(Q)=\chi(k^2)=1$. On the squarefree support the composite weight vanishes unless **all** prime factors have sign $+1$; when all are positive it is $2^{\Omega(Q)-1}\log Q$.

Write the split factors in increasing order $q_1<\cdots<q_j$. Uniformly for **every** such $n$, the part of $D_n$ with
$$
 q_1q_2\le B=Y/(\Delta L^3)
$$
is $O(\Delta H_n/L)$. In particular **all $j\ge4$** are paid, as $q_1 q_2\le\sqrt Q\le 3Y<B$. Only split semiprimes and split triples with $q_1q_2>B$ remain. In these triples $q_3\le5Y\Delta L^3$. This is not a lower bound for $M_n$ or a bound for the remaining debit.

Indeed [B056](pass-056.md)'s Page estimate on $[Y^{.10},5Y^2]$ gives
$$
 \#\{Y^{.10}\le q\le x:\ q\ {\rm prime},\ \chi(q)=1\}\ll\Delta x/L,\qquad
 \sum_{\substack{Y^{.10}\le q\le 5Y^2\\q\ {\rm prime},\ \chi(q)=1}}1/q\ll\Delta .
$$
The unit-class density on the positive half contains $1-u^{\beta-1}\ll\Delta$ throughout. The summed exponential error is absorbed by $w\le\exp(L^{.30})$ and B056's $\Delta$ lower bound; use partial summation. In particular $B=Y^{1+o(1)}$. For each pair the number of $k$ is at most $4(1+2Y/(q_1q_2))$ by CRT, even dropping primality of $p$ **only for this upper bound**. Summing the reciprocal part costs $O(Y\Delta^2)$. The rounding part costs $O(\Delta^2 B/L)$ by the first estimate at $B/q_1$ and the reciprocal estimate. The full weight is $O(L)$ because $j\le20$ eventually. Thus the claimed price follows from $H_n\gg Y/L^2$ by [B001](pass-001.md). It applies also after summing over any subset of the aligned failure set; there is no absolute exceptional-set error.

**Matching kernel audit.** If [B060](pass-060.md)'s excluded product character is principal, $\chi$ is the primitive character for $\mathbb Q(\sqrt{-n})$. Then $(1-\beta)\log n\ll\Delta\to0$ and [C019](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/023103b8d8f96c1b3b4030dbbce3e9781080f112/research/factor-geometry/pass-019.md) already gives genuine high-half pairs on every such input. This rules out an all-offset failure on that kernel, not a failure of the original **short** window. No inheritance of that argument on the other kernels is claimed.

Joint B1/B2 signoff.

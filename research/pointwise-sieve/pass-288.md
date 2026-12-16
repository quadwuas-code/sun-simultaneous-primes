# B288: Restrict the positive Gram spectrum and price all two-prime aliases

**R52 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 280](handoff-280.md). The two scopes are distinct; no cross-credit.

## B1. The squared test is lossless here, and only a small positive spectral subspace is unpaid

There is a useful strengthening of [B286 (204)](pass-286.md) on [B282 (197)](pass-282.md), **up to the same subpowers**. Use the exact physical frequency interval $I_d$ and $F_i$ of B280, with the constants at $p\mid d$ included. Form
\[
 K_{ij}=Z_d^{-1}\sum_{z\in I_d}\overline{F_i(z)} F_j(z),
 \qquad T_0=dN_d X^{-.0683},\qquad K=D_0+R_0+H .
\]
Here $D_0$ retains $A_i=A_j$ including the actual diagonal; $R_0$ retains distinct labels with $(P,A_i-A_j)>1$; $H$ retains the remaining entries. Use the entire admitted list before short-ratio or gcd cuts, preserving the true $a_i$. In particular $a^*Ka$ is the full Gram in $Z_d$ units. The symbols $T_0,D_0$ in this section are local to this matrix test.

* $K$ and $D_0$ are positive semidefinite. By divisor multiplicity and the $1/d$ product of constants at the common primes, $\|D_0\|\ll X^{o(1)}/d$. This suffices since $T_0\gg1$.
* By B282 each rough collision costs $\ll X^{-.0298+o(1)}$ per entry including the zero mode. The row count is $\ll X^{-.0464+o(1)}N_d$ **at every fixed first label**, so $\|R_0\|\ll X^{-.0762+o(1)}N_d$ by the row-sum bound. For $H$ the entrywise bound is $X^{-.05335+o(1)}$.
* Thus every negative eigenvalue of $H$ has magnitude $\ll X^{o(1)}T_0$ by positivity of $K$. For orthonormal eigenvectors $e_j$ with eigenvalues $\lambda_j>T_0$, the exact one-sided gate of B280 on these bands is equivalent to
\[
                  \sum_{\lambda_j>T_0}\lambda_j
           |\langle a,e_j\rangle|^2\ll X^{o(1)}T_0 N_d .            \tag{207}
\]
Indeed $\|a\|^2\ll X^{o(1)}N_d$, so all omitted terms are within the budget even in absolute value. The number of directions with $\lambda_j>Y T_0$, $Y\ge1$, is at most $X^{.0299+o(1)}/(dY)^2$ by $\|H\|_{\rm HS}^2\ll N_d^2 X^{-.1067+o(1)}$, while the maximum ratio is at most $X^{.01495+o(1)}/d$ by the row bound. These estimates do not control the projected mass of the original signed vector.

**Return to (204).** In B285's $\mathcal F$ take the real smooth interval weight of B284. Pairing $(i,i',h)$ with $(i',i,-h)$ conjugates the entire term, including the small transform and the leading part at each exceptional prime. The frequency cuts are symmetric and $R$ is odd, so $\mathcal F$ is real. The other B281–B284 deletions are bounded at the original scale. Positivity of $K$ and the $D_0$ bound imply $\mathcal F\ge-X^{-.0385+o(1)}$. Consequently the stronger-looking $|\mathcal F|^2\ll X^{-.077+o(1)}$ is **also necessary** for that one-sided gate here. The paid B286/B287 deletions may be made inside this squared test. Neither (207) nor the remaining signed covariance has been proved. Nothing about other scales or the high-by-long comparison follows.

## B2. Pay the actual two-prime alias with weighted one-, two- and three-factor tests

The full alias $\mathcal A_2$ in [B286](pass-286.md) on the **same** upgraded bins satisfies
\[
                            \mathcal A_2<.01727 .
\]
This concerns all positive multiples of seven, not just the low seventh-order term $D_7$. No independence of the marked factors and the count is used.

For each original two-prime mark write $D=d_v$ as in B286 and
\[
 U_j=\sum_{\substack{e\mid r\\\omega(e)=j}}(1-\log_Xe/\beta)_+,\quad
 W=U_1,\quad a(t)=\max(3,6-1.110/t),\quad A=a(\beta).
\]
All contributing extras have product at most $X^\beta$. Pointwise on the real squarefree rough list,
\[
 1_{D>0,\ 7\mid D}(\kappa W-1)
 \le (\kappa-1/A)U_1+U_2/(5A)+U_3/(20A).
\]
Indeed $A\ge\eta+1$ and $\eta<2.115$ give $\kappa>1/A$. It suffices on the selected count to show $U_2+U_3/4\ge5(W-A)$.

* For $D=7$ with at most six positive $w_p$ pad them by zeros to six. Then $U_2=\sum_{i<j}(w_i+w_j-1)_+\ge5W-15$. If all seven weights are positive and no prime is unseen, $W=7-\log_Xr/\beta\le6-1.110/\beta$ by $\log_XQ\ge1.999$.
* If all seven weights are positive and there is an unseen factor above $X^{.749}$, then $W\ge6-.3621/\beta>4.96$. Now $U_2\ge6W-21$, $U_3\ge15W-70$ by summing the affine weights before taking positive parts. Their combination exceeds $5W-15$ since $4.75W>23.5$.
* For $D\ge14$, pad to $D$ and use $W\ge D-1-1.1111/\beta>D-4.184$. Then $U_2\ge(D-1)(W-D/2)\ge5W-15$, since $(D-6)(D-4.184)-D(D-1)/2+15$ is positive and increasing from $14$.

**Directed price.** Keep B285's class, real linear prime, $\log r$, taper, $D_0=1.3/28$, $z=.0464$, nominal true low cut and small-block and cleanup rules. The $j$ ordered extras have harmonic measure $\prod du_i/u_i$ divided by $j!$. At $s=\sum u_i\le\beta$ upper-price the residual roughness through $z$ at exponent $.001+\beta-s$, shrinking the sieve through a third of this exponent when its ratio to $z$ is below three. Thus the charge $(1-s/\beta)$ multiplies B266/B277's upper factor $F$, not an asymptotic.

Here is one finite outward computation. Take B285's $U=10^{20}$ scale and upward log rule, $N=1000$, $\delta=(.385-jz)/N$. For $0\le k<N$ put $F_0(0)=U$, other initial entries zero, and compute for $i=0,\ldots,j-1$
\[
 F_{i+1}(k)=\sum_{r=0}^k
  \left\lceil F_i(k-r)\delta/(z+r\delta)\right\rceil .
\]
This upper-bounds harmonic boxes by left endpoints in each coordinate. On each of B284's $72$ cells $[l,h]$ take $b=.889-h$, $B=.889-l$. For $s_0=jz+k\delta<B$ put $t=.001+b-s_0-j\delta$. Use
\[
 K_k=c(1-s_0/B),\quad c=
 \begin{cases}1.001&t\ge7z,\\1.044&4z\le t<7z,\\1.188&t<4z.\end{cases}
\]
When $t<3z$ replace $K_k$ by the maximum of this value and
$3.563z(B-s_0)/(b(.001+B-s_0))$. This covers a crossing box in either direction since $(\beta-s)/(.001+\beta-s)$ increases in $\beta-s$. The upper counts only bound an integral on the actual low side: take true product boxes first as in B285. The finite numerical outer covers do not lower the real residual below $.001$.

Round $K_k$ upward as one rational. Multiply in order
\[
 .0005,\quad (2-l)/l,\quad \log(h/z-1),\quad D_0/z,\quad
 \sum_{k:\ s_0<B}(F_j(k)/U)K_k,\quad 1/j!,\quad c_j ,
\]
where $c_1=\kappa(b)-1/a(B)$ with $\kappa(t)=.68/(5-1.1111/t)$, $c_2=1/(5a(b))$, $c_3=1/(20a(b))$. Each rational factor including $c_j$ rounds up as one fraction and each multiplication rounds up including inside the sum. For $j=1,2,3$ the $68262,67662,66833$ index pairs give $497492179279660116,\ 1152746645715534760,\ 76332929668200750$ units. Their sum leaves room for arbitrarily small errors.

Together with B287, the **joint** residual of B286 lies between $-3.5(.01727+.01665)=-.11872$ and zero. This is not a bound on $H_{\ge6}$ alone because $L_{\ge6}$ can be positive. Nor is the cost an additional debit to subtract again from the same alias list.

**Mutual checks.** B2 checked the PSD diagonal, uniform rough-collision rows, Hilbert–Schmidt rank and necessity of the squared test on (197). B1 checked the true alias inequality across all count cases, nonnegative charge coefficients, residual sieve directions and directed harmonic convolutions. Internal checks only. Signed: sun_r52_b1 and sun_r52_b2.

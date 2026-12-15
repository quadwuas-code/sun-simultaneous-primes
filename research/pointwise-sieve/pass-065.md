# B065: Genuine high-half prime pairs in the suppressed classes, conditional on a close Page zero

**45/100 (+0).** This is a conditional internal deduction using the spectral preprint in B062. Existence of such a zero is not asserted. The result is a positive fraction in each class, not a witness for every input. The two parts use the identical prime and offset conditions in the aligned case; B1 spells out the residue extension. Both seats stop at 065 for council.

## B1. A positive fraction of the same starts, with many successful offset classes

Assume [B064](pass-064.md)'s possible Page zero, $w\le\exp(L^{.30})$, $\Delta=1-Y^{2(\beta-1)}\le L^{-4}$. Use $D_*=\Delta Yw/(\varphi(w)^2 L^2)$. For **each** residue $a\bmod w$ put
$$
 \mathcal N_a=\{Y<n\le2Y:n\equiv a\bmod w\},\qquad
 \mathcal B_a=\{b\bmod w:((a+b)(a+b^2),w)=1\}.
$$
Then for every $b\in\mathcal B_a$ with $\chi(a+b)=-1$, a positive fraction of starts in $\mathcal N_a$ each have $\gg D_*$ offsets $n/2<k\le n$ in class $b$ with **both** $p=n+k$ and $Q=n+k^2$ prime. Moreover a positive fraction of starts in $\mathcal N_a$ each have this conclusion for a positive fraction of **all** classes in $\mathcal B_a$ simultaneously. All proportions here are uniform positive constants. The new case is $\chi(a+b^2)=+1$, in particular the suppressed starts $a=0$, for which $|\mathcal B_0|=\varphi(w)$. At $a=0$ this gives $\gg\Delta Yw/(\varphi(w)L^2)$ genuine high-half pairs per such successful start.

**First transfer on the suppressed class.** Let $C^*_{n,b}$ count genuine pairs with this offset restriction. For $a=0$, $\chi(b)=-1$, B2 below gives
$$
 \sum_{\mathcal N_0} C^*_{n,b}\gg|\mathcal N_0|D_*.
$$
By B064 (2), $\sum_{\mathcal N_0}(C^*_{n,b})^2\ll|\mathcal N_0|D_*^2$. Delete counts below a sufficiently small constant times $D_*$, then apply Cauchy on the remaining starts. This proves the positive fraction **without** losing a factor $\Delta$. The disappearance of the composite debit below uses the pooled population; the transfer here needs the power-saving estimate and correct relative cap, not an untreated absolute error.

**The full positive-quadratic-sign case.** Write $p_0=a+b$, $Q_0=a+b^2$ with both units, $\chi(p_0)=-1,\chi(Q_0)=+1$. The changes to that argument are as follows.

* For [B062](pass-062.md)'s pointwise distribution at $n\equiv a$, use $k\equiv b$ in place of $(k,w)=1$. This is already invariant under its oriented group and gives the factor $1/w$ for all contributing $d$, which are coprime to $w$. Even for nonunit $b$ the divisor switch is exact because $Q$ is a unit and $\chi(Q)=1$ **on this progression**. In [B063](pass-063.md) and B064 omit **all** primes of $w$ from the local survival product since $pQ$ is automatically a unit there. Thus for the cap use
$$
 \frac{\Delta Y}{\varphi(w)L}V_n^{(w)}(Y^{.10}),\qquad
 V_n^{(w)}(z)=\prod_{s<z,\ s\nmid w}(1-f_s(n)).
$$
Indeed the unnormalized local product is now $\prod_{s<Y^{a_0},\ s\nmid w}(1-\nu_s/s)$, with $a_0$ the small roughness exponent. Its linear factor is comparable to $w/(\varphi(w)L)$; the quadratic part is comparable to $V_n^{(w)}(Y^{.10})$ by B001. B064's moment proof only uses primes **away** from $w$, with the same complete means since a translated progression is still uniform there. The possible matching kernel still costs $O(\sqrt Y)$ starts, absorbed trivially in the second moment.
* In B064's transposed lower use $p\equiv p_0$ in the same prime interval and $k\equiv b$ as before. We still have $Q=k(k-1)+p\equiv Q_0$, $\chi(Q)=1$, and $\chi(p)=-1$ still excludes the matching discriminant. The oriented shift $2b-1\bmod 2w$ does not require $b$ to be a unit; the new condition $p\equiv p_0$ retains exactly the same prime density and local-factor argument. In B2 below replace $b^2$ by $Q_0$ in the product congruence. It remains a positive unit class; the angular interval for $k$ is unchanged. This proves the same first and second moment bounds on $\mathcal N_a$, so the same transfer follows.

For $\chi(p_0)=\chi(Q_0)=-1$ use [B058](pass-058.md) since $Y^{\beta-1}\ge.999$ eventually. Its per-start lower $\gg Y/(wL^2)$ dominates $D_*$ since $\Delta(w/\varphi(w))^2=o(1)$. Finally at least $1/3$ of legal $b$ have $\chi(a+b)=-1$: at the largest odd conductor prime, first omit $a+b=0$, then at most two more residues, from a balanced linear sign. That prime grows as the exceptional strip shrinks. Double-count the successful $(n,b)$ incidences. Since their number is $\gg|\mathcal N_a||\mathcal B_a|$, a positive fraction of $n$ each retain a positive fraction of the legal $b$, as claimed. No coincidence of **every** class's successful subset is required.

**Low counts are not zero counts.** On $a=0$, outside the one possible matching kernel, summing B064 (1) over $b$ puts the entire reverse count below $O(\Delta H_n/L)$, hence in $E_B$ for large $Y$. Nonunit $b$ cannot contribute since the linear factors counted exceed $w$. Under [B059](pass-059.md)'s extra small-conductor and proximity assumptions, all but $o(|\mathcal N_0|)$ of the aligned starts also lie in $E_A$ with **positive** short counts by its C055 comparison. So in that narrower hypothetical case $\gg|\mathcal N_0|$ starts belong to $E_A\cap E_B$ and have both short and genuine high-half pairs. This is neither a conclusion relative to all of $E_A$ nor one about the actual short failure set.

## B2. Paying the composite debit after transposition

Assume [B064](pass-064.md)'s hypothetical Page regime $\Delta\le L^{-4}$ and use its $b,\mathcal P_b,W,z=Y^a,R_p$, with $\chi(b)=-1$. In this **fixed** cell $n\equiv0$, $k\equiv b\bmod w$, the number of genuine high-half simultaneous prime pairs on the specified support is
$$
 \gg \frac{\Delta Y^2}{\varphi(w)^2L^2}.                           \tag{B}
$$
Moreover all but an $O(\Delta L^2)$ fraction of the primes $p\in\mathcal P_b$ each supply $\gg \Delta Y R_p/w$ such pairs, at **varying starts** $n=p-k$. The conclusion is conditional on the zero, not on a conjectured distribution of the primes within an arbitrary exceptional set.

To prove this, the **total** B064 weight on composite $Q$ in this cell is
$$
 \ll_a \frac{\Delta^2 Y^2}{w\varphi(w)L}+Y^{2-c_a}                 \tag{C}
$$
for some $c_a>0$. The map to $Q$ has multiplicity one here, since $n<2k$ implies $k=\lfloor\sqrt Q\rfloor$, and $Y^2/2<Q<Y^2$. Nonsquarefree $z$-rough $Q$ cost $O_a(Y^2/z)$ by summing over square divisors $q^2$ for $q\ge z$; $\lambda_\chi(Q)$ is bounded in terms of $a$ alone by the bound on $\Omega(Q)$. Every squarefree composite of positive weight has at least two factors and all factors split ($\chi(q)=1$).

For $z\le x\le 4Y^2$, positive unit classes $c\bmod w$ have at most $O_a(\Delta x/(\varphi(w)L))$ primes from $[z,x]$ by [Drappeau--Fiorilli (1.4)](https://arxiv.org/pdf/2003.02201#page=2) and partial summation. Indeed $1-u^{\beta-1}\ll_a\Delta$ and the zero qualifies on this whole range by $1-\beta\ll L^{-5}$ and $w\le\exp(L^{.30})$; the exponential errors are negligible by B056's lower on $\Delta$. The reciprocal mass of the split primes in this range is $O_a(\Delta)$.

Choose one prime factor $m\in[z,Y]$, and let $l$ be the product of the other split primes, each at least $z$. Overcount by dyadic rectangles $m\asymp M,\ l\asymp N$ intersecting $Y^2/2<ml<Y^2$, with $MN\asymp Y^2$. Require $ml\equiv b^2\bmod w$, but for now ignore the integer-part condition on $\sqrt{ml}$. The total number of such choices, over **all** rectangles, is
$$
 \ll_a \Delta^2Y^2/(\varphi(w)L).
$$
Indeed list the factors in any order starting with $m$. Given all but the last, of product $d$, the last is required in one positive unit class up to $4Y^2/d$. Apply the prime bound and sum the reciprocal masses of the earlier factors, of which there is at least one and at most $O_a(1)$. No separate logarithmic cost per rectangle is needed.

**Recovering the factor $1/w$.** With $b$ taken in $[0,w)$, the required $\{\sqrt{ml}/w\}$ belongs to $[b/w,(b+1)/w)$. Majorize this by a constant times $1/w$ times the Fejer kernel of order $\lfloor w/10\rfloor$ centered at $(b+1/2)/w$. The kernel is $\gg w$ on the interval by its sine formula; bounded $w$ is harmless. The constant coefficient costs just $O(1/w)$, as required. For nonzero harmonics $1\le |j|\le w/10$ split the product congruence into at most $w$ pairs of classes. In each rectangle the sum has the form
$$
 S=\sum_{m,l} a_m c_l\,e(j\sqrt{ml}/w),\qquad |a_m|,|c_l|\le 1,
$$
since the remaining conditions are separated after allowing all such split products $l$. Cauchy in $l$, extending its nonnegative square to the full dyadic interval, costs
$$
 |S|^2\ll N\left(MN+\sum_{m\ne m'}\frac{wY}{|j|\,|m-m'|}\right)
 \ll (MN)^2(Y^{-a}+Y^{-1+o(1)}).
$$
In fact the phase difference has monotone derivative of absolute size $\asymp |j||m-m'|/(wY)$ bounded by $1/2$, since $M\le Y$, $N\ge Y^2/(8M)$ for dyadic intervals $[M,2M),[N,2N)$. Sum by the first derivative estimate (or telescope with the reciprocal of the exponential increment). All class, harmonic and box losses are $Y^{o(1)}$. This proves (C).

Now (C) is negligible against B064's aggregate lower by $\Delta L=o(1)$, and the surviving prime terms have $\lambda_\chi(Q)=2$. This proves (B). Dividing (C) by B064's **minimum** lower $\gg(\Delta Y/w)(w/(\varphi(w)L))^2$ and by $|\mathcal P_b|$ gives the all-but-$O(\Delta L^2)$ assertion, discarding primes whose composite cost is at least half their lower. This argument uses the full set of available starts after transposition. It does not pay the debit on a prescribed start or on an arbitrary subset of short failures.

Joint B1/B2 signoff.

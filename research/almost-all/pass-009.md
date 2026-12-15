# A009: An effective almost-all prime-pair theorem

**Result.** For every fixed $A>0$ there are effectively computable constants $K_A,c_A,C_A,X_A>0$ such that for every integer $X\ge X_A$, outside at most $C_A X/(\log X)^A$ starting integers $X\le n<2X$, there are at least
\[
 c_A\frac{\sqrt X}{(\log X)^{K_A}}
\]
distinct genuine prime-pair witnesses with $1\le k\le\lfloor\sqrt X\rfloor$. Effectivity means that the argument avoids Siegel's ineffective bound; it does not provide a practical evaluated threshold. It does not say that the exceptional set is finite or that a prescribed $n$ succeeds. The exponent is deliberately worse than A001.

Use $H=\lfloor\sqrt X\rfloor$, $T=4H^2$, $z=\exp((\log T)^{1/10})$, and the strict cutoff $W=\prod_{\ell<z}\ell$ of [Leng v5, Theorem 7](https://arxiv.org/pdf/2312.10772v5#page=32). The symbols $\Psi$, $C_z(n)$ and $\Theta$ are as in A001. Let $\chi,\beta,q$ be the primitive character, zero and conductor in this same Leng model, if present. In particular A008 uses that same exceptional term inside the linear AP discrepancy.

## 1. Fix the conductor cutoff before treating the small-conductor case

Put $L=\log X$ and split at $q=L^M$, where $M=M(A)$ is chosen as follows. In the absence of the selected zero no exceptional terms occur. If $q>L^M$, they can be discarded effectively at the precision needed for an $O_A(X/L^A)$ exception bound and the old floor $C_z(n)\gg L^{-1/10}$:

- [Tao--Teräväinen, Theorem 2.5 (2.9), proof (5.11)](https://arxiv.org/pdf/2107.02158#page=22) bounds the $U^s[T]$ correction by $O_s(q^{-c_s})$, effectively. Here use the conductor-power estimate itself, not the later ineffective replacement by an arbitrarily log-saving error for every conductor. The effective proof uses the variation of $t^{\beta-1}$ and complete character-sum and sieve bounds. Together with global Leng Theorem 7 this is enough, for large fixed $M$, to apply the A001 row-sign replacement with the plain model. In particular choose $M$ after taking into account the fixed exponent in MTW Proposition 3.1 and the two logarithmic pointwise weights.
- For the linear-prime AP side, subtract the term retained in [A008](pass-008.md), which is bounded in the normalized weighted average by
\[
 \sum_{\substack{d\le D\\q\mid d}}\frac{2^{\omega(d)}}{\varphi(d)}
 \ll \frac{2^{\omega(q)}}{\varphi(q)}(\log X)^3
 \ll q^{-1/2}(\log X)^3 .
\]
Indeed $\varphi(qr)\ge\varphi(q)\varphi(r)$, $2^{\omega(qr)}\le2^{\omega(q)}2^{\omega(r)}$, and the divisor harmonic-sum argument gives the $\log^3 X$ factor with $r/\varphi(r)\ll\log X$. The last bound follows effectively from $2^{\omega(q)}\ll q^{1/4}$ and $q/\varphi(q)\ll q^{1/4}$, each seen prime by prime for sufficiently large primes with the remaining finite product absorbed into the constant. If $q>D$ there is no correction to discard. Choose $M$ with additional margin for Bonferroni and the $\log z$ normalization.

This yields the effective form of the original A001 argument in that branch, using exponent at least $A+2$ in the final $L^1$ estimate. This choice of $M$ does not depend on the weaker floor used below.

## 2. Retain both corrections when $q\le L^M$

Keep the effective model $\widetilde\Psi(t)=\Psi(t)(1-t^{\beta-1}\chi(t))$ on the quadratic term, use effective global Leng Theorem 7 in the row-sign estimate of A001, and leave the linear primes real. This gives an effective arbitrarily log-saving $L^1$ discrepancy between the actual normalized weighted count and the row
\[
 R(n)=\frac1H\sum_{k=1}^H\Theta(n+k)\widetilde\Psi(n+k^2).
\]
Proper quadratic prime powers are removed exactly as in A001. The level of the linear AP discrepancy in A008 is $D=X^{1/40}$ up to rounding; this is still above every modulus in the following sieve.

Set $\theta_n=n^{\beta-1}$. For $n\le t\le3n$ and sign $\varepsilon=\pm1$, the factor $1-\varepsilon t^{\beta-1}$ equals $(1-\varepsilon\theta_n)(1+O(1/\log X))$ uniformly even for $\theta_n$ near 1. To check this put $u=1-\beta$, so $0\le \theta_n-t^{-u}\le\theta_n u\log(t/n)$. For the plus sign use $u\log n/(e^{u\log n}-1)\le1$ after dividing by $1-\theta_n$; for the minus sign the same bound or $1+\theta_n\ge1$ suffices. All factors are nonnegative. It follows that freezing $t=n+k^2$ at $n$ inside the corrective factor changes the entire nonnegative model row by a multiplicative $1+O(1/\log X)$, not an additive $O(1/\log X)$ independent of its size. Similarly, $J_\beta(n,H)/H$ lies between $(n+H)^{\beta-1}$ and $n^{\beta-1}$, and replacing it by $\theta_n$ inside either linear sign factor has the same relative bound.

For each residue $a\bmod q$ legal for both forms, impose $k\equiv a\bmod q$ and sieve only primes $\ell\nmid q$. All primes dividing the conductor are strictly below $z$ here since $q\le L^M$. Every term of the Bonferroni expansion has a squarefree modulus $e$ coprime to $q$. There are $\rho_n(e)=\prod_{\ell\mid e}(\nu_n(\ell)-1)$ reduced classes modulo $qe$ for the linear prime satisfying the modeled divisibility and the prescribed $a$, exactly as in A005. The common exceptional character value on these classes is $\chi(n+a)$. A008 gives the mean term
\[
 \frac{H(1-\chi(n+a)J_\beta(n,H)/H)}{\varphi(qe)}
\]
per class. All $qe\le q z^{O((\log\log X)^2)}< D$ for large $X$. Summing the AP discrepancy over the at most $q$ legal $a$ costs at most $q$ times the divisor-weighted remainder (inject $e$ into $qe$ for fixed $q$), so ask A008 for a stronger exponent saving $M+O(1)$ as needed. There is no amount-of-saving loop: $M$ was fixed in Step 1. The Bonferroni difference is controlled by the same elementary-symmetric-sum bound as A001; multiplying the main terms by bounded sign factors and $W/\varphi(W)$ and summing costs only fixed log powers. Nonnegative weights justify each adjacent truncation. Illegal $a$ contribute exactly zero to the model row: one of the outputs is divisible by a prime dividing $q$, and the linear output is either a genuine prime exceeding this divisor or the quadratic model is zero.

Thus after freezing the linear correction multiplicatively as well, the compared main term is
\[
 C_{\rm corr}(n)
 = \frac{C_z(n)}{L_n(q)}
     \sum_{a\bmod q\ \mathrm{legal}}
       (1-\theta_n\chi(n+a))(1-\theta_n\chi(n+a^2)).
\]
Here $L_n(q)$ is the number of legal residues, as in A005. The prefactor is exact by the same AP Euler-factor computation, using $\varphi(q)\prod_{\ell\mid q}(1-g_n(\ell))=L_n(q)$. In particular there is a fixed absolute $c>0$ such that the mean in $n$ of $(c C_{\rm corr}(n)-T_n)_+$, for $T_n=H^{-1}\sum_{k\le H}\Theta(n+k)\Theta(n+k^2)$, is $O_{A,B}(L^{-B})$ for every fixed $B>0$ with effective constants. This follows by combining the two relative freezes and the two effective averaged absolute discrepancies. It does not replace the relative freezes by a potentially dominating additive error.

## 3. An effective floor for every row of the corrected model

For a primitive real nonprincipal character, the quadratic class number formula gives the effective $L(1,\chi)\gg q^{-1/2}$: the class number is a positive integer, and in the real case the regulator is bounded below by an absolute positive constant (a fundamental unit $>1$ has integral trace and norm $\pm1$). For $\sigma\in[\beta,1]$ one also has $|L'(\sigma,\chi)|\ll\log^2(2q)$ effectively. In fact $q^{1-\sigma}=O(1)$ as $q\le z$ and a level-$z$ zero has $1-\beta=O(1/\log z)$. For the derivative's Dirichlet series, bound the terms up to $q$ by the harmonic-log sum times $q^{1-\sigma}$; bound the rest by partial summation with periodic character sums of magnitude at most $q$ (on this interval $\sigma\ge1/2$). By the mean value theorem and $L(\beta,\chi)=0$,
\[
 1-\beta\gg \frac{q^{-1/2}}{(\log(2q))^2}
\]
effectively. This is the classical effective bound, not Siegel's arbitrarily weak power bound.

If $q\le L^M$, this gives $(1-\beta)\log n\gg_M L^{-M/2}$ for large $X$. Hence $1-\theta_n\gg_M L^{-M/2}$ by $1-e^{-s}\gg\min(1,s)$ for $s\ge0$. Each sign factor in $C_{\rm corr}(n)$ is at least this lower bound, and $C_z(n)\gg L^{-1/10}$ uniformly. Therefore
\[
 C_{\rm corr}(n)\gg_M L^{-M-1/10}
\]
on every row of the corrected model. In Step 2 take $B>A+M+2$ and apply Markov to the one-sided error at a constant multiple of this floor. Outside $O_A(X/L^A)$ rows the actual weighted prime-pair count is at least a constant times $H L^{-M-1/10}$. Removing weights costs $(\log T)^2$ as in A001. Thus $K_A=M+21/10$ suffices; enlarging the constant absorbs the absence/large-conductor branch, where the earlier stronger floor was available.

## Boundary

The proof makes the quantified almost-all assertion effective by carrying rather than discarding the possible exceptional zero, and permits naming a weaker floor without knowing whether the zero exists. It does not make the set of actual exceptional integers finite. A008 and the Gowers replacement still permit a sparse set of large discrepancies, which can include a specified input or infinitely many inputs.

# A007: A local exception model and its possible degeneracies

**Scope.** This is an exact structural result for a doubly Siegel-corrected model. It does not yet replace the actual prime weights on every row, prove that the model's character is present, or produce an effective theorem on prime witnesses by itself.

Let $\chi$ be a primitive real Dirichlet character of conductor $q\ge3$; take a model cutoff $w$ including all prime divisors of $q$, $W=\prod_{\ell\le w}\ell$, and $M=\operatorname{lcm}(q,W)$. Let $\mathcal K_n$ be the residues $a\bmod M$ for which $\gcd((n+a)(n+a^2),W)=1$. This set is nonempty by the local admissibility of A001. For $0\le t_1,t_2\le1$, define
\[
 \mathcal C_\chi(n;t_1,t_2)
  = C_w(n)\,\mathbb E_{a\in\mathcal K_n}
       (1-t_1\chi(n+a))(1-t_2\chi(n+a^2)).
\]
One would obtain this normalized product by keeping exceptional corrections on both prime forms in the local main term. Here it is defined as a finite quantity, without such an analytic identification.

**Lemma.** If there is an odd prime $p\ge101$ with $p\mid q$ but $p\nmid n$, then
\[
 \mathcal C_\chi(n;t_1,t_2)\ge C_w(n)/8
 \quad\text{uniformly in }t_1,t_2.
\]
Consequently a row where the exceptional-model multiplier is $<1/8$ must have $n$ divisible by $\prod_{p\mid q,\,p\ge101}p$, with the empty-product case intentionally carrying no restriction.

## Local proof

A primitive real character restricts at any odd prime factor $p$ of its conductor to the Legendre character $\lambda_p$ and has conductor exponent 1 at that prime. Indeed, a character of order at most 2 is trivial on the kernel of reduction from units mod $p^a$ to units mod $p$, which is a $p$-group for odd $p$; primitivity forces $a=1$ and a nontrivial factor. The character factors over these odd prime components and an optional component at 2.

Put $V=\{a\bmod p:(n+a)(n+a^2)\not\equiv0\bmod p\}$, with $|V|\ge p-3$. On $V$ put $L(a)=\lambda_p(n+a)$ and $Q(a)=\lambda_p(n+a^2)$, both $\pm1$. The complete linear sum is zero; deleting the excluded residues loses at most 3. The complete quadratic sum is $-1$ for $n\not\equiv0\bmod p$: count solutions to $u^2-a^2=n$ by the bijection to $(u-a)(u+a)=n$, which has $p-1$ solutions. Thus $|\mathbb E_V L|\le3/(p-3)$ and $|\mathbb E_V Q|\le4/(p-3)$.

For $n\not\equiv-1,0\bmod p$ the cubic $(n+a)(n+a^2)$ is squarefree: the common-root condition is $n(n+1)=0$, and the quadratic has a multiple root only if $n=0$. The [Weil character-sum bound](https://pmc.ncbi.nlm.nih.gov/articles/PMC1079093/) (equivalently Hasse's bound for the corresponding elliptic curve) bounds the complete mixed sum by $2\sqrt p$. The excluded residues have zero mixed summand. When $n=-1\bmod p$ the mixed polynomial is $(a-1)^2(a+1)$, and its sum on $V$ has absolute value 1: use the complete sum of the linear character and remove $a=1,-1$. Thus always $|\mathbb E_V LQ|\le2\sqrt p/(p-3)$ in the nonzero-$n$ cases.

For any $\epsilon_1,\epsilon_2\in\{\pm1\}$ the fraction attaining these signs is
\[
 \tfrac14(1+\epsilon_1\mathbb E_V L+\epsilon_2\mathbb E_V Q
                    +\epsilon_1\epsilon_2\mathbb E_V LQ)
 \ge\tfrac14\left(1-\frac{7+2\sqrt p}{p-3}\right)\ge\tfrac18.
\]
The numerical inequality holds at $p=101$ and improves for larger $p$.

## Lift to the whole character without any independence assumption on primes

Under the uniform distribution on $\mathcal K_n$, CRT makes the $p$ component uniform on $V$ even after all other prime-power components of $M$ are fixed to any admissible values. Those fixed components contribute fixed signs to each of $\chi(n+a)$ and $\chi(n+a^2)$. Therefore at least $1/8$ of the admissible residues achieve global signs $(-1,-1)$. On them the multiplier is $(1+t_1)(1+t_2)\ge1$; on every other admissible residue it is nonnegative. This proves the lemma, including when some of the other components are highly degenerate.

The case excluded from the hypothesis is real, not just an artifact of the bound. For the primitive character modulo 3 and $n\equiv0\bmod3$, every legal quadratic output is $1\bmod3$, so the multiplier vanishes at $t_2=1$. At the opposite extreme, for nondegenerate rows a single suitable conductor prime suffices; no condition on the sign distribution at the other primes is required. This is a statement about the finite model, not a claim that any particular Dirichlet function has an exceptional zero.

**Next analytic gate.** Keep $\widetilde\Lambda_w$ in the quadratic replacement, and replace the linear short-AP discrepancy by one with the same explicit exceptional-zero main term. Unless that adjusted AP estimate is justified with effective constants and the sieve is evaluated with the same character and coprimality condition, the structural lemma does not transfer to primes.

# A010: Pin the effective model's loss to one explicit progression

Use the effective theorem and fixed $M=M(A)$ of [A009](pass-009.md), with $H=\lfloor\sqrt X\rfloor$, $L=\log X$, and $z$ as there. The following stronger effective lower bound applies:
\[
 \#\{1\le k\le H:\ n+k,\ n+k^2\text{ prime}\}
       \gg_A \frac{\sqrt X}{L^2\log\log\log X}.\tag{1}
\]
It holds outside $O_A(X/L^A)$ rows and, in one specified case, an explicitly described progression of potential additional loss. The latter is needed only if the model has an exceptional conductor in the band
\[
 L^2/(\log L)^4 < q\le L^M,
\]
and it is contained in the multiples of
\[
 P_{\rm big}(q)=\prod_{p\mid q,\ p\ge101}p.
\]
The number of additional rows is therefore $O(X(\log L)^4/L^2)$. In particular for every fixed $A<2$, (1) holds with an effective $O_A(X/L^A)$ exception bound, matching the strong almost-all abundance scale in A003. A009's effective weaker lower bound remains valid on almost all rows including the progression; (1) makes no negative claim about actual primes in that progression.

## Exact classification of the relevant local model

In the small-conductor corrected case $q\le L^M$, write $\theta=n^{\beta-1}$ and use $\mathcal C_\chi(n;\theta,\theta)=C_{\rm corr}(n)$ from [A007](pass-007.md) and A009. A primitive real Dirichlet character has conductor given by a fundamental discriminant: the odd part is squarefree and its 2-part is at most 8. This also follows prime-locally: the odd reduction kernel is a $p$-group, and every odd square is $1\bmod8$, with every unit $1\bmod8$ a square modulo every higher power of 2 (e.g. inductive lifting), so a real character factors through the 2-part modulo 8. Thus
\[
 P_{\rm big}(q)\ge q/Q_0,\qquad Q_0=8\prod_{3\le p<101}p
\]
with the product over primes. Moreover $P_{\rm big}(q)>1$ for all sufficiently large $X$ if a level-$z$ zero exists, effectively: otherwise $q\le Q_0$, and the effective spacing from A009 contradicts $1-\beta\ll1/\log z$ when $X$ grows.

If any prime $p\ge101$ dividing $q$ fails to divide $n$, A007 gives the model multiplier at least $1/8$. Otherwise fix a large prime $p_0\mid q$. At that component $n\equiv0\bmod p_0$, the legal residues are exactly the nonzero ones, the quadratic Legendre sign is always $+1$, and the linear sign is exactly balanced. This holds at every large conductor prime. By CRT, varying the $p_0$ residue balances the global linear sign even after all other residue components have been fixed, without affecting the quadratic sign.

If any small conductor component (an odd $p<101$, or the 2-component of modulus at most 8) admits both quadratic signs on legal residues, fixing all other components gives probability at least $1/101$ of global quadratic sign $-1$, and the $p_0$ component independently balances the global linear sign. Thus the pair $(-1,-1)$ has mass at least $1/202$, and the normalized model multiplier is at least that constant. If every small component has constant quadratic sign and their product is $-1$, the same argument has mass $1/2$. In the only remaining case their product is $+1$; now the global quadratic sign is identically $+1$, while the average of the linear sign is zero. The exact multiplier is then
\[
 \mathbb E_{\mathrm{legal}}(1-\theta\chi(n+a))(1-\theta\chi(n+a^2))
 = 1-\theta .
\]
This sharper classification uses finite character arithmetic only; it does not equate true prime row counts to the model without the subsequent error estimates.

## When this factor can cost a uniform positive floor

If $q\le L^2/(\log L)^4$, the effective inequality from A009 gives
\[
 (1-\beta)\log n
 \gg \frac{L}{\sqrt q(\log(2q))^2}\gg 1
\]
for large $X$, since $\log(2q)\le O(\log L)$. Even the case of exact multiplier $1-\theta$ then has a uniform positive lower bound. For $q>L^2/(\log L)^4$ the only possible cost to the uniform model multiplier is in the multiples of $P_{\rm big}(q)$; their count in $[X,2X)$ is at most $X/P_{\rm big}(q)+1$ and hence has the asserted bound. Moreover, in this case the degraded uniform floor for the corrected model itself loses only one power $1-\theta\gg_M L^{-M/2}$, not its square as in the conservative A009 proof.

## Transfer back to actual rows

The **local-product** argument in A003 is effective independently of its old prime-transfer step: the centered moment expansion uses a finite CRT bound, Mertens bounds with effective constants and explicit elementary exponential-moment estimates. Thus outside $O_A(X/L^A)$ effectively controlled rows, $C_z(n)\gg_A1/\log\log\log X$. In A009's no-zero or large-conductor case, its effective replacement error at the earlier uniform floor $L^{-1/10}$ suffices at this stronger floor too. In the small-conductor case, its effective one-sided discrepancy controls losses against a fixed fraction of $C_{\rm corr}(n)$. Off the possible progression that model is bounded below by a fixed multiple of $C_z(n)$, as proved above, so use Markov at the stronger local floor. Individual log weights cost $\ll L^2$, giving (1). All increases in saving exponents are at fixed $A$ and do not presume any information about a specified row.

For completeness the same one-sided comparison gives the improved broad effective floor $\gg_A\sqrt X/L^{M/2+21/10}$ outside $O_A(X/L^A)$ rows with no progression removed, because the worst local-model factor drops from A009's product lower bound to the single power. Neither this nor (1) shows any actual exceptional row to be absent. The possible progression is a location for **weakness of this model bound**, not a classification of all failures of the original conjecture (or even of the statistical row transfer).

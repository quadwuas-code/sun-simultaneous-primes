# A005: Witnesses equidistribute among legal small-modulus classes

**Result.** Fix $A,B,C>0$ and either window $H$ from [A001](pass-001.md) or [A002](pass-002.md), and let $C_z(n)$ use the same cutoff convention as that pass. Outside $O_{A,B,C}(X/(\log X)^A)$ starting integers in $[X,2X)$, the following holds simultaneously for all integers $1\le d\le(\log X)^B$ and all residues $a\bmod d$. Let
\[
 L_n(d)=\prod_{\ell^j\Vert d}\ell^{j-1}(\ell-\nu_n(\ell)).
\]
If $\gcd((n+a)(n+a^2),d)>1$, there is no pair in that class. Otherwise
\[
 \frac1H\sum_{\substack{1\le k\le H\\k\equiv a\bmod d}}
  \Theta(n+k)\Theta(n+k^2)
 =
 \frac{C_z(n)}{L_n(d)}\big(1+O_{A,B,C}((\log X)^{-C})\big).\tag{1}
\]
As always a dependency on $\eta$ is allowed in the shorter power window. In particular the unweighted count in each legal class is asymptotic to $H C_z(n)/(L_n(d)(\log X)^2)$, uniformly under the same exceptions. Neither the number $L_n(d)$ nor the main term describes illegal classes.

## Local base and replacement

There are $L_n(d)$ legal residues $a\bmod d$: each legal class modulo $\ell$ has $\ell^{j-1}$ lifts to $\ell^j$ and CRT multiplies these counts. Every illegal class forces one output divisible by a prime $\ell\mid d$, and both outputs exceed $\ell$, proving the exact zero assertion.

For fixed $(d,a)$, insert the bounded auxiliary weight $\mathbf 1_{k\equiv a\bmod d}$ in [MTW v3, Proposition 3.1](https://arxiv.org/pdf/2405.12190v3#page=6). Apply the A001 or A002 normalized Gowers argument, using the sign of the new truncated row error, and keep the true linear primes. The estimates are uniform in $(d,a)$ because the proposition only uses the bound $1$ on this auxiliary weight. Restricting offsets cannot increase the absolute proper-prime-power error used there. This gives the same arbitrarily log-saving $L^1$ replacement estimate for each residue-class count normalized by $H$.

## Evaluate the modeled residue-class count

On a legal row, $n+k\equiv n+a\bmod d$ is a reduced prime class. Every prime divisor $\ell$ of $d$ is below the model cutoff for large $X$, and on this residue class the quadratic value is never divisible by $\ell$. Exclude those primes from the Bonferroni expansion, so every remaining squarefree modulus $e$ is coprime to $d$. For $e$ the quadratic divisibility condition has $\rho_n(e)=\prod_{\ell\mid e}(\nu_n(\ell)-1)$ reduced residue classes for the linear prime modulo $e$. By CRT they combine with $p=n+a\bmod d$ to give $\rho_n(e)$ reduced classes modulo $de$, with expected weighted count $H\rho_n(e)/\varphi(de)$ and total error at most $\rho_n(e)E(n,H;de)$. The main term on dividing by $H$ is
\[
 \frac1{\varphi(d)}\frac{W}{\varphi(W)}
 \prod_{\substack{\ell\ \mathrm{included}\\\ell\nmid d}}(1-g_n(\ell))
 =
 \frac{C_z(n)}{\varphi(d)\prod_{\ell\mid d}(1-g_n(\ell))}
 =\frac{C_z(n)}{L_n(d)}.
\]
The last equality is exact prime-power by prime-power since
$1-g_n(\ell)=(\ell-\nu_n(\ell))/(\ell-1)$.

The deterministic Bonferroni discrepancy from the complete product is bounded by the same adjacent even/odd difference used in A001. All moduli $de$ remain below the actual short-prime-interval level of A001/A002 since $d\le(\log X)^B$ and $e\le z^{O((\log\log X)^2)}$. For each $d$, the mapping $e\mapsto de$ is injective, and $\rho_n(e)\le2^{\omega(e)}\le2^{\omega(de)}$. Use the weighted Koukoulopoulos remainder from the preceding passes to get an arbitrarily log-saving $L^1$ bound in $n$, uniformly in the fixed residue class. The $W/\varphi(W)$ factor costs only a fixed power of $\log X$.

## Uniformity in classes and conversion to actual counts

On every legal row, $C_z(n)/L_n(d)\gg(\log X)^{-B-1/10}$ by the uniform A001 lower bound and $L_n(d)\le d$. For each fixed $(d,a)$ apply Markov at tolerance $(\log X)^{-B-C-1/10}$ to the absolute $L^1$ error. There are $O((\log X)^{2B})$ pairs $(d,a)$, so choose the $L^1$ saving exponent larger than $A+3B+C+2$ and take the union of the discarded rows. This proves (1). Each genuine pair has weight $(\log X)^2(1+O(1/\log X))$ in either window, since both arguments are between $X$ and $3X$. The unweighted asymptotic follows.

This certifies the local model's multiplicative effect, including the particularly restrictive known $n\equiv11\bmod15$ stratum, for **almost all** rows in the claimed regime. It does not say that a specified hard row, a growing power-size modulus, or an arbitrary very short offset prefix has a witness.

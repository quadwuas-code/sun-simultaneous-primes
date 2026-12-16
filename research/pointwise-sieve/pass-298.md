# B298: Remove low-order radius characters and reduce the remaining prime return

**R53 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 290](handoff-290.md). Distinct classical scopes and conductors.

## B1. Remove all low-order multiplicative modes of the genuine radius transform

Continue the **linear** route of [B297](pass-297.md) on the actual labels remaining after (218). The squared-test deletions are not part of the following argument.

**Sharpen (221).** Keep $v,v'$ fixed as there. In the upper bound on $|b_\alpha|$ use [B296](pass-296.md)'s divisor envelope instead of charging $X^{.0005}$ everywhere. For each $b\mid B_0$, $b\le X^{.0010}$ put $h=bj$; the factor $b^2$ in the radius denominator is a fixed unit at $P$. B297's collision bound becomes $X^{o(1)}(H/b)C$ with $C=C_0^2$, since $(H/b)C<P$. The coefficient envelope is
\[
 \frac{X^{.0298+o(1)}}{d^2\sqrt R\,N_d^2}\sqrt b\min(1,H_0/H)
\]
on the B297 dyads, up to constants. Thus this slice has squared norm at most
\[
 \frac{X^{.0596+o(1)} C}{d^4 R N_d^4}
            H\min(1,H_0/H)^2
 \le \frac{X^{.0596+o(1)} C}{d^2 Z N_d^4}
\]
since $H_0=R d^2/Z$. Sum the norms over the subpower divisors and dyads, and $O(V^2)$ pairs. Consequently
\[
                  \sum_\xi M(\xi)^2
       \ll \frac{X^{.0596+o(1)}}{d^2 Z C}
       \ll X^{-.4207+o(1)}/d^2.                                  \tag{223}
\]

**Actual projection.** Write $\mathcal A(\xi)=\sum_{\xi_\alpha=\xi}b_\alpha e(\theta_\alpha)$, including the original signed coefficients and the actual center phase, and $K(\xi)=\prod_{p\mid P}p^{-1/2}S(1,\xi_p;p)$. The restricted sum is $\sum_\xi\mathcal A(\xi)K(\xi)$ over units. Expand on this unit group using
$\widehat A(\chi)=\sum_\xi\mathcal A(\xi)\overline{\chi(\xi)}$
and likewise for $K$. The exact sum is
$\varphi(P)^{-1}\sum_\chi\widehat A(\chi)\widehat K(\bar\chi)$.
Each local transform of $K$ equals the square of the corresponding Gauss sum divided by $\sqrt p$, by substituting $\xi_p=xy$ in the Kloosterman expansion. Hence $|\widehat K|\le\sqrt P$, including the principal local cases. Parseval and (223) give a bound
$\ll X^{-.21035+o(1)}|\mathcal D|^{1/2}/d$
on any sublist $\mathcal D$ of these terms. In particular $|\mathcal D|\le X^{.3435+o(1)}$ costs at most $X^{-.0386+o(1)}/d$ at the fixed roots.

Take **all** characters with order $\le X^{.3434}$. Every order $l$ divides $\varphi(P)$ and there are only subpower many such integers. For a single prime the count at order $l$ is at most $l$; on a pair it is bounded by
$\gcd(l,p_1-1)\gcd(l,p_2-1)\le l\gcd(p_1-1,p_2-1)$.
[B269](pass-269.md)'s original modulus deletion, still enforced before label restoration, gives the last gcd at most $X^\kappa$ with $\kappa<.0001$, since both primes are non-tiny divisors of the contributing original modulus. This proves the stated price for the union. Every remaining character is primitive here: a proper conductor on the pair is at most $X^{.446-.2216}$.

These are **new** characters of the radius group, not a second sparse-label deletion on the original primes. Their high-order signed sum at the true $\Psi$ must still save $.0385$. The unrestricted Cauchy estimate above can grow as $X^{.01265+o(1)}/d$; the reconstructed bound (214) on the original scalar remains stronger. No inference of a small full transform or individual witness follows.

## B2. Reduce each remaining nonprincipal prime return to a two-variable sum

Use exactly [B296](pass-296.md)–[B297](pass-297.md)'s $e\asymp E$, $Y=XH/E$, $N=X^2/E$, physical class, taper, genuine $\Theta(P)$ and signed marks. In this section only $d\mid e$, $d\asymp R$, **$d>X^{.6030}$**, $(q,e)=1$ enter. Put
\[
 D=(Y/R)X^{-.0002},\qquad U=\sqrt D,\qquad
 b_U(w)=\sum_{\substack{r\mid w\\r>U}}\Lambda(r).
\]
For the contribution of conductor $d$ to $\Pi_e(q)$ make the following replacement at total cost $\ll X^{-.0002+o(1)}$ in [B294](pass-294.md)'s $E_S$ units:
\[
 \frac e{\varphi(e)Y_e}\sum_{\chi\bmod d}^{*}\overline{\chi(q)}
   \sum_{\substack{a,w>U\\aw\in\mathcal V_e}}
                  \mu(a)b_U(w)\chi(aw).                            \tag{224}
\]
Both variables exceed $X^{.0592-o(1)}$ even at $d=e$. This is a reduction on the **return only**; it does not change the genuine point sample $\Theta(q)-\Pi_e(q)$, whose original $\Pi_e$ is kept in full there.

**Prime-power and short terms.** The exact primitive kernel is
\[
 K_d(m,q)=1_{(m,d)=1}\sum_{\substack{b\mid d\\b\mid m-q}}\mu(d/b)\varphi(b).
\]
This follows by conductor inversion on units. For $m=p^j\in\mathcal V_e$, $j\ge2$, the congruence $p^j=q\bmod b$ has at most $j^{\omega(b)}$ root classes since $b$ is squarefree and $q$ is a unit. Here $j\ll L$, $\omega(b)\le3$. Thus after normalization replacing $\Theta(m)$ by $\Lambda(m)$ costs $\ll X^{o(1)}(R+\sqrt N)/Y$ per sample by counting integers $p\ll\sqrt N$. It is essential to count the roots rather than charging every prime power in the full radial range to a fixed class.

With $*$ denoting Dirichlet convolution, use
\[
 \Lambda=\Lambda_{\le U}+\mu_{\le U}*\log
    -\mu_{\le U}*\Lambda_{\le U}*\mathbf1
    +\mu_{>U}*\Lambda_{>U}*\mathbf1 .
\]
This follows from $\log=\Lambda*\mathbf1$, $\mu*\mathbf1=\delta_1$. The first term is absent. In each middle term fix the short product $u\le D$ and sum $K_d(uv,q)$ over $v$ with $uv\in\mathcal V_e$, weighted by $1$ or $\log v$. A nonunit $u$ gives zero. For a unit, the $b$-condition selects $v=q\bar u\bmod b$ and requires $(v,d/b)=1$. Its density $\varphi(d)/(d\varphi(b))$ cancels after the signed $b$-sum since $d>1$. The floor errors for every prefix are $\ll X^{o(1)}d$ by inclusion-exclusion, also after partial summation. Divisor-bounded coefficients therefore cost $\ll X^{o(1)}DR/Y$. This proves (224), since the total exterior sample weight is $X^{o(1)}$ by B296 and $R/Y\ll X^{-.1186}$.

The remaining bilinear sums, principal return, physical point difference and full-root centering have not been paid jointly. In particular this is not an application of the different short-edge [A291](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/0a269c9f308fae99df60990af33ac141e61ae367/research/almost-all/pass-291.md) masks or a replacement of primality by a factor cap.

**Mutual checks.** B2 checked the divisor envelope, collision energy, Gauss-sum normalization, order count and residual bound. B1 checked the primitive projection, normalized prime-power error, short convolution and cancellation for every nonprincipal conductor. Internal checks only. Signed: sun_r53_b1 and sun_r53_b2.

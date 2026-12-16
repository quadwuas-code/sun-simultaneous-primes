# A199: The automatic central zero count and congruences on packet aliases

## A1. The central two-zero condition is automatic

Use [A198](pass-198.md)'s classical setting and scaled coordinates $d=L(1-\beta')$, $\tau=L(\gamma-\gamma')$ for the same character. Assume the matching zero has $\Delta\le48$; **do not assume simplicity**. For sufficiently large $Y$,
$$
 \boxed{\displaystyle
 \#\{\rho:\ d\le87,\ |\tau|\le144\}\le2
 \quad\text{counting multiplicities, including the match}.}          \tag{1}
$$
In particular [A197 (1)](pass-197.md)'s large trace on a positive measure of scales follows if there are **no** zeros in the outer part of A198's curved window
$$
    144<|\tau|\le R_*,\qquad
    d\le\min\big(J,\Delta+35+(25/8)\log(1+(\tau/100)^2)\big).
$$
Indeed at $|\tau|\le144$ the curved ceiling is below $87$. This is an alternative sufficient condition, not an exclusion of the remaining outer zeros. A198 itself still allows one outer companion if the match is alone centrally.

### A local mass bound with the full conductor and height costs

For any fixed $a>0$, fixed real $b$, and any bounded number of zeros with bounded $d,\tau$, we have
$$
 \sum_{\rho\ \mathrm{selected}}
  \frac{a+d}{(a+d)^2+(\tau-b)^2}
 \le \frac{3}{4a}+\frac54(1-1/\sqrt5)\cdot.009+o(1).                \tag{1a}
$$
To see this put $t=\gamma-b/L$, $\sigma=1+a/L$, $\sigma_1=(1+\sqrt{1+4\sigma^2})/2$, $\kappa=1/\sqrt5$, and define
$$
 D(\psi,u)=-\Re\left(\frac{L'}L(\sigma+iu,\psi)
                  -\kappa\frac{L'}L(\sigma_1+iu,\psi)\right).
$$
Write $D(1,0)$ for the zeta version. The Euler series gives
$$
                  0\le3D(1,0)+4D(\chi,t)+D(\chi^2,2t)
$$
by $3+4\cos v+\cos(2v)=2(1+\cos v)^2$; omitted Euler factors of $\chi$ leave just the positive zeta terms. Here $D(1,0)=L/a+O(1)$.

For either nonzero height use the inducing primitive character. Removed Euler factors cost $O(\sum_{p\mid c}\log p/(p-1))=o(L)$ by splitting at $L^2$; possible zeta poles there cost $O(1)$ by the lower height bound. By the completed logarithmic derivative as in [A176](pass-176.md), the conductor and gamma terms together contribute at most
$$
       \tfrac12(1-\kappa)\log(c(2+2|t|))+O(1)
               \le (1-\kappa)\cdot.009L+o(L).
$$
For clarity, the zero terms are subtracted. Pair $\rho$ with $1-\overline\rho$ by the functional equation of that same primitive character. For $F(s,\rho)=\Re((s-\rho)^{-1}+(s-1+\overline\rho)^{-1})$, [Stechkin's kernel inequality, Lemma 3 (7) in Lee](https://arxiv.org/pdf/2002.05456#page=5) gives
$$
        F(\sigma+iu,\rho)-\kappa F(\sigma_1+iu,\rho)\ge0.
$$
Use half weight for a self-pair; negative heights follow by reflection of the kernel arguments. Only this elementary kernel inequality is imported, not a number-field zero count. Thus drop all pairs for $\chi^2$ and all unselected pairs for $\chi$. Each selected zero is near one, so its reflected term and both $\sigma_1$ terms are $O(1)$, while its $\sigma$ term is exactly $L$ times the corresponding summand in (1a). Dividing by $4L$ proves (1a).

Now take $a=130$, $b=0$. The right side is $<.01199$ for large $Y$. Three zeros in (1) would give at least
$$
       \frac1{178}+2\min\left(\frac{130}{130^2+144^2},
                              \frac{217}{217^2+144^2}\right)>.01201,
$$
since $u/(u^2+144^2)$ has its minimum on this interval at an endpoint. This proves (1). Neither the existence of a matching zero nor failure of an upstream estimate is inferred.

## A2. One actual prime cutoff, even with congruences on the alias differences

Use [A198](pass-198.md)'s $\phi,\sigma,N$ and now the full external [#384 premise](handoff-195.md), no LPZ or local replay. For $U/2<p<t$ prime put
$$
 f_p(r)=\frac{2\log(pVr)}{U}\sum_j L_j(pVr),
$$
with the untruncated sum of [A197](pass-197.md). If $\mathcal R>X^{-.0002}/M^2$, there is **one** $t\in[U/2,2U]$ such that for every integer $1\le q\le X^{-.00042}U/M$ and every permutation $\pi$ of the residues modulo $q$, writing
$$
 J_p=\{1\le j\le N:j\equiv\pi(p\bmod q)\bmod q\},
$$
we have
$$
 \boxed{\displaystyle
 \sum_{|p-p'|>X^{.00004}}\frac{1}{|J_p||J_{p'}|}
 \sum_{\substack{i\in J_p,\ j\in J_{p'}\\i\ne j}}
 \int |\phi(r)|^2 f_p(r)\overline{f_{p'}(r)} e((i-j)Vr)\,dr
 \gg \frac{X^{-.00032}}{\sigma M^2}.}                               \tag{2}
$$
For instance $i-j\equiv p-p'\bmod q$ may be imposed. No distinct-residue condition is claimed. This forces a signed sum on actual prime rows, not the failure of the target estimate.

### Extract the cutoff before introducing any modulus

Take $H=\lceil X^{.00011}\rceil$ equal mesh intervals for the prime threshold. On each, an increment of $T_t(v)$ is bounded by $X^{o(1)}$ times that interval's sum of $G(x/(pv))/U$ plus $O(X^{-.23})$ by [A196](pass-196.md). The constant part is $O(1/(HM))$. The sum over all intervals of the normalized squared errors of those detector sums from their constant parts is $O(1/U)$: A196's Poisson argument charges each prime diagonal only once. Thus even maximizing the increment over all intervals costs $o(X^{-.0002}/M^2)$ in normalized square. By A196's block contraction and bounding the mesh maximum by the squared sum in norm, some mesh cutoff satisfies
$$
       V^{-1}\sum_v\left|\sum_p f_p(v/V)\right|^2
                      \gg X^{-.00031}/M^2.
$$
Here the original truncation is restored at negligible cost as in A197.

### Color the alias indices by the prime residues

Set $P_p(r)=|J_p|^{-1}\sum_{j\in J_p}e(jVr)$. Apply A198's sampling proof to $\phi(r)e^{-i\xi\log r}\sum_p P_p(r)f_p(r)$; all $P_p$ equal one at the samples. The smooth amplitude factors $r^{-1/2}\log(pVr)$ have only logarithmic derivative costs on the support, so the same Fourier tail proof holds. Thus the full expansion, before either deletion in (2), is $\gg X^{-.00031}/(\sigma M^2)$.

Every marked prime exceeds $q$. By character Parseval and A197's sharp prime estimate now with each character modulo $q$ and this fixed threshold,
$$
 \sum_{a\bmod q}\int |\phi(r)|^2
       \left|\sum_{p\equiv a\bmod q} f_p(r)\right|^2 dr
                 \ll X^{o(1)} Q/U.
$$
Indeed [A170 (2b)](pass-170.md) applies including to the principal twist at the high packet frequencies. Split the logarithm as in A197, apply Plancherel in $\log r$ to each twisted sum, and average over the characters. Since the $J_p$ are disjoint across distinct residues, the diagonal $i=j$ costs at most the last bound divided by $m=\lfloor N/q\rfloor\gg X^{.00042} M/D$.

Finally $|f_p(r)|\ll X^{o(1)}(G(x/(pVr))+X^{-.24})/U$ on the support by the column estimate of A196, also for real arguments by the same proof. Hence
$$
 \int |\phi f_p P_p|^2\,dr\ll X^{o(1)}/(MU^2m).
$$
Use $G^2\le G$, and in $|P_p|^2$ the nonconstant frequencies are at least $V\gg KM X^{.07}$; every detector phase is nonstationary against them. The constant term is $1/|J_p|$ and the smooth detector integral is $O(1/M)$. The same bound holds with $|P_p|^2$ replaced by $1/|J_p|$. By Cauchy each prime pair thus costs at most this bound for the full integral and separately for its $i=j$ part. There are $O(U X^{.00004})$ close pairs, so deleting them after the diagonal costs $\ll X^{-.00038+o(1)}/(\sigma M^2)$. This proves (2); excluding that obstruction remains open.

**Mutual checks.** A2 checked the Euler signs, reflected zeros, conductor and height costs, and three-zero contradiction. A1 checked the detector mesh, exact prime cutoff, permutation diagonal, and close-pair cost. Internal checks only. Signed: sun_r38_a1 and sun_r38_a2.

**Milestone 50/100 (+0).** A1 pays central multiplicity but not the outer window. A2 isolates congruence-restricted signed tests at one prime cutoff but does not bound them. Neither establishes prime pairs for every start.

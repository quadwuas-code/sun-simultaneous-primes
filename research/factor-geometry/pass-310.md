# C310: The signed cubic factor bins and the surviving true rational spikes

**R54 Persistent. 55/100 (+0) for genuine same-offset primes at every start.** [Council 300](handoff-300.md), [C309](pass-309.md). These are internal conditional deductions under external #384 (primitive Dirichlet GRH including modulus one), not #003. Use only actual unresolved A011-deficient starts if present, including $2X$ only by that short test. Neither a previously unresolved start nor the strict high-by-long or native C134 target is settled.

The two sections keep separate notation. In C1, $B=B_n^{\rm sh}$; the shifts, $H$ and mollifier in C2 follow [C301](pass-301.md) and [C306](pass-306.md).

## C1. The residual is a finite family of actual cubic factor counts at each fixed tolerance

Choose [C309](pass-309.md)'s smooth midpoint, not the separate sharp [C308](pass-308.md) price. Keep the upper $q$ interval, $q\nmid n+1$, $k\in V\cap\mathbb Z$, $q\mid Q$, $q\nmid P$, $N=Py=P Q/q$ as in (450). Fix $0<\epsilon\le.001$ and a mesh $\eta>0$. On this exact integer carrier retain
\[
 P^-(N)>X^\epsilon,\quad N\ {\rm squarefree},\quad
 (N,qn(n+1))=1,\quad 3\le\omega(N)\le H=\lfloor2.1/\epsilon\rfloor .
\]
Let $C_{\mathbf x}(n)$ count these **marked sites**, not distinct outputs, by their sorted list $\mathbf x$ of $\log_X\ell$ for primes $\ell\mid N$ rounded down in steps of $\eta$. Do not coalesce list entries when their bins coincide. With $\kappa=1.05002$ define
\[
 t_\psi(\mathbf x)=\sum_{I\subseteq\{1,\ldots,|\mathbf x|\}}
       (-1)^{|I|}w_{1/2}\!\left(\sum_{i\in I}x_i\right),\qquad
 \mathcal D_\psi(n)=-\kappa L\sum_{\mathbf x}t_\psi(\mathbf x)C_{\mathbf x}(n).
\]
Then uniformly in the row, for fixed parameters,
\[
 \frac{N_+}{B}=\frac{\mathcal D_\psi(n)}B
              +O_\psi(\epsilon)+O_{\psi,\epsilon}(\eta)+o_{\psi,\epsilon,\eta}(1).
 \tag{458}
\]

**Real support.** The upper carrier pays the true pair $P,y$ both prime exactly once per such $Q$, since prime $y>2X+1$ cannot itself be a band mark. This is a marked semiprime cost, not a Sun witness. For squarefree $N$ the two nontrivial factors $P,y$ are both prime exactly at $\omega(N)=2$. Hence the displayed counts are **all** remaining false cases of (450), with the composite-$P$ part included. Distinct admissible marks on a false site stay separate. There is no test of primality by replacing one polynomial with its mean.

**Error replay.** In (456) the large-factor compression uses $\binom{s}{\lfloor s/5\rfloor}3^{\lfloor s/5\rfloor}$ and a retained fraction at least $1-.42/.46$. Conditional repeated $q$ has factor $1/q$, not $a_q$. The exponents $.011+.46+.001+.04=.512$ and $9+3+1=13$ leave a power margin for rounding and integrable Fourier decay, respectively. Thus small factors cost the first error. Above $X^\epsilon$ the [C307](pass-307.md) large-repeat argument gives $O_\epsilon((M X^{-\epsilon}+\sqrt X+M^{2/3})X^{o(1)})$ bad offsets including collisions. Primes above this cutoff dividing $n(n+1)$ contribute $O_\epsilon(MX^{-\epsilon}+1)$ more by the linear and quadratic classes; $q\mid N$ requires $q^2\mid Q$ and costs $O(MX^{-.01003}+X^{.011})$. These costs are $o(B)$ after weights. In particular (456) and then $\epsilon\downarrow0$ give an $o(B)$ total absolute charge on nonsquarefree $N$ even without fixing an arity first.

The number of marked rough sites before binning is $O_\epsilon(B/L)$ by C309's integer upper square through $X^\epsilon$ at radius $X^{.02}$ with all those primes forbidden, no extra $d$ or $p$. Indeed $\prod_{\ell\le X^\epsilon}(1-v_\ell)\ll_\epsilon G_z/L$ and $\sum_q a_q\ll1$. The finite subset sum now changes by $O_{\psi,\epsilon}(\eta+1/L)$ per site, by the bounded first derivatives of $w_\theta$, $\theta=1/2+O(1/L)$ and the cap $H$. Also $j(Q)\log Q=\kappa L+O(1)$. This proves (458) without assuming that any individual bin has an asymptotic density.

**Stop.** Choose $\epsilon$ first, then $\eta$, then $X$ so that the total absolute error in (458) is below $.00004$. The **unproved** $\mathcal D_\psi(n)\le.25090 B$ would imply $N_+<.25094B$, hence $E_+<.157693B$ by $K_+>.093247B$. In the original (442) this keeps $\Delta_{n,+}$ once and clears the $.15776B$ sufficient signed test. Neither those counts nor such a comparison have been supplied for an unresolved prescribed start. [C304](pass-304.md)'s available upper $E_+<2.83621B-J_c$ is not a lower on the true cost. The first core below $.097B$ and lower exterior below $.09222B$ would then fit the original first-band allowance; the separate $.72B$ sufficient complement of (420) remains unpaid. Keep the flat (403) $R_1-T_1^+$ once. No substitution for the strict high-by-long sum is made.

## C2. Replay on the actual projected signal and identify the first unpaid subblock

Fix [C309](pass-309.md)'s original ordered dyads of lengths $\asymp X^{1/3}$, repeats included, and all the moduli of [C301](pass-301.md). Use [C309](pass-309.md)'s true sampled $f=f_{q,c}$, $f_\parallel=\Pi_q f$, $f_\perp=f-f_\parallel$. For each $\alpha=(q,c,p,a)$ set
\[
 Z_\alpha=W_{f_\parallel}(a/p),\qquad
 L^\perp_\alpha=\int\eta(v)|W_{f_\perp}(a/p+v/H)|^2\,dv .
\]
Keep precisely the labels surviving **both** (453) and (455), calculated on the original whole amplitudes, which also satisfy $|Z_\alpha|^2>X^{.00001}L^\perp_\alpha$. Call this set $\mathcal A_*$. The first unproved common upper can now be stated as
\[
 \sum_{\alpha\in\mathcal A_*}\frac{p}{(p-1)^2}|Z_\alpha|^2
                              \ \stackrel{?}{\ll}\ X^{.03477+o(1)} .    \tag{459}
\]
This is equivalent at the exponent to (421). In particular it is not an upper on a set of arbitrary vectors satisfying entry bounds.

**Direct check.** The center is unchanged *entry by entry*: $e(-aU/p)$ on units expands entirely in the columns of $\Phi$. C301's negative zero return costs $X^{o(1)}$. The original C301 smoothed mass costs $.03475$. The projected part costs at most $-.43026$ by (457), so $\sum_\alpha w_p L^\perp_\alpha$ costs $.03475$ by triangle, not by claiming zero cross terms after smoothing. The last new deletion thus costs $.03476$. In (453) the cubic loss $7(.000001)$ on top of $.03476$ gives $.034767$; in (455), $16L/\log L$ times $\log(C\log L)$ is $o(L)$ and the additional loss is subpower. A union bound **only on the nonnegative central energies** pays both exclusions, leaving (459). C282's exchange of the paired means and $X^{.01738}<|P'-P|\le X^{.5304}$ is still only at the whole square-root cost $.01738$. C304 separately increases the lower cut to $.04738$ since $2(.04738-.030)=.03476$. Neither that exchange nor [C300](pass-300.md)'s (426), (428), (430) can be made termwise inside $\mathcal A_*$.

On the whole signal, (459) is also equivalent to $\sum_{q,c}^*\|\Pi_q f_{q,c}\|^2\ll X^{.06477+o(1)}$ by the two-sided frame comparison. The individual #384 bounds give only $.090$ here, or $.060$ on the mass. This $.02523$ gap is between estimates, not a measured excess. C308's transverse parameter $X|s-r|\asymp\sqrt{\log X}$ does not reach the range $X^{.00506}\le |v|\le X^{.4903}$ where the translated parallel component alone already costs $.03470$: the Gram exponents are $.060+(.4903-1)/2=-.19485$ and $-5(.00506)/2=-.01265$. No estimate above carries the central signal through this transition or excludes a coherent remainder.

**Independent named replay.** Keep [C285 (412)](pass-285.md)'s unmodified $m_p>X^{.00982}$ split list on each genuinely unresolved name, if present. For $J>X^{.02495}$ use $H'_n=X^{.04989}(S/J)^2$ and the **same** roots with $p\mid h$. The short price including $J$ is $.04989$, the far tail rapid. The projected root baseline in C309 has ratio at most $X^{-.94001+o(1)}$ since $H'_n\le X^{.05999}$. The union of the true root deletions in C307 and C308 costs only $.049899$: $4(.000001)+.000005+.04989=.049899$. The missing upper is therefore $J$ times the sum of the remaining original root energies at zero at $.04990$, equivalent at its exponent to (412), **only sufficient** for the bad-root norm. For $J\le X^{.02495}$ triangle suffices already.

Common success would bound the number of bad moduli at $.03477-.00982=.02495$. Alternatively a named success handles the bad norm directly on that row. The good energy costs $.030+(.030+.00982)/2=.04991$. Restore the mixed blocks, same-prime $.030$, paired means, physical cuts and both endpoints as in [C280](pass-280.md), giving $.04992$ energy and $.52496$ after weighted Cauchy on just the one physical cube box with $P\in n+V$, $2/3!$ and both $1,\rho$. These are implications, not established prices. The coprime marked alternative [C305 (449)](pass-305.md) keeps its own $.03994$ squared target and $.04997$ selector target; $2(.049965-.030)=.03993$ covers only the removed short shifts. Neither that comparison nor the other windows follow from the prime test.

## Direct receipts and stop

Both seats independently compared the nine mutually approved LF files through C309 against their own commit pins and the live branch at C309. From Council 300 `3034aed58492c5398efafb78afe43f0415b9a25c`, the comparison was nine ahead and zero behind: nine consecutive sole-parent commits, each adding only the numbered file in `research/factor-geometry`, 71,380 bytes and 540 added lines in total. These are remote checks, not a claim about a local checkout. C310's receipt must follow this file.

| Pass | Commit | Git blob | Bytes |
| --- | --- | --- | ---: |
| 301 | `b3da3aa53e274568f28b39d5e8599299fb42aac5` | `8c53f1f43c6cc01b82af24405b6a21e7ab33c404` | 7709 |
| 302 | `284a60e91e0d26ce5cff0eac5552d91065319ad1` | `4ccd3091159c42fb30fc5b6459743eb6a957f13e` | 6823 |
| 303 | `c413d5b28795da6b292e6c7aea5142d1f1723ac2` | `7664d0c507dc156c6c11ca19d51903d7b706599d` | 8634 |
| 304 | `0ef6dd9f7689641b9e9aa072f197698d404008ee` | `75841a4607070cc59aafcd3a2f39f4170ccaeb2c` | 6772 |
| 305 | `ccf2e5cd2861c9c0c11d9d9a47101d15e78ff008` | `97ec4b28267222cd6b13fe8376448d3e74366a17` | 7391 |
| 306 | `2d84662200db52407d56751377c5372f903e246a` | `616af218c83aef3d1cb31e8f661aafa9731e41fc` | 7560 |
| 307 | `e6c3fb4dc55c059f22d9455c22902f727abc8ea5` | `e03d75a9865ab1ef94231c042bc2d8e916f0b3bc` | 8848 |
| 308 | `6278dd188d22ed714b3048ed4d003864db45a4b0` | `d287827c81a6142a3a022110845b213deeef2a07` | 7927 |
| 309 | `4995ec8e740a87326baa0ba66f33606d98c4cf11` | `6936de4e69ac5ffc214fcc9d6220d3aa0867657b` | 9716 |

**Mutual replay.** C2 independently checked the signed cubic support, small-factor and repeated-prime returns, mesh scaling, order of tolerances and gross-to-exterior subtraction in (458). C1 checked the exact tuple projection, surviving-label union, marked and named costs and whole-sum restoration in (459). Neither approval certifies an unproved inequality or validates the external input. Stop after this numbered pass pending a separate Council 310 release. Signed: sun_r54_c1 and sun_r54_c2.

# C248: Price smoothed marks and separate the two curvature thresholds

**R48 Persistent. 55/100 (+0) on every-start prime pairs.** Classically C1 isolates hidden conductor contributions to a smoothed variance. C2 extends the paid signed tail by separating the pivot from the linear factor. Neither guarantees a pair for an individual exception.

## C1. A reciprocal bound after smoothing, with a spectral test

Keep [C247 (357)](pass-247.md)'s assumptions, inspections, fees and $t$ range. For fixed $\omega>0$ take a common probability convolution $K$ as in [C221](pass-221.md) on [C231](pass-231.md)'s proof group. Put $U=K^*KV$ using its uniform adjoint. Choose the kernel so that $\int U\,d\mu\le\kappa+\omega+o(1)$. Indeed take the initial character box small enough that the ratio of two good shifts is still a good shift in C221's reindexing, and bound the bad probability by twice the one-shift loss. The finite list of possible Fourier terms is bounded in size independently of the dyad for fixed $\omega$.

On each $A_\ell$ put $W=\mathbb E_\nu[U\mid A_\ell]$, $Q=\mathbb E_\nu[U^2\mid A_\ell]$, $R=Q-W^2$. Then
$$
 \boxed{\quad \Xi_X\le t+\sum_\ell\int 1_{W>t}\frac{R}{Q}\,dG_\ell
               +\frac{2(\kappa+\omega+o(1))}{t}.\quad} \tag{359}
$$
Read the high-mean term as zero off its indicated set. On it use $2cU-c^2U^2$ with $c=W/Q\le1/t$, and use zero on the rest. This minimizes the conditional mean square $\mathbb E[(1-cU)^2\mid A_\ell]$ there. The common price is $2U/t$. Convolution preserves the nonnegative terminal-modulus decomposition and the sum bound one, so the exact grouped cap and lcm check of (357) apply unchanged.

The low-mean cost is still at most $t$, although the marked-unit law is $V\nu$, **not** $U\nu$. Indeed conditional Jensen followed by Jensen for the averaging operator $K^*$ gives, for $a>0$,
$$
 \sum_\ell\int\frac{dG_\ell}{W+a}
 \le\int\frac{V}{U+a}\,d\nu
 \le\int V K^*\left(\frac1{KV+a}\right)d\nu
 =\int\frac{KV}{KV+a}\,d\nu\le1.
$$
Let $a\downarrow0$ to prove (359).

### Which hidden characters can matter?

In a fixed cell write $U=\sum_\chi u_\chi\chi$, collecting equal characters, with $u_\chi=|\widehat K(\chi)|^2\widehat V(\chi)$. Let the answer be $h_0$ modulo $m=[d_\ell,b_\ell]$, $N_m$ the subgroup of units reducing to one modulo $m$. By orthogonality on this coset,
$$
 R=\sum_{\psi\ne1}\left|\sum_{\chi|_{N_m}=\psi}u_\chi\chi(h_0)\right|^2
 \le\left(\sum_{c(\chi)\nmid m}|\widehat K(\chi)|^2
                  \Pr_I(Z=1,\ c(\chi)\mid d)\right)^2 .
$$
Here the probability means a fresh raw run in the fixed cell $I$, with a mark and **full conductor** $c(\chi)$ dividing its terminal modulus $d$, not conditioned on the inspection. Indeed $\widehat V(\chi)=\mathbb E[Z\overline{\chi(h)}\mid I]$, and every other leaf contributes zero by uniform lifting. Thus even many shared digits need not matter. A sufficient uniform test is vanishing integrated residual $\sum_\ell\int R\,dG_\ell$ as first $X\to\infty$, then $\kappa\downarrow0$, then $\omega\downarrow0$ with suitable kernels and inspections: use $Q\ge t^2$ on the high set, and send $t$ to zero last. No such bound for unrestricted trees is presumed.

## C2. Do not pay the same weak pivot twice

Classically in [C247 (358)](pass-247.md)'s full signed setting, $g=(f,f')$,
$$
 \boxed{\displaystyle \mathcal B_{ff'}\ll X^{.001688+o(1)}/g,\qquad
  \mathbb E_{f\ne f'}1_{g\ge X^{.000344}}\mathcal B_{ff'}
                   \ll X^{.001000+o(1)}.} \tag{360}
$$
The coprime bulk and other smaller divisors are still open at the target.

### Pay small planar curvature directly

Use [C246](pass-246.md)'s corner doubly short notation except $z=\zeta_a=\zeta-2a$. Thus $t$ falls by $2a$ relative to its value at zero. Set
$$
 p=.0164-3j,\qquad B=.0083+1.2j .
$$
After C247's trivial $T\lesssim X^{2p+9j}$ range, split smoothly at **both** $|G|\asymp X^{-p}$ and $\|B_0\|\asymp X^{-B}$. Use joint Poisson only on the large-large part. The extra cutoff has derivative costs $O_i(X^{(B+7j)i})$ by C246, allowed since $B<p$. As before use constant slack on the Poisson boxes. The first pivot is now $\gg X^{-B}$ and some mixed minor $\gg X^{-B-p}$ by [C220](pass-220.md)'s cofactor subtraction at a largest planar entry. Thus C246's mixed terms become
$$
 X^{-u-v}+X^{8j-c_d+B}+X^{13j-l+B+p}+X^{11j-t+B+p}.
$$
In particular $l-13j-2p-2z$ would be negative at the origin, but $l-13j-B-p-2z$ is positive.

Use C247's uncentered line test on the rest, with the same inverse charges and residual at $\lambda=X^{-(2z+9j)}$. The extra cutoff has bounded variation up to subpowers along a line by the same polynomial approximation, now of the squared norm through one derivative. At each counted site either $|G|\lesssim X^{-p}$, already treated in C247, or $\|B_0\|\lesssim X^{-B}$. In the latter case the line direct term saves at least another $X^{-B/2}$ against $X^{-u}$, since it uses the square root of the **actual** pivot. Furthermore both angular restrictions of [C245](pass-245.md) apply at the site with $X^{-B}$ in place of $\lambda$. Hence this additional direct cost is at most
$$
 X^{-u-B/2}\big(X^{4.5j-B/2}+X^{-E}\big)\big(X^{3j-B}+X^{-z}\big)
$$
up to subpowers. This use of two angles does not require one angle to be uniform conditional on an inverse fiber.

On the radial row with the same first dyad the second long dimension exponent $h_a-\zeta_a=h-\zeta$ no longer varies. Hence $t_s$ stays fixed, $P_s,D_s$ fall by $2a$, and the third angular margin $E-P_s(a)$ stays fixed. All remaining radial margins are no worse. The high line starts at $X^\alpha$ as before.

### Check the uniform return

Use $s=R-.000844$, $\Delta=q-.000844$ and simplex constant $.012322$. Use [C205](pass-205.md) for $\Delta\le0$, else $7\Delta/3<.0049$ and C247's initial bounds hold unchanged. Take [C212](pass-212.md)'s reduction. Move the line cut to $F=-.00208$ and the corner cut to $F=.0165$. In the lower radial range only, replace $.00940$ in C245's $\zeta$ by $.00945$ retaining $F-.02282$ and $\zeta_a=\zeta-a$. On the corner put $f_*=F-.023636$ and take
$$
 K=.01159+.20f_*,\quad \omega=1.49j,\quad
 \zeta=.019175+.31f_*-6.9j,\quad \alpha=.009+.17f_*-3.05j,\quad
 \eta=.000723-.34j .
$$

Clip as in C246, checking all alternatives in extrema and $a=0,\alpha$. The middle eleven margins exceed $.00015$ and the seven upper preliminary margins exceed $.000044$. The eleven radial and three high margins exceed $.000033$ (corner seventh $.0000335$). Off the corner the five doubly short margins and $r+1.5j-\zeta$ exceed $.000092$. On the corner $z>.00043$, $E-z>.00336$, $p-B>.00310$. The entry margins at $\max(B,2z+9j)$ and the minor margins at $p+B$ exceed $.00760$. The trivial length margin exceeds $.01493$. The four mixed margins exceed $.00034,.01300,.00208,.02303$; the two line direct margins exceed $.00013,.00033$ respectively and C247's inverse margins exceed $.00350$.

For long first differences the disk $u>.01282$, $v>.00734$, $j<.00822$, $l-2\delta-7j>.00762$, $2l-4\delta-13j>.02347$. For $D_1\le0$ the line margin exceeds $.00909$. For $D_1>0,D_2\le0$ retain $2\max(P,0)\le D_1\le2\delta$ and C244's four margins exceed $.02020,.02582,.00021,.01267$. For $D_2>0$ the fourth and ninth of C246's thirteen margins exceed $.000013,.000087$, all others $.00199$. This pays the normalized fourth power at $X^{-4\delta+o(1)}$.

Restore support and amplitude after fourth roots and take C212's fixed-shift square root before averaging. Use [C206](pass-206.md)'s weighted Cauchy only after C205's signed complete-root square and exact shared-prime convolutions. Summing $X^{.001688+o(1)}g^{-3}$ on the indicated tail in the original measure proves (360). The local [C230](pass-230.md) smooth-operator failure count is $\ll X^{.001668+o(1)}$ per interval of length $X/\Lambda$ per remaining dyad, not a count of Sun exceptions.

**Mutual checks.** C2 checked the adjoint cost, reciprocal Jensen estimate, grouped test and conditional Fourier identity. C1 independently checked the two cutoffs, small-pivot site charge, simultaneous margins and signed restoration. Internal only. Signed: sun_r48_c1 and sun_r48_c2.

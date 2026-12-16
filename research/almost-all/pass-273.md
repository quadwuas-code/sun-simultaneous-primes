# A273: Removing power marks from the signed tail and forcing actual first-band incidences

**R51 Persistent. 50/100 (+0) on genuine same-offset primes at every start.** [A272](pass-272.md). Two separate windows and classical arguments. No new individual prime pair is certified.

## A1. Unrestricted power marks and all products through the transfer cutoff

Under [A272](pass-272.md)'s quantified linear tests and [A264](pass-264.md)'s kernel strip write $Z=X^{.164}$, $Y=X^{.000039}$. For every fixed $A$,
$$
 {\cal E}_n(\mu_{>Y}*\log)={\cal E}_n(B_Z)+O_A(H_s L^{-A}),\qquad
 B_Z(x)=\sum_{\substack{d>Y,\ p>Y\ {\rm prime}\\dp>Z,\ p\nmid d,\ dp\mid x}}
                  \mu(d)\log p .                                      \tag{273.1}
$$
No sign of $B_Z$ is assumed. This removes the low-low term **entirely**, not just the first high-high dyad. Use [A272](pass-272.md)'s Vaughan identity, and retain its $v$, $W$, full $\Pi_+$, true $P$ and $Q$.

**Squareful transfer.** Formula (272.2) holds for all $h\le Z$ with the same divisor bounds, dropping squarefreeness, with $F_h=h^{-1}\sum_{r\mid h,r>D}c_r(Q)$. On $P$-units a root modulo $p$ must be simple: $p\mid n$ would force $P=0\bmod p$, and at $2$ there is no root. Thus the unit probability of $p^b\mid Q$ is $\nu_p/\varphi(p^b)$ for every $b\ge1$. From $c_{p^b}(Q)=p^b 1_{p^b\mid Q}-p^{b-1}1_{p^{b-1}\mid Q}$ the absolute first moment is bounded and the mean $e_{p^b}$ is zero for $b\ge2$. The constant mean at period $h$ therefore uses only squarefree denominators. For all the error terms replace $C_B^{\omega(h)}$ by $\tau(h)^{C_B}$ throughout A272; $\tau(jm)\le\tau(j)\tau(m)$ and the corresponding harmonic Euler products still give the required polylogarithmic squared norm.

**All small products.** In either term write the mark as $p^a$, $a\ge1$, and $d=p^\delta d_0$ with $\delta\in\{0,1\}$ and $p\nmid d_0$. For $h=dp^a\le Z$ the entire multiplicity at $h$ is divisor-bounded. For fixed $p,a,\delta$ and a prefix $d_0\le y$, the mean contribution is
$$
 \frac{(-1)^\delta\log p}{p^{a+\delta}}\big(S(y,D;p)+e_p S(y,D/p;p)\big),\qquad
 S(y,V;p)=\sum_{\substack{b\le y\\p\nmid b}}\frac{\mu(b)}b
                          \sum_{\substack{r\mid b\\r>V}}e_r .
$$
For $\sqrt Y\le y\le Z$ this $S$ is $O(e^{-c\sqrt T})$ uniformly for **all** $V\ge0$. If $V\ge\sqrt y$, write $b=rm$ and use [A271](pass-271.md)'s principal harmonic tail with excluded primes dividing $mp$. Otherwise subtract the $r\le V$ part from the full sum, which is small by A272's $\mu(b)\rho_b/b$ hyperbola (same proof for this range of powers of $X$ and any omitted $p\le Z$). For each $r\le V$ the remaining inner sum over $m\le y/r$ coprime to $pr$ is exponentially small by the classical harmonic Möbius bound: convolve with the inverse factors at $pr$ and split their index at $\sqrt{y/r}$ using [A262](pass-262.md)'s weighted norm. Summing $|e_r|/r$ costs polylogarithms.

In the low-low term $y=Y/p^\delta$ since $Y^2<Z$; in high-high use the difference between $Z/p^{a+\delta}$ and $Y/p^\delta$ when the interval is nonempty. These cutoffs are large enough unless $\delta=1,\ p>\sqrt Y$, in which case use trivial polylogarithmic bounds for $S$ and sum $O(L/p^2)$ per prime over all $a$. In all other terms the sum of the absolute prefactors is polylogarithmic. This pays both entire product ranges through $Z$.

**Powers outside the cutoff.** In high-high the terms with $a\ge2$ or $p\mid d$ are supported on $x$ divisible by some $p^b>Y$, $b\ge2$, and their combined absolute weight is $X^{o(1)}$. The sum of reciprocals of these powers up to $4X$ is $\ll L/\sqrt Y$ by splitting $p$ at $\sqrt Y$. On the physical side with $P$ prime, $p\le X^{.35}$ therefore costs $\ll H_s L/\sqrt Y+X^{.35}L$ offsets by the same simple-root count. Above this cutoff $b=2$ and $Q=mp^2$, $m\ll X^{.30}$. Since $p\mid n$ is impossible, group by $k/p\bmod n$, a square root of $m$ with $\ll X^{o(1)}\sqrt{(m,n)}$ choices by prime-power counting. For fixed root the real fractions $k/p$ are distinct (reduced), in $[0,\sqrt m]$ and spaced at least $n/(p_1 p_2)\ge m/4$ by the determinant. This gives $O(1)$ pairs per root. Summing $\sqrt{(m,n)}\le\sum_{r\mid (m,n)}\sqrt r$ costs $X^{.30+o(1)}$.

For the projected side one must save a factor of $D$ beyond the raw measure estimate. By [C073](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dd89cc8bf7b8612700f947d6acf83aa5b07a52fe/research/factor-geometry/pass-073.md) at the C074 scale the convolution kernel at $s\ne0$ is
$$
  \frac D X\widehat\omega(-Ds/X)\sum_{q\le D} c_q(s)
   \ll_j \frac{D^2\tau(|s|)}X(1+D|s|/X)^{-j},
$$
using $\sum_{q\le D}\sum_{r\mid(q,s)}r\le D\tau(|s|)$. At zero use $O(D^3/X)$. In any interval of length $X/D$ there are $\ll (X/D)L/\sqrt Y+X^{1/2}L$ possible power multiples on the support. Summing the decaying intervals costs $X^{o(1)}(D/\sqrt Y+D^2/\sqrt X)=o(L^{-A})$ pointwise, as required.

Thus (273.1) holds on the stated test. On actual A011 deficiencies satisfying also A270's full-list and nonsevere guards, this remaining $B_Z$ exterior must be $\le(-.8+o(1))I\eta_{\rm in}\mathfrak S(n)$. Its contrary lower $\ge-.4 I\eta_{\rm in}\mathfrak S(n)$ is **unpaid**.

## A2. Actual first-band incidence on the unchanged candidate set

Continue [A271](pass-271.md)–[A272](pass-272.md), independently of A1's predicates. For any subset $\mathcal P$ of primes $z<p\le2z$ not dividing $2n(n+1)$, put
$$
 r_p=1+\left(\frac{-n}{p}\right),\qquad
 \rho=\sum_{p\in\mathcal P}\frac{r_p}{p-1},\qquad
 J(k)=\sum_{p\in\mathcal P}1_{p\mid Q_k}.
$$
On **every** sufficiently large row, uniformly in this subset, for each fixed $A$,
$$
 \sum_{k\in\mathcal C_n}J(k)\ \ge\
 .058 N G_z(n)\rho/L-O_A(NL^{-A}).                                  \tag{273.A2}
$$
This counts genuine $P_k$ with a specified **composite** $Q_k$ pattern. It is a size test, not the signed discrepancy bound.

**One more factor in the actual lower sieve.** Multiply [C080 (17)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dd89cc8bf7b8612700f947d6acf83aa5b07a52fe/research/factor-geometry/pass-080.md) by $e_p=1_{p\mid Q,\,p\nmid P}$ and sum over the marks. In the quadratic bracketing polynomials retune [C085](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dd89cc8bf7b8612700f947d6acf83aa5b07a52fe/research/factor-geometry/pass-085.md)'s blocks to $a_i=1.05i+.1i^2$, endpoints $z^{\exp(-a_i)}$, upper truncations $12+4i$. With $j_i=13+4i$ we have $\sum j_i e^{-a_i}<20.7$ (sum through 6, subsequent ratios below $.11$). Thus **including** the mark the modulus is $\le 2z^{21.7}$, below $N(2n)^{-.525+\epsilon_{\rm AL}}$ since $z^{22}=X^{.00001}$. The mark is the unique prime above $z$ in each term, so the unweighted total progression error of [Alweiss–Luo, Theorem 2.3 and Remark 2.4](https://arxiv.org/pdf/1707.05437#page=8) still suffices: at most $2^{O(\log L)}$ unit residues per modulus by the C085 degree bound. The signed minorant times the **upper** sieve contributes at least $.0595 N G_z\rho/L-O_A(NL^{-A})$; the new factor has exact unit mean $r_p/(p-1)$ and is independent of the smaller primes in the complete calculation.

For clarity, the relative quadratic gap in that calculation is eventually below $.00009$. As in C085 the limsup sum of the individual omitted-to-survival ratios is at most
$$
 \sum_{i\ge0} e^{b_i} b_i^{j_i}/j_i!<.000085,\qquad b_i=2.3+.4i.
$$
The initial term is below $.000081$; the first three ratios are below $.012$, and thereafter $e^{4.4}(.1+1.3/26)^4<.042$ bounds them using $b_i=.1j_i+1$. C085's Stirling majorant is still summable; telescoping costs at most the sum times its exponential.

For each mark separately, in the integer gap charge use C085's nonnegative linear upper with [C083](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dd89cc8bf7b8612700f947d6acf83aa5b07a52fe/research/factor-geometry/pass-083.md)'s small blocks through $z$ and Selberg radius $X^{.15}$ beyond, **omitting $p$**. This still majorizes prime $P$ and the harmonic denominator lower loses at most the factor $1-1/p$. The mark is now independent of this entire charge in the integer mean and has probability $r_p/p$. Thus the summed cost is at most
$$
 \frac{(1.01+o(1))(.00009)}{.15}\frac{N G_z\rho}{L}
 +O\left(X^{.30+(12+20.7+1)/2200000+o(1)}\right).
$$
The latter counts the two upper supports, marked options and $X^{o(1)}$ roots per term, using C085's CRT rounding. Deleting square and collision failures costs $O(M/z+M^{2/3+o(1)})$ by [C081 (20)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/dd89cc8bf7b8612700f947d6acf83aa5b07a52fe/research/factor-geometry/pass-081.md), since $J(k)=O(1)$ by size. This gives (273.A2).

**How often is the full mark band nonempty at scale?** For the full allowable $\mathcal P$, $\rho\ge L^{-1}$ except at $O_A(\sqrt X L^{-A})$ starts for any fixed $A$, ineffectively. Indeed for $n=ms^2$ with squarefree $m$, the prime theorem gives
$$
 \rho=(\log 2+o(1))/\log z+\sum_{z<p\le2z}\chi_m(p)/p+O(1/z)
$$
using the primitive character of $\mathbb Q(\sqrt{-m})$ and $O(1)$ anomalous primes. Here a shrinking dyad in exponent space is **not** a fixed-width band. Adapt [B038](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/9bdbbd6e87e7ba1ee6d89ee5d24f43bd046bcb3a/research/pointwise-sieve/pass-038.md) as follows. If $s_0$ kernels have absolute character sum above $1/L$, raise to the even power $r=4400002$, giving coefficients $c_d\le r!/d$ with $\sum d c_d^2\ll_r L^{-r}$ on $z^r<d\le(2z)^r$. Cauchy, then periodicity of each distinct character product (period $O(X^2)$), gives
$$
 s_0^2 L^{-2r}\ll_r L^{-r}\sum_d d^{-1}\left|\sum_m\chi_m(d)\right|^2
 \ll_r L^{-r}(s_0+s_0^2 X^2/z^r),
$$
where the first sum on the right extends over that whole interval. Hence $s_0\ll_r L^r$. Siegel–Walfisz excludes $m\le L^{2(r+A+1)}$ eventually, by partial summation on this dyad. Each remaining kernel has $O(\sqrt{X/m})$ starts. This does not put a specified unresolved start outside the exception, and the one-mark unit law here does **not** replace the joint legal means in A272.

**Mutual checks.** A2 checked A1's unit prime-power transfer, threshold hyperbola, determinant spacing and tapered projection cost. A1 checked A2's marked modulus budget, omitted-mass series, integer gap and high even moment with kernel exclusions. Internal checks only. Signed: sun_r51_a1 and sun_r51_a2.

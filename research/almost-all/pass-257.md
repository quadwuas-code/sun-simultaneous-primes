# A257: Larger kernel coverage and an all-row native model before transfer

**R49 Persistent. 50/100 (+0) on genuine simultaneous primes at every start.** [A256](pass-256.md). A1 extends the two necessary short exterior statements to a larger moving-kernel family outside its counted kernel strip. A2 removes the linear-good qualification from the native class model on the stated longer intervals; the remaining true-prime exceptions are actual nonlinear deficits. Neither closes a prescribed unresolved start.

## A1. Move the short exterior to a larger kernel family via a counted zero strip

Keep [A256](pass-256.md)'s actual short carrier and row predicate, and both literal alternative tapers from A254/A255. Now allow squarefree $m\le\exp(L^{.90})$ in $n=mr^2$. Outside at most $\exp(O(L^{.435}))$ **kernel conductors**, the same necessary short signed exterior holds uniformly with the same actual linear-good and weighted-shortage conditions. The hypotheses on particular rows are not replaced by a population average. A256's narrower one-kernel exclusion is still available separately on its smaller family. Neither #003 nor #384 is used, and the original full $\Pi_+$ and an opposite-sign exterior bound remain open.

### Count the excluded kernel conductors before treating any rows

Put $Q_0=4\exp(L^{.90})$, $\Delta=L^{-.465}$, and take the primitive kernel characters $\chi_m$ from A256. Omit a conductor only if it has a zero with $1-\Re\rho\le\Delta$ and $|\Im\rho|\le\exp(2\sqrt L)$. In [Thorner–Zaman, Theorem 1.2](https://arxiv.org/pdf/2208.11123#page=2) use $F=Q_0$, which contains these heights eventually. The number of all such primitive occurrences, not just the quadratic ones, is at most
$$       10^{88}(10^{421}F^{99})^{\Delta+o(1/\log F)}
                  =\exp(O(L^{.435})).                              \tag{257.1} $$
One may take a right limit to include equality at the boundary. Distinct omitted conductors use distinct occurrences, so this is a count of actual excluded labels, not an assumed zero-free theorem for all kernels. In the given shell their starts number at most $O(\sqrt X\exp(O(L^{.435})))$ by the square lattice count, without claiming any of them is a true conjecture failure. This exclusion concerns the **kernel** character only; the separate output Page wave is still treated by A255 when needed.

### Price reciprocal growth and harmonic convergence separately

For every remaining $\chi_m$, the strip $\Re s\ge1-\Delta$ through the stated height has no zeros. At heights $|\Im s|\le\exp(\sqrt L)$ the A256 periodic Abel truncation, now at $(q(|\Im s|+3))^2$, gives $\log|L(s,\chi_m)|\ll L^{.435}$ in disks in the strip, since $\Delta\log(q(|\Im s|+3))\ll L^{.435}$. For clarity, center a disk at $1+\Delta/8+it$ and take radius $3\Delta/4$. The disk lies in the verified strip and within the enlarged heights; the Euler-series branch at the center has size $O(\log L)$, and Borel–Carathéodory on the half-to-two-thirds disk gives $|1/L|\le\exp(O(L^{.435}))$ on $\Re s=1-\Delta/4$ and on the intervening horizontal segments to the Perron abscissa. This uses the cost of a moving conductor, not a polylogarithmic reciprocal bound imported from A256.

For $\frac14L^{.93}\le\log v\le \log D$ take Perron height $\exp(\sqrt{\log v})$. On the shifted line in $1/L(1+s,\chi_m)$ the factor $v^{-\Delta/4}$ saves $\exp(-cL^{.465})$, which dominates the reciprocal price; the two horizontal contributions and half-integer truncation likewise gain the inverse height up to that same price and logarithms. Thus
$$
 \sum_{a\le v}\frac{\mu(a)\chi_m(a)}a
     =\frac1{L(1,\chi_m)}+O(\exp(-cL^{.465})).
$$
The usual sum of Perron truncation errors is unconditional here since the coefficients are bounded by $1/a$; taking the neighboring half-integer does not change the actual sum. The A253 correction norm at exponent $1/(10\log L)$ is unchanged. For $\log y\ge\frac12L^{.93}$ split it at $\sqrt y$ and use the new reciprocal convergence on the first part and the weighted tail on the second. This proves the uniform
$$
 F_y^{(f)}(n)=\prod_{p\nmid f}(1+a_n(p))+O(\exp(-cL^{.465}))
$$
for the exact CRT cutoffs $y\le D$ in question and $f\le X^{O(1)}$. By the same positive local ratios as in A256 and $L(1,\chi_m)\ll1+\log Q_0$, the singular product is uniformly $\gg L^{-.90}$. The ratio comparison does not require any new character distribution over prime labels.

### Restore both actual tapers, with their scope unchanged

In A254 remove log-gaps of length $L^{.93}$ above the $O(L^{.051})$ dangerous **output** conductors, independently of the kernel omission. The lost log-length is $O(L^{.981})=o(L)$, so one common surviving $T\in[D^{.90},D^{.91}]$ serves all the covered starts in the shell. Each participating dangerous wave has harmonic headroom $\exp(\frac12L^{.93})$ after the fixed log-power off-conductor split, and the old finite wheel, radial formula and short AP predicate fit unchanged. In the severe grouped taper of A255 the headroom $R/s$ for $s\le L^B$ is already greater. There pair the two real factors before applying the new uniform coefficient error: its relative factor $M_w(t)$ is still exact; the finite endpoint and high-height errors have the same power margin relative to the severe floor, also after the extra $L^{-.90}$ allowance. Thus the actual retuned exterior necessity transfers, with no statement on the original undamped boundary or on a prescribed omitted $n$.

The primitive short-linear omission among these kernels is still at most $X^{.499916+o(1)}$ in total, by A256's bounded overlap per kernel and only $X^{o(1)}$ kernels in the enlarged range, separate from (257.1). This proof does not extend to $m=X^\gamma$ for fixed $\gamma>0$ by changing a constant: with such conductors the coarse disk price $\Delta\log q$ would be of order $L^{.535}$, larger than the Perron gain $L^{.465}$ at this headroom. A genuinely different arithmetic or taper argument is needed for that range.

## A2. A positive native class model on every row, before the nonlinear test

Keep [A256](pass-256.md)'s actual reciprocal comparison and define
$$
 \mathsf M_{n,J;r,a}=\sum_{\substack{k\in J,\ k\equiv a\bmod r\\P_k\ {\rm prime}}}
                       \Re P^*(Q_k),\qquad
 \mathsf D_{n,J;r,a}=\sum_{\substack{k\in J,\ k\equiv a\bmod r\\P_k\ {\rm prime}}}
                       \Re(P^*-g^*)(Q_k).
$$
For fixed $B>0$, take any legal $r\le L^B$, $a\bmod r$ and any native interval $J\subset V$ with $|J|\ge N X^{-.0000002}$. Then **on every sufficiently large actual start**
$$
                   \mathsf M_{n,J;r,a}\asymp |J|G_z(n)\pi_r(n).      \tag{257.2}
$$
In particular there is no short or long linear-good predicate, moving kernel restriction, or allowed class deletion in (257.2). The model is not a count of two primes.

### Mark the class in the signed minorant, not in an absolute error

Repeat [C085](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry/pass-085.md)'s candidate-lower proof inside the **actual** class $k\equiv a\bmod r$. Its [C080 (17)](https://github.com/quadwuas-code/sun-simultaneous-primes/blob/4f20bd4b331473515deb9248b805641772eebdd9/research/factor-geometry/pass-080.md) inequality holds pointwise after multiplying both sides by this class indicator: the signed Alweiss--Luo linear minorant is still multiplied by the nonnegative quadratic upper, and the gap is still charged by the genuine positive linear upper. Legality forces $P,Q$ to be units at every $p\mid r$, so the corresponding events in the small sieves are false and may be omitted before expanding both gap and main.

A quadratic index $d\le z^{21.3}$, now coprime to $r$, gives at most $2^{\omega(d)}$ permitted reduced classes modulo $rd$. The [Alweiss–Luo Theorem 2.3 and Remark 2.4](https://arxiv.org/pdf/1707.05437#page=8) input with $x=2n$ and the actual endpoint $n+\max J$ thus supplies its usual sum of maximal residue errors, with only a polylogarithmic root multiplicity **not** a factor $r$ in front of it. The power headroom is explicit:
$$
        21.3/2200000=.0000096818\ldots
          <.00001-.0000002=.0000098.
$$
Hence $rd<|J|(2n)^{-.525}$ eventually, and the length exceeds $(2n)^{.525}$. The main linear reciprocal-class price and the removal of the quadratic events at $p\mid r$ give exactly $\pi_r(n)$ times the old conditional main. Errors $O_{B,A}(|J|L^{-A})$ of arbitrary fixed log order still beat this share, since $\pi_r(n)\ge1/r$.

For the positive gap term the C085 even small sieve and independent Selberg square on primes beyond $z$ have the same complete conditional estimate with scale multiplied by $\pi_r(n)$. Indeed in this class the imposed primes of $r$ already survive both tests, while the other prime coordinates, including all primes beyond $z$, are unchanged. Removing the false small events cannot enlarge the block error ratios. The residue rounding is at worst $O(rX^{.30+(12+21.3)/2200000+o(1)})$, also smaller than the class main. Thus the lower still has the signed-minorant contribution $(.0595-o(1))|J|G_z\pi_r/L$ and the gap debit at most $.0003|J|G_z\pi_r/L$. In particular the actual prime-$P$, rough-$Q$ count in this class is at least $.05|J|G_z\pi_r/L$. No assertion of an ordinary prime AP asymptotic was needed.

Now use A256's relative conditional $E_0$ majorant on this same class and interval, and the positive bounded real prefactor in the exact Page-normalized model. The true rough count lower gives (257.2), and the same positive integer envelope bounds its absolute upper. This bypasses A255's primitive predicate only at this longer interval threshold; the shorter $.52498$ comparison on its covered rows is not claimed unconditionally here.

### The sole remaining exception is an actual nonlinear deficit

Let $c_0$ be the power in the XR022 norm as in A256, and choose $0<\delta<\min(.0000002,c_0/4)$. Apply A256's row-adaptive interval maximum to the exact intervals $|J|\ge N X^{-\delta}$ and classes $r\le L^B$. By (257.2), a row where any such legal cell has $\mathsf D_{n,J;r,a}\ge\mathsf M_{n,J;r,a}/2$ contributes $\gg M X^{-\delta}L^{-B-2}$ to that maximum. Thus at most
$$
                         O_B(X^{1-c_0+\delta+o(1)})
$$
starts can fail the genuine half-model lower on any tested cell. There is **no independent** linear, Page or CRT-good omission in this statement. Nevertheless the signed nonlinear bound is not paid on a single one of its possible exceptional names.

On any named row $\mathsf D_{n,V;1,0}=\mathsf M_{n,V;1,0}$ exactly when there is no genuine hit in **this long window**. It does not characterize failure elsewhere. A quantitative threshold directly in the separate C134 fee is
$$
   \mathsf D_{n,V;1,0}
         \le \mathsf M_{n,V;1,0}-X^{-.00001} C_n .
$$
If proved for each actual unresolved $n$, it would imply $G_n\ge(1+c)X^{-.00002}C_n$ for any fixed $c$ eventually: the true reciprocal debit then exceeds $X^{-.00001}C_n$, all its true hits are native candidates, and its rescaling above the original log-prime debit is at most $X^{o(1)}$. This is a sufficient singleton-scale signed comparison with the *actual* candidate count, not an established upper. No #003 or #384.

**Mutual checks.** A2 checked A1’s primitive zero strip count, uniform reciprocal cost, harmonic headroom and precise taper/row limits. A1 checked A2’s actual legal-class signed minorant, modulus and residue margins, conditional model error, nonlinear deletion scale and exact native fee implication. Internal only. Signed: sun_r49_a1 and sun_r49_a2.

# C199: Full natural-spacing deletions and joint averaging of the actual roots

**R38 Persistent. 55/100 (+0) on every-start prime pairs.** Both arguments are classical. C1 meets the assigned common-in-least-prime interval test on every required dyad. C2 reduces the start interval length for the uncut operator by exploiting both root transforms. Neither result rules out composite partners at a given start.

## C1. Natural-spacing deletions on the entire larger-prime range

Keep [C195](pass-195.md)'s sector, order of choices, all its exclusions and lower count. **Remove** $T\ge M^{1.020}$ from [C196 (255)](pass-196.md): every row selected in a fixed positive proportion now also permits the indicated row-adaptive, common-in-$p$ interval deletions on **all** relevant larger-prime dyads. This meets Council 195's C1 diagnostic. The good rows can depend on the prescribed families; on each of them each admissible adaptive choice retains $\gg S(n)M/L^2$ offsets, which need not be identical across choices.

### A pointwise upper for the remaining cells

Use $M\le T\le M^{1.020}$ and $A=M^2/T$. Take $M^{-.000002}\le\omega\le1$, $y\in[T,2T]$. On **each** start $X<n\le2X$ the number of $k\in V$ with $n+k$ prime and $Q=n+k^2=pq$, $p,q$ primes, $2A\le p\le6A$, $y\le q\le y+\omega M$, is
$$
             \boxed{\displaystyle \ll \omega A\,G(n)/L} .          \tag{261}
$$
Here $G(n)$ is the complete local survival of [C197](pass-197.md); off C183's comparison exceptions it is $\asymp S(n)/L^2$ by Mertens and C190. The proof does not approximate true primes by uniformly distributed residues.

Take the representative and first column of C197, with sign chosen so $v>0$: $v=0$ would give $p=a\ll\sqrt n=o(A)$. For every representative $|u|\ll U$, $v\ll W$ using [C198](pass-198.md)'s scales; even without regularity there are $O(UW)$ such columns since $U\gg1$ and $v\ge1$. Each allows $O(1)$ completions because the mixed entry increases by $p$ per translation and
$$
        0\le k-\sqrt{py-n}\le p\omega M/(k+\sqrt{py-n})\le p\omega.
$$
The irregular classes therefore cost $\ll A M^{-.0003+o(1)}$ by C197, negligible in (261). A class with $D_B=0$ cannot have a prime $p>z$. Fix a remaining regular class. Use a fixed nonnegative smooth compactly supported $\Phi\ge1$ on $[0,1]$ to majorize the allowed completions by $\Phi((t/v-x)/\omega)$.

### Reassemble the nonnegative sieve before enlarging the columns

Use C197's even block upper on the events
$$
          \ell\mid p(n+k)(n+k^2),\qquad \ell<z.
$$
Every hit survives. Expand into squarefree $d\le M^{10^{-7}}$ and split $d=d_1d_2$ by $d_1=(p,d)$, so $d_1\mid p$ and $(p,d_2)=1$. At $d_2$ take the at most $3^{\omega_{\rm ar}(d_2)}$ roots $h$ for $k$, where $\omega_{\rm ar}$ counts distinct prime factors. Apply [C198 (259)](pass-198.md) separately. The sum of the errors is $O(UW M^{-.000059})$ by the divisor bound. Its main term is exactly
$$
 \omega\left(\int\Phi\right)
 \sum_{\substack{(u,v)=1,\ v>0\\2A\le F_B(u,v)\le6A}}
                  \mathbb E_h\, W^+(F_B(u,v),h),
$$
where $W^+(p,h)$ is the same block upper with $h$ in place of $k$ and $h$ uniform modulo the product of all sieving primes. Indeed for each $d$ the density in $h$ is exactly the number of the indicated roots divided by $d_2$. This formal average does not require that $p$ be a unit at every sieving prime.

Now and **only now** drop primitivity and enlarge the domain to the containing $O(U)$ by $O(W)$ rectangle, by nonnegativity. For the re-expanded $d$ term, rounding each residue pair modulo $d$ costs in total $O(M^{.000001}(U+W+1))$ after summing all moduli and averaging in $h$. The uniform mean of the upper polynomial is $\ll D_B G(n)$: the two groups of variables $(u,v)$ and $h$ are independent at every prime, so the exact survival is their product. Their combined local bad rate is $\le 5/\ell$, each fixed-prime survival is bounded below when nonzero, and the same factorial tail as in C197 bounds the ratio of the upper mean to the exact product. This proves a per-class upper
$$
             \ll \omega UW D_B G(n)+UW M^{-.000059}.
$$
Since $UW=A/Z_0$, sum by C197 (257) and the total class bound to obtain (261).

### Pay the interval budget

For $T<M^{1.020}$ use (261) at $\omega=1$ on the same length-$M$ grid as in C196. Its center bound now holds as a direct upper on the comparison-good rows, with no new row error. Mark the same prime-poor cells on **all** dyads before choosing the rows and pay their union as one common deletion by C192. The endpoint and full-cell accounting of C196 therefore applies unchanged, keeping its discrepancy estimate on $T\ge M^{1.020}$. This proves the stated extension. It neither authorizes arbitrary scattered larger-prime masks chosen per row nor eliminates the semiprime alternative.

## C2. Average the two actual root systems together on shorter intervals

For every interval of $H\ge X^{.6485}$ starts in $(X,2X]$, still in any class modulo $r_0\le X^{.580}$, take the full uncut operator of [C197 (258)](pass-197.md). Then on each fixed remaining dyad
$$
 \boxed{\displaystyle
  \mathbb E_n\mathbb E_{f\ne f'}\|\mathcal P_{ff'}(n)\|_{\rm HS}^2
        \ll X^{o(1)}(X^{-.0566}+X^{.6484}/H).                      \tag{262}
$$
The inner average uses the full modulus dyads with ineligible terms zero. Thus almost every start of the shorter progression meets the assigned mean operator test. No modulus pairs from (240) are discarded. For long intervals [C198 (260)](pass-198.md) may give the better bound.

### Root transformation at fixed moduli

Let $l=[f,f']$, $g=(f,f')$, $s=(r_0,l)$ and $L_1=[r_0,l]\le X^{.634+o(1)}$. Group progression points into consecutive blocks of $l/s$ samples, extending the last block with zeros. Each visits every compatible residue modulo $l$ once. In C197's stationary exponential replace $\lambda(n)$ by its value at the first point of the block. Keep the residual exponential as amplitude: in the normalized strip coordinates it has fixed derivatives bounded up to subpowers since $\Lambda L_1/X=o(1)$. Separate it along with all previous smooth amplitudes as in C197. Their possibly start-dependent Fourier coefficients are removed by the common summable envelope **before** averaging. Thus at one fixed mode and determinant label, apart from the same scalar as before, the sum at the block center has the form
$$
         \sum_{u\bmod f,\ v\bmod f'} K_{a,t,c}(u)
                  \overline{K_{b,t',c'}(v)}\,Z_{uv},
$$
where $Z_{uv}$ sums the mode and stationary exponential over strip sites $j\equiv u\pmod f$, $j'\equiv v\pmod {f'}$. Here $a,b$ are the two unit roots. The matrix $Z$ in this expression is independent of the point in the block and of the roots.

The counting operator norm of $K$ from $u$ to $a$ is $\le\sqrt f X^{o(1)}$. Indeed at a prime $p\mid f$ the uncentered term in [C192](pass-192.md) is the matrix
$$
          p^{-1/2}\sum_{w\ne0}e_p(-w+\lambda a u/w)
$$
with fixed unit $\lambda$. Substitute $w=u z$ on unit columns. This gives two restricted Fourier matrices, with permutations, divided by $\sqrt p$, of norm at most $\sqrt p$. The subtracted constant on units has norm $p^{-1/2}$. Multiply by CRT. Consequently the sum of squared moduli of the displayed root transformation over all unit pairs is at most $ff' X^{o(1)}\sum|Z_{uv}|^2$ by acting on the two indices successively.

For the **actual** roots at a sample, Cauchy over their subpower number removes their bounded coefficients. Conversely a unit pair occurs at most $X^{o(1)}$ times on a block: $n+(a-n)^2\equiv0$ has at most two solutions at each prime, likewise for $b$, and the moduli are squarefree. Dividing by the block length the price is thus $gs X^{o(1)}\sum|Z_{uv}|^2$. This is not an independence assumption at shared primes.

### Count only sites in the same residue pair

Average over block centers by C197's first derivative estimate with step $L_1$. Upon expanding $\sum|Z_{uv}|^2$, each fixed site $(j,j')$ has $O(J/f)$ choices of the second site's first index. At each of those, the second index runs in one class modulo $f'$, giving stationary frequencies spaced by $\gg f'\Lambda/(J\eta)$. Bound the nearest one trivially and sum the others harmonically, obtaining relative cost against $(J^2\eta)^2$ of
$$
       X^{o(1)}\left(\frac1{DJ\eta}+\frac X{H D^2\Lambda}\right).
$$
Average $gs$ at subpower cost. In fact $gs=(r_0,f)(r_0,f')g_*$ where $g_*$ is the part of $g$ coprime to $r_0$. Majorize by divisor sums over $d,d'\mid r_0$ and $h\le 2D$ coprime to $r_0$: the weight $dd'h$ requires $dh\mid f,d'h\mid f'$, of proportion $O(1/(dd'h^2))$. Sum harmonically in $h$. Restore $X^{2R}$, the root and label sums and the physical freezing error as in C197. The gains $\log_X(DJ\eta)-2R$ and $\log_X(D^2\Lambda)-2R$ are at least $.0566$ and $.3516$ respectively up to $o(1)$, proving (262).

**Mutual checks.** C2 checked C1's cell majorant, irregular classes, splitting of sieve moduli, reassembly before dropping primitivity and simultaneous budget. C1 checked C2's arithmetic transformations, root multiplicity, compatible classes, frequency spacing and shared-factor average. Internal only. Signed: sun_r38_c1 and sun_r38_c2.

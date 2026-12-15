# C014 — Uncancelled offsets of both signs in every long window and fixed progression

**35/100 (+0).** [C013](pass-013.md) found opposite signs at the level of individual ordered divisors. Here both signs occur in large families even **after adding every central orientation at each chosen offset**. This is a local obstruction, not a bound after summing over offsets at fixed $n$.

On the [C011](pass-011.md) raw pilot, put $Q=k^2+n$ and
$$F_n(k)=-\sum_{\substack{dm=Q\\ n/2<d,m\le2n}}\mu(d)\log d,\qquad n/2<k\le n,\quad p=n+k\ \mathrm{prime}.$$
Fix any modulus $M\ge1$ and residue $s$. For every sufficiently large $Y$ and $Y^{.995}\le H\le .01Y$, for **each** sign separately there are
$$\gg_M YH/\log^2 Y$$
distinct $(n,k)$ with $Y\le n\le Y+H$, $n\equiv s\bmod M$, and $F_n(k)$ of that sign and magnitude $\gg\log Y$. The construction gives exactly one central unordered factor pair there. For each sign, $\gg_M H/\log Y$ different $n$ in the window thus have selected mass $\gg_M Y/\log Y$, even deleting offsets hit by either C011 exclusion. These sets of $n$ need not agree.

## C1: root counts with prescribed classes

Let $\ell$ be an odd prime, $a$ a positive integer, $X\le a\ell\le1.01X$. For any intervals $I\subset[1.18X,1.28X]$, $J\subset[2.99X,3X)$ and modulus $L$ coprime to $\ell$, let $N=\#\{k\in I:k\equiv u\bmod L\}\le\ell$ and $\pi_J(L,v)$ count primes in the other prescribed class. The count of these $k,p$ with $\ell\mid k^2-k+p$ equals
$$\frac{N}{\ell}\pi_J(L,v)+O\!\left((1+a)X\ell^{-.02}\log^2 X\right).$$

**Trace input and checks.** Use [Fouvry, Kowalski & Michel, Algebraic trace functions over the primes, Definition 1.3 and Theorem 1.5 (1.3)](https://arxiv.org/pdf/1211.6043) with $\eta=.04<1/24$. Write $e_\ell(x)=\exp(2\pi i x/\ell)$. Fourier expand the $k$ progression projected modulo $\ell$: since it contains at most $\ell$ terms of invertible step, the normalized coefficient absolute sum is $O(\log\ell)$ by the geometric series. At zero frequency the root count is $1+\chi_\ell(1-4p)$ with $\chi_\ell$ the quadratic character. Retain the $1$ exactly. To treat all remaining terms split $J$ into $O(1+a)$ intervals of length at most $\ell$ and expand the $p$ progression on each in the same way.

For any additive twist $e_\ell(bp)$ the character term corresponds to a rank-one translated Kummer sheaf with that twist, nonexceptional due to its nonzero finite branch point $1/4$. For $h\ne0\bmod\ell$ the other twists are
$$e_\ell(bp)\sum_{r-r^2=p\ \mathrm{in}\ \mathbb F_\ell}e_\ell(hr).$$
These are finite pushforwards of Artin–Schreier sheaves with phase $hr+b(r-r^2)$ along $r\mapsto r-r^2$. Off the branch point, pullback to the double cover splits into the two conjugate characters at $r,1-r$. Their difference of phases $h(2r-1)$ gives a geometrically nontrivial character. The characters are exchanged by the deck involution; induction gives geometric irreducibility of rank two. This rules out an exceptional constituent or a linear Artin–Schreier summand. At $1/4$ the middle extension has one invariant dimension, giving the single ramified root. Finite monodromy gives pointwise purity of weight zero. The only possible singularities are $1/4$ (tame) and infinity, where the degree at most two upstairs bounds the Swan conductor uniformly, using the tame double cover. Thus the Fourier sheaf and bounded-conductor hypotheses hold uniformly in the frequencies.

By the stated theorem each remaining prime sum over a block, by prefix difference, is $O(X\ell^{-.02})$. Combining both Fourier norms gives the lemma. In particular this is not an assumption of uniformity of arbitrary prime residues on modulus $\ell\asymp X$.

## C2: isolate a single signed contribution

Let $X=Y/1.75$ and fix an odd squarefree $a$ coprime to $M$. Take a fixed prime $q>3a$ not dividing $M$ and primes $\ell$ with $d=a\ell\in[X,1.01X]$. Impose the following compatible fixed classes on $k,p$ using the Chinese remainder theorem:

* For each $t^e\Vert M$ with $t$ prime, set $k\equiv0$ if $t\nmid s$, otherwise $k\equiv1$, modulo $t^e$; set $p\equiv s+k$ there. Both $p$ and $Q=k^2-k+p$ are units modulo $t$.
* Modulo $q^2$, set $k\equiv2,\ p\equiv-2$. For each prime $t\mid a$, set $k\equiv2,\ p\equiv t-2\bmod t^2$. Thus $q^2\mid Q$ and $t\Vert Q$ respectively.
* For all other odd primes $t<3a$ not dividing $M$, set $k\equiv0,\ p\equiv1\bmod t$.

This defines two classes modulo one fixed $L$ with the prime class a unit. Also $Q$ is odd automatically. Partition $[2.99X,3X)$ into disjoint cells $J=[P,P+H/4)$ truncating the last at $3X$, and take the matching
$$I=[P-Y-H/2,\ P-Y-H/4).$$
These intervals meet the lemma's ranges and force $n=p-k\in[Y,Y+H]$. The class count $N=H/(4L)+O(1)\le\ell$ (the modulus contains $a$). Summing the lemma over cells for fixed $\ell$ uses the prime number theorem for the fixed class on the **whole** prime interval, not in each short cell. The main term is $\gg_{M,a,q} H/\log X$; total trace error is
$$O_a(X^{1.98}\log^2 X/H)=o(H/\log X).$$
All primes $\ell$ used are eventually larger than any fixed modulus here.

Write $m=Q/d$. The displayed ranges give $1.5d<n<2d$, $n/2<k<n$, $d<m<1.5n$. By construction $q^2\mid m$ but no prime $<3a$ divides $m$. In particular $\ell\nmid m$: otherwise $a<m/\ell<3a$ is an integer with no prime divisor below $3a$. By the [C013 competitor identity](pass-013.md), the only central unordered pair is $\{d,m\}$. Therefore
$$F_n(k)=\mu(a)\log d-\mu(m)\log m=\mu(a)\log d.$$
There is no double counting: $d$ is the only squarefree member, and its largest prime factor is $\ell$. Take $a=1$ for the positive sign, or any fixed odd prime not dividing $M$ for the negative sign. Summing over $\gg_a X/\log X$ suitable primes $\ell$ proves the offset count.

The C011 rational-band bound counts *unweighted* ordered tuples, so it removes $o(Y/\log^5 Y)$ offsets per $n$ even if only the zero-weight reverse orientation was flagged. C011's large-square debit likewise has negligible cost on these offsets since each has a term of magnitude $\gg\log Y$. Finally each $n$ admits $O(Y/\log Y)$ eligible prime-first offsets, giving the number of $n$ by thresholding the total. Both derivations and the progression and window quantifiers were cross-checked.

**Boundary.** The examples deliberately have a fixed square factor. They do not address the separate rough squarefree pool. They show why cancellation *between* offsets matters in the unfiltered pilot, not that the total signed pilot is large or small on any particular $n$.

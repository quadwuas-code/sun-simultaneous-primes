# Infinite prime chains · Lean verification status

**Theorem 1.1 and Corollary 1.2 of [the manuscript](../papers/prime-chains/main.pdf) are still open in Lean.** This update proves several missing steps of the argument. It does not change the published manuscript. It supplies two explicit reductions, each with a separate analytic hypothesis. The source contains neither a proof placeholder nor a declaration assuming that a paper or conjecture is true.

## A starting prime supply with no distribution hypothesis

For every integer $X\ge 65{,}536$, put $L(X)=1+\lfloor\log_2 X\rfloor$. Lean proves

$$
  X < 4 L(X)\ \#\{p\in[X,2X]\colon p\text{ prime}\}.
$$

The proof in [Population.lean](Sun/Population.lean) uses the central binomial coefficient, prime valuations and an upper bound on a product of small primes. The statement for the actual population is `Sun.Chain.Plan.population_lower`. The subsequent population bounds subtract the cost of exclusions. The existence of a *retained* prime requires information about its successors.

## Route 1 · Reduce the problem to a count over shifts in one interval

Put $t=1$ or $4$, $X_j=t^2 n^{2^j}$, and take $21X_j<20tk$ and $4tk<5X_j$. Thus $t=4$ gives the smaller offsets used for the linked Sun rows. The binary digit function is also defined at zero with value 1.

The premise `OneInterval` in [OneStep.lean](Sun/OneStep.lean) counts integer shifts $y/2\le u\le By$. For $b=0,1$ it examines the actual number $R$ of integers $k$ in the window at scale $y$ for which $k^2+bk+u$ is prime. The case $b=1$ requires odd $u$. In the linked version, for $b=1$ and prime $y\le u\le2y$, it also requires both $u-k$ and $u-k-1$ to be nonprime.

For one common conductor $M(y)$, remove the congruence obstruction

$$
\gcd(|4^bu-b|,M(y))^2>M(y).
$$

The remaining estimate asks for constants $c>0$ and $q\ge0$ such that for every sufficiently large $y$ the number of remaining shifts with

$$
 c L(y)L(L(y)) R < y
$$

is at most $y/2^{2^{\lfloor L(L(y))/10\rfloor-q}}$, with subtraction truncated at zero. The conductor is 1 or squarefree, eventually at most $y$, and in the nontrivial case eventually at least every fixed power of $L(y)$. These are **requirements**, including the estimate on the number of bad shifts. None is inserted as a Lean axiom.

| Result | What the kernel checks |
|---|---|
| [Conductor.lean](Sun/Conductor.lean) | A quantitative divisor bound gives parent and child losses for any eligible modulus, even when the modulus changes at each scale. |
| [Scales.lean](Sun/Scales.lean) and [ScalesStretch.lean](Sun/ScalesStretch.lean) | Explicit scales, fourth-root cutoffs and branching thresholds. The pure square case retains a stretched exponential loss bound under a corresponding one-step input. |
| [Bridge.lean](Sun/Bridge.lean) | For each rule $k^2+bk+ap+c$, inject $p$ into the ordinary shift $ap+c$, check parity and signed constants, and bound failures for the whole menu. |
| [Infinite.lean](Sun/Infinite.lean) | The same retained sets work for all depths, all fixed logarithmic powers and history-dependent strategies. It gives nonempty sets and lower bounds on the number of distinct successors using the actual parent prime. |
| [OneStep.lean](Sun/OneStep.lean) | `menu_from_intervals`, `mixed_from_intervals` and `linked_from_intervals` assemble these results from the stated one-interval premise. |

For example, the linked theorem uses $B=3$ and $t=4$. Given that one-interval input, it constructs linked rows for **every sufficiently large initial scale $16n$**. It does not let a user prescribe the initial prime or the integer in a Sun row. The menu with $t=1$ covers square and consecutive-product steps. Distinctness is proved separately for the offsets and for their prime images.

## Route 2 · Start before the prime count

The [second reduction](Sun/Analytic.lean) proves `Sun.Chain.Analytic.linked_from_local_tests`. Its premise `LocalTests` uses finite signed sums, a model, a quantitative budget and a conductor law at one scale. No retained set, infinite path or estimate counting successful prime successors occurs in its definition.

**Actual progressions.** Let $\rho_d(p)$ count the residues $0\le k<d$ for which $p+k(k+1)$ is odd and divisible by $d$. For any list of distinct natural numbers $p\le2X$ and any $d>0$,

$$
\sum_p \rho_d(p)\le 2X+d .
$$

[Progression.lean](Sun/Progression.lean) injects each accepted pair into the integer $d\lfloor p/d\rfloor+k$. Exact periodicity and summation by parts then give a bound for arbitrary signed shifts. With total variation at most $W$ per row, including the right endpoint, the contribution from actual square counts over moduli up to $N$ costs at most $(N+1)(2X+N)W$. There is a separate term for the model's discrepancy from the complete-period mean. Only the actual-count term has been bounded here.

**Sieve comparison.** [CompareTree](Sun/CompareTree.lean), [CompareSplit](Sun/CompareSplit.lean), [CompareCut](Sun/CompareCut.lean) and [Compare](Sun/Compare.lean) expand the integer sieve weight, stop at a labelled prime, separate the resulting order test and derive an estimate from linear and bilinear bounds. [CompareTail](Sun/CompareTail.lean) reduces a separated model tail to finite second moments. It also proves ways to control those moments from row sums of the associated Gram matrices.

**Endpoint losses.** [Determinant](Sun/Determinant.lean) and [DeterminantEndpoint](Sun/DeterminantEndpoint.lean) reduce integral binary forms by determinant-one matrices and identify the relevant semiprimes, including prime squares. [DeterminantLocal](Sun/DeterminantLocal.lean) gives the local passing counts. [DeterminantCount](Sun/DeterminantCount.lean) and [DeterminantCharge](Sun/DeterminantCharge.lean) bound the semiprime and linear exclusions by finite sifted counts. [Analytic](Sun/Analytic.lean) inserts those upper bounds into the model shortfall and carries the estimate through the full infinite iteration.

### What a complete proof still needs

1. Construct the concrete kernel and smoothing weights and justify their integer-scaled approximations. Bound the model's progression errors and prove the required bilinear cancellation. The [GMPP preprint, Definition 1 and Proposition 2.4](https://arxiv.org/pdf/2610.41356v1#page=6) supplies a key input in the written argument. There is no project axiom for it.
2. Control the kernel correlations, the real-character exception, the principal contribution and the conductor size. The abstract finite inequalities in Lean supply no asymptotic cancellation by themselves.
3. Prove the necessary savings for the sifted inverse-pair boxes and the two unwanted linear prime tests. Exact local densities alone do not bound the global discrepancy.
4. Show that these bounds jointly satisfy the final budget for every sufficiently large scale. The general real normalization in the manuscript would also need an extension beyond the two integer normalizations used here.

These two routes are alternatives. Route 1 covers adaptive menus. Route 2 targets the nontrivial linked representations. Proving either premise for the appropriate case would remove the corresponding conditional dependency.

## Reproduce and inspect

From the repository root run `python formal/verify.py` with the pinned Lean toolchain. The [verification record](verification.txt) lists source digests, local declarations and their axiom dependencies. For the two theorem statements run the following commands from the `formal` directory after a normal `lake build`.

```sh
lake env lean --stdin <<'LEAN'
import Sun.Analytic
#print Sun.Chain.Bridge.OneInterval
#check Sun.Chain.Bridge.linked_from_intervals
#print Sun.Chain.Analytic.LocalTests
#check Sun.Chain.Analytic.linked_from_local_tests
#print axioms Sun.Chain.Analytic.linked_from_local_tests
LEAN
```

The last command reports logical foundations. The preceding declarations show the mathematical hypotheses still required.

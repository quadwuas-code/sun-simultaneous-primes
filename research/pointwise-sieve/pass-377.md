# B377: Exact two-end regression and the surviving three-factor sites

**R61 Persistent. Team B 45/100 (+0) on genuine prime pairs at every start.** [Council 370](handoff-370.md). Separate classical comparisons; no cross-credit.

## B1. Frozen audit: an exact endpoint and projection regression

To check [B376 (378)](pass-376.md) independently of floating-point phases, evaluate the finite identities in $\mathbb F_{211}$ with $e(j/105)=4^j$ ($4$ has order $105$). Use $f=3,U=35,Q_1=5,d=2,P_0=6,c_d=1,Z_d=240,N=960,J'=5$. With $[x]_p$ the least nonnegative residue use the test arrays
\[
 A(w)=1+[w]_3^2,\quad P(u)=(1+[u]_5)(2+[u]_7^2),\quad
 M(w)=(3+[w]_5^2)(4+[w]_7).
\]
This is an algebra check, **not** a model for the actual label weights or an admissible Sun block. For $h=\pm1,\ldots,\pm4$, $u=w+6h$, sum $A(w)P(u)M(w)$ on the true two-puncture mask $0<|u|,|w|\le960$ with weight $(5-|h|)/25$ per shift. In the projected column replace $PM$ by $\bar P M+P\bar M-\bar P\bar M$, with $\bar P(x)=\sum_{i=0}^4P(x+7i)/5$ and likewise for $M$. The computed residues were
\[
 \begin{array}{c|rr}
 &\text{all}&\text{projected union}\\ \hline
 \text{physical}&103&182\\
 j=0&125&175\\
 j\ne0\text{ by (368)}&189&7
 \end{array}                                                    \tag{380}
\]
For the second row use $(1919-6|h|)$ times the complete $105$-mean at fixed $h$. For the third take $1\le j\le104,\ 0\le\kappa<35$ with local transform indices $2j,6\kappa,12j-6\kappa$ modulo $3,35,35$ and union $\kappa=0,2j\bmod5$. Both equalities of row one with rows two plus three held **at all eight shifts separately**. Changing just the shifted endpoint argument from $\kappa-2j$ to $\kappa+2j$ gave $131$ instead of $189$; the fixture detects this sign error. Nothing in this check prices (376).

## B2. Which three-factor sites really survive?

On [B376 (379)](pass-376.md)'s physical support let $g=(Q,M_z)$, $\lambda=\#\{p\mid Q:z<p\le z^6\}$ and $\nu=\#\{p\mid Q:z^6<p\le z^{12}\}$. Define
\[
 \mathfrak m(F)=\delta_X\sum_{e\in\mathcal E_3} Lc_e\,
    \mathcal L_I^0[1_{e\mid Q}1_{g=1}1_{Q\ {\rm squarefree}}F],
 \qquad D^\ne=[1_{g\ne1}A_w]_3.
\]
Let $\varepsilon_3$ be exactly the **negative** of the last signed bracket in the first line of (379). Then
\[
 D_{w,3}+H_3=D^\ne+
 \frac1C\mathfrak m\!\left(1_{\{\lambda>0\}\cup\{\nu=0\}}(\log2-\nu)\right)
      +\varepsilon_3+o(1),\qquad |\varepsilon_3|\le10^{-19}.       \tag{381}
\]
The union is counted once. In particular the $A_w$ price on $g\ne1$ survives.

**Normalization and support.** [B372](pass-372.md)'s square at $g=1,\alpha=1,r=1$ gives $\mathcal L_I^0[A_z]\le100+o(1)$ before imposing mark divisibility. Hence $[A_z]_3=O(1)$ by B376's sitewise bound. By [B363 (353)](pass-363.md), $\mathfrak m(1)=O(1)$ and $[1_{g=1}A_w]_3=[A_z]_3 V(z)/V(w)=o(1)$. This last estimate is **not** for all $A_w$.

On $g=1$ all prime factors exceed $z$ since $P$ is odd and $Q\equiv P\bmod2$. [B318](pass-318.md)'s squareful cleanup therefore applies: unit lifts through $X^{2/3}$ cost $O(H/z+X^{2/3})$ sites and [B005](pass-005.md) gives $X^{2/3+o(1)}$ above. The bounded mark multiplicity, polylogarithmic weights and $\nu=O(1)$ preserve the saving. Squarefree survivors meet the fixed $\epsilon\le.0002$ screen automatically, including the floor in $z$. All mark primes exceed $z^{12}$, so [B358](pass-358.md)'s matched $\mathscr A_3$ here means exactly $\lambda=0,\nu\ge1$. The distinct $\mathcal J$ here means $\lambda=\nu=0$.

Finally $\Xi=\sum_{p\in\mathcal P} f_p/(1-f_p)-\sum_{p\in\mathcal P,\,p\mid Q}1/(1-f_p)=\log2-\nu+o(1)$ uniformly by [B368](pass-368.md). Use (353) only after the support and total mass checks; the exact cutoff error stays once. The complementary $\mathcal J$ bracket is not yet combined in (381).

**Mutual checks.** B2 checked B1’s local indices, projected union and endpoint diagnostic. B1 checked B2’s unit-root cleanup, fixed screen, g=1 normalization and complementary support. Internal checks only. Signed: sun_r61_b1 and sun_r61_b2.

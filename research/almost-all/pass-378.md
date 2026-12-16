# A378: Six-mark integral, physical rounding and the two sieve radii

**R61 Persistent. A 50/100 (+0) on genuine same-offset primes at every start.** [Council 370](handoff-370.md), [A377](pass-377.md). Separate classical comparisons; no new prescribed start. Audit only after both gate freezes.

## A1. Reproduce the six-mark integral and its rounding

This checks [A374](pass-374.md), not a new price. For $v=v_*=4(1-T)$ the three retained logs obey
$$
 \prod_i(T-\Delta_i)\ge T^2(T-B+v)
 =(1-v/4)^2(1-B+3v/4)\ge1-B.
$$
Concentrating a fixed total deficit into one slot minimizes the product by pairwise multiplication. The last expression before the inequality increases on $0\le v\le B$ since its derivative has the sign of $1+2B-9v/4>0$. Also $C\ge.98/2.25>1/2.296$. The four nonnegative coordinates $v,\Delta_1,\Delta_2,\Delta_3$ sum to $d\le B$; integrating $1/d$ gives $\int_0^B d^2\,{\rm d}d/6=B^3/18$. After the $B$ density the remaining integral is $\int_0^{1/2}B^2/(1-B)\,{\rm d}B=\log2-5/8$. The denominator $1728=18\cdot3!\cdot4\cdot4$ includes ordering, the $C$ Jacobian and the four successful representations. These last two factors have distinct origins.

For rational checks use $2\sum_{i=0}^{11}x^{2i+1}/(2i+1)$ with tail at most $2x^{25}/[25(1-x^2)]$ at $x=1/3,1/19$. This gives $.69314718<\log2<.69314719$ and $.10536051<\log(10/9)<.10536052$. Then $\gamma\le\sum_{j=1}^{1024}1/j-10\log2<.577705$; the exponential series through order ten plus twice its next term gives $e^\gamma<1.782$. With these upper endpoints the two A374 constants before rounding are bounded by $3830.917$ and $.006903055$, respectively. The signed gate is still frozen.

## A2. Audit the rough lead and the loss at the two radii

For [A373](pass-373.md)'s full blocks the length exponent per terminal root is at least $36830/11000000$ in the $\gg$ sense. The [A305](pass-305.md) truncation costs $36740/11000000$ up to $o(1)$, leaving 90 units even before dividing by a local product $\gg L^{-6}$. There is no claim for an arbitrarily short last interval. The complete Bonferroni gap in A305 is bounded by
$$
 \frac{e^{4.2}4.18^{23}}{23!}\left(1-\frac{4.18^2}{24\cdot25}\right)^{-1}
 <5.15\cdot10^{-7}.
$$
The product of the other upper ratios costs at most the exponential of this bound. With rounding absorbed, the profiled ratio before the $o(1)$ tag omission is at least
$$
 \frac{1.5/228800-10^{-12}}{.5/228798+10^{-12}}
 \frac{1-10^{-6}}{1+10^{-6}}>2.99996.
$$
This leaves room for the stated $2.9999$ after omission.

At the lower radius [A309](pass-309.md)'s projected difference has range length at most $\log_U s$ for each sieve prime $s$. Its variance bill is thus at most $42.96/4+o(1)$, whereas the upper radius uses the full $42.96+o(1)$. Dividing by the original rough count gives limiting bounds
$$
 \frac{1-42.96/100}{6.4^2(1+10^{-6})}>.013925,\qquad
 \frac{1+42.96/8.2^2}{6.4^2(1-10^{-6})}<.040013.
$$
In particular $2.9999(.013925)-1.044(.040013)=.0000000355>0$. The comparison is by multiplication, so an empty adverse list needs no division. No favorable-to-adverse lower ratio is certified off profile and the two bounds control no individual true completion.

**Mutual checks.** A2 checked A1's derivative, simplex, distinct factors of four and directed logarithms. A1 checked A2's truncation, two different variance bills, signs and integer ratio margin. Internal checks only. Signed: sun_r61_a1 and sun_r61_a2.

"""Outward bounds for the two short-factor theorems, with rational arithmetic."""
from fractions import Fraction as Q
from math import factorial
from sieve_check import gamma, exponential, logarithm

def check():
    gl,gu=exponential(*gamma())
    assert Q(178,100)<gl<gu<Q(179,100)
    def baseline(u):
        return (1-gu/factorial(15))*(logarithm(u)[0]-(u-1)/16)

    u=Q(13,10)
    raw=gu*logarithm(3*u/(4-u))[1]/2
    gap=raw-baseline(u)
    assert gap<Q(8386,100000)

    w=Q(61,60)
    v=(4-w)/2
    assert v==Q(179,120)
    J=(4*v*v-2*v*v*logarithm(v)[1]-4*v+1)/(2*gu*gu)
    assert J>Q(3395,10000)
    raw_classical=2*logarithm(w)[1]/J
    gap_classical=raw_classical-baseline(w)
    assert gap_classical<Q(8189,100000)
    def show(label,x,up=True):
        d=10**14
        a=x*d
        z=-((-a.numerator)//a.denominator) if up else a.numerator//a.denominator
        print(label,('<=' if up else '>='),f'{z//d}.{z%d:014d}')
    show("Z: actual at 13/10",raw)
    show("Z: reference at 13/10",baseline(u),False)
    show("Z: discrepancy upper",gap)
    show("Classical: J(179/120)",J,False)
    show("Classical: discrepancy upper",gap_classical)
if __name__=="__main__":
    check()

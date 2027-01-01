"""Finite rational bounds in proportion.md. No external packages."""
from fractions import Fraction as Q
from math import isqrt

def primes(a,b):
    return (p for p in range(a,b+1) if all(p%j for j in range(2,isqrt(p)+1)))

def ceiling(z):
    return -((-z.numerator)//z.denominator)

def calculate():
    # R_p-1 <= 1/(p-2)^2. Integral test on the omitted tail.
    scale=10**16
    count=0
    last=40000
    for p in primes(30,last):
        count+=ceiling(scale*Q(p*p-p-4,((p-1)**2+1)**2))
    t=Q(count,scale)+Q(1,last-2)
    assert t<1
    # log(1+x)<=x and exp(t)<=1/(1-t).
    assert t/(1-t)<Q(78,10000)
    v=Q(78,10000)
    states=[(1,1,1)]
    total=1
    for p in primes(3,29):
        total*=p
        states=[(a*p*(p-i),b*((p-1)**2+1),w*freq)
                for a,b,w in states
                for i,freq in ((1,(p+1)//2),(2,1),(3,(p-3)//2)) if freq]
    assert len(states)==13122 and sum(w for _,_,w in states)==total
    excess=Q(0)
    lam=Q(5,3)
    for a,b,w in states:
        y=Q(a,b)
        rad=(y-lam)**2+y*y*v
        top=Q(1+isqrt((scale*scale*rad.numerator)//rad.denominator),scale)
        assert top*top>=rad
        excess+=w*(top+y-lam)/(2*total)
    mass=(Q(11131,100000)-Q(265,10000))/(Q(4454,10000)-Q(265,10000))
    assert mass>Q(20245,100000)
    fraction=(Q(20245,100000)-excess)/lam
    assert fraction>Q(1042,10000)
    print(len(states),"local tuples, tail variance <",float(v))
    print("Conditional lower fraction exceeds", (fraction*10**8).__floor__(),"/ 100000000")
if __name__=="__main__":
    calculate()

"""Finite arithmetic checks for quadratic.md, with no numerical prime-distribution assumption."""
from collections import Counter
from fractions import Fraction as Fr
from functools import lru_cache
from math import gcd, pi, sqrt
from cmath import exp
from random import Random

def root(q, k):
    return exp(2j * pi * float((k / q) % 1))

def divisors(n):
    return [d for d in range(1,n+1) if n%d == 0]

def units(n):
    return [u for u in range(n) if gcd(u,n)==1]

def phase(q, k):
    return root(q, Fr(k))

@lru_cache(None)
def gsum(a,b,c):
    return sum(phase(b,a*x*x+c*x) for x in range(abs(b)))

def check_local():
    cases=0
    for p in [2,3,5,7,11,13,17,19]:
        for A in [1,2,3,4,6,10,15]:
            for B in [-6,-1,0,1,4]:
                for C in [-2,0,1,3]:
                    counts=Counter((A*k*k+B*k+C)%p for k in range(p))
                    r=counts[0]
                    for a in [-6,-2,-1,1,2,3,5]:
                        for v in units(p):
                            n=counts[(-a*v)%p]
                            h=C+a*v
                            if p==2:
                                assert n==sum(((A+B)*k+h)%p==0 for k in range(p))
                            elif A%p==0:
                                assert n==(1 if B%p else p*(h%p==0))
                            else:
                                t=pow(B*B-4*A*h,(p-1)//2,p)
                                assert n==(1+(-1 if t==p-1 else t))
                        total=sum(p-counts[(-a*v)%p] for v in units(p))
                        actual=Fr(total,(p-1)**2)
                        predicted=1+Fr(r-1,(p-1)**2) if a%p else Fr(p-r,p-1)
                        assert actual==predicted
                        cases+=1
    return cases

def check_model():
    cases=0
    for A,B in [(1,-1),(2,1),(3,0),(6,6),(10,-4),(12,18)]:
        values={}
        for r in range(1,49):
            sizes=Counter((A*k*k+B*k)%r for k in range(r))
            ks=[]
            for v in range(r):
                k=sizes[v]-sum(values[d][v%d] for d in divisors(r) if d<r)
                analytic=sum(gsum(u*A,r,u*B)*phase(r,-u*v) for u in units(r))/r
                assert abs(analytic-k)<1e-8
                ks.append(k)
                cases+=1
            values[r]=ks
            if r>1:
                for h in [-3,0,1,5,10]:
                    avg=sum(ks[(q-h)%r] for q in units(r))
                    mult=1
                    for d in divisors(r):
                        if len(divisors(d))==2:
                            mult*=1-sum((A*k*k+B*k+h)%d==0 for k in range(d))
                            if r%(d*d)==0:
                                mult=0
                    assert avg==mult
        for d in range(1,7):
            for w in range(1,7):
                for kappa in [0,1]:
                    for z in [1,3]:
                        lhs=sum(phase(d,z*(A*k*k+B*k)) for k in range(d*w)
                                if (A*k*k+B*k-kappa)%w==0)
                        rhs=sum(phase(d,z*v)*sum(values[r][v%r] for r in divisors(d*w))
                                for v in range(d*w) if (v-kappa)%w==0)
                        assert abs(lhs-rhs)<1e-8
                        cases+=1
    return cases

def check_reciprocity():
    rng=Random(20270101)
    for _ in range(3000):
        A=rng.randrange(1,13)
        B=rng.randrange(-17,18)
        Q=rng.randrange(1,70)
        l=rng.choice([-1,1])*rng.randrange(1,10)
        j=4*A*l
        s=rng.randrange(-100,101)
        lhs=phase(Q,Fr(B*s,2*A))*gsum(-l*A,Q,s-l*B)
        arg=Fr(-1 if l>0 else 1,8)+Fr(s*s,j*Q)+Fr(l*B*B,4*A*Q)
        rhs=sqrt(Fr(Q,8*A*abs(l)))*phase(1,arg)*gsum(Q,j,2*s-2*l*B)
        assert abs(lhs-rhs)<1e-8
        u=rng.randrange(abs(j))
        assert abs(phase(j,-2*l*B*u)-phase(2*A,-B*u))<1e-8
    return 3000

def check_transforms():
    rng=Random(401)
    for _ in range(5000):
        A,B,n0,n1,n2,d,Np,H,k1,k2=[rng.randint(1,1000) for _ in range(10)]
        F=lambda k: A*k*k+B*k
        u=n2*F(k1)-n1*F(k2)
        assert n2*(2*A*k1+B)**2-n1*(2*A*k2+B)**2==4*A*u+(n2-n1)*B*B
        # Product of transformed dual coordinates in §4.3, checked as rationals.
        U=H*Np
        alpha_zeta=Fr(U,4*A)*(Fr(k1*k1,n2)-Fr(k2*k2,n1))/(d*n0)**2
        assert alpha_zeta==Fr(U*(n1*k1*k1-n2*k2*k2),4*A*(d*n0)**2*n1*n2)
        j,g,b,bp,v=[rng.randint(1,80) for _ in range(5)]
        m=g*g*b*bp*v*v%j
        n=2*bp*v%j
        np=2*b*v%j
        assert (g*g*b*n*n-4*bp*m)%j==0
        assert (g*g*n*np-4*m)%j==(b*n-bp*np)%j==0
    return 5000

def check_weights():
    # The gcd and inactive-label masses in the root coupling step.
    cases=0
    for g in [1,2,3,5,6,10,30,42,70,210]:
        for d in range(1,301):
            primes=[k for k in divisors(g) if len(divisors(k))==2]
            labels=1
            for k in primes:
                labels*= k if d%k==0 else 2
            assert labels*len(divisors(gcd(g,d)))==2**len(primes)*gcd(g,d)
            cases+=1
    return cases

def check_joint():
    cases=0
    for l in [2,3,5,7,11,13,17,19,23,29,31]:
        s=0
        for p in units(l):
            r1=sum((p+2*k*k+k)%l==0 for k in range(l))
            r2=sum((3*k*k+2*p)%l==0 for k in range(l))
            s+=Fr((l-r1)*(l-r2),(l-1)**3)
        direct=sum(1 for p in range(l) for j in range(l) for k in range(l)
                   if (p*(p+2*j*j+j)*(3*k*k+2*p))%l)
        assert Fr(direct,(l-1)**3)==s>0
        chi3=1 if pow(3,(l-1)//2,l)==1 else -1
        exact=1+Fr(1,(l-1)**2)-Fr(chi3,(l-1)**3)
        assert s=={2:1,3:Fr(15,8)}.get(l,exact)
        cases+=1
    return cases

if __name__=="__main__":
    for check in (check_local,check_model,check_reciprocity,check_transforms,check_weights,check_joint):
        print(f"{check.__name__}  {check()} cases passed")

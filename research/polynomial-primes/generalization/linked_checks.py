"""Small tests of Sections 3 and 6 of continuation.md and mixtures.md.
No analytic or asymptotic claim is certified by this file.
"""
from math import isqrt, gcd, prod
from fractions import Fraction as F
from itertools import product
from collections import Counter

def prime(q):
    return q >= 2 and all(q % d for d in range(2,isqrt(q)+1))

def chain(X,p,r):
    if not r: return []
    for k in range(21*X//80+1,(5*X+15)//16):
        q=p+k*(k+1)
        n=p-k-1
        if n<=k+1 or prime(n) or prime(n+1) or not X**2//16<=q<=X**2//8 or not prime(q):
            continue
        below=chain(X**2//16,q,r-1)
        if below is not None: return [(X,p,k+1,n,q)]+below

path=chain(64,67,4)
assert len(path)==4
print("scale, input prime, Sun offset, starting n, output prime")
for idx,(x,p,u,n,q) in enumerate(path):
    assert x<=p<=2*x and x*x//16<=q<=x*x//8
    assert 2<=u<n and 21*x<80*(u-1)<25*x
    assert p==n+u and q==n+u*u and (idx==0 or path[idx-1][-1]==p)
    assert prime(p) and prime(q) and not (prime(n) or prime(n+1))
    print(x,p,u,n,q)

def leg(n,l):
    if not n%l: return 0
    return 1 if pow(n,(l-1)//2,l)==1 else -1
count=0
for l in range(3,200,2):
    if not prime(l):continue
    for h in range(l):
        for b in (0,1):
            z=sum(leg(a*(4**b*a-h),l) for a in range(1,l))
            assert z==(l-1 if not h else -1)
            assert sum(leg(4**b*a-h,l) for a in range(1,l))==-leg(-h,l)
            count+=1
print("Checked",count,"ordinary and exceptional Gauss averages")
cases=0
for l in (2,3,5,7,11,13,17,19):
    for d in range(2,5):
        for b in (0,1):
            hit=sum(sum((k*k+b*k+a)%l!=0 for k in range(l))*n
                 for a,n in Counter(prod(v)%l for v in product(range(1,l),repeat=d)).items())
            ratio=F(hit,(l-1)**(d+1))
            assert ratio==(1 if b==0 else 1+F(1,(l-1)**2))
            cases+=1
    n=0
    for u,v,w in product(range(1,l),repeat=3):
        if (u+v+w)%l==0:continue
        nk=sum((k*k+u*v*w)%l!=0 for k in range(l))
        nl=sum((k*k+k+u*u+v*v+1)%l!=0 for k in range(l))
        n+=nk*nl
    assert n>0
    if l<=7:
        direct=sum(gcd(a*b*c*(a+b+c)*(k*k+a*b*c)*(j*j+j+a*a+b*b+1),l)==1
                   for a,b,c,k,j in product(range(l),repeat=5))
        assert n==direct
    print("Six-prime example at",l,"local factor",F(n*l,(l-1)**6))
print(cases,"product-family normalizations and 8 local admissibility tests passed")

T=10
u,v,w,k,l=11,13,17,1010,100
assert all(T<=x<=2*T for x in (u,v,w)) and T**3<=k<=2*T**3 and T**2<=l<=2*T**2
values=(u,v,w,u+v+w,k*k+u*v*w,l*l+l+u*u+v*v+1)
assert values==(11,13,17,41,1022531,10391) and all(map(prime,values))
print("Six-prime example at T=10",values)

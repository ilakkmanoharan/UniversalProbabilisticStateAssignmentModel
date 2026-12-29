"""Exact finite regression checks, not experimental measurements."""
from fractions import Fraction as F
from itertools import product
import json

def mass(v):
    return tuple(x*x for x in v)

def mix(v):
    a,b=v
    return a+b,a-b

def run():
    counts = {}
    plus, minus = (1,1), (1,-1)
    assert mass(plus) == mass(minus) == (1,1)
    assert mass(mix(plus)) == (4,0)
    assert mass(mix(minus)) == (0,4)
    counts['phase_witness'] = 3
    for i in [(1,0),(0,1)]:
        assert mass(mix(i)) == (1,1)
    counts['regenerated_superposition'] = 2
    cases = 0
    for a0,a1,b0,b1 in product((-1,1),repeat=4):
        val = a0*(b0+b1)+a1*(b0-b1)
        assert abs(val)==2
        cases += 1
    counts['CHSH_deterministic_assignments'] = cases
    states=list(product(range(3),range(4)))
    for p,q in product(states, repeat=2):
        assert ((p[0]==q[0] and p[1]==q[1]) == (p==q))
    counts['record_pair_compatibility'] = len(states)**2
    cases=0
    for a,b,c,d in product(range(5),repeat=4):
        assert (a+c)+(b+d)==(a+b)+(c+d)
        cases += 1
    counts['two_branch_mass'] = cases
    predictions=[]
    for numerator in range(-100,101):
        gamma=F(numerator,100)
        for label,cos in [('0',1),('pi/2',0),('pi',-1),('3pi/2',0)]:
            p0=(1+gamma*cos)/2
            p1=1-p0
            assert 0<=p0<=1 and 0<=p1<=1 and p0+p1==1
            if gamma==0:
                assert p0==F(1,2)
            if numerator in (0,25,50,100):
                predictions.append({'gamma':str(gamma),'phi':label,'p0':str(p0),'p1':str(p1)})
    counts['interference_probability_cases']=201*4
    return {'status':'PASS','scope':'exact synthetic arithmetic only','checks':counts,
            'total_cases':sum(counts.values()),'example_predictions':predictions}

if __name__=='__main__':
    print(json.dumps(run(),indent=2))

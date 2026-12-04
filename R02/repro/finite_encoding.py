"""A necessary Boolean encoding and exact polynomial identities for finite fairness."""
from collections import Counter
from itertools import combinations_with_replacement, product
import hashlib
import json


class SupportCNF:
    """Two membership bits per coefficient. Endpoints are unit coefficients."""
    def __init__(self, m, n):
        self.variables = 0
        self.clauses = []
        self.left = self.factor(m)
        self.right = self.factor(n)
        # Any nonbinary factorization has a fractional coefficient on the left:
        # a monic binary left divisor would give an integral right quotient.
        self.clauses.append([self.conjunction(p, -u) for p, u in self.left])
        for h in range(m+n+1):
            pairs = [(self.left[i], self.right[h-i])
                     for i in range(max(0,h-n), min(h,m)+1)]
            positive = [self.conjunction(p,q) for (p,_),(q,_) in pairs]
            for index, ((_,u),(_,v)) in enumerate(pairs):
                others = positive[:index] + positive[index+1:]
                # A sole positive summand in a binary coefficient equals one.
                self.clauses.extend([[-positive[index],u,*others], [-positive[index],v,*others]])
                # A summand equal to one excludes all other positive summands.
                self.clauses.extend([[-u,-v,-other] for other in others])

    def fresh(self):
        self.variables += 1
        return self.variables

    def factor(self, d):
        labels = [(self.fresh(), self.fresh()) for _ in range(d+1)]
        self.clauses.extend([[-u,p] for p,u in labels])
        self.clauses.extend([[labels[0][1]], [labels[-1][1]]])
        return labels

    def conjunction(self, a, b):
        h = self.fresh()
        self.clauses.extend([[-h,a],[-h,b],[h,-a,-b]])
        return h

    def words(self, model):
        positive = {v for v in model if v>0}
        return tuple("".join("1" if u in positive else "f" if p in positive else "0"
                             for p,u in side) for side in (self.left,self.right))

    def exclude(self, words):
        lits = []
        for side, word in zip((self.left,self.right),words,strict=True):
            if len(side)!=len(word) or set(word)-set("01f") or word[0]!=word[-1] or word[0]!="1":
                raise ValueError("Invalid trit pattern")
            for (p,u),c in zip(side,word,strict=True):
                # On the domain u -> p, one literal suffices for types zero and one.
                lits.extend([p] if c=="0" else [-u] if c=="1" else [-p,u])
        return lits


# A monomial is its sorted (possibly repeated) tuple of variable indices.
# A polynomial is a sorted tuple of (monomial, nonzero integer coefficient).
def freeze(terms):
    return tuple(sorted((mon, c) for mon,c in terms.items() if c))


def system(words):
    variables = 0
    factors = []
    for word in words:
        terms = []
        for c in word:
            if c=="f":
                terms.append((variables,))
                variables += 1
            else:
                terms.append(() if c=="1" else None)
        factors.append(terms)
    left,right = factors
    rows = set()
    for h in range(len(left)+len(right)-1):
        monomials = [left[i]+right[h-i] for i in range(max(0,h-len(right)+1),min(h+1,len(left)))
                     if left[i] is not None and right[h-i] is not None]
        if monomials:
            eq = Counter(monomials)
            eq[()] -= 1
            row = freeze(eq)
            if row:
                rows.add(row)
    return words[0].count("f"),variables,tuple(sorted(rows))


def canonical(words):
    # Reversing both words preserves the system by a change of variable names.
    a,b = words
    return min(system(w) for w in ((a,b),(a[::-1],b[::-1]),(b,a),(b[::-1],a[::-1])))


def sys_id(data):
    return hashlib.sha256(json.dumps(data,separators=(",",":")).encode()).hexdigest()


def forms(data, level):
    left_count,count,equations = data
    linear = list(equations)
    for degree in range(1,level+1):
        for indices in combinations_with_replacement(range(left_count),degree):
            for row in equations:
                linear.append(tuple(sorted((tuple(sorted(indices+m)),c) for m,c in row)))
    monomials = {m for row in linear for m,_ in row} | {()} | {(i,) for i in range(count)}
    positive = set()
    for monomial in sorted(monomials):
        # Every product of coordinate functions or their complements is strictly
        # positive on the open cube. Expand each selected product exactly.
        for flip in product((False,True),repeat=len(monomial)):
            accum = {():1}
            for i,complement in zip(monomial,flip):
                new = Counter(accum) if complement else Counter()
                for m,c in accum.items():
                    new[m+(i,)] += -c if complement else c
                accum = new
            positive.add(freeze(accum))
    return tuple(linear),tuple(sorted(positive))

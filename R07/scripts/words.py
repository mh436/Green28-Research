"""Recover actual convolution rows and emit Lean witnesses for the extra algebraic leaves."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import lcm


def positions(words, h):
    return [(("A", i), ("B", h-i)) for i in range(max(0,h-len(words[1])+1), min(h,len(words[0])-1)+1)
            if words[0][i] != "0" and words[1][h-i] != "0"]


def tag(words, v):
    text = words[v[0]=="B"]
    return text[v[1]] if v[1] < len(text) else "0"


def terms(words, h):
    return [tuple(v for v in pair if tag(words,v)=="f") for pair in positions(words,h)]


def contraction(words):
    rows = [terms(words,h) for h in range(len(words[0])+len(words[1])-1)]
    for l, low in enumerate(rows):
        if sorted(map(len,low)) != [1,1]:
            continue
        a,d=low[0][0],low[1][0]
        for h, high in enumerate(rows):
            if sorted(map(len,high)) != [2,2]:
                continue
            first = next((p for p in high if a in p), None)
            if first and any(t!=first and d in t for t in high):
                return (l,h)
    return None


def render(v):
    return f"{v[0]}.coeff {v[1]}"


class ActualWord:
    def __init__(self, m, n, index, words, old):
        self.words = words
        self.evidence = {}
        self.diagonals = {}
        self.old = old
        self.header = [f"theorem leaf{m:02}x{n:02}_{index} {{A B : Poly}} (c : Normalized A B)",
                       f"    (_da : A.natDegree={m}) (_db : B.natDegree={n}) :",
                       "    ¬(Matches A "+old.list_of(old.TAG[c] for c in words[0])+
                       " ∧ Matches B "+old.list_of(old.TAG[c] for c in words[1])+") := by",
                       "  rintro ⟨wa,wb⟩"]

    def fact(self, v):
        side,i = v
        name = f"t{side}{i}"
        if v in self.evidence:
            return name
        t=tag(self.words,v)
        if i>=len(self.words[side=="B"]):
            ty=render(v)+"=0"
            proof="coeff_eq_zero_of_natDegree_lt (by omega)"
        else:
            ty=render(v)+"="+t if t!="f" else render(v)+"≠0 ∧ "+render(v)+"≠1"
            proof=f"{'wa' if side=='A' else 'wb'} ({i},{self.old.TAG[t]}) (by decide)"
        self.evidence[v]=f"  have {name} : {ty} := {proof}"
        return name

    def positive(self, v, complement=False):
        side,i=v
        if tag(self.words,v)!="f":
            raise ValueError("Strict positivity requires a fractional coordinate")
        suffix="a" if side=="A" else "b"
        fact=self.fact(v)
        if complement:
            return f"(sub_pos.mpr (lt_of_le_of_ne (c.u{suffix} {i}) {fact}.2))"
        return f"(lt_of_le_of_ne (c.h{suffix} {i}) (Ne.symm {fact}.1))"

    def unit(self,h):
        if h in self.diagonals:
            return self.diagonals[h][0]
        summands=terms(self.words,h)
        if not summands or any(not t for t in summands):
            raise ValueError("Unexpected constant or empty diagonal")
        expr=" + ".join(" * ".join(render(v) for v in t) for t in summands)
        rw=[]
        for i in range(h+1):
            pair=(("A",i),("B",h-i))
            zero=next((v for v in pair if tag(self.words,v)=="0"),None)
            used=[zero] if zero else [v for v in pair if tag(self.words,v)=="1"]
            rw.extend(self.fact(v) for v in used)
        positive=[combine("mul_pos",[self.positive(v) for v in t]) for t in summands]
        lines=[f"  have d{h} : (A*B).coeff {h} = {expr} := by",
               "    rw [diagonal_coeff]",
               "    norm_num [Finset.sum_range_succ,"+",".join(dict.fromkeys(rw))+"]",
               f"  have u{h} : {expr} = 1 := unit_of_positive_diagonal (c.bits {h}) d{h} "+combine("add_pos",positive)]
        self.diagonals[h]=(expr,lines)
        return expr

    def finish(self,body):
        equations=[line for _,lines in self.diagonals.values() for line in lines]
        return "\n".join(self.header+list(self.evidence.values())+equations+body)


def combine(rule, proofs):
    proof=proofs[0]
    for p in proofs[1:]:
        proof=f"({rule} {proof} {p})"
    return proof


def identification(leaf, idx):
    reversed_word=bool(idx)
    def orient(v):
        side,i=v
        return (side,len(leaf.words[side=="B"])-1-i) if reversed_word else v
    a,b,c,f,g=map(orient,[("B",3),("A",3),("B",8),("B",13),("B",15)])
    hs=[24-h if reversed_word else h for h in [3,8,13,18]]
    for h in hs:
        leaf.unit(h)
    args=" ".join(f"({name}:={render(v)})" for name,v in zip("abcfg",[a,b,c,f,g]))
    lt=f"(lt_of_le_of_ne (c.ub {g[1]}) {leaf.fact(g)}.2)"
    body=[f"  apply Green28R05.leaf_identification {args} {leaf.positive(b)} {lt}"]
    body+=["  · simpa only [add_comm, mul_comm] using u"+str(h) for h in hs]
    return leaf.finish(body), {"method":"four diagonals","degrees":hs}


def canonical_variables(words, encoding):
    original=[[(side,i) for i in range(len(w))] for side,w in zip("AB",words)]
    choices=[original,[s[::-1] for s in original],original[::-1],[s[::-1] for s in original[::-1]]]
    canonical=encoding.canonical(words)
    for orientation in choices:
        oriented=tuple("".join(tag(words,v) for v in side) for side in orientation)
        if encoding.system(oriented)==canonical:
            return canonical, [v for side in orientation for v in side if tag(words,v)=="f"]
    raise ValueError("No canonical orientation")


def cube_products(equations, n, encoding):
    monos={m for e in equations for m,_ in e}|{()}|{(i,) for i in range(n)}
    factors={}
    for mono in sorted(monos):
        for mask in product([False,True], repeat=len(mono)):
            expansion={():1}
            for i,comp in zip(mono,mask):
                nxt=Counter(expansion) if comp else Counter()
                for m,w in expansion.items():
                    nxt[m+(i,)]+= -w if comp else w
                expansion=nxt
            factors[encoding.freeze(expansion)]=list(zip(mono,mask))
    return factors


def weighted_sum(rows, render_term):
    return " + ".join(f"({w} : ℝ) * ({render_term(item)})" for w,item in rows)


def identity(leaf, certs, encoding):
    data,variables=canonical_variables(leaf.words,encoding)
    cert=certs[encoding.sys_id(data)]
    if cert["level"]!=0:
        raise ValueError("This generator expects level zero")
    eqs,positive=encoding.forms(data,0)
    cube=cube_products(eqs,len(variables),encoding)
    row_degree={}
    for h in range(sum(map(len,leaf.words))-1):
        row=Counter(tuple(sorted(variables.index(v) for v in t)) for t in terms(leaf.words,h))
        if row:
            row[()]-=1
            row_degree.setdefault(encoding.freeze(row),h)
    weights=[(i,Fraction(s)) for i,s in cert["weights"]]
    den=lcm(*(v.denominator for _,v in weights))
    errors,strict=[],[]
    for i,weight in weights:
        scaled=int(weight*den)
        if i<len(eqs):
            h=row_degree[eqs[i]]
            leaf.unit(h)
            errors.append((scaled,h))
        else:
            if weight<=0:
                raise ValueError("Expected a positive cube weight")
            strict.append((scaled,cube[positive[i-len(eqs)]]))
    def mon(fs):
        return " * ".join(("(1 - "+render(variables[i])+")") if c else render(variables[i]) for i,c in fs) or "1"
    def pos(fs):
        return combine("mul_pos",[leaf.positive(variables[i],c) for i,c in fs]) if fs else "(by norm_num)"
    e=weighted_sum(errors,lambda h:"("+leaf.unit(h)+") - 1")
    p=weighted_sum(strict,mon)
    proofs=[f"(mul_pos (by norm_num : (0:ℝ)<{w}) {pos(fs)})" for w,fs in strict]
    body=[f"  apply impossible_positive_identity (errors := {e}) (positive := {p})",
          "  · simp only ["+", ".join(f"u{h}" for _,h in errors)+"]","    ring",
          "  · exact "+combine("add_pos",proofs),"  · ring"]
    meta={"method":"level-0 rational identity","template":encoding.sys_id(data),
          "variables":[f"{side}{i}" for side,i in variables],"denominator":den,
          "weights":cert["weights"],"signed_equation_degrees":[[w,h] for w,h in errors],
          "positive_products":[[w,[[f"{variables[i][0]}{variables[i][1]}",complement]
                                     for i,complement in fs]] for w,fs in strict]}
    return leaf.finish(body),meta

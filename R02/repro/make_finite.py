"""Generate trit patterns, rational algebraic contradictions, and LRAT coverage proofs."""
import argparse
from collections import defaultdict
from fractions import Fraction
import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

from pysat.solvers import Solver
import z3

from finite_encoding import SupportCNF, canonical, forms, sys_id


def dual_certificate(data, level):
    eq, pos = forms(data,level)
    vectors = eq+pos
    var = [z3.Real(f"y{i}") for i in range(len(vectors))]
    columns = defaultdict(list)
    for index,row in enumerate(vectors):
        for mon,c in row:
            columns[mon].append(c*var[index])
    solver = z3.SolverFor("QF_LRA")
    solver.set(timeout=20000)
    solver.add(*(z3.Sum(items)==0 for items in columns.values()))
    weight = var[len(eq):]
    solver.add(*(y>=0 for y in weight),z3.Sum(weight)==1)
    if solver.check()!=z3.sat:
        return None
    model = solver.model()
    coeff = []
    for index,y in enumerate(var):
        a = model.eval(y,model_completion=True)
        val = Fraction(a.numerator_as_long(),a.denominator_as_long())
        if val:
            coeff.append([index,str(val)])
    return {"level":level,"weights":coeff}


def member(z, name, raw):
    info = ZipInfo(name,(2000,1,1,0,0,0))
    info.compress_type = ZIP_DEFLATED
    z.writestr(info,raw,compresslevel=9)


def jsonbytes(obj):
    return (json.dumps(obj,sort_keys=True,separators=(",",":"))+"\n").encode()


def generate(limit,out,cadical):
    certificates = {}
    total = 0
    with TemporaryDirectory() as work, ZipFile(out,"w") as pack:
        tmp = Path(work)
        for degree in range(2,limit+1):
            nwords=0
            for m in range(1,degree//2+1):
                n = degree-m
                space = SupportCNF(m,n)
                patterns = []
                with Solver(name="cadical195",bootstrap_with=space.clauses) as solver:
                    while solver.solve():
                        pair = space.words(solver.get_model())
                        patterns.append(pair)
                        solver.add_clause(space.exclude(pair))
                patterns.sort()
                for pair in patterns:
                    data = canonical(pair)
                    key = sys_id(data)
                    if key not in certificates:
                        cert = next((c for level in range(5) if (c := dual_certificate(data,level))), None)
                        if cert is None:
                            (out.parent/"unsolved-profile.json").write_bytes(jsonbytes(pair))
                            raise ArithmeticError(f"No algebraic certificate for {pair}")
                        certificates[key] = cert
                stem = f"{m:02}-{n:02}"
                member(pack,stem+".json",jsonbytes(patterns))
                clauses = space.clauses+[space.exclude(w) for w in patterns]
                cnf,proof = tmp/"input.cnf",tmp/"output.lrat"
                with cnf.open("w",encoding="ascii") as fd:
                    print(f"p cnf {space.variables} {len(clauses)}",file=fd)
                    for row in clauses:
                        print(*row,0,file=fd)
                p = subprocess.run([str(cadical),"--plain","--lrat","--no-binary","-q",str(cnf),str(proof)],
                                   stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
                if p.returncode!=20 or b"UNSATISFIABLE" not in p.stdout:
                    raise RuntimeError(p.stdout.decode())
                member(pack,stem+".lrat",proof.read_bytes())
                nwords+=len(patterns)
            total+=nwords
            print(f"degree {degree}: {nwords} profiles, cumulative {total}, {len(certificates)} algebraic templates",flush=True)
        member(pack,"algebra.json",jsonbytes(certificates))
        member(pack,"range.json",jsonbytes({"max_degree":limit}))


if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("max_degree",type=int)
    ap.add_argument("output",type=Path)
    ap.add_argument("--cadical",type=Path,required=True)
    a=ap.parse_args()
    generate(a.max_degree,a.output,a.cadical.resolve())

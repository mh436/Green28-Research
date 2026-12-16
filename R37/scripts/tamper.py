"""Negative archive tests in memory. No writes, network, compiler or solver."""
import json
from archive import payload,verify
from check import require


def mutations():
    cover = payload()
    verify(cover,False)
    checked = []

    def bad(name,path,changed,full=False):
        data = dict(cover)
        require(changed != data[path],"unchanged test "+name)
        data[path] = changed
        try:
            verify(data,full)
        except ValueError as error:
            checked.append([name,str(error)])
            return
        raise ValueError("Accepted mutation "+name)

    key = "logs/verification.json"
    for name,field,value in (("parent","parent","0"*40),("parallel","work_threads",2),
                             ("history","historical_modules_recompiled",1)):
        v = json.loads(cover[key])
        v[field] = value
        bad(name,key,json.dumps(v).encode())
    for name,field in (("slot","limit_bytes"),("memory","slot_peak_commit_bytes")):
        v = json.loads(cover[key])
        v["new_modules"][0][field] = 16*2**30
        bad(name,key,json.dumps(v).encode())
    v = json.loads(cover[key])
    v["historical_project_objects"]["Rows32"]["object"] = "1"*64
    bad("inherited digest",key,json.dumps(v).encode())
    for name,path,old,new in [
            ("bound","lean/Main37.lean","card≤25","card≤26"),
            ("prior","lean/Main37.lean","20≤s","21≤s"),
            ("negative control","evidence/Rejected37.lean.txt","4 8 24","4 7 24"),
            ("strictness","lean/Strict37.lean","card≤12","card≤13"),
            ("type output","logs/audit.txt","Green28R37.through25","Modified"),
            ("axiom output","logs/audit.txt","Quot.sound","Unknown"),
            ("initial proof","evidence/first-read.json","proof24.json","unknown"),
            ("raw rank","external/rank25/case04-16.txt","4","5"),
            ("raw ray","external/rays25/case06-07.txt","6","7")]:
        bad(name,path,cover[path].replace(old.encode(),new.encode(),1))
    from replay import validate
    for label,field in (("wrong class","ranks"),("wrong letter","letters")):
        data=dict(cover)
        key="evidence/links.json"
        item=json.loads(cover[key])
        item["links"][0][field][0]=0
        data[key]=json.dumps(item).encode()
        try:
            validate(data)
        except ValueError as error:
            checked.append([label,str(error)])
            continue
        raise ValueError("Accepted changed assignment")
    require(checked==json.loads(cover["logs/archive-controls.json"]),"archive controls differ")
    return checked


if __name__=="__main__":
    rows = mutations()
    print(json.dumps(rows,indent=2))

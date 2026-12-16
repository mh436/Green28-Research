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
    v["historical_project_objects"]["Main35"]["object"] = "1"*64
    bad("inherited digest",key,json.dumps(v).encode())
    for name,path,old,new in [
            ("strict cutoff","lean/Main36.lean","d<h","d<=h"),
            ("changing width","lean/Main36.lean","B.natDegree-B.natTrailingDegree","B.natDegree"),
            ("negative control","evidence/Rejected36.lean.txt","(-8)","(-7)"),
            ("reversed cut","lean/Prefix36.lean","Cut S.reverse h l","Cut S h l"),
            ("type output","logs/audit.txt","Green28R36.realDegree","Modified"),
            ("axiom output","logs/prefix-audit.txt","Quot.sound","Unknown"),
            ("initial proof","evidence/first-read.json","defect-eight.md","unknown"),
            ("moments","evidence/independent.json","7218665","7218664"),
            ("last table","evidence/review-tables.json","-4","-5")]:
        bad(name,path,cover[path].replace(old.encode(),new.encode(),1))
    key = "evidence/controls.json"
    stats = json.loads(cover[key])
    stats["two_cuts"]["stats"]["same"] += 1
    bad("exact controls",key,json.dumps(stats).encode(),True)
    return checked


if __name__=="__main__":
    rows = mutations()
    require(rows==json.loads(payload()["logs/negative-archive.json"]),"negative archive log differs")
    print(json.dumps(rows,indent=2))

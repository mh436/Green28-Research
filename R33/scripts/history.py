"""Check only the existing signed-off source, theorem and object records. Never call Lean."""
import argparse,json,re,subprocess
from pathlib import Path
from check import digest,require,save,inherited,PARENT,ROOT,ALLOWED
from controls import geometry

NAMES={16:['reduce_normalized','gridOf'],27:['grid_mass','mass_4_9_5081','mass_4_9_5082'],
       28:['fair_of_support_card_le_eighteen'],29:['no_single_through_25'],31:['prime_of_fair','extract_candidate']}
def history(repo):
    def git(*args):
        return subprocess.check_output(['git','--no-optional-locks','-C',str(repo),*args])
    def blob(key):return git('show',PARENT+':'+key)
    require(git('rev-parse',PARENT+'^{commit}').decode().strip()==PARENT,'parent commit')
    _,entries=inherited(blob)
    audits={}
    for ver,items in NAMES.items():
        audit=blob(f'R{ver}/logs/audit.txt')
        env=json.loads(blob(f'R{ver}/logs/verification.json'))
        matches=[v for v in env['new_modules'] if v['module']==f'AuditR{ver}']
        require(len(matches)==1 and matches[0]['output']==digest(audit),'historic output')
        text=audit.decode()
        rec={}
        for item in items:
            symbol=f'Green28R{ver}.'+item
            match=re.search(r"^'"+re.escape(symbol)+r"' depends on axioms: \[([^\]]+)\]$",text,re.M)
            require(match and set(match[1].split(', '))<=ALLOWED,'old axioms '+symbol)
            pos=text.index(symbol+' ')
            part=text[pos:match.start()].strip()
            require(part.startswith(symbol) and len(part)>len(symbol)+15,'old type')
            rec[item]={'axioms':match[1].split(', '),'check_text_sha256':digest(part.encode())}
        audits[str(ver)]={'audit_sha256':digest(audit),'statements':rec}
    selected={}
    for n in ['OccupiedGrid','SparseNormalize','CellMass27','Parallel27','DirectTrace28','Eighteen28',
              'Prime31','Sizes31','Reduction31']:
        v=entries[n];require(digest(blob(v['path']))==v['source'],'source at parent '+n)
        selected[n]=v
    tables=geometry(blob('R31/evidence/reviewer/full19.json'))
    require(json.loads((ROOT/'evidence/tables.json').read_bytes())==tables,'R31 tables')
    return dict(parent=PARENT,selected=selected,audits=audits,tables=len(tables))

if __name__=='__main__':
    cmd=argparse.ArgumentParser(description=__doc__)
    cmd.add_argument('repo',type=Path)
    cmd.add_argument('--record',action='store_true')
    a=cmd.parse_args()
    obj=history(a.repo)
    dest=ROOT/'evidence/history.json'
    if a.record and not dest.exists():save(dest,obj)
    else:require(obj==json.loads(dest.read_bytes()),'different historic records')
    print('Checked',len(obj['selected']),'source bindings and',len(obj['audits']),'previous audits. No compiler.')

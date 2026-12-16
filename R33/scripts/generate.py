"""Assemble R33 checked proof fragments from the trimmed traces."""
from pathlib import Path
import tempfile,sys,re,json
from emit import generate,SIMPLE
from check import digest,require,save,scan,ROOT

def produce(path):
    ns='Case'+path.name[:5].replace('-','x')+'K19'
    with tempfile.TemporaryDirectory(dir=ROOT/'.build') as folder:
        tmp=Path(folder)
        parts=generate(path,tmp)
        blocks=[]
        for name in parts:
            src=(tmp/(name+'.lean')).read_text(encoding='utf8')
            blocks.extend(src.split('namespace Green28R16.'+ns+'\n',1)[1].split('\nend Green28R16.'+ns)[0].strip().split('\n\n'))
    local=[];groups=[];count=0
    for b in blocks:
        if count+len(b)>11500000 and not b.startswith('theorem '):
            groups.append(local);local=[];count=0
        local.append(b);count+=len(b)
    groups.append(local)
    dep='Packed33\nimport ExclusionTerms\nimport DirectTrace28'
    if path.name[:5] not in SIMPLE:dep+='\nimport Rules33'
    if ns=='Case04x09K19':dep+='\nimport Parallel27'
    if ns=='Case04x10K19':dep+='\nimport CellMass27'
    for i,content in enumerate(groups):
        n=ns if i+1==len(groups) else ns+'Set'+str(i)
        raw='\n\n'.join(['import '+dep,'set_option linter.unusedVariables false','set_option maxRecDepth 6000','namespace Green28R16.'+ns,*content,'end Green28R16.'+ns,'']).encode()
        yield n,raw
        dep=n

def build(which=(),out=None):
    tab=json.loads((ROOT/'evidence/traces.json').read_bytes())['table']
    (ROOT/'.build').mkdir(exist_ok=True)
    if out is not None:out.mkdir(exist_ok=True)
    index={}
    for row in tab:
        name=row['name']
        if which and name[:5] not in which:continue
        path=ROOT/'evidence/traces'/name
        require(digest(path.read_bytes())==row['sha256'],'trace '+name)
        totals=[0,0,0]
        for n,raw in produce(path):
            require(scan(raw),'audit '+n)
            if out:
                f=out/(n+'.lean')
                if not f.exists() or digest(f.read_bytes())!=digest(raw):f.write_bytes(raw)
            roots=len(re.findall(rb'^theorem h\d+',raw,re.M))
            roots+=sum(1+t.count(b"\\n") for t in raw.splitlines() if t.startswith((b"integer_roots ",b"packed_roots ")))
            steps=sum(1+t.count(b"\\n") for t in raw.splitlines() if t.startswith(b"direct_rup "))
            hints=sum(v.count(b';') for v in raw.splitlines() if v.startswith(b'direct_rup '))
            index[n]=dict(roots=roots,steps=steps,hints=hints,source=digest(raw),bytes=len(raw),sector=name[:5])
            totals=[a+b for a,b in zip(totals,[roots,steps,hints])]
            print(n,len(raw),roots,steps,hints,flush=True)
        require(totals==[row[k] for k in ('roots','steps','hints')],'transcription count '+name)
    return index

if __name__=='__main__':
    output=build(sys.argv[1:],ROOT/'generated')
    if not sys.argv[1:]:
        dest=ROOT/'logs/generated.json'
        if dest.exists():require(json.loads(dest.read_bytes())==output,'source manifest')
        else:save(dest,output)

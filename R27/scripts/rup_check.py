"""Independent literal-level replay of the stored trimmed resolution implications."""
from collections import Counter

def verify(data):
    names=data["names"]
    if not names or names[0] is not None:raise ValueError("Variable zero must be unused")
    clauses={}
    def insert(index,row):
        if type(index) is not int or index<=0 or index in clauses:raise ValueError("Duplicate or invalid clause ID")
        if any(type(v) is not int or not 0<abs(v)<len(names) for v in row):raise ValueError("Invalid literal")
        if len(set(row))!=len(row) or any(-v in row for v in row):raise ValueError("Unexpected repeated or tautological literal")
        clauses[index]=tuple(row)
    for index,_,row in data["base"]:insert(index,row)
    previous=max(clauses,default=0)
    for index,conclusion,hints in data["steps"]:
        if index<=previous or not hints:raise ValueError("Invalid addition order or missing hints")
        previous=index
        assigned={-v for v in conclusion}
        for offset,key in enumerate(hints):
            if key not in clauses:raise ValueError("Missing premise")
            premise=clauses[key]
            if any(v in assigned for v in premise):raise ValueError("Premise already true")
            unresolved=[v for v in premise if -v not in assigned]
            final=offset==len(hints)-1
            if final:
                if unresolved:raise ValueError("Last hint leaves a literal unassigned")
            else:
                if len(unresolved)!=1:raise ValueError("Step is not unit propagation")
                assigned.add(unresolved[0])
        insert(index,conclusion)
    if not data["steps"] or data["steps"][-1][1]:raise ValueError("No final contradiction")
    return len(data["steps"])

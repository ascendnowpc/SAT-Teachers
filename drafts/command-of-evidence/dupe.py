import re,subprocess,json
rows=json.loads(subprocess.run(['sudo','-u','postgres','psql','-At','-d','sat_local','-c',"select json_agg(json_build_array(source_ref,passage,stem)) from questions where subject='english' and passage is not null"],capture_output=True,text=True).stdout)
its=[]
import glob
for f in sorted(glob.glob('e0[0-9].sql')):
  for m in re.finditer(r"'(ENG-PRACTICE-COE-Q\d+)', 'information_and_ideas',\n  '((?:[^']|'')*)'",open(f).read()): its.append((m[1],m[2].replace("''","'")))
print(len(its),len(rows))
def sh(t):
  w=re.findall(r'\w+',t.lower()); return {' '.join(w[i:i+9]) for i in range(len(w)-8)}
idx={}
allr=[(r[0],r[1]) for r in rows]+its
for r,p in allr:
  for s in sh(p): idx.setdefault(s,set()).add(r)
from collections import Counter
for r,p in its:
  S=sh(p);c=Counter(x for s in S for x in idx[s] if x!=r)
  for x,n in c.most_common(2):
    if n>=4: print(r,x,n,len(S))

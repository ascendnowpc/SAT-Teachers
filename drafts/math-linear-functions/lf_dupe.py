# closest existing Mathematics questions for each draft, numbers masked: python3 lf_dupe.py [first number]
import re,subprocess,sys,json,math,collections
import os; S=os.path.dirname(os.path.abspath(__file__))+'/'
sql="select json_agg(json_build_object('r',source_ref,'t',coalesce(passage,'')||' '||stem||' '||coalesce((select string_agg(body,' ' order by label) from question_options o where o.question_id=q.id),''))) from questions q where subject='mathematics'"
pool=json.loads(subprocess.run(['sudo','-u','postgres','psql','-At','-d','sat_local','-c',sql],capture_output=True,text=True,check=True).stdout)
raw=open(S+'linear_functions_raw.txt').read()
D={int(b.split('|')[0]):re.sub(r'^[A-D]: |\[.*?\]','',b.split('\n',1)[1],flags=re.M) for b in re.split(r'^#',raw,flags=re.M)[1:]}
def tok(t): 
    w=re.findall(r'[a-z]+|\d+(?:\.\d+)?|[=+\-<>/()]',t.lower()); w=['#' if x[0].isdigit() else x for x in w]
    return set(w)|set(zip(w,w[1:]))|set(zip(w,w[1:],w[2:]))
P=[(p['r'],tok(p['t'])) for p in pool]+[(f'draft Q{n}',tok(t)) for n,t in D.items()]
df=collections.Counter(x for _,s in P for x in s); N=len(P); idf=lambda x:math.log(N/df[x])
W=lambda s:sum(map(idf,s))
exact={re.sub(r'\W+','',p['t'].lower()):p['r'] for p in pool}
for n,t in D.items():
    if n<int(sys.argv[1] if len(sys.argv)>1 else 1): continue
    a=tok(t); r=sorted(((W(a&s)/W(a|s),k) for k,s in P if k!=f'draft Q{n}'),reverse=True)[:2]
    print(n,'EXACT '+exact[re.sub(r'\W+','',t.lower())] if re.sub(r'\W+','',t.lower()) in exact else '',' '.join(f'{k} {v:.2f}' for v,k in r))

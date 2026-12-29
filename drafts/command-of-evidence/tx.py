# plain-text question files -> SQL through eg.q
import sys,re
from eg import q
def run(src,dst):
    out=[]
    for b in re.split(r'^#',open(src).read(),flags=re.M)[1:]:
        L=b.strip().split('\n'); n,t,d,a,m,lo,hi,k,*f=L[0].split('|'); D={}
        for x in L[1:]:
            if x.strip(): i,v=x.split(': ',1); assert i not in D,(n,i); D[i]=v.strip().replace('\\n','\n')
        assert set(D)-{'U'}=={'P','S','A','B','C','D','Y'}|{'-'+c for c in 'ABCD' if c!=k},(n,set(D))
        out.append(q(int(n),t,D['P'],D['S'],d,int(a),m,lo,hi,[D[c] for c in 'ABCD'],k,D['Y'],{c:D['-'+c] for c in 'ABCD' if c!=k},und=D.get('U'),fig='fig' in f))
    open(dst,'w').write(''.join(out)); print(dst,len(out))
if __name__=='__main__': run(*sys.argv[1:])

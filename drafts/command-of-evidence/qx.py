import re,glob
def n(s):
    s=s.replace('—','--').replace('_','').replace('’',"'").replace('‘',"'").replace('“','"').replace('”','"').replace('æ','ae')
    s=re.sub(r'-+',' ',s); s=re.sub(r"\[\d+\]",' ',s); s=re.sub(r"[^\w\s]",' ',s); return re.sub(r'\s+',' ',s).lower().strip()
T={f:n(open(f,encoding='utf-8',errors='ignore').read()) for f in glob.glob('*.txt')}
lit={45,46,58,61,62,69,70,78,84,85,86,87,88,89,90,93,100,105,110,111,117,119,125,127,128,131,133,135,137,138}
for f in ('../e03.txt','../e04.txt','../e05.txt','../e06.txt'):
    for b in re.split(r'^#',open(f).read(),flags=re.M)[1:]:
        q=int(b.split('|')[0])
        if q not in lit: continue
        for L in b.split('\n'):
            if L[:3] not in('A: ','B: ','C: ','D: '): continue
            o=L[3:]
            Q=[o] if o[0]=='"' else re.findall(r'"([^"]+)"',o)
            bad=[];src=set()
            for x in Q:
              for p in re.split(r'\[[^\]]*\]',x):
                w=n(p)
                if len(w)<4: continue
                h=[k for k in T if w in T[k]]
                if h: src|=set(h[:1]); continue
                W=w.split(); best=max(T,key=lambda k:sum(' '.join(W[i:i+3]) in T[k] for i in range(max(1,len(W)-2))))
                m=[i for i in range(max(1,len(W)-2)) if ' '.join(W[i:i+3]) not in T[best]]
                i=m[0] if m else 0; pre=' '.join(W[max(0,i-1):i+2]); j=T[best].find(pre)
                bad.append((best,len(m),len(W),' '.join(W[max(0,i-2):i+6]),'BOOK:',T[best][max(0,j-15):j+70] if j>=0 else '-'))
            print(q,L[0],'ok' if not bad else bad,*src)

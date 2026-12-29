import re,glob,sys
def flat(s):
    s=s.replace('—','--').replace('_','').replace('’',"'").replace('‘',"'").replace('“','"').replace('”','"').replace('æ','ae')
    return re.sub(r'\s+',' ',s)
def n(s):
    s=re.sub(r'\[\d+\]',' ',flat(s)); s=re.sub(r'-+',' ',s); s=re.sub(r"[^\w\s]",' ',s); return re.sub(r'\s+',' ',s).lower().strip()
# show the book's own text around each probe
Q=[l.rstrip('\n').split('|',2) for l in open(sys.argv[1]) if l.strip()]
C={}
for num,bk,txt in Q:
    if bk not in C:
        raw=flat(open('books/'+bk+'.txt',encoding='utf-8',errors='ignore').read()); C[bk]=(raw,n(raw))
    raw,nt=C[bk]
    for part in re.split(r'\[[^\]]*\]|\. \. \.',txt):
        w=n(part)
        if not w: continue
        ok=w in nt
        # locate in raw by regex over words
        rx=r"[\W_]+".join(re.escape(x) for x in re.findall(r"\w+",flat(part)))
        m=re.search(rx,raw,re.I)
        if m:
            b=raw[m.start():m.end()+2]; a=flat(part).strip().replace(' / ',' ')
            same=b.startswith(a) or a.startswith(b.strip()) 
            print(num,'OK exact' if same else 'WORDS OK, punctuation differs')
            if not same: print('   ours:',a); print('   book:',b)
            print('   after:',raw[m.end():m.end()+60])
        else:
            W=re.findall(r"\w+",flat(part)); bad=None
            for i in range(len(W)-3):
                if not re.search(r"[\W_]+".join(map(re.escape,W[i:i+4])),raw,re.I): bad=i;break
            pre=r"[\W_]+".join(map(re.escape,W[max(0,(bad or 0)-3):(bad or 0)+3])); mm=re.search(pre,raw,re.I)
            print(num,'** DIFFERS near:',' '.join(W[max(0,(bad or 0)-3):(bad or 0)+8]),'| BOOK:',raw[max(0,mm.start()-40):mm.end()+160] if mm else 'not located')

# recomputes every answer from the measured graph data: python3 tv_check.py
import re
from tv_graphs import G
S='/tmp/claude-0/s/897576017903/scratchpad/math/'
raw={int(b.split('|')[0]):b for b in re.split(r'^#',open(S+'two_var_raw.txt').read(),flags=re.M)[1:]}
ex={int(b.split('|')[0]):b for b in re.split(r'^#',open(S+'tv_expl.txt').read(),flags=re.M)[1:]}
assert set(raw)==set(ex),set(raw)^set(ex)
key={n:re.search(r'key (\S+?)(\||\n)',raw[n]).group(1) for n in raw}
Q={n:dict(re.findall(r'^([A-D]): (.+)$',raw[n],flags=re.M)) for n in raw}
for n in raw:
    k=key[n]; assert k==ex[n].split('\n')[0].split('|')[1],n
    w=re.findall(r'^-([A-D]):',ex[n],flags=re.M); assert w==([c for c in 'ABCD' if c!=k] if k in 'ABCD' else []),n
    assert list(Q[n])==(list('ABCD') if k in 'ABCD' else []),n
L=lambda n,x:G[n]['line'][0]*x+G[n]['line'][1]
num=lambda s:float(re.search(r'-?[\d.]+',s.replace(',','')).group())
def near(n,v): return min(Q[n],key=lambda c:abs(num(Q[n][c])-v))
def coef(s):  # (slope, constant) of 'y = ...'
    r=s.split('=')[1].replace(' ',''); m=float(re.search(r'([+-]?[\d.]+)x',r).group(1)); c=float(re.search(r'([+-]?[\d.]+)(?!\d*\.?\d*x)(?=$|[+-])',r).group(1)); return m,c
def fit(d):
    k=len(d); a=sum(x for x,_ in d)/k; b=sum(y for _,y in d)/k; m=sum((x-a)*(y-b) for x,y in d)/sum((x-a)**2 for x,_ in d); return m,b-m*a
def eq(n,m,c): # choice whose line is nearest over the drawn range
    return min(Q[n],key=lambda k:sum(abs(coef(Q[n][k])[0]*x+coef(Q[n][k])[1]-(m*x+c)) for x in range(11)))
D=lambda n:dict(G[n]['dots'])
A={1:near(1,G[1]['f'](6)),2:near(2,G[2]['line'][0]),3:eq(3,*G[3]['line']),4:near(4,L(4,3)),5:eq(5,*G[5]['line']),6:eq(6,*fit(G[6]['dots'])),7:eq(7,*G[7]['line']),8:eq(8,*G[8]['line']),
9:near(9,(29.5/90)**(1/5)),10:near(10,L(10,30)),11:eq(11,3,15),12:near(12,D(12)[4]-L(12,4)),14:eq(14,*G[14]['line']),15:near(15,L(15,4500)),16:near(16,(100/12.5)**(1/8)),19:near(19,G[19]['line'][0]),
20:eq(20,5,25),23:near(23,G[23]['line'][0]),27:near(27,L(27,16)),29:eq(29,*G[29]['line']),30:near(30,max(D(30).values())-L(30,max(D(30),key=D(30).get)))}
t=D(13); A[13]=max(Q[13],key=lambda c:(lambda a,b:t[b]-t[a])(*map(int,re.findall(r'\d+',Q[13][c]))))
for n in (17,25): A[n]=max(Q[n],key=lambda c:D(n)[int(Q[n][c])]); assert int(Q[n][A[n]])==max(D(n),key=D(n).get)
assert all((4**(i/100)<6*i/100+4)==(i<200) for i in range(1,900) if i!=200) and 4**2==6*2+4; A[21]='B'
c=G[26]['corners']; up=sum(b[0]-a[0] for a,b in zip(c,c[1:]) if b[1]>a[1]); dn=sum(b[0]-a[0] for a,b in zip(c,c[1:]) if b[1]<a[1]); assert (up,dn)==(15,20); A[26]='C'
s=dict(G[18]['smooth']); A[18]=f'{(s[6]-s[2])/4:g}'; A[22]=f'{(D(22)[5]-D(22)[2])/3:g}'
A[24]='D'; A[28]='C'   # reading questions: slope 2.40 is per 1 year; same $100 off each month
bad={n:(A.get(n),key[n]) for n in raw if A.get(n)!=key[n]}; assert not bad,bad
# OnePrep's choice equations against the dots (average miss), and values quoted in the explanations
for n in (3,5,6,7,8,14,29):
    m,c=coef(Q[n][key[n]]); r=sum(abs(m*x+c-y) for x,y in G[n]['dots'])/len(G[n]['dots']); w=min(sum(abs(coef(Q[n][k])[0]*x+coef(Q[n][k])[1]-y) for x,y in G[n]['dots'])/len(G[n]['dots']) for k in Q[n] if k!=key[n]); assert r<w/3,(n,r,w)
f=G[1]['f']; assert [round(f(x)) for x in (0,2,4,6)]==[95,65,45,31]
assert abs(L(4,5)-30)<3 and abs(L(4,1)-70)<2 and L(4,.4)<80 and abs(L(10,35)-66)<.1 and 32<(60+18)/2.4<33 and round(L(15,5500))==18 and round(L(15,5000))==22 and abs(L(15,4000)-30)<1
assert round(12*1.28**6)==53 and round(.8*90)==72 and round(90/72,2)==1.25 and round(L(30,7))==85 and L(27,16)==60 and round(L(19,6))==8 and 4*2.4==9.6
print('ok',len(raw))

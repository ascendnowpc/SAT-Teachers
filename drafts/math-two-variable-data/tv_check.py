# recomputes every answer from the measured graph data: python3 tv_check.py
import re
from tv_graphs import G
import os; S=os.path.dirname(os.path.abspath(__file__))+'/'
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
    r=re.sub('[wt]','x',s.split('=')[1].replace(' ','').replace(',','')); m=float(re.search(r'([+-]?[\d.]+)x',r).group(1)); c=re.search(r'([+-]?[\d.]+)(?!\d*\.?\d*x)(?=$|[+-])',r); return m,float(c.group(1)) if c else 0
def fit(d):
    k=len(d); a=sum(x for x,_ in d)/k; b=sum(y for _,y in d)/k; m=sum((x-a)*(y-b) for x,y in d)/sum((x-a)**2 for x,_ in d); return m,b-m*a
def eq(n,m,c,top=10): # choice whose line is nearest over the drawn range, x = 0 to top
    return min(Q[n],key=lambda k:sum(abs(coef(Q[n][k])[0]*x*top/10+coef(Q[n][k])[1]-(m*x*top/10+c)) for x in range(11)))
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
# Q31-Q71
count={31:12,32:12,34:15,38:13,40:13,41:10,44:12,58:8,60:14,64:6,67:8,70:11,36:9,33:4}   # dots the text promises
for n,k in count.items(): assert len(G[n]['dots'])==k,n
for n,k in {50:11,52:11,71:10}.items(): assert len(G[n]['dots'])+len(G[n]['add'])==k and len(G[n]['dots'])==k-1,n   # OnePrep left one out
side=lambda n:(sum(y<L(n,x) for x,y in G[n]['dots']),sum(y>L(n,x) for x,y in G[n]['dots']))
assert side(31)==(5,7) and side(38)==(6,7); A[31]=near(31,side(31)[0]); A[38]=str(side(38)[1])
for n,top in {32:30,40:12,42:8}.items(): A[n]=eq(n,*G[n]['line'],top)
assert eq(32,*G[32]['redraw']['line'],30)==A[32]
for n,top in {34:8,39:8,45:10,54:5,56:10,60:6,65:20}.items(): A[n]=eq(n,*fit(G[n]['dots']),top)
for n in (49,57,66,67,68): A[n]=near(n,G[n]['line'][0])
A[33]=next(c for c in Q[33] if D(33)[Q[33][c]]==20)
lo,hi=(31.3,24.6),(41,29.2); A[35]=near(35,lo[1]+(hi[1]-lo[1])*(35-lo[0])/(hi[0]-lo[0])); m,c=fit(G[35]['dots']); assert near(35,m*35+c)==A[35]
t=D(36); A[36]=max(Q[36],key=lambda c:(lambda a,b:t[b]-t[a])(*map(int,re.findall(r'\d+',Q[36][c])))); assert max(t[y+1]-t[y] for y in range(2012,2020))==38
A[37]=f'{(D(37)[6]-D(37)[2])/4:g}'; A[41]=near(41,L(41,35)); A[44]=f'{28*4}'; assert abs(G[44]['line'][0]-28)<.5; A[47]=f'{D(47)[6]:.0f}'
s=dict(G[46]['smooth']); A[46]=near(46,s[60]-s[40])
def linear(c): d=[tuple(map(float,p.split('|'))) for p in Q[48][c].split('; ')]; return len({(b[1]-a[1])/(b[0]-a[0]) for a,b in zip(d,d[1:])})==1
A[48]=[c for c in Q[48] if not linear(c)][0]; assert sum(linear(c) for c in Q[48])==3
d=dict(G[50]['dots']+G[50]['add']); assert sorted(d)==list(range(2010,2021)) and G[50]['dots']==G[17]['dots']; A[50]=next(c for c in Q[50] if int(Q[50][c])==max(d,key=d.get))
A[52]=f"{round(L(52,80),-1):.0f}"; assert 15*80-900==300 and all(abs(p-q)<r for p,q,r in zip(fit(G[52]['dots']+G[52]['add']),(15,-900),(2.6,210)))
quad=lambda s:[float(x.replace(' ','')) for x in re.findall(r'-?\d[\d.]*(?=x)|[+-] [\d.]+$|(?<=\+ )[\d.]+(?=x)',s)]
for dots in (G[53]['dots'],G[53]['redraw']['dots']):
    miss={c:sum(abs(quad(Q[53][c])[0]*x*x+quad(Q[53][c])[1]*x+quad(Q[53][c])[2]-y) for x,y in dots)/len(dots) for c in Q[53]}; A[53]=min(miss,key=miss.get); print('Q53 average miss, feet',{c:round(v) for c,v in miss.items()})
A[55]=near(55,(D(55)[60]+D(55)[80])/2); A[58]='D' if G[58]['line'][0]<0 else 'C'; A[61]=near(61,L(61,8)); A[64]=near(64,L(64,8)); A[70]=near(70,D(70)[10]); A[71]=near(71,L(71,50))
g=[tuple(map(int,p.split('|'))) for p in re.search(r'g\(x\): (.+)',raw[59]).group(1).split('; ')]; assert {(b[1]-a[1])/(b[0]-a[0]) for a,b in zip(g,g[1:])}=={-3}
v,inc=800,[]
for y in range(12): inc.append(v*.05); v*=1.05
assert inc[0]==40 and inc[4]<50<inc[5] and inc==sorted(inc) and round(800*1.05**5)==1021 and round(inc[5])==51; A[63]='C'
typ={'Increasing linear':43,'Decreasing linear':(51,59),'Increasing linear ':62,'Decreasing exponential':69}   # +18 each minute; line down; 0.075x; times 0.75
for want,ns in typ.items():
    for n in (ns if isinstance(ns,tuple) else (ns,)): A[n]=next(c for c in Q[n] if Q[n][c]==want.strip())
bad={n:(A.get(n),key[n]) for n in raw if A.get(n)!=key[n]}; assert not bad,bad
# OnePrep's choice equations against the dots (average miss), and values quoted in the explanations
for n in (3,5,6,7,8,14,29):
    m,c=coef(Q[n][key[n]]); r=sum(abs(m*x+c-y) for x,y in G[n]['dots'])/len(G[n]['dots']); w=min(sum(abs(coef(Q[n][k])[0]*x+coef(Q[n][k])[1]-y) for x,y in G[n]['dots'])/len(G[n]['dots']) for k in Q[n] if k!=key[n]); assert r<w/3,(n,r,w)
f=G[1]['f']; assert [round(f(x)) for x in (0,2,4,6)]==[95,65,45,31]
assert abs(L(4,5)-30)<3 and abs(L(4,1)-70)<2 and L(4,.4)<80 and abs(L(10,35)-66)<.1 and 32<(60+18)/2.4<33 and round(L(15,5500))==18 and round(L(15,5000))==22 and abs(L(15,4000)-30)<1
assert round(12*1.28**6)==53 and round(.8*90)==72 and round(90/72,2)==1.25 and round(L(30,7))==85 and L(27,16)==60 and round(L(19,6))==8 and 4*2.4==9.6
assert [L(41,x) for x in (25,30,40)]==[70,80,100] and [L(64,x) for x in (0,12,16)]==[90,30,10] and [round(L(71,x),1) for x in (30,40,60)]==[8.6,7.8,6.2] and [round(L(61,x),1) for x in (7,9,10)]==[13.4,16.4,18.0]
assert .8*30+6==30 and 4.6*7+2.5<36 and 2.5*7-2.5==15 and 2.5*7+4.6==22.1 and 4.6-4.6==0 and 51900+15200*12==234300 and 5*8+1.5==41.5 and 6.4*5+3.2==35.2 and round(1.8+4.4*10,1)==45.8 and abs(L(40,12)-145000)<1000
for n in (34,39,45,54,56,60,65):
    print(n,'fit y = %.2fx + %.2f'%fit(G[n]['dots']),'key',Q[n][key[n]])
print('ok',len(raw))

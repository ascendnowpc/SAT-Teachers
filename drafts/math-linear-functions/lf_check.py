import re
S='/tmp/claude-0/s/897576017903/scratchpad/math/'
raw={b.split('|')[0]:b for b in re.split(r'^#',open(S+'linear_functions_raw.txt').read(),flags=re.M)[1:]}
ex={b.split('|')[0]:b for b in re.split(r'^#',open(S+'lf_expl.txt').read(),flags=re.M)[1:]}
assert set(raw)==set(ex),set(raw)^set(ex)
for n in raw:
    k=re.search(r'key (\S+?)(\||\n)',raw[n]).group(1); k2=ex[n].split('\n')[0].split('|')[1]
    assert k==k2,(n,k,k2)
    w=re.findall(r'^-([A-D]):',ex[n],flags=re.M)
    assert w==([c for c in 'ABCD' if c!=k] if k in 'ABCD' else []),n
C=lambda h:45*h+155
assert C(3)==290 and 5*3+140==155 and 5*8+140==180 and 225*3-520==155 and 225*8-520==1280 and 45*8+20==380
assert 24*350+125==8525 and 3000-350==2650 and 250-15-6==229 and (45+15)*5==300 and 85*4==340 and 12+12+15==39 and 30+100==130 and 120*15/10==180
from fractions import Fraction as F
Q={n:dict(re.findall(r'^([A-D]): (.+)$',raw[n],flags=re.M)) for n in raw}
key={n:re.search(r'key (\S+?)(\||\n)',raw[n]).group(1) for n in raw}
def ev(e,v):  # value of the right side of an option for the letter values v
    e=e.split('=',1)[1] if '=' in e else e
    e=re.sub(r'(?<=[\d)])(?=[a-zA-Z(])','*',e.replace(',',''))
    e=re.sub(r'\d+(?:\.\d+)?',lambda m:f"F('{m.group()}')",e); return eval(e,{'F':F},{k:F(str(x)) for k,x in v.items()})
def only(n,pts,var):  # exactly one option fits every point, and it is the key
    fit=[c for c,o in Q[n].items() if all(ev(o,{var:x})==F(str(y)) for x,y in pts)]
    assert fit==[key[n]],(n,fit,key[n])
only('20',[(0,100),(1,125),(2,150)],'x'); only('22',[(100,45),(150,35)],'d'); only('24',[(1,2.49),(2,4.98)],'p')
only('25',[(1,120),(2,165)],'m'); only('31',[(0,9),(5,39)],'x'); only('32',[(0,60),(8,36)],'x'); only('37',[(1,195),(2,240)],'h')
only('39',[(5,315),(6,360)],'x'); only('43',[(0,0),(1,-12),(2,-24)],'x'); only('45',[(0,60),(1,59.5),(2,59)],'x')
only('46',[(n,30*18+(n-30)*12) for n in (40,41,75)],'n'); only('47',[(0,12),(1,15.5),(2,19)],'x')
num={'17':175-12*9,'18':7*6-13,'19':105//15,'33':16*5//4,'35':(150-45)//3,'44':95*8+125,'49':210-120,'50':50-(110-50)//(8-2)*2}
assert all(key[n]==str(v) for n,v in num.items())
val={'21':400-10*(0-5)**2,'23':7*9+12,'26':15,'27':155-85,'36':45*80+1500,'38':12,'40':1.5,'41':11*5+7,'42':103-48,'48':9/4*6.4}
assert all(abs(float(Q[n][key[n]].replace(',',''))-v)<1e-9 for n,v in val.items())
assert [c for c,o in Q['30'].items() if all(24-4*int(a)==int(b) for a,b in (r.split('|') for r in o.split('; ')))]==['A']
assert all(35*h+45==c for h,c in ((3,150),(5,220),(7,290),(9,360)))
# numbers quoted in the wrong-answer notes
assert -5*100+65==-435 and -5*100+545==45 and -5*150+545==-205 and -20+545==525 and 63-12==51 and 12*9+7==115 and 105*15==1575
assert 400-10*9==310 and 125+100==225 and 450/15==30 and round(1/15,3)==.067 and 85+155==240 and 5*5+9==34 and 1500+80==1580 and 1545*80==123600
assert 120/12==10 and 120-12==108 and 45*5+315==540 and 240-1.5==238.5 and 240/1.5==160 and 30*18-30*12==180 and 12*40+180==660 and 19+12==31
assert round(14.4+75,2)==89.4 and round(9/4*50.2+75,2)==187.95 and round(50.2*6.4,2)==321.28 and 1.5*1.5+28==30.25 and 20*7+35==175
print('ok',len(ex))

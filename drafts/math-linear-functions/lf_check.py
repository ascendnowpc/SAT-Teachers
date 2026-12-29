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
# Q54-Q61
only('56',[(0,200),(1,185),(2,170)],'x'); only('58',[(5,275),(8,410),(11,545)],'x'); only('60',[(0,-3),(6,0)],'x')
assert float(Q['55'][key['55']])==15*3+40 and float(Q['61'][key['61']])==F(80-8,12) and key['57']=='40' and key['54']=='B'
sl,c=F(5-3,4-0),3-7; assert sl>0 and c<0 and [k for k,(a,b) in {'A':(1,1),'B':(1,-1),'C':(-1,1),'D':(-1,-1)}.items() if (a>0)==(c>0) and (b>0)==(sl>0)]==[key['59']]
assert 15+3+40==58 and (15+40)*3==165 and 200+200==400 and 50*5+45==295 and 45*5+275==500 and 135*5-400==275 and 135*8-400==680 and 2*6-3==9 and -6/2-3==-6 and 72*12==864 and 72+12==84
# Q62-Q69
only('62',[(600,4),(1200,8)],'A'); only('66',[(5000,10),(15000,30)],'A'); only('63',[(6,12),(9,10)],'x'); only('68',[(0,14),(1,11)],'x')
a=F(120-150,5); b=150-10*a; assert a*20+b==90 and Q['64'][key['64']]==str(b-a) and (a-b,b+a,b)==(-216,204,210)
P={x:k*(x+2) for x,k in ((-1,-9),(1,-1),(4,1))}; m=F(P[4]-P[1],3); c=P[1]-m; assert m*-1+c==P[-1] and (m,c)==(3,-6) and Q['67'][key['67']]==f'({-c/m}, 0)' and 3*3-6==3 and 3*-2-6==-12
f65=lambda x:150+F(8,100)*x; assert f65(2)-f65(1)==f65(3)-f65(2)>0 and Q['65'][key['65']]=='Increasing linear' and key['69']=='C'
assert -F(2,3)*6+12==8 and 3+14==17 and 11+14==25 and 4*600==2400 and 10*5000==50000
# Q70-Q78
only('70',[(x,120*10+180*(x-10)) for x in (10,11,25)],'x'); only('71',[(m,F(12)+F('2.5')*(m-1)) for m in (1,2,9)],'m')
only('74',[(50,40),(120,75)],'x'); only('78',[(1,90),(3,160)],'x')
assert F(45,12)==F('3.75') and '3.75' in Q['72']['A'] and key['72']=='A'
m=F(3-5,2-1); b=5-m; z=-b/m; assert z==F('3.5') and z+8==F(key['73'])==F(23,2)==F(46,4) and z-8==F('-4.5')
assert Q['75'][key['75']]==str(56//14) and Q['76'][key['76']]==str(43-40) and Q['77'][key['77']]=='2,460' and 1500+120*8==2460
assert 180*10+1200==3000 and 180*10+120==1920 and 300*10-1800==1200 and 2.5+12==14.5 and 12-9.5==2.5 and .5*50+40==65 and .625*50==31.25 and .5*120+65==125 and 75/120==.625
assert 56-14==42 and 56+14==70 and 14*14==196 and 43-8==35 and 1500+120==1620 and 1500-960==540 and 1500+120+8==1628
# Q79-Q83
assert Q['79'][key['79']]=='$16,900' and 24*600+2500==16900 and 24*600==14400 and 24*1500+2500==38500
only('80',[(1,150),(4,390)],'x'); assert 150*4==600 and 150+80==230
assert Q['81'][key['81']]=='-28' and 5*7-35==0 and 7-35==-28
sl=lambda A:F(12000)+F(8000-12000,50000-30000)*(A-30000)
assert Q['82'][key['82']]=='9,000' and sl(45000)==9000 and sl(42500)==9500 and sl(37500)==10500 and sl(40000)==10000
m=F(10-46,5+4); b=10-5*m; assert m==-4 and b==30 and m*-4+b==46 and m*F(3,8)+b==F(key['83'])==F(57,2)
# Q84-Q90
assert Q['84'][key['84']]==str(60-120//5) and 60-300//5==0
only('85',[(x,350+175*(x-1)) for x in (1,2,8)],'x'); only('86',[(0,120),(1,138),(10,300)],'t')
assert 350+175==525 and 350-175==175
assert F('2.5')*F('1.6')+F('1.2')==F(key['87'])==F(26,5) and (F('2.5')+F('1.2'))*F('1.6')==F('5.92')
assert F(2,5)*45+18==F(key['88']) and F(2,5)*45==18
g=lambda x:F(5*x+4,6)
assert g(4)==F(Q['89'][key['89']]) and g(6)==F(17,3) and F(20-4,6)==F(8,3) and 5*4+4==24
c=F(46-10,6); assert c==6 and 25+c*9==F(key['90']) and c*9==54
# Q91-Q100
assert Q['91'][key['91']]=='The plumber charges at a rate of 55 dollars per hour.'
T={c:[tuple(map(int,r.split('|'))) for r in o.split('; ')] for c,o in Q['92'].items()}
assert [c for c in T if all(y==58 for x,y in T[c])]==[key['92']] and T['A']==[(x,F(58,5)*x) for x in (5,10,15)] and T['B']==[(x,x) for x in (5,10,15)]
f93=lambda x:7-F(18,4)*(x-1); g93=lambda x:f93(3*x+1)+2
assert f93(1)==7 and f93(5)-f93(1)==-18 and [g93(F(Q['93'][c])) for c in 'ABCD']==[0,18,-9,27] and key['93']=='A' and 7+F(9,2)*(3*F(-2,3))==-2
assert F(96,8)==F(key['94']) and 8*96==768
m=F(9,14); assert Q['95'][key['95']]=='(-14, 0)' and m*-14+9==0 and round(float(m*-20+9),1)==-3.9 and round(float(m*F('2.5')+9),1)==10.6 and (-16-12)/2==-14
only('96',[(0,8),(5,-12)],'x'); assert (-12-8)//5==-4
assert Q['97'][key['97']]=='(0, 4)' and -F(4,6)*6+4==0
only('98',[(0,53),(10,63)],'x')
assert Q['99'][key['99']]==str(8*5-11) and 8*9-11==61 and 40+11==51
assert 4*9+15==int(key['100']) and 4*9==36
print('ok',len(ex))

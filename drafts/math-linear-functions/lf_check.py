import re
import os; S=os.path.dirname(os.path.abspath(__file__))+'/'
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
# Q101-Q109
E=lambda t:4200-350*t; assert E(0)==4200 and E(1)-E(0)==-350 and key['101']=='A' and Q['101']['A'].endswith('at the trailhead')
assert key['102']=='4'
T={c:[tuple(map(int,r.split('|'))) for r in o.split('; ')] for c,o in Q['103'].items()}
assert [c for c in T if all(y==8*x+3 for x,y in T[c])]==[key['103']] and T['A']==[(x,3*x) for x in (0,2,4)] and T['B']==[(x,8*x) for x in (0,2,4)] and T['D']==[(x,3*x+8) for x in (0,2,4)]
assert Q['104'][key['104']]==str(-3*4+17) and 3*4+17==29
assert F(42,6)==F(key['105']) and 6*42==252
assert Q['106'][key['106']]==str(400*120//600) and F(80,400)==F('0.2') and 400//80==5
m=F(275-50)/F('7.5'); assert m==30 and Q['107'][key['107']]=='$30' and m*5+50==200 and 200/5==40 and m+50==80
assert 10800//450==24 and 10800%450==0 and Q['108'][key['108']]=='The pool will be completely drained in 24 hours.'
assert F(-72,-8)==F(key['109']) and -8*9+72==0
# Q110-Q123
assert Q['110'][key['110']]=='C = 55x + 65'
d=F(13,4)*F('6.4'); assert Q['111'][key['111']]=='$%.2f'%float(d) and d==F('20.8') and d+20==F('40.8') and F('6.4')+20==F('26.4') and F(13,4)==F('3.25')
w=F('0.65')*42; assert Q['112'][key['112']]=='%.2f'%float(w+F('8.4')) and w==F('27.3')
g=lambda x:4*x-68; z={c:int(o.strip('()').split(',')[0]) for c,o in Q['113'].items()}
assert [c for c in z if g(z[c])==0]==[key['113']] and g(-4)==-84 and g(4)==-52 and g(-17)==-136
T=[(F('0.25'),15),(F('0.45'),27),(F('0.80'),48)]; m={'A':F(15),'B':F(1,60),'C':F(60),'D':F('0.6')}
assert [c for c in m if all(m[c]*x==y for x,y in T)]==[key['114']] and 15*F('0.25')==F('3.75') and F('0.6')*F('0.25')==F('0.15')
assert all(int(key['115'])*x-12==y for x,y in [(6,72),(9,114),(12,156),(15,198)]) and (72-12)/6==10
assert Q['116'][key['116']]=='h(x) = -a + bx'
T=[(F(-3),0),(F(-17,6),1),(F(-8,3),2)]; b={'A':33,'B':-3,'C':3,'D':18}
assert [c for c in b if all(6*x+b[c]==y-15 for x,y in T)]==[key['117']] and all(Q['117'][c]=='k(x) = 6x %s %d'%('-+'[b[c]>0],abs(b[c])) for c in b) and 6*-3-3==-21
s=F(225-100,3); assert round(float(s),2)==41.67 and '$41.67 per hour' in Q['118'][key['118']] and round(float(100-s),2)==58.33
assert Q['119'][key['119']]=='f(x) = -3x + 8'
assert 110*30+2400==int(key['120'])
assert Q['121'][key['121']]==str(140-12*5) and 140-125==15 and 140-12+5==133 and 140-12==128
assert F(3,8)+F(5,8)==1 and -(-14+54)==int(key['122'])
assert F(300,4)==int(Q['123'][key['123']]) and 75*2==150
# Q124-Q130
assert key['124']=='117' and 117-6==111
g=lambda x:F(x,2)+2; pt=lambda s:tuple(map(int,s.strip('()').split(',')))
assert [c for c,o in Q['125'].items() if pt(o)[0]==0 and g(0)==pt(o)[1]]==[key['125']] and g(-4)==0 and g(4)==4 and g(-5)==F('-0.5') and g(5)==F('4.5')
assert -14*0+210==210 and '210 pounds of clay when she began' in Q['126'][key['126']]
P=lambda m:F('58.25')-F('2.40')*(m-4); assert P(4)==F('58.25') and P(0)==F('67.85') and P(0)-P(4)==F('9.6') and 'on July 1' in Q['127'][key['127']]
T={'A':(6,4),'B':(18,4),'C':(6,22),'D':(3,4)}
assert all(Q['128'][c]=='f(x) = %dx + %d'%v for c,v in T.items()) and [c for c,(m,b) in T.items() if b==4 and 3*m+b==22]==[key['128']] and 3*3+4==13
T=[(3,120),(6,225),(8,295)]; o={'A':lambda n,p:35*p-n==-15,'B':lambda n,p:35*n-p==15,'C':lambda n,p:35*n-p==-15,'D':lambda n,p:35*p-n==15}
assert [c for c in o if all(o[c](*r) for r in T)]==[key['129']] and 35*120-3==4197
assert F(26,7)+F(2,7)==int(key['130']) and F(28,14)==2
# Q131-Q140
assert F(4,9)*324==144 and 144*7==int(key['131']) and 324*7==2268
o={'A':lambda x:300*x,'B':lambda x:900*x,'C':lambda x:F(x,100),'D':lambda x:F(x,300)}
assert [c for c in o if all(o[c](x)==3*F(x,300) for x in (300,900,1234))]==[key['132']] and o['A'](300)==90000
o={'A':(4,15),'B':(3,3),'C':(7,24),'D':(F(1,3),3)}
assert [c for c,(m,b) in o.items() if 4*m+b==15 and 7*m+b==24]==[key['133']] and 4*4+15==31 and 7*7+24==73
assert 25*0+70==70 and '70 degrees Fahrenheit when it was switched on' in Q['134'][key['134']]
o={'A':lambda h:25*h+18,'B':lambda h:18*(h+25),'C':lambda h:18*h+25,'D':lambda h:25*(h+18)}
assert [c for c in o if all(o[c](h)==25+18*h for h in range(6))]==[key['135']] and 18*25==25*18==450
o={'A':lambda m:28-F(m,15),'B':lambda m:28+F(m,15),'C':lambda m:15-F(m,28),'D':lambda m:15+F(m,28)}
assert [c for c in o if o[c](0)==15 and o[c](28)==14]==[key['136']]
o={'A':(6,-4),'B':(2,6),'C':(4,-6),'D':(6,4)}
assert [c for c,(m,b) in o.items() if all(m*x+b==y for x,y in ((2,8),(4,20),(6,32)))]==[key['137']] and [2*m+b for m,b in o.values()]==[8,10,2,16]
assert 19+7*int(key['138'])==110 and 110-19==91
assert int(Q['139'][key['139']])==80*3 and 80*4==320 and 80+3==83
assert int(Q['140'][key['140']])==4*30+120 and [4*x+120 for x in (0,20,50)]==[120,200,320]
# Q141-Q145
f=lambda x:4*x+7
assert int(Q['141'][key['141']])==f(9)==43 and f(-9)==-29 and 36-7==29 and 4+7==11
h=lambda x:F(x,2)+3
assert [c for c,o in Q['142'].items() if pt(o)==(0,h(0))]==[key['142']] and h(2)==4 and h(-2)==2
f=lambda x:F(x+9,5)
assert F(Q['143'][key['143']])==f(21)-f(6)==3 and f(1)-f(0)==F(1,5) and f(5)-f(0)==1
g=lambda x:-4*x+9
assert int(Q['144'][key['144']])==g(-3)==21 and g(3)==-3 and 12-9==3
o={'A':(6,15),'B':(15,9),'C':(9,6),'D':(6,9)}
assert all(Q['145'][c]=='f(x) = %dx + %d'%v for c,v in o.items()) and [c for c,(m,b) in o.items() if all(m*x+b==y for x,y in ((0,9),(1,15),(2,21)))]==[key['145']] and 15+9==24
# Q146-Q152
assert Q['146'][key['146']]=='c(x) = 4.25x' and F('4.25')*2==F('8.5') and 2+F('4.25')==F('6.25')
f=lambda x:24*x-144
assert [f(x) for x in (4,5,6)]==[-48,-24,0] and int(Q['147'][key['147']])==24-144==f(1)==-120 and f(2)==-96 and -144-24==-168
o={'A':F(-27,190),'B':F(23,190),'C':F(27,190),'D':F(-23,190)}
assert all(Q['148'][c]=='f(t) = %s(%d/190)t + 5'%('-' if m<0 else '',abs(m.numerator)) for c,m in o.items()) and [c for c,m in o.items() if m*19+5==F('2.3')]==[key['148']] and o['D']*19+5==F('2.7')
g=lambda x:-4*x+5
assert [g(x) for x in (-2,2,5)]==[13,-3,-15] and int(Q['149'][key['149']])==g(4)==-11 and g(3)==-7 and g(F(9,2))==-13
o={'A':(F(3,4),-1),'B':(F(-4,3),3),'C':(1,3),'D':(F(4,3),F(7,3))}
assert [c for c,(m,b) in o.items() if m*-4+b==-3 and m*2+b==5]==[key['150']] and o['A'][0]*2-1==F(1,2) and o['B'][0]*2+3==F(1,3) and -4+3==-1 and Q['150']['D']=='f(x) = (4/3)x + 7/3'
assert int(Q['151'][key['151']])==F(7+13,5)==4
o={'A':(4,4),'B':(F(1,4),0),'C':(1,4),'D':(4,0)}
assert [c for c,(m,b) in o.items() if all(m*x+b==4*x for x in range(6))]==[key['152']] and Q['152']['D']=='v = 4t'
# Q153-Q156
h=lambda x:3*x+11
assert int(Q['153'][key['153']])==h(-8)==-13 and h(8)==35 and h(F(-19,3))==-8 and -24-11==-35
k=F(1050-250,40)
assert k==20 and k*120+250==F(key['154'])==2650 and 3*1050==3150
o={'A':(16,25),'B':(25,-16),'C':(-16,25),'D':(-16,-25)}
assert all(Q['155'][c]=='h(x) = %dx %s %d'%(m,'+' if b>0 else '-',abs(b)) for c,(m,b) in o.items()) and [c for c,v in o.items() if v==(-16,25)]==[key['155']]
o={'A':1120,'B':F(1,70),'C':280,'D':F(1,280)}
assert [c for c,m in o.items() if m==F(4,280)]==[key['156']] and Q['156']['B']=='C = x/70' and 280*4==1120
# Q157-Q163
o={'A':(-4,-9),'B':(-4,5),'C':(-4,0),'D':(-4,9)}
assert [c for c,v in o.items() if v==(-4,9)]==[key['157']] and Q['157']['D']=='f(x) = -4x + 9'
f=lambda x:F('88.5')-F('0.42')*x
assert F(Q['158'][key['158']])==f(165)==F('19.2') and F('0.42')*165==F('69.3') and 60<=165<=180
assert '3 miles per hour' in Q['159'][key['159']] and 3*6==18
assert Q['160'][key['160']]=='g(x) = 45'
m=F(196-115,2010-1995); k=115+m*(2018-1995)
assert m==F('5.4') and k==196+m*8==F('239.2') and round(k)==int(key['161']) and 196+81==277
p=lambda x:30-x*x
assert p(3)==21 and p(6)==-6 and F(p(6)-p(3),6-3)==int(Q['162'][key['162']])==-9 and p(6)-p(3)==-27
o={'A':(-15,10),'B':(10,25),'C':(-15,25),'D':(-15,0)}
assert [c for c,(m,b) in o.items() if b==25 and m+b==10]==[key['163']] and Q['163']['C']=='f(x) = -15x + 25' and 10+25==35
# Q164-Q173
assert int(Q['164'][key['164']])*2==86 and 86*2==172
assert int(key['165'])==15*0+45 and F(-45,15)==-3
assert int(Q['166'][key['166']])==(840-24*0)-(840-24)==24 and F(840,24)==35 and 840-24==816
assert F(key['167'])*(82-10)==4 and F(82-10,4)==18
L=lambda x:F(5,4)*(x-F('8.4'))+12
assert F(Q['168'][key['168']])==L(20+F('6.4'))-L(20)==8 and 8+12+F('6.4')==F('26.4') and F(5,4)*F('8.4')+12==F('22.5')
assert 'fixed fee' in Q['169'][key['169']] and 'at the start' in Q['170'][key['170']] and F(850,25)==34
assert int(Q['171'][key['171']])==50+25*6
assert 750+28*int(Q['172'][key['172']])==1926 and 1926-750==1176 and 750+28*84==3102 and round(F(1926,28))==69 and round(F(750,28))==27
assert 12*5+int(Q['173'][key['173']])==88 and 88-12==76 and 88+60==148
# Q174-Q181
m=F(50-225,14); assert m==F('-12.5') and int(key['174'])==m*10+225
o={'A':(F(-5,2),80),'B':(F(-5,2),59),'C':(F(-2,5),80),'D':(F(-2,5),59)}; v=lambda c,x:o[c][0]*x+o[c][1]
assert [c for c in o if v(c,10)==55 and v(c,14)==45]==[key['175']] and v('B',10)==34 and v('C',10)==76 and v('D',10)==55 and v('D',14)==F('53.4')
t=[('1.8','10.8'),('3.0','18.0'),('4.6','27.6')]
assert all(F(d)==6*F(m) for m,d in t) and Q['176'][key['176']]=='d = 6m' and 3*18==54
o={'A':(40,120),'B':(120,280),'C':(240,40),'D':(120,40)}
assert [c for c in o if v(c,2)==280 and v(c,4)==520]==[key['177']] and v('A',2)==200 and v('B',2)==520
o={'A':(6,7),'B':(6,12),'C':(6,19),'D':(6,2)}
assert [c for c in o if v(c,2)==19]==[key['178']] and [v(c,2) for c in 'BCD']==[24,31,14]
o={'A':(280,370),'B':(650,280),'C':(280,650),'D':(650,-280)}
assert [c for c in o if all(v(c,x)==650+280*(x-1) for x in range(1,13))]==[key['179']] and [v(c,1) for c in 'BCD']==[930,930,370]
assert int(key['180'])==40 and 5*10+40==90 and 5*2+40==50
g=lambda x:F(x-12,4)
assert g(int(Q['181'][key['181']]))==9 and g(60)==12 and g(36)==6
# Q182-Q183
assert int(Q['182'][key['182']])==60*7-10 and 420+10==430
f=lambda x:x+8
assert int(Q['183'][key['183']])==2*f(5)-15==11 and f(5)-15==-2 and 2*f(5)+15==41 and 2*5+8-15==3
# Q184-Q191
o={'A':lambda x:60+F(7,2)*x,'B':lambda x:60*x+F(7,2),'C':lambda x:60-F(7,2)*x,'D':lambda x:60*x-F(7,2)}
assert [c for c in o if all(o[c](x)==60+F(7,2)*x for x in (1,2,3))]==[key['184']]
assert 12*int(key['185'])-450==1350 and F(1350-450,12)==75
p=lambda x:F(x,20)
assert int(Q['186'][key['186']])==p(300)==15 and p(400)==20 and p(200)==10
o={'A':(250,250),'B':(15,250),'C':(250,0),'D':(15,15)}
assert [c for c in o if o[c]==(15,250)]==[key['187']]
f=lambda x:3*x+24
assert [f(x) for x in (-5,-3,-1,1)]==[9,15,21,27] and f(-8)==0 and Q['188'][key['188']]=='(-8, 0)' and f(8)==48
h=lambda x:6*x-12
assert [h(x) for x in (5,6,7,8)]==[18,24,30,36] and int(Q['189'][key['189']])==h(0)==-12
assert F(1,4)*0-5==-5 and Q['190'][key['190']]=='(0, -5)'
f=lambda x:-F(5,2)*x+60
assert F(Q['191'][key['191']])==f(0)-f(1)==F(5,2) and f(24)==0 and 1/F(5,2)==F(2,5)
# Q192-Q200
assert all((12*x+15)-12*x==15 for x in range(9)) and key['192']=='A'
assert 540-15*36==0 and 540-0==540 and key['193']=='B'
o={'A':(95,180),'B':(1,180),'C':(95,0),'D':(95,-180)}
assert [c for c in o if o[c]==(95,180)]==[key['194']]
o={'A':(3,29),'B':(0,29),'C':(3,0),'D':(29,0)}
v=lambda c,x:o[c][0]*x+o[c][1]
assert [c for c in o if v(c,0)==29 and v(c,1)==32]==[key['195']]
C=lambda m:250+60*m
assert C(5)-C(4)==60 and C(1)==310 and C(0)==250 and key['196']=='D'
h=lambda x:9*x+13
assert h(int(Q['197'][key['197']]))==67 and h(67)==616 and h(9)==94 and 67-13==54
o={'A':(2,2),'B':(2,-3),'C':(2,-8),'D':(2,8)}
assert [c for c in o if v(c,0)==-3 and v(c,4)==5 and v(c,-1)==-5]==[key['198']]
g=lambda x:7*x-23
assert g(F(23,7))==0 and g(0)==-23 and g(1)-g(0)==7 and g(8)-g(1)==49 and key['199']=='A'
assert int(Q['200'][key['200']])==40+800 and 40*800==32000 and 40000+800==40800
# Q201-Q227
assert F(1000-400,20-0)==30 and 400+30*12==760 and key['209']=='D'   # joining fee 400, then 30 a month
T={1500:3300,2500:5500,4000:8800}
o={'A':1650,'B':3300,'C':F('0.45'),'D':F('2.2')}
assert [c for c in o if all(o[c]*x==y for x,y in T.items())]==[key['201']] and 1650*1500==2475000 and round(1500/3300,2)==0.45
o={'A':lambda g,f:40-F(3,8)*(g-f),'B':lambda g,f:40+F(3,8)*(g+f),'C':lambda g,f:40-F(3,8)*(g+f),'D':lambda g,f:40+F(8,3)*(g+f)}
assert [c for c in o if all(3*g+8*o[c](g,f)+3*f==320 for g,f in((8,16),(0,8),(24,1)))]==[key['202']]
H=lambda n:6+9*n
assert H(5)-H(4)==9 and H(0)==6 and key['203']=='B'
g=lambda u:2*F(u,4)+9
assert g(12)==int(Q['204'][key['204']])==15 and 12+9==21 and 2*12+9==33
o={'A':lambda y:F(101*y,5)+60,'B':lambda y:F(101*y,5)+3,'C':lambda y:F(21*y,5)+60,'D':lambda y:20*y+60}
assert [c for c in o if all(o[c](y)-20*(y+3)==F(y,5) for y in(1,5,-7))]==[key['205']]
assert F(10,9)*int(key['206'])+F(14,9)==6 and F(6-14,10)==F(-8,10)
Y=lambda x:F('0.85')*x+45
assert Y(120)==int(Q['207'][key['207']]) and 120+45==165 and F('0.85')*120==102
o={'A':(F(7,3),5),'B':(3,-5),'C':(3,5),'D':(F(7,3),-5)}
assert [c for c in o if o[c]==(F(7,3),-5)]==[key['208']]
assert int(Q['210'][key['210']])==50*5 and 50*4==200 and 50*6==300 and 50*10==500
h=lambda x:-7*x+45
assert h(-4)==int(Q['211'][key['211']]) and 45-7==38 and 45-7-4==34 and 45-4==41
o={'A':(5,27),'B':(5,4),'C':(6,31),'D':(4,7)}
assert [c for c in o if o[c][0]==4 and o[c][0]*5+o[c][1]==27]==[key['212']] and 4*6+7==31
m=lambda s:F(s.replace('$',''))
assert m(Q['213'][key['213']])==35+26*F('4.25') and m(Q['213']['C'])==26*F('4.25') and m(Q['213']['B'])-m(Q['213']['A'])==F('10.25')==m(Q['213']['A'])-m(Q['213']['D'])
assert key['214']=='8'
assert F(7,3)*(int(key['215'])-F('24.2'))+F('15.6')==F('250.8') and F('250.8')-F('15.6')==F('235.2') and F('235.2')*3==F('705.6') and F('705.6')/7==F('100.8')
assert F(24-4,2+3)==int(key['216']) and 4*2+16==24 and 4*-3+16==4
assert 110+25*4==210 and 2015+4==2019 and key['217']=='D'
o={'A':(40,55),'B':(40,3300),'C':(40,900),'D':(95,-2400)}
assert [c for c in o if all(o[c][0]*x+o[c][1]==55*60+40*(x-60) for x in(60,61,100))]==[key['218']]
assert 8*9+3==int(key['219'])
o={'A':(125,75),'B':(200,-75),'C':(125,200),'D':(200,125)}
v=lambda c,d:o[c][0]*d+o[c][1]
assert [c for c in o if all(v(c,d)==200+125*(d-1) for d in(1,2,3,9))]==[key['220']] and v('B',2)==325 and v('B',3)==525 and 200+250==450 and v('C',1)==325==v('D',1)
o={'A':lambda t:12400-580*t,'B':lambda t:12400-F('72.5')*t,'C':lambda t:12400+580*(t-2012),'D':lambda t:12400-F('72.5')*(t-2012)}
assert [c for c in o if o[c](0)==12400 and o[c](8)==11820]==[key['221']]
o={'A':(35,-160),'B':(35,580),'C':(35,160),'D':(48,0)}
assert [c for c in o if v(c,12)==580 and v(c,15)==685]==[key['222']] and v('A',12)==260 and v('B',12)==1000 and v('D',12)==576 and v('D',15)==720
assert F(Q['223'][key['223']])==-52
assert int(Q['224'][key['224']])==6*9+5
o={'A':-6,'B':F(-2,3),'C':F(-1,6),'D':6}
assert [c for c in o if o[c]==-6]==[key['225']]
assert 11*6+3==int(key['226'])
assert all(-F(b,a)<0 and F(a,a)>0 for a,b in((1,2),(3,7),(2,9))) and key['227']=='B'
print('ok',len(ex))

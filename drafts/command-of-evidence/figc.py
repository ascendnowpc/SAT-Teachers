def bars(n,title,cats,ser,ymax,step,yl,xl,W=560,lab=False,bw=62):
    x0,x1=90,W-15; Y,s=axes(x0,x1,330,30,ymax,step,yl,xl)
    g=(x1-x0)/len(cats); k=len(ser)
    for i,c in enumerate(cats):
        cx=x0+g*(i+.5)
        for j,(nm,col,v) in enumerate(ser):
            x=cx-bw*k/2+bw*j
            s+=f"<rect x={x} y={Y(v[i])} width={bw} height={330-Y(v[i])} fill='{col}' stroke='#000'/>"
            if lab: s+=f"<text x={x+bw/2} y={Y(v[i])-6} text-anchor=middle font-size=16 stroke='#fff' stroke-width=5 paint-order=stroke>{v[i]}</text>"
        s+=f"<text x={cx} y=356 text-anchor=middle font-size=17>{c}</text>"
    lw=min(W-20,50+max(len(a[0]) for a in ser)*9.2); lx=min((x0+x1)/2-lw/2,W-lw-4); h=12+26*k
    s+=f"<rect x={lx} y=412 width={lw} height={h} fill=none stroke='#000'/>"
    for j,(nm,col,v) in enumerate(ser): s+=f"<rect x={lx+12} y={421+26*j} width=16 height=16 fill='{col}' stroke='#000'/><text x={lx+38} y={435+26*j} font-size=17>{nm}</text>"
    P[n]=f"<div class=t style='width:{W}px'>{title}</div><svg width={W} height={422+h}>{s}</svg>"
D,G,K='#4d4d4d','#b3b3b3','#1a1a1a'
bars(35,'Carbon Storage by Forest Classification',['Tropical','Temperate','Boreal'],[('Aboveground biomass',G,[115,85,40]),('Belowground biomass',D,[50,150,350])],350,50,'Tons of carbon per hectare','Forest Type')
bars(54,'Water Retention Rates and Growth Rates for Three Succulent Species',['Species A','Species B','Species C'],[('Water retention rate',D,[97,82.5,92]),('Growth rate (percent increase in mass from end of first year to end of second)',G,[17.5,45,26])],100,20,'Percentage measurement','Succulent Species',W=780,bw=70)
bars(57,'Efficacy of Penicillin and Ciprofloxacin Against Two Bacterial Strains',['Penicillin','Ciprofloxacin'],[('Strain A',G,[26,22]),('Strain B',D,[6,18])],30,5,'Mean Radius of Zone of Inhibition (mm)','Antibiotic',lab=True)
bars(65,'Exoplanets by Type and Confirmation Status as of December 2025',['Gas Giants','Neptune-Like','Super-Earths'],[('Confirmed exoplanets',D,[1950,2160,1790]),('TESS candidates',G,[1190,3940,1930])],5000,1000,'','Classification')
P[65]=P[65].replace("rotate(-90)' text-anchor=middle font-size=17></text>","rotate(-90)' text-anchor=middle font-size=17 dy=-4>Number of Exoplanets</text>")
bars(72,'Expected Pricing for Oil Paint Sets',['Amateur and Beginner Set','Professional Artist Set'],[('Minimum',D,[30,100]),('Maximum',G,[80,180])],200,40,'Price in USD','Type of Set')
bars(92,'Conservation Status of Animal Groupings',['Reptiles','Mammals','Amphibians'],[('Endangered',D,[.5,.5,1.0]),('Vulnerable','#cccccc',[.7,.8,.7]),('Least Concern',K,[4.5,3.5,2.5])],5,1,'Number of species (thousand)','Animal Grouping',lab=True,bw=44)
bars(96,'Species Diversity of Deep-Sea Bivalves',['1000','3000','5000'],[('Eastern North Atlantic',D,[9,11,13]),('Western North Atlantic',G,[12,9,4])],14,2,"Species diversity, E(S<tspan baseline-shift=sub font-size=12>50</tspan>)",'Approximate Depth (meters)')
# 83 line chart
XX=[110+80*i for i in range(6)]
Y,s=axes(80,540,370,30,35,5,'Percent of worldwide GDP','Year',vert=XX)
S83=[('Italy','stroke=#1a1a1a',[4.8,3.3,3.5,2.2,1.8,1.5],'t'),('Germany','stroke=#1a1a1a stroke-dasharray=14,8',[3.2,3.0,2.8,2.0,8,3.2],'s'),('Japan','stroke=#1a1a1a stroke-dasharray=3,6',[2.3,2.2,4.2,3.2,3.0,6.5],'c'),('China','stroke=#8c8c8c',[25,27.5,21.5,31.5,10,17],'d')]
def m83(x,y,k):
    return {'t':f"<polygon points='{x},{y-9} {x-9},{y+7} {x+9},{y+7}' fill='#1a1a1a'/>",'s':f"<rect x={x-7} y={y-7} width=14 height=14 fill='#8c8c8c' stroke='#1a1a1a' stroke-width=2 />",'c':f"<circle cx={x} cy={y} r=8 fill='#fff' stroke='#1a1a1a' stroke-width=2 />",'d':f"<polygon points='{x},{y-11} {x+4},{y-4} {x+11},{y} {x+4},{y+4} {x},{y+11} {x-4},{y+4} {x-11},{y} {x-4},{y-4}' fill='#8c8c8c' stroke='#1a1a1a'/>"}[k]
for nm,st,v,k in S83: s+=f"<polyline points='{' '.join(f'{x},{Y(a)}' for x,a in zip(XX,v))}' fill=none stroke-width=3 {st} />"
for nm,st,v,k in S83: s+=''.join(m83(x,Y(a),k) for x,a in zip(XX,v))
s+=''.join(f"<text x={x} y=396 text-anchor=middle font-size=17>{1500+100*i}</text>" for i,x in enumerate(XX))
s+="<rect x=210 y=452 width=200 height=128 fill=none stroke='#000'/>"
for j,(nm,st,v,k) in enumerate(S83): y=472+29*j; s+=f"<line x1=225 x2=295 y1={y} y2={y} stroke-width=3 {st} />"+m83(260,y,k)+f"<text x=310 y={y+6} font-size=17>{nm}</text>"
P[83]=f"<div class=t style='width:560px'>Economic Activity of Four World Powers</div><svg width=560 height=590>{s}</svg>"
P[94]+="<div style='width:830px;font-size:16px;margin-top:10px;line-height:1.4'>*Note: Luminosity (L) is the total amount of light energy a star gives off each second. L and D are multiples of the luminosity and diameter of the Sun, respectively. For example, a star with a diameter of 2 has twice the diameter of the Sun.</div>"
import re as _r
def rl(n,f): P[n]=_r.sub(r"(text-anchor=end font-size=17>)(\d+)<",lambda m:m.group(1)+f(int(m.group(2)))+"<",P[n])
bars(118,'Air Temperature and Dew Point in Malabo',['0','1,000','2,000','3,000'],[('Air temperature',D,[122,88,29,14]),('Dew point',G,[88,79,29,7])],150,25,'Temperature in degrees Celsius','Meters above ground level',bw=46)
rl(118,lambda v:f"{20+v/10:.1f}")
bars(122,'Heights Reached by Two Bouncing Balls',['first','second','third','fourth'],[('Tennis ball',D,[30,17.8,10.4,6.1]),('Golf ball',G,[12.7,4,1.7,0])],30,5,'Maximum height (meters)','Bounce',bw=46)
P[122]=_r.sub(r"<rect x=\S+ y=330\.0 width=46 height=0\.0 [^>]*/>",'',P[122])
rl(122,lambda v:"0" if v==0 else f"{v/10:.1f}")
bars(136,'2023 and 2024 GDP Growth Rates for Countries in South America',['Brazil','Chile','Colombia','Ecuador'],[('2023 Actual',D,[30,4,6,24]),('2024 Projected',G,[21,20,10,2])],30,5,'Growth Rate (percentage)','Country',bw=46)
rl(136,lambda v:"0" if v==0 else f"{v/10:.1f}")
X3=[115+82*i for i in range(7)]
Y,s=axes(80,625,340,30,80,20,'Percent of late-stage valuation','',vert=X3)
for nm,st,v,k in (('Actual value','stroke=#1a1a1a',[13,14.5,25.5,34,56,74,77],'t'),('Perceived value','stroke=#1a1a1a stroke-dasharray=14,8',[45,68.5,7,13,26.5,56.5,71],'s')):
    s+=f"<polyline points='{' '.join(f'{x},{Y(a)}' for x,a in zip(X3,v))}' fill=none stroke-width=3 {st} />"+''.join(m83(x,Y(a),k) for x,a in zip(X3,v))
s+=''.join(f"<text transform='translate({x+5} 360) rotate(-45)' text-anchor=end font-size=16>{t}</text>" for x,t in zip(X3,['Launch','Initial Enthusiasm','Diminished Enthusiasm','Adjusted Expectations','Product Adoption','Product Traction','Mature Growth']))
s+="<text x=352 y=515 text-anchor=middle font-size=17>Stage of Company Growth</text><rect x=232 y=532 width=240 height=68 fill=none stroke='#000'/>"
for j,(nm,st,k) in enumerate((('Actual value','stroke=#1a1a1a','t'),('Perceived value','stroke=#1a1a1a stroke-dasharray=14,8','s'))): y=552+29*j; s+=f"<line x1=247 x2=317 y1={y} y2={y} stroke-width=3 {st} />"+m83(282,y,k)+f"<text x=332 y={y+6} font-size=17>{nm}</text>"
P[123]=f"<div class=t style='width:640px'>Relative Valuation of a Startup Company</div><svg width=640 height=608>{s}</svg>"
P[130]+="<div style='width:760px;font-size:16px;margin-top:10px;line-height:1.4'>*Note: The unit M indicates one solar mass. For instance, a star with a mass of 2 M would be twice the mass of our Sun.</div>"

# tables and charts for the Command of Evidence figures, drawn like the CB ones
import json,html
T={
5:("Railroad Infrastructure by Total Miles of Track in Three Countries",["Year","United Kingdom (miles)","United States (miles)","Germany (miles)"],[["1840","1,500","2,800","350"],["1860","10,400","30,600","6,800"],["1880","15,500","93,200","21,000"],["1900","18,600","193,300","32,000"]]),
12:("Recordings of Jazz Compositions with Improvised Solos",["Track title, album, date","Recording duration","Solo duration","Soloist"],[["“Body and Soul” (single release, 1939)","3:00","2:30","Coleman Hawkins (tenor sax)"],["“So What” (<i>Kind of Blue</i>, 1959)","9:22","1:30","Miles Davis (trumpet)"],["“Giant Steps” (<i>Giant Steps</i>, 1960)","4:43","3:15","John Coltrane (tenor sax)"]]),
13:("Popular Books on Leadership Strategies",["Title","Author","Date of publication","Copies sold"],[["<i>The Prince</i>","Niccolò Machiavelli","1532","Unknown"],["<i>How to Win Friends and Influence People</i>","Dale Carnegie","1936","30 million"],["<i>The 7 Habits of Highly Effective People</i>","Stephen Covey","1989","40 million"],["<i>The 48 Laws of Power</i>","Robert Greene","1998","2.7 million"]]),
16:("Number of Pill Bugs in Control and High Acidity Chambers over Time",["Minutes elapsed","Control","High acidity"],[["0","20","20"],["30","22","18"],["60","25","15"],["90","26","14"],["120","30","10"],["150","35","5"]]),
18:("Social Media Usage by US Adults, 2023–2025",["Platform","Percent of US adults","Daily active usage (percent of users)"],[["YouTube","83–84","54"],["Facebook","68–71","70"],["Instagram","47–50","59"],["TikTok","33–37","62"],["WhatsApp","29–32","52"],["X (formerly Twitter)","21–22","46"]]),
26:("Oxygen Supply Requirements, Existing and Planned Space Missions",["Vehicle/station","Crew size","Total mission O<sub>2</sub> (kilograms)","Primary supply method"],[["International Space Station","7","~2,146 (365-day mission)","OGA (electrolysis)"],["SpaceX Dragon","4","33.6 (10-day mission)","High-pressure tanks"],["Orion Artemis III","4","100.8 (30-day mission)","Liquid oxygen (LOX)"],["Lunar Gateway","4","~1,226 (365-day mission)","Regenerative ECLSS"]]),
29:("Approximate Maximum Running Speed Estimates for Carnivorous Dinosaurs (miles per hour)",["Dinosaur species","Low estimate","High estimate"],[["<i>Compsognathus</i>","36","41"],["<i>Velociraptor</i>","22","27"],["<i>Troodon</i>","29","40"],["<i>Allosaurus</i>","18","22"]]),
30:("Impaired Sense of Smell, Human Participants",["Age group","Women (%)","Men (%)"],[["53–59","4","9"],["60–69","12","24"],["70–79","21","41"],["80–97","59","69"]]),
}
css="body{margin:0;background:#fff}#f{display:inline-block;padding:6px;font:17px 'Open Sans','Liberation Sans',Arial,sans-serif;color:#000}.t{text-align:center;margin:0 auto 8px;line-height:1.35}table{border-collapse:collapse}td,th{border:1.5px solid #000;padding:9px 14px;text-align:center;font-weight:400;max-width:210px}th,td:first-child{font-weight:700}svg text{font-family:'Open Sans','Liberation Sans',Arial,sans-serif}"
from figt import T2; T.update(T2)
P={}
for n,(t,h,r) in T.items():
    w=max(420,170*len(h))
    P[n]=f"<div class=t style='max-width:{w-40}px'>{t}</div><table style='width:{w}px'><tr>"+''.join(f'<th>{x}</th>' for x in h)+'</tr>'+''.join('<tr>'+''.join(f'<td>{x}</td>' for x in y)+'</tr>' for y in r)+'</table>'
def axes(x0,x1,y0,y1,ymax,step,yl,xl,vert=()):
    Y=lambda v:y0-(y0-y1)*v/ymax
    s=''.join(f"<line x1={x0-8} x2={x1} y1={Y(v)} y2={Y(v)} stroke='#000' stroke-width=1.2 /><text x={x0-14} y={Y(v)+6} text-anchor=end font-size=17>{v}</text>" for v in range(0,ymax+1,step))
    s+=''.join(f"<line x1={x} x2={x} y1={y1} y2={y0} stroke='#000' stroke-width=1.2 />" for x in vert)
    s+=f"<line x1={x0} x2={x0} y1={y1} y2={y0} stroke='#000' stroke-width=1.5 /><text transform='translate(20 {(y0+y1)/2}) rotate(-90)' text-anchor=middle font-size=17>{yl}</text><text x={(x0+x1)/2} y={y0+62} text-anchor=middle font-size=17>{xl}</text>"
    return Y,s
# Q22
Y,s=axes(80,520,330,30,500,100,'Organisms per square meter','Region')
for cx,lab,c,p in((190,'abyssal plain',20,55),(410,'upper slope',155,470)):
    s+=f"<rect x={cx-70} y={Y(c)} width=70 height={330-Y(c)} fill='#4d4d4d' stroke='#000'/><rect x={cx} y={Y(p)} width=70 height={330-Y(p)} fill='#b3b3b3' stroke='#000'/><text x={cx} y=356 text-anchor=middle font-size=17>{lab}</text>"
s+="<rect x=150 y=412 width=300 height=40 fill=none stroke='#000'/><rect x=166 y=424 width=16 height=16 fill='#4d4d4d' stroke='#000'/><text x=192 y=438 font-size=17>crustaceans</text><rect x=316 y=424 width=16 height=16 fill='#b3b3b3' stroke='#000'/><text x=342 y=438 font-size=17>polychaetes</text>"
P[22]=f"<div class=t style='width:530px'>Density of Polychaetes and Crustaceans<br>in the Gulf of Mexico</div><svg width=530 height=460>{s}</svg>"
# Q15
X=lambda k:80+55*k
Y,s=axes(80,545,350,30,50,10,'Percent increase from baseline','Years elapsed since baseline',[X(k) for k in range(1,9)])
s+=''.join(f"<text x={X(k)} y=374 text-anchor=middle font-size=17>{k}</text>" for k in range(1,9))
def mk(x,y,m):
    return {0:f"<path d='M{x} {y-9}L{x+9} {y+7}L{x-9} {y+7}Z' fill='#000'/>",1:f"<rect x={x-7.5} y={y-7.5} width=15 height=15 fill='#999' stroke='#000' stroke-width=2 />",2:f"<circle cx={x} cy={y} r=8.5 fill='#fff' stroke='#000' stroke-width=2 />"}[m]
D=[('lowest risk, low compounding',[2.5,5,7.5,12,17,19.5,21.5,23],''),('low risk, moderate compounding',[7,11,16,9,14,16,27,34],"stroke-dasharray='11 7'"),('moderate risk, high compounding',[11,16,23,6,9,23,32,49],"stroke-dasharray='2 6'")]
for m,(n,v,d) in enumerate(D): s+=f"<polyline points='{' '.join(f'{X(i+1)},{Y(a)}' for i,a in enumerate(v))}' fill=none stroke='#000' stroke-width=3 {d}/>"
for m,(n,v,d) in enumerate(D): s+=''.join(mk(X(i+1),Y(a),m) for i,a in enumerate(v))
s+="<rect x=110 y=436 width=400 height=112 fill=none stroke='#000'/>"
for m,(n,v,d) in enumerate(D):
    y=460+32*m; s+=f"<line x1=130 x2=196 y1={y} y2={y} stroke='#000' stroke-width=3 {d}/>"+mk(163,y,m)+f"<text x=212 y={y+6} font-size=17>{n}</text>"
P[15]=f"<div class=t style='width:560px'>Relative Performance of Three Financial Assets</div><svg width=560 height=556>{s}</svg>"
exec(open('figc.py').read())
json.dump({k:f"<!doctype html><meta charset=utf-8><style>{css}</style><div id=f>{v}</div>" for k,v in P.items()},open('figs.json','w'))

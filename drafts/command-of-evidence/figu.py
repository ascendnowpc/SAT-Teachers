# figures for Q139-Q197; reuses figs.py/figc.py helpers and renders only the new numbers
from figs import *
import re as _r
T3={
140:("Nineteenth-Century Exhibitions of Chinese Art in England, France, and Austria",["Year","Exhibition / Event","Location","Estimated No. of Works","Types of works emphasized"],[["1842","Nathan Dunn’s “Chinese Collection”","London","1,200+","statues, paintings, household objects"],["1851","The Great Exhibition","London","500–700","industrial and decorative arts (silk, ivory)"],["1867","Exposition Universelle","Paris","2,500+","porcelain, metalwork"],["1873","World’s Fair (Weltausstellung)","Vienna","6,000+","ceramics, textiles"],["1878","Exposition Universelle","Paris","3,000+","imperial bronze statues, cloisonné enamel"]]),
143:("Sunlight and Pressure Conditions in Deep Sea Regions",["Zone","Depth Range","Light Level","Pressure (atm)"],[["Epipelagic (Sunlight)","0–200 m","99% of sunlight","1–20"],["Mesopelagic (Twilight)","200–1,000 m","&lt; 1% sunlight","21–100"],["Bathypelagic (Midnight)","1,000–4,000 m","0%","101–400"],["Abyssopelagic (Abyss)","4,000–6,000 m","0%","401–600"],["Hadalpelagic (Trenches)","&gt; 6,000 m","0%","Up to 1,100"]]),
145:("Speeds of Individual Space Probes Launched from Earth",["Mission","Destination","Maximum Speed (km/h)"],[["Parker Solar Probe","Sun (Corona)","692,000"],["Juno","Jupiter","265,000"],["Helios 2","Sun (Inner orbit)","252,800"],["Cassini-Huygens","Saturn","70,200"],["Mariner 10","Mercury and Venus","190,800"]]),
148:("Estimated Project Statistics for a Goat Landscaping Service",["Classification","Days required per acre","Price (USD) per acre","Number of goats"],[["Small Residential","10–14 Days","$800–$1,200","20–25 Goats"],["Standard Brush Clearing","5–7 Days","$1,400–$2,000","40–50 Goats"],["Rapid Clearing","1–3 Days","$3,000+","100+ Goats"]]),
152:("Video Game Arcades in Japan",["Year","Number of Arcades","National Population (millions)"],[["1986","26,000","121.5"],["2009","12,000","128.1"],["2019","4,000","126.9"]]),
154:("Reynolds Number Ranges for Three Flow Regimes",["Flow Regime","Reynolds Number Range (Re)","Visual Characteristic (Dye Test)"],[["Laminar","Less than 2,300","A single, steady, straight line of dye."],["Transitional","Greater than 2,300 and less than 4,000","The dye line wavers and shows “flashes” of turbulence."],["Turbulent","Greater than 4,000","The dye breaks up completely and mixes with the fluid."]]),
157:("Dominant and Recessive Traits for Domestic Cats",["Trait","Dominant Expression","Recessive Expression"],[["Coat Length","Short hair","Long hair"],["Color Density","Dense (Full color)","Dilute (Blue/Cream)"],["Tail Length","Manx (Short/No tail)","Normal full tail"],["Hair Type","Normal straight coat","Rex (Curly/Wavy coat)"]]),
160:("Traits of Italian and English Sonnets",["Sonnet Type","Total Lines","Rhymed Groupings"],[["Italian Sonnet","14","5"],["English Sonnet","14","7"]]),
163:("Properties of Common Insulators",["Material","Electrical Resistivity<br>(ohm&nbsp;·&nbsp;m)","Thermal Conductivity<br>(W/(m&nbsp;·&nbsp;K))","Common Application"],[["teflon (PTFE)","10<sup>24</sup>","0.25","high-frequency wiring, non-stick coatings"],["hard rubber","10<sup>13</sup>","0.13 to 0.16","tool handles, battery casings"],["polyethylene","10<sup>15</sup>","0.33 to 0.51","plastic sheathing for consumer electronics"],["aerogel (silica)","10<sup>10</sup>","0.013 to 0.030","thermal insulation, spacecraft insulation"]]),
167:("High E Note Strings by Material, Thickness, and Pitch",["Instrument","String composition","String thickness (inches)","Pitch (Hz)"],[["Guitar (electric)","steel","0.009","329.65"],["Guitar (acoustic)","nylon","0.028","329.63"],["Banjo","nylon","0.025","329.64"]]),
171:("Radio Stations with Indigenous-Language Native American Programming, 2025–2026",["Station","Frequency","Location","Primary Language(s)","Notes"],[["KTNN","660 AM","Window Rock, AZ","Diné Bizaad (Navajo)","“The Voice of the Navajo Nation”; massive 50 kW signal reaching much of the West"],["KILI","90.1 FM","Porcupine, SD","Lakota","“The Voice of the Lakota Nation” serving Pine Ridge and Rosebud reservations"],["KUYI","88.1 FM","Keams Canyon, AZ","Hopi","Features “Hopi Word of the Day” and bilingual community updates"],["KBRW","680 AM","Utqiagvik, AK","Iñupiaq","Serves the North Slope of Alaska with Iñupiaq-language news and stories"]]),
175:("Area and Visitor Capacity of Roman Public Works Structures",["Name","Year Completed (CE)","Area (square meters)","Capacity (individual visitors)"],[["Colosseum","80","24,000","50,000–80,000"],["Forum of Trajan","112","55,500","6,000–9,000"],["Baths of Caracalla","216","110,000","1,500"]]),
178:("Sea Urchin Populations by Ocean Region",["Species","Primary Region","2025 Population Trend"],[["Purple Urchin (<i>S. purpuratus</i>)","Pacific Coast (North America)","Hyper-Abundant"],["Red Sea Urchin (<i>S. franciscanus</i>)","Pacific Coast (North America)","Declining"],["Green Sea Urchin (<i>S. droebachiensis</i>)","North Atlantic, Arctic","Stable to Increasing"],["Pincushion Urchin (<i>T. ventricosus</i>)","Tropical Western Atlantic","Declining"]]),
180:("Properties of Common Metals",["Metal","Density (g/cm<sup>3</sup>)","Melting point (degrees Celsius)"],[["Gallium","5.9","29.8"],["Indium","7.3","156.6"],["Tin","7.3","231.9"],["Lead","11.3","327.5"]]),
182:("Population Densities for Major Cities in 2025",["City","Country","Population (millions of people)","Density (people per km<sup>2</sup>)","Projected Annual Growth Rate (percentage)"],[["Jakarta","Indonesia","41.9","10,500","2.1"],["Dhaka","Bangladesh","36.6","30,500","3.4"],["Tokyo","Japan","33.4","6,100","−0.2"],["New Delhi","India","30.2","12,100","2.8"],["Shanghai","China","29.6","4,100","1.2"]]),
189:("Social Groups in the Manorial System, Circa Eighth to Fourteenth Century",["Social Class","Percentage of Population","Legal Status/Role"],[["Aristocracy","&lt; 1%","Owners of the manor generally; judicial authority."],["Free Tenants","10–15%","Paid rent in cash; fewer labor obligations."],["Serfs","60–70%","Bound to the land; provided 2–3 days of labor per week."]]),
194:("Dates and Dimensions of Paintings by Julie Mehretu",["Title","Date","Width (feet)","Height (feet)"],[["<i>Empirical Construction, Istanbul</i>","2003","15","10"],["<i>Stadia II</i>","2004","12","9"],["<i>Zero Canyon</i>","2006","7","10"],["<i>Everywhen</i>","2021–2023","10","10"]]),
197:("2024 Estimates of Language Use, Spoken Language and Web Content Production",["Language","Speakers (Billions)","Percent of Global Internet Users","Percent of All Web Content","Content Productivity Index"],[["English","1.46","25.5","55.5","High"],["Mandarin (Chinese)","1.14","23.0","4.6","Low"],["Spanish","0.66","7.9","4.0","Medium"],["Arabic","0.50","5.6","0.7","Low"]]),
}
N={}
for n,(t,h,r) in T3.items():
    assert all(len(x)==len(h) for x in r),n
    w=max(420,170*len(h))
    N[n]=f"<div class=t style='max-width:{w-40}px'>{t}</div><table style='width:{w}px'><tr>"+''.join(f'<th>{x}</th>' for x in h)+'</tr>'+''.join('<tr>'+''.join(f'<td>{x}</td>' for x in y)+'</tr>' for y in r)+'</table>'
# 173 line chart
XT=[15,17.5,20,22.5,25,27.5,30,32.5]; XX=[105+66*i for i in range(8)]
Y,s=axes(80,585,370,30,10,2,'','',vert=XX)
s=_r.sub(r"(text-anchor=end font-size=17>)(\d+)<",lambda m:m.group(1)+("0" if m.group(2)=="0" else f"{int(m.group(2))/10:.1f}")+"<",s)
L=[('Psychrophile','stroke=#1a1a1a',[.80,.28,.20,.10,.08,.07,.07,.05],'t'),('Mesophile','stroke=#1a1a1a stroke-dasharray=14,8',[.20,.36,.66,1,1,.67,.34,.20],'s'),('Thermophile','stroke=#1a1a1a stroke-dasharray=3,6',[.06,.06,.10,.18,.22,.26,.42,.53],'c')]
for nm,st,v,k in L: s+=f"<polyline points='{' '.join(f'{x},{Y(a*10)}' for x,a in zip(XX,v))}' fill=none stroke-width=3 {st} />"
for nm,st,v,k in L: s+=''.join(m83(x,Y(a*10),k) for x,a in zip(XX,v))
s+=''.join(f"<text x={x} y=398 text-anchor=middle font-size=17>{t}</text>" for x,t in zip(XX,XT))
s+="<text transform='translate(18 200) rotate(-90)' text-anchor=middle font-size=17>Relative growth rate</text><text transform='translate(38 200) rotate(-90)' text-anchor=middle font-size=14>(0 = no growth; 1 = highest growth)</text>".replace('translate(38','translate(36')
s+="<text x=335 y=430 text-anchor=middle font-size=17>Temperature (degrees Celsius)</text><rect x=225 y=450 width=220 height=100 fill=none stroke='#000'/>"
for j,(nm,st,v,k) in enumerate(L): y=471+29*j; s+=f"<line x1=240 x2=310 y1={y} y2={y} stroke-width=3 {st} />"+m83(275,y,k)+f"<text x=325 y={y+6} font-size=17>{nm}</text>"
N[173]=f"<div class=t style='width:600px'>Growth Rates for Microorganism Types</div><svg width=600 height=558>{s}</svg>"
# 190 bar chart
bars(190,'Pest and Pollinator Insects for Marigolds<br>and for Three Groups of Basil and Parsley Plants',['marigolds','10 basil,','15 basil,','20 basil,'],[('Pest insects observed',D,[57,126,61,29]),('Pollinator insects observed',G,[292,218,274,116])],300,50,'Insect visitors in 10 days','',W=640,bw=52)
g=(625-90)/4
P[190]=P[190].replace('</svg>',''.join(f"<text x={90+g*(i+1.5)} y=377 text-anchor=middle font-size=17>{t}</text>" for i,t in enumerate(['20 parsley','15 parsley','10 parsley']))+'</svg>')
N[190]=P[190]
json.dump({k:f"<!doctype html><meta charset=utf-8><style>{css}</style><div id=f>{v}</div>" for k,v in sorted(N.items())},open('figs.json','w'))
print(len(N),sorted(N))

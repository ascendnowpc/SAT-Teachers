# figure for Q52
from figs import css
import json
t="Expected Erosion Rates by Global Temperature Zone"
h=["Climate Type","Temperature Range<br>(degrees Celsius)","Dominant Process","Physical Erosion Rate<br>(t/km²/yr)","Significance for Landscapes"]
r=[["Tropical (Hot/Wet)","20°C to 30°C","Chemical Weathering","200 to 1,000+","High heat and humidity cause rocks to rot into deep soil, which is easily washed away."],
["Arid (Hot/Dry)","15°C to 45°C","Thermal Expansion","10 to 50","Intense day/night temperature fluctuations shatter rock, but lack of water limits transport."],
["Temperate","0°C to 20°C","Frost &amp; Chemical","50 to 200","Seasonal cycles of freezing and thawing create steady, moderate landscape wear."],
["Alpine and Polar","–30°C to 5°C","Glacial Abrasion","500 to 5,000+","Glacial movement creates high rates of erosion."],
["Arctic (Permafrost)","–15°C to 5°C","Thermokarst Slump","100 to 800","Soil held together by ice collapses immediately when temperatures cross the 0°C threshold."]]
w=880
v=f"<div class=t style='max-width:{w-40}px'>{t}</div><table style='width:{w}px'><tr>"+''.join(f'<th>{x}</th>' for x in h)+'</tr>'+''.join('<tr>'+''.join(f'<td>{x}</td>' for x in y)+'</tr>' for y in r)+'</table>'
json.dump({52:f"<!doctype html><meta charset=utf-8><style>{css} td:last-child{{max-width:300px;width:290px}}</style><div id=f>{v}</div>"},open('figs.json','w'))

# Applies the corrections to bou_raw.txt, adds bou_expl.txt, writes bou.txt (the draft) and bou_corr.txt (the list of changes).
# F: (question, OnePrep's text, our text, what to tell the user). Every old text must be found, or the script stops.
import re,sys,os
os.chdir(os.path.dirname(os.path.abspath(__file__)))
F=[
(2,"reservoir in British Columbia","reservoir in Montana and British Columbia","the lake is in both"),
(3,"this underwater plant","this underwater alga","kelp is an alga, not a plant"),
(4,"a black substance then known as bile","a substance then known as black bile","the name of the humour is black bile"),
(5,"Polynesian and Micronesian navigators","Navigators of the Marshall Islands","stick charts come from the Marshall Islands only"),
(5,"small pieces of coral signify","small shells signify","shells mark the islands"),
(7,"but might indeed occur in the case of 2024 YR4, an asteroid that could be Moon-bound in the year 2032","but was for a time considered possible in the case of 2024 YR4, an asteroid that scientists once thought might hit the Moon in the year 2032","NASA ruled this out in March 2026"),
(9,"Scottish Diaspora","Scottish diaspora","capital letter"),
(12,"fifth century Athens","fifth-century Athens","hyphen"),
(16,"Speak Memory","“Speak, Memory”","the title has a comma; quotation marks keep it apart from the punctuation being tested (all four choices)"),
(16,"“Speak, Memory”,","“Speak, Memory,”","the comma goes inside the quotation marks in choice A"),
(17,"Halilaj Petrit’s","Petrit Halilaj’s","the surname is Halilaj"),
(17,"One 2010 installation is a scale model of a house built by Petrit’s parents, scaled 20 times larger than the actual home.","One 2010 installation recreates a house built by Halilaj’s parents, which was 20 percent larger than the family’s original home.","20 percent, not 20 times"),
(19,"James McWhorter","John McWhorter","the name"),
(19,"flippantly-titled","flippantly titled","hyphen"),
(19,"“Txting Is","“Txtng Is","spelling of the talk's title"),
(20,"AfroFuturism","Afrofuturism","capital letter"),
(32,"was most likely domesticated by humans","may have been domesticated by humans","the researchers call it a possibility"),
(34,"flies upside-down","flies upside down","hyphen"),
(36,"Ibn’s writing","Ibn al-Haytham’s writing","\"Ibn\" alone is not the name"),
(38,"Boston Greater Debate Series","Greater Boston Debate Series","the name of the series"),
(38,"Eliminating free public transit itself","The possibility of free public transit itself","the sentence said the opposite of what it meant"),
(50,"P: Rise of the Novel","P: The Rise of the Novel","the book's title"),
(54,"land-based insects","land-based arthropods","millipedes are not insects"),
(55,"sends to shareholders","sent to shareholders","Greg Abel now writes the letter"),
(66,"their Egyptian origins","their African origins","the species is native to much of Africa"),
(68,"is currently bouncing radio waves","plans to bounce radio waves","the spacecraft reaches Jupiter in 2030"),
(70,"simply disregarded","simply discarded","wrong word"),
(72,"shrimp and sea urchins","shrimp and tube worms","sea urchins are only seen there now and then"),
(76,"one precisely-carved diamond","one precisely made diamond","the capsule is not carved"),
(76,"directed a laser beam at a diamond the size of a kernel","directed laser beams at a diamond capsule smaller than a kernel","192 beams, and the capsule is about 2 mm wide"),
(76,"atomic fusion","nuclear fusion","the usual term"),
(77,"|Spoonbills|","|Saddle-billed storks|","label"),
(77,"Male and female spoonbills, though","Male and female saddle-billed storks, though","male and female spoonbills have the same coloring, so the bird was changed"),
(77,"is notable for the dark markings near its eyes and the vivid pink feathers near its wings, while the female lacks the dark markings and has more mute pink features","is notable for its dark brown eyes and the small yellow wattles below its bill, while the female lacks the wattles and has bright yellow eyes","the real differences between male and female storks"),
(83,"traditional institutions and celebrated independent","traditional institutions and celebrating independent","grammar"),
(84,"was short lived","was short-lived","hyphen"),
(88,"and then again in a 1936–1938 Synthetic Cubist phase, though","and then again in works of 1936–1938 such as Guernica, though","Synthetic Cubism was about 1912–1914"),
(88,"in each stylistic period","in each period","follows from the change above"),
(91,"Nebula Hen3-1357","Nebula Hen 3-1357","NASA's spelling"),
(92,"Early 20th century British","Early 20th-century British","hyphen"),
(96,"French actress Jeanne Louise Calment (1875-1997)","Frenchwoman Jeanne Louise Calment (1875–1997)","she was not an actress; and a dash between the years"),
(96,"at her parents’ store","at her family’s store","sources disagree on whose shop it was"),
(96,"that Calment completed late in her lifetime","that Calment appeared in late in her lifetime","she only appeared in the film"),
(97,"free floating","free-floating","hyphen"),
(97,"ice nucleating","ice-nucleating","hyphen"),
(99,"First, molten steel is hardened","First, red-hot steel is hardened","steel is quenched while solid, not molten"),
(99,"strength and ductility","toughness and ductility","tempering lowers strength a little and raises toughness"),
(99,"D: \"quenching, second","D: \"quenching,\" second","missing quotation mark in choice D"),
(102,"(e.g. the number","(i.e., the number","the phrase explains meter, it is not an example"),
(102,"cultures against the musical meters","cultures to the musical meters","prefer one thing to another"),
(103,"flat screen televisions","flat-screen televisions","hyphen"),
(103,"light rod arrays in virtual reality devices","quantum rod arrays for virtual reality devices","the MIT study used quantum rods, and it is still at the lab stage"),
(106,"clouds of cosmic clouds and dust","clouds of cosmic gas and dust","\"clouds\" was repeated by mistake"),
(106,"late stage stars","late-stage stars","hyphen"),
(107,"Ukrainian author","Ukrainian-born author","born in Kyiv, wrote in French"),
(109,"Venice Biennale in Architecture","Venice Biennale of Architecture","the name"),
(118,"Indian ocean shorelines","Indian Ocean shorelines","capital letter"),
(119,"Emile Durkheim","Émile Durkheim","accent"),
(120,"In 2019, the Los Angeles","In 2018, the Los Angeles","the show opened in December 2018"),
(122,"“spiritual and mental energy together”","“physical and mental energy together”","her exact words"),
(123,"The Franco-Prussian War of 1871 ended","The Franco-Prussian War of 1870–1871 ended","the war began in 1870"),
(123,"while Prussia (the forerunner of modern Germany) was a more recently-formed entity best understood as a loose confederation of provinces","while Prussia led the North German Confederation (a forerunner of modern Germany), a union of states formed only in 1867","Prussia was an old kingdom; the confederation was the new part"),
(124,"only to disappear within the past 10,000 years","only to disappear around 10,000 years ago","the date they died out in the Americas"),
(130,"20th century New Yorkers","20th-century New Yorkers","hyphen"),
(132,"organically-inspired","organically inspired","no hyphen after -ly (all four choices)"),
(132,"rudimentary smell-like capabilities","rudimentary taste-like capabilities","the robot tastes, it does not smell"),
(134,"concluded the race 64 hours before the cyclist who placed last","posted a total time more than 64 hours shorter than that of the cyclist who placed last","the race was in stages, so the gap is in total time"),
(136,"Toronto now promotes measures","Toronto promotes measures","\"now\" was there twice"),
(138,"Nineteenth century novelist","Nineteenth-century novelist","hyphen"),
(138,"he coined words that","he popularized words that","both words are older than Scott"),
(141,"Flemish Renaissance painter","Flemish Baroque painter","Rubens was a Baroque painter"),
(148,"some insect predators","some insect pests","insects that feed on a plant are pests, not predators"),
(149,"a biochemist","a geochemist","Whiteside is a geochemist"),
(151,"idealistic shepherds","idealized shepherds","wrong word"),
(154,"a clade of marine algae","a clade of mostly marine algae","many live in fresh water"),
(160,"as the invention of Caroline","as an invention made for Caroline","William Halsted ordered the gloves for her"),
(164,"closely-related","closely related","no hyphen after -ly"),
(168,"it has become evident that the emission","some scientists have proposed that the emission","the hydrogen explanation is a proposal, still debated"),
(169,"New research into","Research into","the study is from 1996"),
(169,"the molten matter at Earth’s interior","the solid inner core at Earth’s center","the study is about the solid inner core"),
(174,"these three biochemists","these three chemical engineers","their field is chemical engineering"),
(175,"Microscopic analysis","DNA analysis","the tooth's DNA was studied"),
(176,"critically-endangered","endangered","its official status is Endangered"),
(180,"python reproductive hormones","python pheromones","the lures use pheromones"),
(182,"Officeworkers","Office workers","spelling"),
(183,"that is home to two white dwarf stars—mature stars which can shine","that has hosted two exploding white dwarf stars—mature stars which, in exploding, can shine","only the explosions are that bright"),
(185,"when munching on leaves","when feeding on sap","froghoppers suck sap"),
(187,"goddess Ishtar (also known as Inanna)","goddess Inanna (also known as Ishtar)","Inanna is the Sumerian name"),
(187,"classicists Diane Wolkstein and Samuel","folklorist Diane Wolkstein and Assyriologist Samuel","neither was a classicist"),
(187,"clothing of Sumeria","clothing of Sumer","the place is called Sumer"),
]
raw=open('bou_raw.txt',encoding='utf8').read()
blocks=[b for b in re.split(r'(?m)^(?=#\d)',raw) if re.match(r'#\d',b)]
Q={int(re.match(r'#(\d+)',b).group(1)):b for b in blocks}
corr=[]
for n,a,b,why in F:
    assert a in Q[n],(n,a)
    Q[n]=Q[n].replace(a,b); corr.append(f"Q{n} {why}")
E={}
for b in re.split(r'(?m)^(?=#\d)',open('bou_expl.txt',encoding='utf8').read()):
    m=re.match(r'#(\d+)\n',b)
    if m: E[int(m.group(1))]=b.split('\n',1)[1].strip()
out=[];bad=[]
for n in sorted(Q):
    if n not in E: continue   # text saved, explanation not written yet
    L=Q[n].strip().split('\n'); h=L[0].split('|'); key=h[7]
    p=[l[3:] for l in L if l.startswith('P: ')][0]
    ch={l[0]:l[3:] for l in L if re.match(r'[ABCD]: ',l)}
    stem='Which choice completes the text so that it conforms to the conventions of Standard English?'
    if len(h)!=8 or h[2] not in('easy','medium','hard') or key not in ch or len(ch)!=4 or len(set(ch.values()))!=4 or len(re.findall(r'_{3,}',p))!=1: bad.append((n,'shape'))
    if not re.search(r'(?:[.”"?]|_{3,})$',p): bad.append((n,'full stop'))
    e=E.get(n,'')
    if not e.startswith('Y: ') or sorted(re.findall(r'(?m)^-([ABCD]): ',e))!=sorted(set('ABCD')-{key}): bad.append((n,'explanation'))
    out.append('\n'.join([L[0],'P: '+p,'S: '+stem]+[f'{c}: {ch[c]}' for c in 'ABCD']+[e]))
final='\n\n'.join(out)+'\n'
for a,b in ('“"','”"',"‘'","’'"): final=final.replace(a,b)   # the live pool uses straight quotes
open('bou.txt','w',encoding='utf8').write(final)
open('bou_corr.txt','w',encoding='utf8').write('\n'.join(corr)+'\n')
d=[Q[n].split('|')[2] for n in Q]
print(len(Q),'questions',{x:d.count(x) for x in('easy','medium','hard')},'| corrections',len(corr),'in',len({f[0] for f in F}),'questions | problems:',bad or 'none')

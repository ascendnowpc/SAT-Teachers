# Applies the corrections to rs_raw.txt, adds rs_expl.txt, writes rs.txt (the draft) and rs_corr.txt (the list of changes).
# F: (question, OnePrep's text, our text, what to tell the user). Every old text must be found, or the script stops.
import re,sys,os
os.chdir(os.path.dirname(os.path.abspath(__file__)))
F=[
(1,"These organisms possess shells made of aragonite, a substance that dissolves more readily than the calcite that land-dwelling snails use to create their shells.","These organisms form shells made of aragonite, a substance that dissolves more readily than the calcite that many other ocean organisms use to create their shells.","calcite shells belong to many other ocean organisms, not land snails"),
(1,"Unlike land-bound snails, which have shells made of calcite, the snails known as sea angels and sea butterflies have relatively fragile aragonite shells","Unlike many other ocean organisms, which have shells made of calcite, the snails known as sea angels and sea butterflies form relatively fragile aragonite shells","same change in choice A"),
(2,"the granddaughter-in-law of Klemens","the granddaughter of Klemens","Pauline was Klemens's granddaughter, not granddaughter-in-law"),
(2,"her grandfather-in-law","her grandfather","same change in choice B"),
(3,"212 Fahrenheit is","212 degrees Fahrenheit, is","missing \"degrees\" and comma"),
(3,"while Linseed oil's","while linseed oil's","capital letter in choice A"),
(5,"Francois Rabelais","François Rabelais","spelling"),
(7,"The \"helper voles\" often assisted the other voles, both when these other voles were soaked in water and when these other voles did not face any apparent problems.","The \"helper voles\" quickly learned to assist the other voles when these other voles were soaked in water but not when these other voles did not face any apparent problems.","the study found the voles did not learn to help a dry vole"),
(9,"The rocket carrying the space probe is expected to reach the Psyche asteroid in July of 2029.","Launched by a rocket, the space probe is expected to reach the Psyche asteroid in July of 2029.","the probe travels to the asteroid, not the rocket"),
(11,"Largest Collection of Bottlecaps","Largest Collection of Bottle Caps","spelling"),
(11,"over 101,700 bottle caps\n","over 101,700 bottle caps.\n","missing full stop"),
(15,"D: Platonic solids","D: Platonic Solids","capital letter in choice D"),
(17,"astronomers led by Andrew Gould of Ohio State University","astronomers including Andrew Gould of Ohio State University","Radek Poleski led the team, not Gould"),
(17,"have searched “ice giants,”","have searched for “ice giants,”","missing \"for\" in choice B"),
(18,"the melting of Arctic and Antarctic ice sheets would impact","the melting of the Antarctic ice sheet would impact","the study covers Antarctica only"),
(18,"could experience sea level increases of five feet under","could experience sea level increases of up to five feet by 2200 under","the five-foot figure is a maximum, for the year 2200"),
(18,"determined that Arctic and Antarctic ice sheets are melting","determined that the Antarctic ice sheet is melting","same change in choice A"),
(18,"focuses on Arctic and Antarctic ice sheet melt","focuses on Antarctic ice sheet melt","same change in choice B"),
(19,"Researcher Linda Ye notes that the “big empty spaces” of the crystalline structure could be filled with another “type of atom” to change the structure’s behavior.","Researcher Linda Ye notes that the “big empty spaces” of the kagome pattern had to be filled with a second “type of atom” to keep the crystalline structure stable.","Ye said the second atom keeps the structure stable, not that it changes behavior"),
(20,"best for a five year-old child","best for a five-year-old child","hyphen in choice C"),
(20,"than a five year-old child","than a five-year-old child","hyphen in choice D"),
(22,"tropical, subtropical, and forest climates","tropical, subtropical, and temperate climates","the study says temperate, not forest"),
(22,"as they grow older\nC","as they grow older.\nC","missing full stop in choice B"),
(23,"the mid 1910s","the mid-1910s","hyphen"),
(25,"because it has been continuously erupting for the past several years","because it has erupted repeatedly over the past several years","USGS: Kīlauea now erupts in episodes with pauses, not continuously"),
(25,"an active volcano that has been continuously erupting in the recent past","an active volcano that has erupted repeatedly in the recent past","same change in choice A"),
(25,"because it has erupted continuously for the past several years","because it has erupted repeatedly over the past several years","same change in choice D"),
(26,"are forming in one of the intermediary layers of the disk surrounding EC 53","are forming in the hot inner part of the disk surrounding EC 53","NASA: the crystals form in the hottest, inner part of the disk"),
(26,"These silicates can be ejected outward from the protostar system and become lodged in comets that then travel to colder regions of the universe.","These silicates can be ejected outward to the cold outer edges of the disk and may become lodged in comets there.","the crystals move to the disk's edge, not out of the system"),
(26,"are ejected from the disk surrounding protostar EC 53","are ejected outward through the disk surrounding protostar EC 53","same change in choice C"),
(29,"Europe that has recently placed","Europe that have recently placed","grammar in choice C"),
(31,"rating of 72.735","rating of 72.375","digits were swapped"),
(32,"between 250 and 280 degrees","between 250 and 260 degrees","PET melts at about 250 to 260 degrees Celsius"),
(32,"melting point of 280 degrees","melting point of 260 degrees","same change in choice D"),
(33,"In 2023, the MAC closed its main building for renovations, which were estimated to be completed by 2026.","In 2021, the MAC closed its main building for renovations, which were originally estimated to be completed by 2024.","the museum closed in 2021, and 2024 was the first estimate"),
(33,"main building in 2023, the Montreal","main building in 2021, the Montreal","same change in choice C"),
(36,"why tea drinking events","why tea-drinking events","hyphen in the question"),
(37,"These stars rapidly shed mass by burning hydrogen and helium.","These stars rapidly shed mass through powerful stellar winds.","the mass is lost through stellar winds"),
(37,"times the mass of the Sun\nC","times the mass of the Sun.\nC","missing full stop in choice B"),
(37,"sheds mass by burning hydrogen and helium","sheds mass through powerful stellar winds","same change in choice C"),
(39,"Anouksha","Anoushka","the name is spelled \"Anoushka\""),
(39,"has received nine Grammy Award nominations for her musical recording.","has received more than a dozen Grammy Award nominations for her musical recordings.","13 nominations by November 2025, not nine"),
(39,"honored with nine Grammy","honored with more than a dozen Grammy","same change in choice B, the answer"),
(41,"World Happiness Report\nN","World Happiness Report.\nN","missing full stop"),
(42,"(1200-1248 CE)","(circa 1200-1248 CE)","birth year is approximate"),
(42,"during the Late Medieval period","during the medieval period","1200-1248 is not the Late Middle Ages"),
(42,"During the Late Medieval period","During the medieval period","same change in choice C, the answer"),
(42,"Fishacre successfully argued","Fishacre argued","Fishacre was heavily criticized at the time"),
(43,"best known works","best-known works","hyphen"),
(48,"large abstract canvas.","large abstract canvases.","plural"),
(50,"one of the several instances","one of several instances","extra word in choice D"),
(53,"D: Land Iguanas","D: Land iguanas","capital letter in choice D"),
(56,"Kendall-Barr","Kendall-Bar","the name is spelled \"Kendall-Bar\""),
(56,"(EEG) device\nD","(EEG) device.\nD","missing full stop in choice C"),
(57,"high risk, high reward investments","high-risk, high-reward investments","hyphens"),
(57,"low risk, low reward investments","low-risk, low-reward investments","hyphens"),
(57,"Early stage startup","Early-stage startup","hyphen in choice A"),
(57,"type of low risk investment","type of low-risk investment","hyphen in choice D"),
(59,"islands that makes up","islands that make up","grammar"),
(62,"the vast ring of material (known as a \"protoplanetary disk\") surrounding each of the stars.","the vast rings of material (known as a \"protoplanetary disk\") surrounding the stars.","one shared disk surrounds all three stars, not one disk per star (ESO)"),
(62,"A protoplanetary disk surrounds each star in the GW Orionis system, and the presence of such a disk indicates that each one of the stars is relatively young.","A protoplanetary disk surrounds the stars in the GW Orionis system, and the presence of such a disk indicates that the stars are relatively young.","same change in choice A"),
(62,"the protoplanetary disk of each star in the GW","the protoplanetary disk in the GW","same change in choice D"),
(63,"The star orbited by this protoplanet, WISPIT 2, was discovered using","The disk around WISPIT 2, the star orbited by this protoplanet, was discovered using","the other telescope found the disk, not the star"),
(63,"Las Campanas observatory","Las Campanas Observatory","capital letter in choice D"),
(64,"between the plane and the Sun","between the planet and the Sun","\"plane\" should be \"planet\""),
(65,"Until the end of the 1800s, Native","For centuries, Native","quillwork never stopped, and beads mostly took over in the mid-1800s"),
(66,"day to day life","day-to-day life","hyphens"),
(67,"At present, America Today is on display at the Metropolitan Museum of Art in New York City.","Since 2012, America Today has been in the collection of the Metropolitan Museum of Art in New York City.","the Met lists the mural as not on view now"),
(69,"team adventure-based team events","adventure-based team events","extra word \"team\""),
(71,"representing over 180 different bird species","representing 180 different bird species","the publisher lists 180 bird cards"),
(71,"will last 60 to 90 minutes","will last 40 to 70 minutes","the publisher says 40 to 70 minutes"),
(71,"for between 60 and 90 bird species","for between 40 and 70 bird species","same change in choice A"),
(73,"Philip Matthaus Hahn","Philipp Matthäus Hahn","spelling of the name (note 3 and choice C)"),
(73,"N: de Colmar’s device","N: De Colmar’s device","capital letter"),
(73,"including de Colmar’s\n","including de Colmar’s.\n","missing full stop in choice B"),
(74,"1933: Roosevelt announced the New Deal","1933: Roosevelt launched the New Deal","the New Deal was announced in 1932 and began in 1933"),
(75,"are disregarded\n","are disregarded.\n","missing full stop"),
(78,"excellence in young adult literature","excellence in children's literature","the Newbery Medal is for children's literature"),
(79,"“stopper” molecules as the end","“stopper” molecules at the ends","grammar"),
(81,"can use one of its tentacles to imitate","can use two of its arms to imitate","an octopus has arms, not tentacles, and it uses two of them for the sea snake"),
(81,"Using its tentacle, a majestic","Using two of its arms, a majestic","same change in choice A, the answer"),
(87,"Cezanne","Cézanne","accent, spelled two ways on OnePrep"),
(87,"hundreds of versions","dozens of versions","he painted no subject hundreds of times"),
(87,"nineteen year-old","nineteen-year-old","hyphen"),
(87,"Sao Paulo","São Paulo","accent"),
(87,"In the mid 1800s","In the late 1860s","they met around 1869, when Hortense was nineteen"),
(89,"Jose de San Martin","José de San Martín","accents"),
(89,"San Martin","San Martín","accent"),
(91,"English language television","English-language television","hyphen in choice B"),
(92,"eighteenth century writer","eighteenth-century writer","hyphen"),
(92,"twentieth century comedian","twentieth-century comedian","hyphen"),
(92,"twentieth and twenty-first century businessman","twentieth- and twenty-first-century businessman","hyphens"),
(93,"This saltwater fish is currently","This fish, which lives mostly in salt water, is currently","it also lives in rivers and lakes (National Aquarium)"),
(93,"the saltwater Largetooth Sawfish","the mostly saltwater Largetooth Sawfish","same change in choice D, the answer"),
(96,"the Hanging Gardens and the Ishtar Gate, appeared","the Hanging Gardens and the city walls, appeared","Antipater named the walls of Babylon, not the Ishtar Gate"),
(96,"but omit the Ishtar Gate in favor","but omit the city walls in favor","same change in note 4"),
(96,"the Ishtar Gate and the Hanging Gardens","the city walls and the Hanging Gardens","same change in choice B"),
(96,"The Hanging Gardens and Ishtar Gate appear","The Hanging Gardens and city walls of Babylon appear","same change in choice C, the answer"),
(98,"seven smaller republics and various territories","seven provinces and various territories","the members were provinces, not republics"),
(98,"consolidating these republics and territories","consolidating these provinces and territories","same change in note 2"),
(98,"seven smaller republics that eventually","seven provinces that eventually","same change in choice A"),
(99,"(which is in northern Spain) functioned as","(which is in northeastern Spain) briefly functioned as","Catalonia is in the northeast, and the republic of 1641 lasted only days"),
(99,"A: Catalonia operated as","A: Catalonia briefly operated as","same change in choice A"),
(99,"leaders of Catalan rebel force were","leaders of the Catalan rebel force were","missing \"the\" in choice D, the answer"),
(100,"the Donbass region of Russia","the Donbas region of Soviet Ukraine","he worked in Ukraine, not Russia"),
(105,"a young clerk named Georg Bendemann","a young merchant named Georg Bendemann","Kafka calls him a merchant, not a clerk"),
(106,"organization first appeared in France","organization appeared in France","52-card decks are older than the French ones"),
(108,"that both absorbs","that absorbs","stray \"both\""),
(110,"in various nickel-based compounds","in various compounds, often together with nickel or copper.","cobalt's compounds are not all nickel-based; missing full stop added"),
(110,"cobalt is mostly found in nature in various compounds","cobalt is often found in nature in compounds","same change in choice B"),
(113,"Kleinberg's 2018 nonfiction book","Kleinberg's nonfiction book","the book is from 2003 and this title is from the 2016 edition, so the year 2018 is dropped"),
(114,"that stretches eight feet wide","that stretches over ten feet wide","Cascade VII is about eight and a half feet tall and over ten feet wide"),
(114,"that is nearly eight feet wide","that is over ten feet wide","same change in choice A"),
(115,"For the Nixon-Kennedy debate, questions","For the Nixon-Kennedy debates, questions","there was more than one debate"),
(116,"small liquid or gas particles","small solid or liquid particles","aerosols are solid or liquid particles in a gas"),
(119,"Wildlife Resource Commission","Wildlife Resources Commission","the commission's name (note 5 and choice C)"),
(120,"In each species, the male","In most species, the male","not every species has the flap"),
(121,"a 700-member legislative","a 720-member legislative","the Parliament has had 720 members since 2024"),
(121,"made up of 700 representatives","made up of 720 representatives","same change in choice C, the answer"),
(121,"on the 700-member","on the 720-member","same change in choice D"),
(122,"one of Pridget’s performances","one of Pridgett’s performances","spelling of the name"),
]
raw=open('rs_raw.txt',encoding='utf8').read()
blocks=[b for b in re.split(r'(?m)^(?=#\d)',raw) if re.match(r'#\d',b)]
Q={int(re.match(r'#(\d+)',b).group(1)):b for b in blocks}
corr=[]
for n,a,b,why in F:
    assert a in Q[n],(n,a)
    Q[n]=Q[n].replace(a,b); corr.append(f"Q{n} {why}")
E={}
for b in re.split(r'(?m)^(?=#\d)',open('rs_expl.txt',encoding='utf8').read()):
    m=re.match(r'#(\d+)\n',b)
    if m: E[int(m.group(1))]=b.split('\n',1)[1].strip()
out=[];bad=[]
for n in sorted(Q):
    if n not in E: continue   # text saved, explanation not written yet
    L=Q[n].strip().split('\n'); h=L[0].split('|'); key=h[7]
    notes=[l[3:] for l in L if l.startswith('N: ')]; g=[l[3:] for l in L if l.startswith('G: ')][0]
    ch={l[0]:l[3:] for l in L if re.match(r'[ABCD]: ',l)}
    stem='The student wants to '+g+('' if re.search(r'\.[”"]$',g) else '.')+' Which choice most effectively uses relevant information from the notes to accomplish this goal?'
    if len(h)!=8 or h[2] not in('easy','medium','hard') or key not in ch or len(ch)!=4 or len(notes)<(3 if n==159 else 4): bad.append((n,'shape'))
    if any(not re.search(r'[.”"]$',x) for x in notes+list(ch.values())): bad.append((n,'full stop'))
    e=E.get(n,'')
    if not e.startswith('Y: ') or sorted(re.findall(r'(?m)^-([ABCD]): ',e))!=sorted(set('ABCD')-{key}): bad.append((n,'explanation'))
    p='While researching a topic, a student has taken the following notes:\\n\\n'+'\\n'.join('• '+x for x in notes)
    out.append('\n'.join([L[0],'P: '+p,'S: '+stem]+[f'{c}: {ch[c]}' for c in 'ABCD']+[e]))
final='\n\n'.join(out)+'\n'
for a,b in ('“"','”"',"‘'","’'"): final=final.replace(a,b)   # the live pool uses straight quotes
open('rs.txt','w',encoding='utf8').write(final)
open('rs_corr.txt','w',encoding='utf8').write('\n'.join(corr)+'\n')
d=[Q[n].split('|')[2] for n in Q]
print(len(Q),'questions',{x:d.count(x) for x in('easy','medium','hard')},'| corrections',len(corr),'in',len({f[0] for f in F}),'questions | problems:',bad or 'none')

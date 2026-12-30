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

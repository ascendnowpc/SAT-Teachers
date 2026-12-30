# Applies the corrections to tra_raw.txt, adds tra_expl.txt, writes tra.txt (the draft) and tra_corr.txt (the list of changes).
# F: (question, OnePrep's text, our text, what to tell the user). Every old text must be found, or the script stops.
import re,sys,os
os.chdir(os.path.dirname(os.path.abspath(__file__)))
F=[
(2,"Caitlyn Morgan","Caitlin Morgan","the name"),
(2,"behaviours","behaviors","US spelling"),
(4,"food sources of 19 penguin species","food sources of 17 penguin species","the dataset covers 17 of the 19 species"),
(8,"active in the 1700s","active in the 1800s","Peters lived 1813-1890"),
(10,"D: Likewise","D: Likewise,","comma, as in the other choices"),
(17,"per word basis","per-word basis","hyphen"),
(18,"A: Regardless","A: Regardless,","comma, as in the other choices"),
(19,"in just over three days, at least in theory","in about a week, at least in theory","the trip took about a week then; 83 hours was a one-off express of 1876"),
(20,"Giants owner Wellington Mara replaced","Giants coach Steve Owen replaced","the coach did it; Mara was 18"),
(20,"Mara’s ploy","Owen’s ploy","the same correction"),
(22,"coming of age novel","coming-of-age novel","hyphens"),
(22,"a traditional fast-paced dance","a traditional slow-paced dance","the Caribbean bolero is slow"),
(23,"patterns.______","patterns. ______","missing space"),
(27,"chāmpū, which refers to India's hair-washing practices","chāmpo, which refers to India's massage practices","the word is chāmpo, from the verb for pressing or kneading"),
(27,"Sake Deen Mahomed","Sake Dean Mahomed","the usual spelling of the name"),
(30,"garner reader's attention","garner readers' attention","apostrophe"),
(37,"travel at the speed of light","travel at nearly the speed of light","neutrinos have mass, so they are slightly slower"),
(39,"overlook a dialogue that","overlook a letter that","Hamlet tells of the pirates in a letter to Horatio (Act 4, scene 6)"),
(39,"script—when Hamlet recounts","script—one in which Hamlet recounts","the same correction"),
(40,"specimens that float to lower depths","specimens that float up to shallower depths","they rise; the sentence said the opposite"),
(42,"(from Sumeria)","(from Sumer)","the place is called Sumer"),
(43,"using bacteria to trace","using a bacterial protein to trace","the sensor is made from a protein, lanmodulin"),
(44,"supported term limits for legislators and characterized such officials as servants of the populace","characterized the king, lawmakers, and judges alike as trustees for the people","Burke argued against shorter parliaments; \"trustees for the people\" is his phrase"),
(46,"samples from 20 participants","samples from 144 participants","the published study had 144 donors"),
(47,"Chinampas, or floating islands covered","Chinampas, or artificial islands covered","they did not float"),
]
raw=open('tra_raw.txt',encoding='utf8').read()
blocks=[b for b in re.split(r'(?m)^(?=#\d)',raw) if re.match(r'#\d',b)]
Q={int(re.match(r'#(\d+)',b).group(1)):b for b in blocks}
corr=[]
for n,a,b,why in F:
    assert a in Q[n],(n,a)
    Q[n]=Q[n].replace(a,b); corr.append(f"Q{n} {why}")
E={}
for b in re.split(r'(?m)^(?=#\d)',open('tra_expl.txt',encoding='utf8').read()):
    m=re.match(r'#(\d+)\n',b)
    if m: E[int(m.group(1))]=b.split('\n',1)[1].strip()
out=[];bad=[]
for n in sorted(Q):
    if n not in E: continue   # text saved, explanation not written yet
    L=Q[n].strip().split('\n'); h=L[0].split('|'); key=h[7]
    p=[l[3:] for l in L if l.startswith('P: ')][0]
    ch={l[0]:l[3:] for l in L if re.match(r'[ABCD]: ',l)}
    stem='Which choice completes the text with the most logical transition?'
    if len(h)!=8 or h[2] not in('easy','medium','hard') or key not in ch or len(ch)!=4 or len(set(ch.values()))!=4 or len(re.findall(r'_{3,}',p))!=1: bad.append((n,'shape'))
    if not re.search(r'(?:[.”"?]|_{3,})$',p): bad.append((n,'full stop'))
    e=E.get(n,'')
    if not e.startswith('Y: ') or sorted(re.findall(r'(?m)^-([ABCD]): ',e))!=sorted(set('ABCD')-{key}): bad.append((n,'explanation'))
    out.append('\n'.join([L[0],'P: '+p,'S: '+stem]+[f'{c}: {ch[c]}' for c in 'ABCD']+[e]))
final='\n\n'.join(out)+'\n'
for a,b in ('“"','”"',"‘'","’'"): final=final.replace(a,b)   # the live pool uses straight quotes
open('tra.txt','w',encoding='utf8').write(final)
open('tra_corr.txt','w',encoding='utf8').write('\n'.join(corr)+'\n')
d=[Q[n].split('|')[2] for n in Q]
print(len(Q),'questions',{x:d.count(x) for x in('easy','medium','hard')},'| corrections',len(corr),'in',len({f[0] for f in F}),'questions | problems:',bad or 'none')

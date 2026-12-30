import re,hashlib,textwrap,sys,json
S='/tmp/claude-0/s/673042355448/scratchpad'; R='/home/user/sat-teachers'; D=S+'/drafts-branch/drafts/'
CFG=[('0124','RHS','rhetorical-synthesis','rs','rhetorical_synthesis','expression_of_ideas','Rhetorical Synthesis','Expression of Ideas',172,None),
('0125','BOU','boundaries','bou','boundaries','standard_english_conventions','Boundaries','Standard English Conventions',189,'Which choice completes the text so that it conforms to the conventions of Standard English?'),
('0126','TRA','transitions','tra','transitions','expression_of_ideas','Transitions','Expression of Ideas',138,'Which choice completes the text with the most logical transition?')]
INTRO='While researching a topic, a student has taken the following notes:\n\n'
TAIL='Which choice most effectively uses relevant information from the notes to accomplish this goal?'
q=lambda s:"'"+s.replace("'","''")+"'"
base=open(R+'/supabase/migrations/0121_command_of_evidence_practice_questions.sql',encoding='utf8').read()
tail0=base[base.index('\nend $seed$;'):]
old=re.search(r"unnest\(array\[\n(.*?)\n    \]\)",tail0,re.S).group(1); assert tail0.count(old)==2
for num,code,folder,pre,skill,sec,name,dom,total,STEM in CFG:
    t=open(f'{D}{folder}/{pre}.txt',encoding='utf8').read()
    ncur=len(re.findall('[“”‘’]',t))
    t=t.translate(str.maketrans('“”‘’','""\'\''))
    qs=[];rows=[];out=[]
    for b in re.split(r'\n\n(?=#\d+\|)',t.strip()):
        L=b.split('\n'); n,title,df,acc,avg,lo,hi,key=L[0][1:].split('|')
        f={}
        for l in L[1:]:
            m=re.match(r'(-?[A-DPSY]): (.*)$',l); assert m,(n,l[:80]); assert m[1] not in f,(n,m[1]); f[m[1]]=m[2].strip()
        want={'P','S','Y',*'ABCD'}|{'-'+c for c in 'ABCD' if c!=key}
        assert set(f)==want,(n,set(f)^want)
        p=f['P'].replace('\\n','\n')
        assert '\\' not in p+f['S']+f['Y'],n
        st=f['S']
        if STEM: assert st==STEM,(n,st)
        else: assert p.startswith(INTRO),(n,p[:80])
        assert '______' in p or not STEM,n
        sec_=lambda x:x+('' if ':' in x else 's')
        rat=f'OnePrep rates this {df}: {acc}% of its users answer it correctly, in {sec_(avg)} on average; the middle half of correct answers take {sec_(lo)} to {sec_(hi)}.'
        ex=f'Why {key} is correct: {f["Y"]}\n\nWhy the others are wrong\n'+'\n'.join(f'{c}: {f["-"+c]}' for c in 'ABCD' if c!=key)
        ref=f'ENG-PRACTICE-{code}-Q{n}'
        ops=',\n'.join('    {"label": "%s", "body": %s}'%(c,json.dumps(f[c],ensure_ascii=False)) for c in 'ABCD').replace("'","''")
        out.append(f"-- Q{n} · {title}\nperform seed_bank_item(\n  '{ref}', '{sec}',\n  {q(p)},\n  null,\n  {q(st)},\n  '{df}', {q(rat)},\n  '[\n{ops}\n  ]'::jsonb,\n  '{key}', {q(ex)},\n  'published', '{skill}');\n")
        cp=p[len(INTRO):] if not STEM else p
        cs=st
        if not STEM and st.endswith(' '+TAIL): cs=st[:-len(TAIL)-1]
        body=cp+'\n'+('' if STEM else f'S: {cs}\n')+''.join(f'{c}: {f[c]}\n' for c in 'ABCD')+f'Y: {f["Y"]}\n'+'\n'.join(f'-{c}: {f["-"+c]}' for c in 'ABCD' if c!=key)
        for l in cp.split('\n'): assert not re.match(r'(-?[A-DSY]): |#\d',l),(n,l)
        assert '$q$' not in body
        rows.append(f'#{n}|{df}|{acc}|{avg}|{lo}|{hi}|{key}|{hashlib.md5(body.encode()).hexdigest()[:4]}\n{body}')
        qs.append((int(n),df,ref))
    ns=[x[0] for x in qs]; assert ns==sorted(set(ns)); N=len(qs); miss=[i for i in range(1,total+1) if i not in ns]
    c={k:sum(x[1]==k for x in qs) for k in('easy','medium','hard')}
    tl=tail0.replace(old,'@@')
    for a,b in (('ENG-PRACTICE-COE-Q%',f'ENG-PRACTICE-{code}-Q%'),('133',str(N)),('Command of Evidence practice questions',f'{name} practice questions'),("'command_of_evidence'",f"'{skill}'")):
        assert a in tl,a; tl=tl.replace(a,b)
    assert 'COE' not in tl and 'Command' not in tl
    tl=tl.replace('@@',',\n'.join(f"    '{r}'" for _,_,r in qs))
    import ast
    src=open(f'{D}{folder}/{pre}_fix.py',encoding='utf8').read(); F=ast.literal_eval(src[src.index('F=[')+2:src.index('\n]\n')+2])
    by={}
    for n_,o_,w_,why in F:
        o_,w_=[re.sub(r'^[A-DPS]: ','',z).translate(str.maketrans('“”‘’','""\'\'')).strip() for z in (o_,w_)]
        x=f'"{w_}", not "{o_}"' if len(o_)<=34 and len(w_)<=40 and '\n' not in o_+w_ and '"' not in o_+w_ and o_ and w_ and o_ not in w_ else why
        l=by.setdefault(f'Q{n_}',[])
        if x not in l and not re.match('(the )?same (change|correction)',x): l.append(x)
    cl=[]
    for a,bs in by.items():
        w=textwrap.wrap(f'{a:<5} '+'; '.join(bs)+';',width=68,break_long_words=False)
        cl+=[f'--    * {w[0]}']+[f'--            {y}' for y in w[1:]]
    cl[-1]=cl[-1].rstrip(';')+'.'
    left=(f'''--  WHAT IS LEFT OUT.
'''+'\n'.join('--    '+('* ' if i==0 else '  ')+w for i,w in enumerate(textwrap.wrap(', '.join(f'Q{i}' for i in miss[:-1])+f' and Q{miss[-1]} were not sent; they are probably locked.',width=66)))+'\n--\n') if miss else ''
    head=f'''-- ============================================================================
--  {num} — {N} {name} questions for the practice pool
--
--  The OnePrep {name} set, into the English practice pool —
--  {c['easy']} easy, {c['medium']} medium, {c['hard']} hard.
--
--  WHERE THEY COME FROM. Screenshots of OnePrep's question bank, Reading &
--  Writing → {dom} → {name},
--  {total} questions, sent in December 2026 and numbered as OnePrep numbers
--  them.
--
{left}--  WHAT GOES WHERE (as in 0121).
--    * passage      the text{'' if STEM else ', with each note on its own line'}.
--    * difficulty   OnePrep's own label.
--    * rationale    OnePrep's figures: how many of its users answer it
--                   correctly and how long they take. Staff-only.
--    * explanation  written for this bank: why the key is right, then why
--                   each other choice is wrong. OnePrep locks all but the
--                   first step of its explanations.
--    * target_seconds  the house pace for the level (0011).
--
--  CORRECTIONS. OnePrep's wording is kept unless a source contradicts it or
--  the text has a plain slip. The answer letter of every question is
--  unchanged. Either the change or the reason for it:
'''+'\n'.join(cl)+'''
--
--  Re-runnable like every content migration here: seed_bank_item upserts by
--  source_ref, and a question already in the pool keeps its place.
-- ============================================================================

do $seed$
begin

'''
    sql=head+'\n'.join(out)+tl
    open(f'{R}/supabase/migrations/{num}_{skill}_practice_questions.sql','w',encoding='utf8').write(sql)
    parts=[];cur=[];sz=0
    for r in rows:
        if sz+len(r)>int(sys.argv[1]): parts.append(cur);cur=[];sz=0
        cur.append(r);sz+=len(r)+1
    parts.append(cur)
    for i,p in enumerate(parts,1): open(f'{S}/b124/{pre}{i:02}.txt','w',encoding='utf8').write('\n'.join(p)+'\n')
    open(f'{S}/b124/{pre}_tail.sql','w').write(tl[tl.index('end $seed$;')+11:])
    print(num,N,c,'curly',ncur,'missing',miss,'parts',len(parts),'compact chars',sum(len(r)+1 for r in rows),'sql',len(sql))

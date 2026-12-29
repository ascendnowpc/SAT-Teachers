import re,textwrap
# run from the repo root: python3 <this folder>/build122.py OUT.sql [scratch dir for cp*.sql]
# drafts for 0122 are e07.txt onward, run through tx.py to e*.sql in the scratch dir
import glob,sys
d=sys.argv[2].rstrip('/')+'/'
t=''.join(open(f).read() for f in sorted(glob.glob(d+'e*.sql')))
LAST=max(int(x) for x in re.findall(r"'ENG-PRACTICE-COE-Q(\d+)'",t)); OUT=sys.argv[1]
items=t.strip()+'\n'
refs=re.findall(r"^  '(ENG-PRACTICE-COE-Q\d+)'",items,re.M)
FIRST=139; omit=set()  # numbers not sent
assert refs==[f'ENG-PRACTICE-COE-Q{n}' for n in range(FIRST,LAST+1) if n not in omit],refs
N=len(refs)
lv=re.findall(r"^  '(easy|medium|hard)', 'OnePrep rates this (\w+): \d+% of its users answer it correctly, in [\d:]+s? on average; the middle half of correct answers take [\d:]+s? to [\d:]+s?\.'",items,re.M)
assert len(lv)==N and all(a==b for a,b in lv),len(lv)
c={k:sum(a==k for a,_ in lv) for k in('easy','medium','hard')}
b=open('supabase/migrations/0116_inferences_practice_questions_2.sql').read()
tail=b[b.index('\nend $seed$;'):]
_o=1
old=re.search(r"unnest\(array\[\n(.*?)\n    \]\)",tail,re.S).group(1)
assert tail.count(old)==2
tail=tail.replace(old,'@@REFS@@'); old='@@REFS@@'
for x,y in (('ENG-PRACTICE-INF-Q%','ENG-PRACTICE-COE-Q%'),('86',str(N)),('Inferences practice questions (batch 2)','Command of Evidence practice questions (batch 2)'),("'inferences'","'command_of_evidence'")): 
    assert x in tail; tail=tail.replace(x,y)
tail=tail.replace(old,',\n'.join(f"    '{r}'" for r in refs))
corr=open(d+'corr122.txt').read().strip().split('\n')
cl=[]
for i,l in enumerate(corr):
    q,x=re.match(r'((?:Q\d+(?:, )?)+) (.*)',l).groups()
    w=textwrap.wrap(f'{q:<5} '+x+('.' if i==len(corr)-1 else ';'),width=68)
    cl+=[f'--    * {w[0]}']+[f'--            {y}' for y in w[1:]]
head=f'''-- ============================================================================
--  0122 — {N} more Command of Evidence questions for the practice pool
--
--  The OnePrep Command of Evidence set, into the English practice pool —
--  {c['easy']} easy, {c['medium']} medium, {c['hard']} hard.
--
--  WHERE THEY COME FROM. Screenshots of OnePrep's question bank, Reading &
--  Writing → Information and Ideas → Command of Evidence, 197 questions,
--  sent in December 2026 and numbered as OnePrep numbers them.
--
--  WHAT IS LEFT OUT.
--    * Q1 to Q138 are in 0121.
--    * Q11, Q21, Q31, Q41 and Q52 are still to come: the first four were
--      not sent, and the passage of Q52 was cut off in its screenshot.
--
--  WHAT GOES WHERE (as in 0121).
--    * passage      the text, with a break after an introduction.
--    * image_url    tables and charts, redrawn as pictures.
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
--  unchanged:
'''+'\n'.join(cl)+'''
--
--  Re-runnable like every content migration here: seed_bank_item upserts by
--  source_ref, and a question already in the pool keeps its place.
-- ============================================================================

do $seed$
begin

'''
open(OUT,'w').write(head+items+tail)
print(N,c)
# compact parts for the live database: same calls, boilerplate filled in by a temp function
assert '$$' not in items and '$w$' not in items
W='Which quotation most effectively illustrates the claim?'
fn="""create function pg_temp.w(n int,d text,a int,m text,l text,h text,p text,st text,o text[],k text,y text,x text,un text default null,im boolean default false) returns void language plpgsql as $f$
begin perform public.seed_bank_item('ENG-PRACTICE-COE-Q'||n,'information_and_ideas',p,un,coalesce(st,'Which quotation most effectively illustrates the claim?'),d::public.difficulty_level,format('OnePrep rates this %s: %s%% of its users answer it correctly, in %s on average; the middle half of correct answers take %s to %s.',d,a,m,l,h),
(select jsonb_agg(jsonb_build_object('label',substr('ABCD',i,1),'body',o[i]) order by i) from generate_series(1,4) i),k::public.answer_option,'Why '||k||' is correct: '||y||E'\\n\\nWhy the others are wrong\\n'||x,'published','command_of_evidence','english',case when im then '/question-figures/eng/ENG-PRACTICE-COE-Q'||n||'.png' end); end $f$;
"""
rx=re.compile(r"perform seed_bank_item\(\n  'ENG-PRACTICE-COE-Q(\d+)', 'information_and_ideas',\n  '((?:[^']|'')*)',\n  (null|'(?:[^']|'')*'),\n  '((?:[^']|'')*)',\n  '(\w+)', 'OnePrep rates this \w+: (\d+)% of its users answer it correctly, in (\S+) on average; the middle half of correct answers take (\S+) to (\S+)\.',\n  '\[\n(.*?)\]'::jsonb,\n  '(\w)', 'Why \w is correct: ((?:[^']|'')*?)\n\nWhy the others are wrong\n((?:[^']|'')*)',\n  'published', 'command_of_evidence'(,\n  'english', '[^']*')?\);",re.S)
import json
rows=[]
for m in rx.finditer(items):
    n,p,un,st,df,a,md,lo,hi,op,k,y,x,im=m.groups()
    ob=[z['body'] for z in json.loads('['+op.replace("''","'")+']')]
    u=lambda s:"$$"+s.replace("''","'")+"$$"
    rows.append(f"select pg_temp.w({n},'{df}',{a},'{md}','{lo}','{hi}',{u(p)},{'null' if st==W else u(st)},array[{','.join('$$'+z+'$$' for z in ob)}],'{k}',{u(y)},{u(x)}{'' if un=='null' and not im else ','+('null' if un=='null' else u(un[1:-1]))+(',true' if im else '')});\n")
assert len(rows)==N,len(rows)
parts=[];cur=''
for r in rows:
    if len(cur)+len(r)>26000: parts.append(cur);cur=''
    cur+=r
parts.append(cur)
import glob,os
for f in glob.glob(d+'cp*.sql'): os.remove(f)
for i,p in enumerate(parts,1): open(d+f'cp{i:02}.sql','w').write(fn+p)
tl=tail[tail.index('end $seed$;')+len('end $seed$;'):]
open(d+'cptail.sql','w').write(tl)
print(len(parts),sum(map(len,parts)),len(tl))

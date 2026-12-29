# run from the repo root: python3 build123.py e10.sql
import sys,re
items=open(sys.argv[1]).read().strip()+'\n'
b=open('supabase/migrations/0122_command_of_evidence_practice_questions_2.sql').read()
tail=b[b.index('\nend $seed$;'):]
old=re.search(r"unnest\(array\[\n(.*?)\n    \]\)",tail,re.S)
old=old.group(1) if old else re.search(r"(    'ENG-PRACTICE-COE-Q139'.*?Q197')",tail,re.S).group(1)
assert tail.count(old)==2; tail=tail.replace(old,"    'ENG-PRACTICE-COE-Q52'")
for x,y in (('n <> 59','n <> 1'),('(batch 2): % of 59','(Q52): % of 1')): assert tail.count(x)==1,x; tail=tail.replace(x,y)
tail=tail.replace('-- All 59 of this batch in, or nothing.','-- In the pool, or nothing.'); assert '59' not in tail and 'Q139' not in tail
head='''-- ============================================================================
--  0123 — Command of Evidence Q52 for the practice pool
--
--  One hard question that 0121 and 0122 left out. The passage and the last
--  two rows of its table were cut off in the first screenshot; a second
--  one, scrolled down, was sent in December 2026.
--
--  WHAT IS STILL LEFT OUT. Q11, Q21, Q31 and Q41 have not been sent.
--
--  WHAT GOES WHERE is as in 0121. The table is redrawn as a picture.
--
--  CORRECTIONS. None: OnePrep's wording, numbers and answer are kept.
--
--  Re-runnable like every content migration here: seed_bank_item upserts by
--  source_ref, and a question already in the pool keeps its place.
-- ============================================================================

do $seed$
begin

'''
open('supabase/migrations/0123_command_of_evidence_practice_questions_3.sql','w').write(head+items+tail)

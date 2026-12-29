import re
FIG='/question-figures/eng/ENG-PRACTICE-COE-Q%d.png'
ALL={}
def q(n,title,passage,stem,diff,acc,med,lo,hi,opts,key,why,wrong,und=None,fig=False):
    e=lambda s:s.replace("'","''")
    assert set(wrong)|{key}==set('ABCD') and len(wrong)==3 and len(opts)==4,n
    assert und is None or passage.count(und)==1,(n,'underline')
    assert '  ' not in passage and n not in ALL,n
    ALL[n]=dict(title=title,passage=passage,stem=stem,diff=diff,acc=acc,med=med,lo=lo,hi=hi,opts=opts,key=key,why=why,wrong=wrong,und=und,fig=fig)
    o=',\n'.join('    {"label": "%s", "body": "%s"}'%(l,b.replace('"','\\"')) for l,b in zip('ABCD',opts))
    w='\n'.join(f'{l}: {t}' for l,t in sorted(wrong.items()))
    u="'%s'"%e(und) if und else 'null'
    tail=f",\n  'english', '{FIG%n}'" if fig else ''
    return f"""
-- Q{n} · {title}
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q{n}', 'information_and_ideas',
  '{e(passage)}',
  {u},
  '{e(stem)}',
  '{diff}', 'OnePrep rates this {diff}: {acc}% of its users answer it correctly, in {med} on average; the middle half of correct answers take {lo} to {hi}.',
  '[
{e(o)}]'::jsonb,
  '{key}', '{e(f"Why {key} is correct: {why}" + chr(10)*2 + "Why the others are wrong" + chr(10) + w)}',
  'published', 'command_of_evidence'{tail});
"""

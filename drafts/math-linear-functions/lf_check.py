import re
S='/tmp/claude-0/s/897576017903/scratchpad/math/'
raw={b.split('|')[0]:b for b in re.split(r'^#',open(S+'linear_functions_raw.txt').read(),flags=re.M)[1:]}
ex={b.split('|')[0]:b for b in re.split(r'^#',open(S+'lf_expl.txt').read(),flags=re.M)[1:]}
assert set(raw)==set(ex),set(raw)^set(ex)
for n in raw:
    k=re.search(r'key (\S+?)(\||\n)',raw[n]).group(1); k2=ex[n].split('\n')[0].split('|')[1]
    assert k==k2,(n,k,k2)
    w=re.findall(r'^-([A-D]):',ex[n],flags=re.M)
    assert w==([c for c in 'ABCD' if c!=k] if k in 'ABCD' else []),n
C=lambda h:45*h+155
assert C(3)==290 and 5*3+140==155 and 5*8+140==180 and 225*3-520==155 and 225*8-520==1280 and 45*8+20==380
assert 24*350+125==8525 and 3000-350==2650 and 250-15-6==229 and (45+15)*5==300 and 85*4==340 and 12+12+15==39 and 30+100==130 and 120*15/10==180
print('ok',len(ex))

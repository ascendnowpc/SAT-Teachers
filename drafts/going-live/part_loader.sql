create function pg_temp.z(c text,sc text,sk text,i text,st text,sf text,t text) returns void language plpgsql as $f$
declare b text;h text[];y text;p text;s text;o jsonb;e text;w text;l text;begin
for b in select regexp_split_to_table(btrim(t,E'\n'),E'\n(?=#[0-9]+[|])') loop
h:=string_to_array(split_part(ltrim(b,'#'),E'\n',1),'|');y:=substr(b,strpos(b,E'\n')+1);
continue when left(md5(y),4) is distinct from h[8];
p:=null;s:=st;o:='[]';w:='';
foreach l in array string_to_array(y,E'\n') loop
if l like 'S: %' then s:=substr(l,4)||case when l like '%?' then '' else ' '||sf end;
elsif l ~ '^[A-D]: ' then o:=o||jsonb_build_object('label',left(l,1),'body',substr(l,4));
elsif l like 'Y: %' then e:=substr(l,4);
elsif l ~ '^-[A-D]: ' then w:=w||E'\n'||substr(l,2);
else p:=concat_ws(E'\n',p,l);end if;end loop;
perform public.seed_bank_item('ENG-PRACTICE-'||c||'-Q'||h[1],sc,i||p,null,s,h[2]::public.difficulty_level,format('OnePrep rates this %s: %s%% of its users answer it correctly, in %s on average; the middle half of correct answers take %s to %s.',h[2],h[3],h[4]||case when h[4] like '%:%' then '' else 's' end,h[5]||case when h[5] like '%:%' then '' else 's' end,h[6]||case when h[6] like '%:%' then '' else 's' end),o,h[7]::public.answer_option,'Why '||h[7]||' is correct: '||e||E'\n\nWhy the others are wrong'||w,'published',sk);
end loop;end $f$;

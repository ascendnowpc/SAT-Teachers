const {chromium}=require('playwright');(async()=>{const d='/home/user/SAT-Teachers/apps/web/public/question-figures/eng/';const b=await chromium.launch();const p=await b.newPage({viewport:{width:1700,height:900}});
for(const [o,w,l] of [['s1',400,[113,116,118,122,123,130,132,134,136]]]){
const fs=require('fs');const h='<div style="columns:3;width:1680px">'+l.map(n=>`<div style="break-inside:avoid"><b>${n}</b><br><img width=${w} src="data:image/png;base64,${fs.readFileSync(d+'ENG-PRACTICE-COE-Q'+n+'.png').toString('base64')}"></div>`).join('')+'</div>';
await p.setContent(h);await p.screenshot({path:o+'.png',fullPage:true})}await b.close()})()

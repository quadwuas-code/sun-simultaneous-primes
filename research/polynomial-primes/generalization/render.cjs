// Run from the polynomial-primes directory with the rendering dependencies in generalization/review.md.
const {readFileSync,writeFileSync,existsSync}=require("node:fs")
const {marked}=require("../sources/format/node_modules/marked")
const katex=require("../sources/format/node_modules/katex")
// MathML Core supports only "normal" on mi. Preserve distinctions such
// as a rational prime q and a prime ideal in a Fraktur font on Chromium.
const symbols={"double-struck":{Z:"ℤ",Q:"ℚ",E:"𝔼",P:"ℙ"},script:{A:"𝒜",J:"𝒥",H:"ℋ",O:"𝒪",P:"𝒫",Q:"𝒬"},fraktur:{S:"𝔖",q:"𝔮"}}
Object.assign(symbols['double-struck'],{F:"𝔽",R:"ℝ"})
Object.assign(symbols.script,{M:"ℳ",D:"𝒟",E:"ℰ",Z:"𝒵",B:"ℬ",S:"𝒮",K:"𝒦"})
Object.assign(symbols.fraktur,{p:"𝔭",a:"𝔞",b:"𝔟",f:"𝔣",D:"𝔇"})
Object.assign(symbols.script,{F:"ℱ",T:"𝒯",R:"ℛ",C:"𝒞"})
symbols.script.L="ℒ"
Object.assign(symbols.script,{G:"𝒢",V:"𝒱",N:"𝒩",U:"𝒰"})
symbols.bold={a:"𝐚",t:"𝐭",v:"𝐯",u:"𝐮"}
const path=require("node:path").posix
const number=i=>String(i).padStart(2,"0")
const parts=[
 ["audits/README","Audit verdict"],
 ["audits/transfer","Analytic transfer"],
 ["audits/mass","Integral and weights"],
 ["audits/uniformity","Exceptional sets"],
 ["audits/structure","Chains and pruning"],
 ["audits/priority","Priority search"],
 ["README","Six proposals"],
 ["continuation","Infinite continuation"],
 ["scales","The 0.385 calculation"],
 ["higher","Cubes and higher powers"],
 ["quadratic","Fixed quadratics"],
 ["weights","Common inputs"],
 ["mixtures","Polynomial shifts"],
 ["review","Checks and prior work"]]
let bad=[],count=0,hrefs=0
function section([key,label],index){
 const file="generalization/"+key+".md"
 if(!existsSync(file))throw Error("Missing report section "+file)
 let src=readFileSync(file,"utf8").trim()
 src=src.replace(/\r\n/g,"\n").replace(/\\\[([\s\S]*?)\\\]/g,(_,m)=>"$$"+m+"$$")
 src=src.replace(/\\\((.*?)\\\)/g,(_,m)=>"$"+m+"$")
 const formulas=[]
 src=src.replace(/\$\$([\s\S]*?)\$\$|\$([^\n$]+?)\$/g,(_,block,inline)=>{
   const display=block!==undefined
   const tex=(block??inline).trim()
   let math
   try{
     math=katex.renderToString(tex,{displayMode:display,output:"mathml",strict:"ignore",throwOnError:true,trust:false})
   }catch(e){bad.push([key,tex,e.message.slice(0,150)]);math="<strong>Check math</strong>"}
   math=math.replace(/<mi mathvariant="(script|double-struck|fraktur|bold)">([a-zA-Z])<\/mi>/g,
     (old,type,ch)=>symbols[type][ch]?'<mi mathvariant="normal">'+symbols[type][ch]+'</mi>':old)
   count++
   return "XQMATHTOKEN"+(formulas.push('<span class="'+(display?'equation':'inline')+'">'+math+'</span>')-1)+"QQ"
 })
 let html=marked.parse(src).replace(/XQMATHTOKEN(\d+)QQ/g,(_,j)=>formulas[Number(j)])
 html=html.replace(/href="([^"]+)"/g,(all,url)=>{
    if(/^(https?:|#)/.test(url))return all
    hrefs++
    url=url.replace(/\.md#.*$/, ".md")
    const local=path.join(path.dirname(file),url)
    const dest=parts.find(([k])=>local==="generalization/"+k+".md")
    if(dest)return 'href="#'+dest[0]+'"'
    if(!existsSync(local))throw Error("Missing local file "+local)
    return 'href="'+local+'"'
 }).replace(/<table>/g,'<div class="pan"><table>').replace(/<\/table>/g,"</table></div>")
 return '<section id="'+key+'"><div class="num">'+(index?number(index)+' &nbsp;/&nbsp; '+label:'NUMBER THEORY &nbsp; / &nbsp; PRIME VALUES &nbsp; / &nbsp; RESEARCH DRAFT')+'</div>'+html+'<a class="back" href="#audits/README">Return to verdict ↑</a></section>'
}
const css=`
:root{--ink:#162c37;--teal:#105b77;--rust:#9b4327;--rule:#c9d5d3}
*{box-sizing:border-box}
body{margin:0;color:var(--ink);font:18px/1.62 Georgia,serif;background:#fafaf6}
.wrap{display:grid;grid-template-columns:218px minmax(0,925px);max-width:1270px;margin:0 auto;gap:5vw;padding:0 4vw}
aside{position:sticky;top:0;max-height:100vh;overflow-y:auto;align-self:start;font:15px/1.35 'Segoe UI',sans-serif;padding:57px 0 2em}
nav{display:grid;gap:0}
aside header{font-weight:700;border-top:4px solid var(--ink);padding:18px 0;letter-spacing:.06em}
aside a{color:var(--ink);padding:11px 3px;text-decoration:none;border-top:1px solid var(--rule)}
aside a:hover,aside a.on{color:var(--teal);background:#e2efeb}
aside span{color:var(--rust);font:13px Consolas,monospace;margin-right:10px}
section{border-bottom:1px solid var(--rule);padding:55px 0 40px;overflow-wrap:anywhere}
.num,.back{font:600 13px/1.6 'Segoe UI',sans-serif;letter-spacing:.11em;text-transform:uppercase;color:var(--rust)}
h1,h2,h3{line-height:1.17;text-wrap:balance;letter-spacing:-.02em;font-weight:500}
h1{font-size:clamp(35px,4vw,51px);margin:.3em 0 .65em}h2{font-size:1.7em;margin:1.5em 0 .7em}
h3{font-size:1.28em;font-weight:bold;margin-top:1.5em}
strong{font-weight:700}a{color:var(--teal);text-underline-offset:3px;text-decoration-thickness:1px}
.equation{display:block;overflow-x:auto;margin:1em 0;padding:8px 0}
math{font-family:'Cambria Math','STIX Two Math',math;font-size:1.04em}
math[display=block]{width:max-content;margin:auto}
code{font: .85em/1.3 Consolas,monospace;background:#e6efeb;padding:1px 3px}pre{white-space:pre-wrap}
.pan{overflow-x:auto}
table{border-collapse:collapse;text-align:left;width:100%;font:15.5px/1.46 'Segoe UI',sans-serif;min-width:585px}
td,th{vertical-align:top;border-bottom:1px solid var(--rule);padding:12px 10px;overflow-wrap:normal}
th{background:#183b56;color:white}td:first-child{font-weight:600}tr:nth-child(even){background:#eef3ee}
li{padding-left:5px;margin-bottom:.55em}blockquote{border-left:3px solid var(--teal);margin:1.5em 0;padding:0 1.25em}
@media(max-width:900px){.wrap{display:block}aside{position:static;padding:20px 0 0}nav{grid-template-columns:1fr 1fr}section{padding-top:34px}body{font-size:17px}}
@media print{.wrap{display:block;max-width:none;padding:0}body{background:white;font-size:11pt}aside,.back{display:none}section{break-before:page;padding:10px 0;border:none}h1{font-size:24pt}h2{font-size:17pt}table{font-size:9pt}tr,.equation{break-inside:avoid}.equation{font-size:9pt}h1,h2,h3{break-after:avoid}a{color:inherit}th{color:#162c37;background:transparent}}
`
const nav=parts.map(([k,v],i)=>'<a href="#'+k+'"><span>'+number(i)+'</span>'+v+'</a>').join("")
const content=parts.map(section).join("")
const doc='<!DOCTYPE html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Shifted squares and prime chains · Audit and research drafts</title><style>'+css+'</style><body><div class="wrap"><aside><header>PRIME VALUES</header><nav>'+nav+'</nav></aside><main>'+content+'</main></div></body></html>'
console.log({count,hrefs,errors:bad.length})
if(bad.length){console.error(bad.slice(0,12));process.exitCode=1}
else writeFileSync("Polynomial-primes.html",doc)

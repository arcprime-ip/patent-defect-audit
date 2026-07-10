CREATE OR REPLACE FUNCTION `arcip-fb471.arc5995.neg_support`(claim STRING, spec STRING)
RETURNS ARRAY<STRUCT<obj STRING, head STRING, in_spec BOOL, explicit_neg BOOL, excerpts STRING>>
LANGUAGE js AS r"""
  if(!claim) return [];
  var c=claim.toLowerCase().replace(/\s+/g,' ');
  var s=(spec||'').toLowerCase().replace(/\s+/g,' ');
  var re=/(?:free of|free from|devoid of|in the absence of|excluding|absent of)\s+((?:[a-z0-9][a-z0-9\-]*\s?){1,6})/g;
  var m, objs={};
  while((m=re.exec(c))!==null){
    var o=m[1].trim().replace(/\b(the|a|an|any|said|at|least|one|or|and|of)\b\s*$/g,'').trim();
    if(o.length>2) objs[o]=1;
  }
  var out=[];
  for(var o in objs){
    var toks=o.split(/\s+/).filter(function(t){return !/^(the|a|an|any|said|at|least|one)$/.test(t);});
    var head=toks.slice(0,2).join(' ');
    if(head.length<3) head=toks[0]||o;
    var inSpec=false, explicitNeg=false, ex=[];
    if(s && head.length>2){
      var idx=0, found=0;
      while(found<3){
        idx=s.indexOf(head, idx);
        if(idx<0) break;
        inSpec=true; found++;
        var lo=Math.max(0,idx-160), hi=Math.min(s.length, idx+head.length+160);
        var win=s.substring(lo,hi);
        if(/(free of|free from|devoid of|without|not includ|does not (contain|include)|absence of|exclud|omit|eliminat|avoid|no\s)/.test(win)) explicitNeg=true;
        ex.push('…'+win+'…');
        idx=idx+head.length+1;
      }
    }
    out.push({obj:o, head:head, in_spec:inSpec, explicit_neg:explicitNeg, excerpts:ex.join(' ||| ')});
  }
  return out;
""";

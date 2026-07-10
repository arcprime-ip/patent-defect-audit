CREATE OR REPLACE FUNCTION `arcip-fb471.arc5995.parse_claims`(s STRING)
RETURNS ARRAY<STRUCT<num INT64, text STRING, indep BOOL, words INT64>>
LANGUAGE js AS r"""
  if(!s) return [];
  s = s.replace(/ /g,' ').replace(/\r/g,'\n');
  var re=/(\d{1,4})\s*\.\s+/g, m, cand=[];
  while((m=re.exec(s))!==null){
    var pre = s.substring(Math.max(0,m.index-9), m.index).toLowerCase();
    if(/claim[s]?\s*$/.test(pre)) continue;       // skip "claim 1." cross-refs
    cand.push({num:parseInt(m[1],10), numStart:m.index, textStart:m.index+m[0].length});
  }
  var chain=[], expected=1;
  for(var i=0;i<cand.length;i++){ if(cand[i].num===expected){ chain.push(cand[i]); expected++; } }
  var out=[];
  for(var j=0;j<chain.length;j++){
    var st=chain[j].textStart;
    var en=(j+1<chain.length)? chain[j+1].numStart : s.length;
    var t=s.substring(st,en).trim();
    var low=t.toLowerCase();
    var dep = /\bclaim[s]?\s+\d+\b/.test(low)
           || /\bany\s+(one\s+)?of\s+(the\s+)?(preceding|previous|prior|above|foregoing)\s+claim/.test(low)
           || /\b(preceding|previous|foregoing)\s+claim\b/.test(low)
           || /according to (any of )?claim/.test(low);
    var words=(t.match(/[A-Za-z0-9][A-Za-z0-9'\-\/]*/g)||[]).length;
    out.push({num:chain[j].num, text:t, indep:!dep, words:words});
  }
  return out;
""";

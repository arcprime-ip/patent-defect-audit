CREATE OR REPLACE FUNCTION `arcip-fb471.arc5995.term_support`(claim STRING, spec STRING)
RETURNS STRUCT<n_content INT64, n_missing INT64, missing STRING>
LANGUAGE js AS r"""
  function stem(w){
    w=w.replace(/ies$/,'y').replace(/sses$/,'ss');
    if(!/ss$/.test(w)) w=w.replace(/([^su])s$/,'$1');
    w=w.replace(/(ing|ed)$/,'');
    w=w.replace(/([bdfgklmnprt])\1$/,'$1');
    w=w.replace(/e$/,'');
    return w;
  }
  var STOP = new Set(("a an the and or of to in for on with by at from as is are be been being that which wherein whereby thereof therein thereto said each least one two three four five first second third fourth fifth plurality more further other another such via between upon based have having comprises comprising comprised consisting consist includes including included include method process system apparatus device claim claims configured adapted operable operative arranged disposed means step steps portion portions element elements member members part parts unit units assembly surface end ends side sides upper lower inner outer top bottom left right front rear during when where while than then also both same respective corresponding respectively substantially about greater less within out over under above below across along toward against not no without according associated coupled connected formed provided defined extending received receiving transmit transmitting determined determining generating generated causing caused performing performed obtaining obtained identifying identified using used").split(' ').map(stem));
  if(!claim || !spec) return {n_content:0,n_missing:0,missing:''};
  var specStems = new Set(), pref6 = new Set();
  var sw = spec.toLowerCase().match(/[a-z][a-z\-]{2,}/g) || [];
  for (var i=0;i<sw.length;i++){ var st=stem(sw[i]); specStems.add(st); if(st.length>=6) pref6.add(st.substring(0,6)); }
  var cw = claim.toLowerCase().match(/[a-z][a-z\-]{3,}/g) || [];
  var seen=new Set(), content=0, missing=[];
  for (var j=0;j<cw.length;j++){
    var st=stem(cw[j]);
    if(STOP.has(st) || seen.has(st)) continue;
    seen.add(st); content++;
    if(specStems.has(st)) continue;
    if(st.length>=6 && pref6.has(st.substring(0,6))) continue;   // morphology family present
    var parts=cw[j].split('-');
    if(parts.length>1 && parts.every(function(p){return p.length<3 || specStems.has(stem(p)) || (stem(p).length>=6 && pref6.has(stem(p).substring(0,6)));})) continue;
    missing.push(cw[j]);
  }
  return {n_content:content, n_missing:missing.length, missing:missing.slice(0,15).join(', ')};
""";

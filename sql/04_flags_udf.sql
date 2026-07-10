CREATE OR REPLACE FUNCTION `arcip-fb471.arc5995.claim_flags`(t STRING)
RETURNS STRUCT<closed BOOL, exemplary BOOL, whereby BOOL, adapted BOOL, negative BOOL, brand BOOL, ipxl BOOL>
LANGUAGE js AS r"""
  var R={closed:false,exemplary:false,whereby:false,adapted:false,negative:false,brand:false,ipxl:false};
  if(!t) return R;
  var raw=t;
  var s=t.toLowerCase().replace(/\s+/g,' ');
  // First transitional phrase governs claim scope.
  var tm = s.match(/\b(consisting essentially of|consisting of|consists of|comprising|comprises|comprises of|including|containing|having)\b/);
  if(tm){
    var w=tm[1];
    if(w==='consisting of' || w==='consists of'){
      var idx=s.indexOf(w);
      var pre=s.substring(Math.max(0,idx-14), idx);
      // exclude Markush "(group) consisting of" / "selected from ... consisting of"
      if(!/group\s+$/.test(pre) && !/from the\s+$/.test(pre) && !/from a\s+$/.test(pre)) R.closed=true;
    }
  }
  R.exemplary = /\b(such as|e\.?\s?g\.?|for example|preferably|optionally|if desired)\b/.test(s);
  R.whereby   = /\bwhereby\b/.test(s);
  R.adapted   = /\badapted to\b/.test(s);
  R.negative  = /\b(free of|free from|devoid of|in the absence of|excluding|absent of)\b/.test(s);
  R.brand     = /[™®]/.test(raw);
  var apparatus = /^[^.]{0,90}\b(apparatus|system|device|server|computer|machine|circuit|module|assembly|terminal)\b/.test(s);
  var useract   = /\b(?:a |the )?user\s+(?:inputs?|selects?|enters?|performs?|operates?|provides?|chooses?|specifies?|activates?|presses?|requests?|initiates?)\b/.test(s);
  R.ipxl = apparatus && useract;
  return R;
""";

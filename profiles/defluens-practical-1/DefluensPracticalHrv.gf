-- Croatian concrete for the typed practical profile and its Core operations.
concrete DefluensPracticalHrv of DefluensPractical =
  DefluensCoreHrv - [EventV, RealizeEvent, Work_Event, Walk_Event, Speak_Event] **
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv), Prelude in {
  lincat
    EventV = {verb : V ; reflexive : Bool} ;
    CountN = N ; Count = Numeral ; TimeAnchor = NP ; TimeRelation = Prep ; Modal = V ; ReportV = V ;
  oper
    plainEvent : V -> {verb : V ; reflexive : Bool} = \verb -> {
      verb = verb ; reflexive = False
    } ;
    arrivalForms : R.VerbForms = table {
      R.VPastPart R.Fem R.Sg | R.VPastPart R.Neutr R.Pl => "stigla" ;
      R.VPastPart R.Neutr R.Sg => "stiglo" ;
      R.VPastPart (R.Masc _) R.Pl => "stigli" ;
      R.VPastPart R.Fem R.Pl => "stigle" ;
      form => R.aeiVerbForms "stići" "stignem" "stigao" ! form
    } ;
    possibilityForms : R.VerbForms = table {
      R.VPres R.Sg R.P1 | R.VPres R.Pl R.P3 => "mogu" ;
      form => R.aeiVerbForms "moći" "možem" "mogao" ! form
    } ;
    eventStatement : Pol -> ClauseTime -> Bool -> Cl -> Str = \p,t,reflexive,cl ->
      case reflexive of {
        False => (predication p t cl).s ;
        True => (case <t,p.p> of {
          <Now,True> => cl.subj ++ "se" ++ form cl.verb cl.a R.CTPres ;
          <Now,False> => cl.subj ++ "se" ++ "ne" ++ form cl.verb cl.a R.CTPres ;
          <Before,True> => cl.subj ++ "se" ++ form cl.verb cl.a R.CTPast ;
          <Before,False> => cl.subj ++ "se" ++ R.jesam_Copula.negative ! R.Sg ! R.P3
            ++ form cl.verb cl.a R.CTPast ;
          <Later,True> => cl.subj ++ auxiliary p ++ "se" ++ cl.verb ! R.VInf ;
          <Later,False> => cl.subj ++ "se" ++ auxiliary p ++ cl.verb ! R.VInf
        }) ++ cl.compl
      } ;
    conditionText : NP -> V -> Bool -> Pol -> Str = \x,v,reflexive,p ->
      if_Subj.s ++ eventStatement p Now reflexive (mkCl x v) ++ BIND ++ "," ;
    embeddedAttribute : Pol -> ClauseTime -> Cl -> Str = \p,t,cl ->
      case <t,p.p> of {
        <Now,True> => R.jesam_Copula.short ! R.Sg ! R.P3 ++ cl.subj ++ cl.compl ;
        <Before,True> => R.jesam_Copula.short ! R.Sg ! R.P3 ++ cl.subj
          ++ form cl.verb cl.a R.CTPast ++ cl.compl ;
        <Later,True> => auxiliary p ++ cl.subj ++ cl.verb ! R.VInf ++ cl.compl ;
        _ => (copular p t cl).s
      } ;
    directiveText : {verb : V ; imperative : Str} -> Pol -> Str = \v,p ->
      case p.p of {True => v.imperative ; False => "nemoj" ++ v.verb.s ! R.VInf} ;
    meetingNoun : N = mkN {
      snom = "sastanak" ; sgen = "sastanka" ; sdat = "sastanku" ;
      sacc = "sastanak" ; svoc = "sastanče" ; sins = "sastankom" ;
      pnom = "sastanci" ; pgen = "sastanaka" ; pdat = "sastancima" ; pacc = "sastanke"
    } masculine ;
    waitVerb : V = mkV "čekati" "čekam" "čekao" ;
    workVerb : V = mkV "raditi" "radim" "radio" ;
  lin
    RealizeEvent x v p t = {s = eventStatement p t.time v.reflexive (mkCl x v.verb)} ;
    RealizeCompletedEvent x v p = {s = eventStatement p Before v.reflexive (mkCl x v.verb)} ;
    RealizeTemporalEvent x v r a p t = {s = eventStatement p t.time v.reflexive
      (mkCl x (mkVP (mkVP v.verb) (SyntaxHrv.mkAdv r a)))} ;
    RealizeModalEvent x v m p t = {s = eventStatement p t.time v.reflexive (mkCl x m)
      ++ v.verb.s ! R.VInf} ;
    RealizeCountedAction x v n c p t = predication p t.time (mkCl x v (mkNP c (mkCN n))) ;
    RealizeCondition a av ap c cv cp ct = {s = conditionText a av.verb av.reflexive ap
      ++ eventStatement cp ct.time cv.reflexive (mkCl c cv.verb)} ;
    RealizeAttribution x v e a ep et p t = {s = (predication p t.time (mkCl x v)).s
      ++ that_Subj.s ++ embeddedAttribute ep et.time (mkCl e a)} ;
    RealizeConditionalDirective v x ev p cp = {s = conditionText x ev.verb ev.reflexive cp
      ++ directiveText v p} ;
    Device_Subject = mkNP the_Quant (mkCN (mkN "uređaj")) ;
    You_Subject = let pronoun : NP = mkNP youSg_Pron in
      pronoun ** {clit = table {R.Nom => [] ; c => pronoun.clit ! c}} ;
    Tired_Quality = mkAP (mkA "umoran") ;
    Arrive_Event = plainEvent (mkV arrivalForms) ;
    Return_Event = {verb = mkV "vratiti" "vratim" "vratio" ; reflexive = True} ;
    Rest_Event = {verb = mkV "odmarati" "odmaram" "odmarao" ; reflexive = True} ;
    Function_Event = plainEvent workVerb ;
    Wait_Event = plainEvent waitVerb ;
    Wait_Practical_Command = {verb = waitVerb ; imperative = "čekaj"} ;
    InHouse_Place = SyntaxHrv.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "kuća"))) ;
    Meeting_Anchor = mkNP the_Quant (mkCN meetingNoun) ;
    After_Relation = mkPrep "poslije" genitive ;
    Possible_Modal = mkV possibilityForms ;
    Obligatory_Modal = mkV "morati" "moram" "morao" ;
    Say_Report = mkV "kazati" "kažem" "kazao" ;
    Book_Noun = mkN "knjiga" ;
    One_Count = n1_Numeral ;
    Two_Count = n2_Numeral ;
    Three_Count = n3_Numeral ;
    Work_Event = plainEvent workVerb ;
    Walk_Event = plainEvent walk ;
    Speak_Event = plainEvent speak ;
}

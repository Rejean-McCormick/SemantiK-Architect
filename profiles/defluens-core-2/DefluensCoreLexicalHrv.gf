-- Croatian lexical extension of the bounded Core candidate.
concrete DefluensCoreLexicalHrv of DefluensCoreLexical =
  DefluensCoreHrv - [EventV, RealizeEvent, Work_Event, Walk_Event, Speak_Event] **
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv), Prelude in {
  lincat EventV = {verb : V ; reflexive : Bool} ;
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
    reflexivePredication : Pol -> ClauseTime -> Cl -> {s : Str} = \p,t,cl -> {
      s = case <t,p.p> of {
        <Now,True> => cl.subj ++ "se" ++ form cl.verb cl.a R.CTPres ;
        <Now,False> => cl.subj ++ "se" ++ "ne" ++ form cl.verb cl.a R.CTPres ;
        <Before,True> => cl.subj ++ "se" ++ form cl.verb cl.a R.CTPast ;
        <Before,False> => cl.subj ++ "se" ++ R.jesam_Copula.negative ! R.Sg ! R.P3
          ++ form cl.verb cl.a R.CTPast ;
        <Later,True> => cl.subj ++ auxiliary p ++ "se" ++ cl.verb ! R.VInf ;
        <Later,False> => cl.subj ++ "se" ++ auxiliary p ++ cl.verb ! R.VInf
      }
    } ;
  lin
    RealizeEvent x v p t =
      let clause : Cl = mkCl x v.verb in
      case v.reflexive of {
        True => reflexivePredication p t.time clause ;
        False => predication p t.time clause
      } ;
    Work_Event = plainEvent (mkV "raditi" "radim" "radio") ;
    Walk_Event = plainEvent walk ;
    Speak_Event = plainEvent speak ;
    Tired_Quality = mkAP (mkA "umoran") ;
    Arrive_Event = plainEvent (mkV arrivalForms) ;
    Return_Event = {verb = mkV "vratiti" "vratim" "vratio" ; reflexive = True} ;
    InHouse_Place = SyntaxHrv.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "kuća"))) ;
}

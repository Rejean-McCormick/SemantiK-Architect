-- Croatian concrete for the bounded, typed Defluens core candidate.
concrete DefluensCoreHrv of DefluensCore =
  open SyntaxHrv, ParadigmsHrv, (R = ResHrv), Prelude in {
  flags coding = utf8 ;
  flags unlexer = text ;
  param ClauseTime = Now | Before | Later ;
  lincat Output = {s : Str} ; Subject = NP ; Quality = AP ;
    Kind = {male, female : N} ; EventV = V ; ActionV2 = V2 ; ObjectNP = NP ;
    Place = Adv ; CommandV = {verb : V ; imperative : Str} ;
    Polarity = Pol ; TimeRef = {time : ClauseTime} ;
  oper
    auxiliary : Pol -> Str = \p -> case p.p of {True => "će" ; False => "neće"} ;
    form : R.VerbForms -> R.Agr -> R.CTense -> Str = R.verbAgr ;
    predication : Pol -> ClauseTime -> Cl -> {s : Str} = \p,t,cl -> {
      s = case t of {
        Now => cl.subj ++ (case p.p of {True => [] ; False => "ne"})
          ++ form cl.verb cl.a R.CTPres ++ cl.compl ;
        Before => cl.subj ++ (case p.p of {
          True => R.jesam_Copula.short ! R.Sg ! R.P3 ;
          False => R.jesam_Copula.negative ! R.Sg ! R.P3
        }) ++ form cl.verb cl.a R.CTPast ++ cl.compl ;
        Later => cl.subj ++ auxiliary p ++ (cl.verb ! R.VInf) ++ cl.compl
      }
    } ;
    copular : Pol -> ClauseTime -> Cl -> {s : Str} = \p,t,cl -> {
      s = case t of {
        Now => cl.subj ++ (case p.p of {
          True => R.jesam_Copula.short ! R.Sg ! R.P3 ;
          False => R.jesam_Copula.negative ! R.Sg ! R.P3
        }) ++ cl.compl ;
        Before => (predication p Before cl).s ;
        Later => (predication p Later cl).s
      }
    } ;
    kindN : NP -> {male, female : N} -> N = \x,k ->
      case x.a of {R.Ag R.Fem _ _ => k.female ; _ => k.male} ;
    walk : V = mkV "hodati" "hodam" "hodao" ;
    speak : V = mkV "govoriti" "govorim" "govorio" ;
  lin
    RealizeAttribute x a p t = copular p t.time (mkCl x a) ;
    RealizeClass x k p t = copular p t.time (mkCl x (mkNP (kindN x k))) ;
    RealizeEvent x v p t = predication p t.time (mkCl x v) ;
    RealizeAction x v o p t = predication p t.time (mkCl x v o) ;
    RealizeLocation x a p t = copular p t.time (mkCl x a) ;
    RealizeDirective v p = {s = case p.p of {
      True => v.imperative ; False => "nemoj" ++ (v.verb.s ! R.VInf)
    }} ;
    Mira_Subject = mkNP (mkPN "Mira") ;
    Lea_Subject = mkNP (mkPN "Lea") ;
    Noa_Subject = let name : NP = mkNP (mkPN "Noa") in
      name ** {a = R.Ag (R.Masc R.Anim) R.Sg R.P3} ;
    Ready_Quality = mkAP (mkA "spreman") ;
    Calm_Quality = mkAP (mkA "miran") ;
    Absent_Quality = mkAP (mkA "odsutan") ;
    Available_Quality = mkAP (mkA "dostupan") ;
    Guide_Kind = {male = mkN "vodič" ; female = mkN "vodičica"} ;
    Artist_Kind = {male = mkN "umjetnik" ; female = mkN "umjetnica"} ;
    Scientist_Kind = {male = mkN "znanstvenik" ; female = mkN "znanstvenica"} ;
    Work_Event = mkV "raditi" "radim" "radio" ;
    Walk_Event = walk ;
    Speak_Event = speak ;
    Carry_Action = mkV2 (mkV "nositi" "nosim" "nosio") ;
    Watch_Action = mkV2 (mkV "gledati" "gledam" "gledao") ;
    Visit_Action = mkV2 (mkV "posjećivati" "posjećujem" "posjećivao") ;
    Book_Object = mkNP (mkN "knjiga") ;
    Document_Object = mkNP (mkN "dokument") ;
    Flower_Object = mkNP (mkN "cvijet") ;
    Here_Place = ParadigmsHrv.mkAdv "ovdje" ;
    There_Place = ParadigmsHrv.mkAdv "ondje" ;
    InParis_Place = SyntaxHrv.mkAdv in_Prep (mkNP (mkPN "Pariz")) ;
    Wait_Command = {verb = mkV "čekati" "čekam" "čekao" ; imperative = "čekaj"} ;
    Walk_Command = {verb = walk ; imperative = "hodaj"} ;
    Speak_Command = {verb = speak ; imperative = "govori"} ;
    Positive_Polarity = positivePol ;
    Negative_Polarity = negativePol ;
    Present_Time = {time = Now} ;
    Past_Time = {time = Before} ;
    Future_Time = {time = Later} ;
}

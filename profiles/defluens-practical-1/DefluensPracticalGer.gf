--# -path=.:alltenses:prelude
concrete DefluensPracticalGer of DefluensPractical =
  open SyntaxGer, ParadigmsGer, Prelude, (L = LexiconGer), (I = IrregGer) in {
  flags coding = utf8 ;
  flags unlexer = text ;
  param
    SubjectId = MiraId | LeaId | NoaId | DeviceId | YouId ;
    QualityId = ReadyId | CalmId | AbsentId | AvailableId | TiredId ;
  lincat
    Output = {s : Str} ; Subject = {id : SubjectId} ; Quality = {id : QualityId} ; Kind = N ;
    EventV = V ; ActionV2 = V2 ; ObjectNP = NP ; Place = Adv ; CommandV = V ;
    Polarity = Pol ; TimeRef = Tense ; CountN = N ; Count = Numeral ;
    TimeAnchor = NP ; TimeRelation = Prep ; Modal = VV ; ReportV = VS ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.id) (qualityAP a.id)))).s} ;
    RealizeClass x k p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.id) (mkNP k)))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.id) v))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.id) v o))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.id) a))).s} ;
    RealizeDirective v p = {s = (mkUtt p (mkImp v)).s} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense p (mkCl (subjectNP x.id) v))).s} ;
    RealizeTemporalEvent x v r a p t = {s =
      (mkUtt (mkS t p (mkCl (subjectNP x.id) (mkVP (mkVP v) (SyntaxGer.mkAdv r a))))).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.id) (mkVP m (mkVP v))))).s} ;
    RealizeCountedAction x v n c p t = {s =
      (mkUtt (mkS t p (mkCl (subjectNP x.id) v (mkNP c (mkCN n))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS
      (frontComma (SyntaxGer.mkAdv if_Subj (mkS presentTense ap (mkCl (subjectNP a.id) av))))
      (mkS ct cp (mkCl (subjectNP c.id) cv)))).s} ;
    RealizeAttribution x v e a ep et p t = {s =
      (mkUtt (mkS t p (mkCl (subjectNP x.id) v (mkS et ep (mkCl (subjectNP e.id) (qualityAP a.id)))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (mkUtt p (mkImp (mkVP (mkVP v)
      (afterComma (SyntaxGer.mkAdv if_Subj (mkS presentTense cp (mkCl (subjectNP x.id) ev))))))).s} ;
    Mira_Subject = {id = MiraId} ;
    Lea_Subject = {id = LeaId} ;
    Noa_Subject = {id = NoaId} ;
    Device_Subject = {id = DeviceId} ;
    You_Subject = {id = YouId} ;
    Ready_Quality = {id = ReadyId} ;
    Calm_Quality = {id = CalmId} ;
    Absent_Quality = {id = AbsentId} ;
    Available_Quality = {id = AvailableId} ;
    Tired_Quality = {id = TiredId} ;
    Guide_Kind = mkN "Reiseführer" masculine ;
    Artist_Kind = mkN "Künstler" masculine ;
    Scientist_Kind = mkN "Wissenschaftler" masculine ;
    Work_Event = mkV "arbeiten" ;
    Walk_Event = L.walk_V ;
    Speak_Event = speak ;
    Arrive_Event = mkV "an" I.kommen_V ;
    Return_Event = mkV "zurück" (mkV "kehren") ;
    Rest_Event = mkV "ruhen" ;
    Function_Event = mkV "funktionieren" ;
    Wait_Event = wait ;
    Carry_Action = mkV2 I.tragen_V ;
    Watch_Action = L.watch_V2 ;
    Visit_Action = mkV2 (mkV "besuchen") ;
    Book_Object = mkNP a_Quant (mkCN L.book_N) ;
    Document_Object = mkNP a_Quant (mkCN (mkN "Dokument" neuter)) ;
    Flower_Object = mkNP a_Quant (mkCN L.flower_N) ;
    Here_Place = here_Adv ;
    There_Place = there_Adv ;
    InParis_Place = SyntaxGer.mkAdv in_Prep (mkNP (mkPN "Paris" neuter)) ;
    InHouse_Place = SyntaxGer.mkAdv in_Prep (mkNP the_Quant (mkCN L.house_N)) ;
    Wait_Command = wait ;
    Walk_Command = L.walk_V ;
    Speak_Command = speak ;
    Wait_Practical_Command = wait ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "Besprechung" feminine)) ;
    After_Relation = after_Prep ;
    Possible_Modal = can_VV ;
    Obligatory_Modal = must_VV ;
    Say_Report = L.say_VS ;
    Book_Noun = L.book_N ;
    One_Count = n1_Numeral ;
    Two_Count = n2_Numeral ;
    Three_Count = n3_Numeral ;
    Positive_Polarity = positivePol ;
    Negative_Polarity = negativePol ;
    Present_Time = presentTense ;
    Past_Time = pastTense ;
    Future_Time = futureTense ;
  oper
    subjectNP : SubjectId -> NP = \subject -> case subject of {
      MiraId => mkNP (mkPN "Mira" feminine) ;
      LeaId => mkNP (mkPN "Lea" feminine) ;
      NoaId => mkNP (mkPN "Noa" masculine) ;
      DeviceId => mkNP the_Quant (mkCN (mkN "Gerät" neuter)) ;
      YouId => mkNP youSg_Pron
    } ;
    qualityAP : QualityId -> AP = \quality -> case quality of {
      ReadyId => mkAP (mkA "bereit") ;
      CalmId => mkAP (mkA "ruhig") ;
      AbsentId => mkAP (mkA "abwesend") ;
      AvailableId => mkAP (mkA "verfügbar") ;
      TiredId => mkAP (mkA "müde")
    } ;
    speak : V = I.sprechen_V ;
    wait : V = mkV "warten" ;
    frontComma : Adv -> Adv = \clause -> lin Adv {s = clause.s ++ BIND ++ ","} ;
    afterComma : Adv -> Adv = \clause -> lin Adv {s = BIND ++ "," ++ clause.s} ;
}

--# -path=.:alltenses:prelude
concrete DefluensPracticalDut of DefluensPractical =
  open SyntaxDut, ParadigmsDut, Prelude, (L = LexiconDut), (I = IrregDut) in {
  flags coding = utf8 ;
  flags unlexer = text ;
  lincat
    Output = {s : Str} ; Subject = NP ; Quality = AP ; Kind = N ;
    EventV = {main, subordinate : V} ; ActionV2 = V2 ; ObjectNP = NP ; Place = Adv ; CommandV = V ;
    Polarity = Pol ; TimeRef = Tense ; CountN = N ; Count = Numeral ;
    TimeAnchor = NP ; TimeRelation = Prep ; Modal = VV ; ReportV = VS ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl x a))).s} ;
    RealizeClass x k p t = {s = (mkUtt (mkS t p (mkCl x (mkNP k)))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl x v.main))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl x v o))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS t p (mkCl x a))).s} ;
    RealizeDirective v p = {s = (mkUtt p (mkImp v)).s} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense p (mkCl x v.main))).s} ;
    RealizeTemporalEvent x v r a p t = {s =
      (mkUtt (mkS t p (mkCl x (mkVP (mkVP v.main) (SyntaxDut.mkAdv r a))))).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (mkS t p (mkCl x (mkVP m (mkVP v.main))))).s} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS t p (mkCl x v (mkNP c (mkCN n))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS
      (withComma (SyntaxDut.mkAdv if_Subj (mkS presentTense ap (mkCl a av.subordinate))))
      (mkS ct cp (mkCl c cv.main)))).s} ;
    RealizeAttribution x v e a ep et p t = {s =
      (mkUtt (mkS t p (mkCl x v (mkS et ep (mkCl e a))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (mkUtt p (mkImp (mkVP (mkVP v)
      (SyntaxDut.mkAdv if_Subj (mkS presentTense cp (mkCl x ev.subordinate)))))).s} ;
    Mira_Subject = mkNP (mkPN "Mira") ;
    Lea_Subject = mkNP (mkPN "Lea") ;
    Noa_Subject = mkNP (mkPN "Noa") ;
    Device_Subject = mkNP the_Quant (mkCN (mkN "apparaat" neuter)) ;
    You_Subject = mkNP youSg_Pron ;
    Ready_Quality = mkAP (L.ready_A) ;
    Calm_Quality = mkAP (mkA "kalm") ;
    Absent_Quality = mkAP (mkA "afwezig") ;
    Available_Quality = mkAP (mkA "beschikbaar") ;
    Tired_Quality = mkAP (mkA "moe") ;
    Guide_Kind = mkN "gids" ;
    Artist_Kind = mkN "kunstenaar" ;
    Scientist_Kind = mkN "wetenschapper" ;
    Work_Event = eventVerb (mkV "werken") ;
    Walk_Event = eventVerb I.gaan_V ;
    Speak_Event = eventVerb speak ;
    Arrive_Event = {main = mkV "aan" I.komen_V ; subordinate = mkV "aankomen"} ;
    Return_Event = eventVerb (mkV "terugkeren") ;
    Rest_Event = eventVerb (mkV "rusten") ;
    Function_Event = eventVerb (mkV "werken") ;
    Wait_Event = eventVerb wait ;
    Carry_Action = mkV2 "dragen" ;
    Watch_Action = L.watch_V2 ;
    Visit_Action = mkV2 "bezoeken" ;
    Book_Object = mkNP a_Quant (mkCN L.book_N) ;
    Document_Object = mkNP a_Quant (mkCN (mkN "document" neuter)) ;
    Flower_Object = mkNP a_Quant (mkCN L.flower_N) ;
    Here_Place = here_Adv ;
    There_Place = there_Adv ;
    InParis_Place = SyntaxDut.mkAdv in_Prep (mkNP (mkPN "Paris")) ;
    InHouse_Place = SyntaxDut.mkAdv in_Prep (mkNP the_Quant (mkCN L.house_N)) ;
    Wait_Command = wait ;
    Walk_Command = I.gaan_V ;
    Speak_Command = speak ;
    Wait_Practical_Command = wait ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "vergadering")) ;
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
    eventVerb : V -> {main, subordinate : V} = \verb -> {main = verb ; subordinate = verb} ;
    speak : V = mkV "praten" ;
    wait : V = mkV "wachten" ;
    withComma : Adv -> Adv = \clause -> lin Adv {s = clause.s ++ BIND ++ ","} ;
}

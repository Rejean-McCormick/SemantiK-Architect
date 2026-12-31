-- Finnish concrete for the practical WordBench constructions.
concrete DefluensPracticalFin of DefluensPractical =
  open SyntaxFin, ParadigmsFin, Prelude, (G = GrammarFin), (L = LexiconFin) in {
  flags coding = utf8 ;
  flags unlexer = text ;
  param PracticalSubject = Mira | Lea | Noa | Device | Addressee ;
  lincat
    Output = {s : Str} ; Subject = {key : PracticalSubject} ; Quality = AP ; Kind = N ;
    EventV = V ; ActionV2 = V2 ; ObjectNP = NP ; Place = Adv ; CommandV = V ;
    Polarity = Pol ; TimeRef = {tense : Tense ; prospective : Bool} ;
    CountN = N ; Count = Numeral ; TimeAnchor = NP ; TimeRelation = Prep ; Modal = VV ; ReportV = VS ;
  oper
    subject : PracticalSubject -> NP = \key -> case key of {
      Mira => mkNP (mkPN "Mira") ; Lea => mkNP (mkPN "Lea") ; Noa => mkNP (mkPN "Noa") ;
      Device => mkNP the_Quant (mkCN (mkN "laite")) ; Addressee => mkNP youSg_Pron
    } ;
    clause : NP -> VP -> Pol -> {tense : Tense ; prospective : Bool} -> S = \x,v,p,t ->
      let predicate : VP = case t.prospective of {
        True => mkVP (mkVV (mkV "tulla") infIllat) v ; False => v
      } in mkS t.tense p (mkCl x predicate) ;
    antecedent : NP -> V -> Pol -> Adv = \x,v,p ->
      SyntaxFin.mkAdv if_Subj (mkS presentTense p (mkCl x v)) ;
    waitVerb : V = mkV "odottaa" ;
    speakVerb : V = mkV "puhua" ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (clause (subject x.key) (mkVP a) p t)).s} ;
    RealizeClass x k p t = {s = (mkUtt (clause (subject x.key) (mkVP (mkNP k)) p t)).s} ;
    RealizeEvent x v p t = {s = (mkUtt (clause (subject x.key) (mkVP v) p t)).s} ;
    RealizeAction x v o p t = {s = (mkUtt (clause (subject x.key) (mkVP v o) p t)).s} ;
    RealizeLocation x a p t = {s = (mkUtt (clause (subject x.key) (mkVP a) p t)).s} ;
    RealizeDirective v p = {s = (mkUtt p (mkImp v)).s} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense p (mkCl (subject x.key) v))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (clause (subject x.key)
      (mkVP (mkVP v) (SyntaxFin.mkAdv r a)) p t)).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (clause (subject x.key) (mkVP m (mkVP v)) p t)).s} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (clause (subject x.key)
      (mkVP v (mkNP c (mkCN n))) p t)).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (G.ExtAdvS (antecedent (subject a.key) av ap)
      (clause (subject c.key) (mkVP cv) cp ct))).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (clause (subject x.key)
      (mkVP v (clause (subject e.key) (mkVP a) ep et)) p t)).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (antecedent (subject x.key) ev cp).s
      ++ BIND ++ "," ++ (mkUtt p (mkImp v)).s} ;
    Mira_Subject = {key = Mira} ;
    Lea_Subject = {key = Lea} ;
    Noa_Subject = {key = Noa} ;
    Device_Subject = {key = Device} ;
    You_Subject = {key = Addressee} ;
    Ready_Quality = mkAP L.ready_A ;
    Calm_Quality = mkAP (mkA "rauhallinen") ;
    Absent_Quality = mkAP (mkA "poissaoleva") ;
    Available_Quality = mkAP (mkA "saatavilla") ;
    Tired_Quality = mkAP (mkA "väsynyt") ;
    Guide_Kind = mkN "opas" ;
    Artist_Kind = mkN "taiteilija" ;
    Scientist_Kind = mkN "tutkija" ;
    Work_Event = mkV "työskennellä" ;
    Walk_Event = L.walk_V ;
    Speak_Event = speakVerb ;
    Arrive_Event = mkV "saapua" ;
    Return_Event = mkV "palata" ;
    Rest_Event = mkV "levätä" ;
    Function_Event = mkV "toimia" ;
    Wait_Event = waitVerb ;
    Carry_Action = mkV2 "kantaa" ;
    Watch_Action = L.watch_V2 ;
    Visit_Action = mkV2 "vierailla" ;
    Book_Object = mkNP a_Quant (mkCN L.book_N) ;
    Document_Object = mkNP a_Quant (mkCN (mkN "asiakirja")) ;
    Flower_Object = mkNP a_Quant (mkCN L.flower_N) ;
    Here_Place = here_Adv ;
    There_Place = there_Adv ;
    InParis_Place = SyntaxFin.mkAdv in_Prep (mkNP (mkPN "Pariisi")) ;
    InHouse_Place = SyntaxFin.mkAdv in_Prep (mkNP the_Quant (mkCN L.house_N)) ;
    Wait_Command = waitVerb ;
    Walk_Command = L.walk_V ;
    Speak_Command = speakVerb ;
    Wait_Practical_Command = waitVerb ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "kokous")) ;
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
    Present_Time = {tense = presentTense ; prospective = False} ;
    Past_Time = {tense = pastTense ; prospective = False} ;
    Future_Time = {tense = presentTense ; prospective = True} ;
}

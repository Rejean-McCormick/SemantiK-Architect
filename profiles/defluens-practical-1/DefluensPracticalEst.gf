-- Estonian concrete for the practical WordBench constructions.
concrete DefluensPracticalEst of DefluensPractical =
  open SyntaxEst, ParadigmsEst, Prelude, (G = GrammarEst), (L = LexiconEst), (R = ResEst), (T = ParamX) in {
  flags coding = utf8 ;
  flags unlexer = text ;
  param PracticalSubject = Mira | Lea | Noa | Device | Addressee ;
  lincat
    Output = {s : Str} ; Subject = {key : PracticalSubject} ; Quality = AP ; Kind = N ;
    EventV = V ; ActionV2 = V2 ; ObjectNP = NP ; Place = Adv ; CommandV = V ;
    Polarity = Pol ; TimeRef = Tense ; CountN = N ; Count = Numeral ;
    TimeAnchor = NP ; TimeRelation = Prep ; Modal = VV ; ReportV = VS ;
  oper
    subject : PracticalSubject -> NP = \key -> case key of {
      Mira => mkNP (mkPN "Mira") ; Lea => mkNP (mkPN "Lea") ; Noa => mkNP (mkPN "Noa") ;
      Device => mkNP the_Quant (mkCN (mkN "seade")) ; Addressee => mkNP youSg_Pron
    } ;
    antecedent : NP -> V -> Pol -> Adv = \x,v,p ->
      SyntaxEst.mkAdv if_Subj (mkS presentTense p (mkCl x v)) ;
    reportClause : VS -> S -> VP = \v,report ->
      lin VP (R.insertExtrapos (BIND ++ "," ++ R.etta_Conj ++ report.s) (R.predV v)) ;
    waitVerb : V = mkV "ootama" ;
    speakVerb : V = mkV "rääkima" ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) a))).s} ;
    RealizeClass x k p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (mkNP k)))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) v))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) v o))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) a))).s} ;
    RealizeDirective v p = {s = (mkUtt p (mkImp v)).s} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense p (mkCl (subject x.key) v))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key)
      (mkVP (mkVP v) (SyntaxEst.mkAdv r a))))).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (mkVP m (mkVP v))))).s} ;
    RealizeCountedAction x v n c p t = {s =
      let vp : VP = mkVP v (mkNP c (mkCN n)) ;
          timed : VP = case t.t of {
            T.Fut => mkVP vp (ParadigmsEst.mkAdv "tulevikus") ;
            _ => vp
          }
      in (mkUtt (mkS t p (mkCl (subject x.key) timed))).s
    } ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (G.ExtAdvS (antecedent (subject a.key) av ap)
      (mkS ct cp (mkCl (subject c.key) cv)))).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkS t p (mkCl (subject x.key)
      (reportClause v (mkS et ep (mkCl (subject e.key) a)))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (antecedent (subject x.key) ev cp).s
      ++ BIND ++ "," ++ (mkUtt p (mkImp v)).s} ;
    Mira_Subject = {key = Mira} ;
    Lea_Subject = {key = Lea} ;
    Noa_Subject = {key = Noa} ;
    Device_Subject = {key = Device} ;
    You_Subject = {key = Addressee} ;
    Ready_Quality = mkAP L.ready_A ;
    Calm_Quality = mkAP (mkA "rahulik") ;
    Absent_Quality = mkAP (mkA "puuduv") ;
    Available_Quality = mkAP (mkA "kättesaadav") ;
    Tired_Quality = mkAP (mkA "väsinud") ;
    Guide_Kind = mkN "giid" ;
    Artist_Kind = mkN "kunstnik" ;
    Scientist_Kind = mkN "teadlane" ;
    Work_Event = mkV "töötama" ;
    Walk_Event = L.walk_V ;
    Speak_Event = speakVerb ;
    Arrive_Event = mkV "saabuma" ;
    Return_Event = mkV "naasma" ;
    Rest_Event = mkV "puhkama" ;
    Function_Event = mkV "töötama" ;
    Wait_Event = waitVerb ;
    Carry_Action = mkV2 "kandma" ;
    Watch_Action = L.watch_V2 ;
    Visit_Action = mkV2 "külastama" ;
    Book_Object = mkNP a_Quant (mkCN L.book_N) ;
    Document_Object = mkNP a_Quant (mkCN (mkN "dokument")) ;
    Flower_Object = mkNP a_Quant (mkCN L.flower_N) ;
    Here_Place = here_Adv ;
    There_Place = there_Adv ;
    InParis_Place = SyntaxEst.mkAdv in_Prep (mkNP (mkPN "Pariis")) ;
    InHouse_Place = SyntaxEst.mkAdv in_Prep (mkNP the_Quant (mkCN L.house_N)) ;
    Wait_Command = waitVerb ;
    Walk_Command = L.walk_V ;
    Speak_Command = speakVerb ;
    Wait_Practical_Command = waitVerb ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "koosolek" "koosoleku" "koosolekut" "koosolekuid")) ;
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
}

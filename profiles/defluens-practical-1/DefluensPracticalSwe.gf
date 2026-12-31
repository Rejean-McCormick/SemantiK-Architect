--# -path=.:alltenses:prelude
concrete DefluensPracticalSwe of DefluensPractical =
  open SyntaxSwe, ParadigmsSwe, Prelude, (L = LexiconSwe), (I = IrregSwe) in {
  flags coding = utf8 ;
  flags unlexer = text ;
  lincat
    Output = {s : Str} ; Subject = NP ; Quality = AP ; Kind = N ;
    EventV = V ; ActionV2 = V2 ; ObjectNP = NP ; Place = Adv ; CommandV = V ;
    Polarity = Pol ; TimeRef = Tense ; CountN = N ; Count = Numeral ;
    TimeAnchor = NP ; TimeRelation = Prep ; Modal = VV ; ReportV = VS ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl x a))).s} ;
    RealizeClass x k p t = {s = (mkUtt (mkS t p (mkCl x (mkNP k)))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl x v))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl x v o))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS t p (mkCl x a))).s} ;
    RealizeDirective v p = {s = (mkUtt p (mkImp v)).s} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense p (mkCl x v))).s} ;
    RealizeTemporalEvent x v r a p t = {s =
      (mkUtt (mkS t p (mkCl x (mkVP (mkVP v) (SyntaxSwe.mkAdv r a))))).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (mkS t p (mkCl x (mkVP m (mkVP v))))).s} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS t p (mkCl x v (mkNP c (mkCN n))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS
      (SyntaxSwe.mkAdv if_Subj (mkS presentTense ap (mkCl a av)))
      (mkS ct cp (mkCl c cv)))).s} ;
    RealizeAttribution x v e a ep et p t = {s =
      (mkUtt (mkS t p (mkCl x v (mkS et ep (mkCl e a))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (mkUtt p (mkImp (mkVP (mkVP v)
      (SyntaxSwe.mkAdv if_Subj (mkS presentTense cp (mkCl x ev)))))).s} ;
    Mira_Subject = mkNP (mkPN "Mira") ;
    Lea_Subject = mkNP (mkPN "Lea") ;
    Noa_Subject = mkNP (mkPN "Noa") ;
    Device_Subject = mkNP the_Quant (mkCN (mkN "apparat")) ;
    You_Subject = mkNP youSg_Pron ;
    Ready_Quality = mkAP (mkA "redo") ;
    Calm_Quality = mkAP (mkA "lugn") ;
    Absent_Quality = mkAP (mkA "frånvarande") ;
    Available_Quality = mkAP (mkA "tillgänglig") ;
    Tired_Quality = mkAP (mkA "trött") ;
    Guide_Kind = mkN "guide" ;
    Artist_Kind = mkN "konstnär" ;
    Scientist_Kind = mkN "forskare" ;
    Work_Event = mkV "arbeta" ;
    Walk_Event = I.gå_V ;
    Speak_Event = speak ;
    Arrive_Event = mkV "anlända" "anländer" "anländ" "anlände" "anlänt" "anländ" ;
    Return_Event = mkV "återvända" ;
    Rest_Event = mkV "vila" ;
    Function_Event = mkV "fungera" ;
    Wait_Event = wait ;
    Carry_Action = mkV2 I.bära_V ;
    Watch_Action = L.watch_V2 ;
    Visit_Action = mkV2 "besöka" ;
    Book_Object = mkNP a_Quant (mkCN L.book_N) ;
    Document_Object = mkNP a_Quant (mkCN (mkN "dokument" neutrum)) ;
    Flower_Object = mkNP a_Quant (mkCN L.flower_N) ;
    Here_Place = here_Adv ;
    There_Place = there_Adv ;
    InParis_Place = SyntaxSwe.mkAdv in_Prep (mkNP (mkPN "Paris")) ;
    InHouse_Place = SyntaxSwe.mkAdv in_Prep (mkNP the_Quant (mkCN L.house_N)) ;
    Wait_Command = wait ;
    Walk_Command = I.gå_V ;
    Speak_Command = speak ;
    Wait_Practical_Command = wait ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "möte")) ;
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
    speak : V = mkV "tala" ;
    wait : V = mkV "vänta" ;
}

--# -path=.:alltenses:prelude
concrete DefluensPracticalIna of DefluensPractical =
  open SyntaxIna, ParadigmsIna, Prelude, (L = LexiconIna) in {
  flags coding = utf8 ;
  flags unlexer = text ;
  lincat
    Output = {s : Str} ; Subject = NP ; Quality = AP ; Kind = N ;
    EventV = V ; ActionV2 = V2 ; ObjectNP = NP ; Place = Adv ; CommandV = V ;
    Polarity = Pol ; TimeRef = Tense ; CountN = N ; Count = {numeral : Numeral ; single : Bool} ;
    TimeAnchor = NP ; TimeRelation = Prep ; Modal = VV ; ReportV = VS ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl x a))).s} ;
    RealizeClass x k p t = {s = (mkUtt (mkS t p (mkCl x (mkNP k)))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl x v))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl x v o))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS t p (mkCl x a))).s} ;
    RealizeDirective v p = {s = (mkUtt p (mkImp v)).s} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS anteriorAnt p (mkCl x v))).s} ;
    RealizeTemporalEvent x v r a p t = {s =
      (mkUtt (mkS t p (mkCl x (mkVP (mkVP v) (SyntaxIna.mkAdv r a))))).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (mkS t p (mkCl x (mkVP m (mkVP v))))).s} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS t p (mkCl x v (countedNP n c.numeral c.single)))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS
      (SyntaxIna.mkAdv conditional (mkS presentTense ap (mkCl a av)))
      (mkS ct cp (mkCl c cv)))).s} ;
    RealizeAttribution x v e a ep et p t = {s =
      (mkUtt (mkS t p (mkCl x v (mkS et ep (mkCl e a))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (mkUtt p (mkImp (mkVP (mkVP v)
      (SyntaxIna.mkAdv conditional (mkS presentTense cp (mkCl x ev)))))).s} ;
    Mira_Subject = mkNP (mkPN "Mira") ;
    Lea_Subject = mkNP (mkPN "Lea") ;
    Noa_Subject = mkNP (mkPN "Noa") ;
    Device_Subject = mkNP the_Quant (mkCN (mkN "apparato")) ;
    You_Subject = mkNP youSg_Pron ;
    Ready_Quality = mkAP (mkA "preste") ;
    Calm_Quality = mkAP (mkA "calme") ;
    Absent_Quality = mkAP (mkA "absente") ;
    Available_Quality = mkAP (mkA "disponibile") ;
    Tired_Quality = mkAP (mkA "fatigate") ;
    Guide_Kind = mkN "guida" ;
    Artist_Kind = mkN "artista" ;
    Scientist_Kind = mkN "scientista" ;
    Work_Event = mkV "laborar" ;
    Walk_Event = L.walk_V ;
    Speak_Event = speak ;
    Arrive_Event = mkV "arrivar" ;
    Return_Event = mkV "retornar" ;
    Rest_Event = reflV (mkV "reposar") ;
    Function_Event = mkV "functionar" ;
    Wait_Event = wait ;
    Carry_Action = mkV2 (mkV "portar") ;
    Watch_Action = L.watch_V2 ;
    Visit_Action = mkV2 (mkV "visitar") ;
    Book_Object = mkNP a_Quant (mkCN L.book_N) ;
    Document_Object = mkNP a_Quant (mkCN (mkN "documento")) ;
    Flower_Object = mkNP a_Quant (mkCN L.flower_N) ;
    Here_Place = here_Adv ;
    There_Place = there_Adv ;
    InParis_Place = SyntaxIna.mkAdv in_Prep (mkNP (mkPN "Paris")) ;
    InHouse_Place = SyntaxIna.mkAdv in_Prep (mkNP the_Quant (mkCN L.house_N)) ;
    Wait_Command = wait ;
    Walk_Command = L.walk_V ;
    Speak_Command = speak ;
    Wait_Practical_Command = wait ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "reunion")) ;
    After_Relation = after_Prep ;
    Possible_Modal = can_VV ;
    Obligatory_Modal = must_VV ;
    Say_Report = L.say_VS ;
    Book_Noun = L.book_N ;
    One_Count = {numeral = n1_Numeral ; single = True} ;
    Two_Count = {numeral = n2_Numeral ; single = False} ;
    Three_Count = {numeral = n3_Numeral ; single = False} ;
    Positive_Polarity = positivePol ;
    Negative_Polarity = negativePol ;
    Present_Time = presentTense ;
    Past_Time = pastTense ;
    Future_Time = futureTense ;
  oper
    speak : V = mkV "parlar" ;
    wait : V = mkV "attender" ;
    conditional : Subj = lin Subj {s = "si"} ;
    countedNP : N -> Numeral -> Bool -> NP = \noun,numeral,single -> case single of {
      True => mkNP a_Quant (mkCN noun) ;
      False => mkNP numeral (mkCN noun)
    } ;
}

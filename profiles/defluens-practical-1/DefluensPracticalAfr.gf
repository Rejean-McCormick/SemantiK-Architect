--# -path=.:alltenses:prelude
concrete DefluensPracticalAfr of DefluensPractical =
  open SyntaxAfr, ParadigmsAfr, Prelude, (L = LexiconAfr), (R = ResAfr), (T = ParamX) in {
  flags coding = utf8 ;
  flags unlexer = text ;
  lincat
    Output = {s : Str} ; Subject = NP ; Quality = AP ; Kind = N ;
    EventV = V ; ActionV2 = V2 ; ObjectNP = NP ; Place = Adv ; CommandV = V ;
    Polarity = Pol ; TimeRef = Tense ; CountN = N ; Count = Numeral ;
    TimeAnchor = NP ; TimeRelation = Prep ; Modal = V ; ReportV = VS ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl x a))).s} ;
    RealizeClass x k p t = {s = (mkUtt (mkS t p (mkCl x (mkNP a_Quant (mkCN k))))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl x v))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl x v o))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS t p (mkCl x a))).s} ;
    RealizeDirective v p = {s = command v p} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS anteriorAnt p (mkCl x v))).s} ;
    RealizeTemporalEvent x v r a p t = {s =
      (mkUtt (mkS t p (mkCl x (mkVP (mkVP v) (SyntaxAfr.mkAdv r a))))).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (mkS t p (bareModal x v m))).s} ;
    RealizeCountedAction x v n c p t = {s =
      let cl : Cl = mkCl x v (mkNP c (mkCN n)) in
      case t.t of {
        T.Past => (mkUtt (mkS anteriorAnt p cl)).s ;
        _ => (mkUtt (mkS t p cl)).s
      }
    } ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS
      (withComma (condition a av ap))
      (mkS ct cp (mkCl c cv)))).s} ;
    RealizeAttribution x v e a ep et p t = {s =
      (mkUtt (mkS t p (mkCl x v (subordinate e (mkVP a) ep et)))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = command v p ++ (condition x ev cp).s} ;
    Mira_Subject = mkNP (mkPN "Mira") ;
    Lea_Subject = mkNP (mkPN "Lea") ;
    Noa_Subject = mkNP (mkPN "Noa") ;
    Device_Subject = mkNP the_Quant (mkCN (mkN "toestel")) ;
    You_Subject = mkNP youSg_Pron ;
    Ready_Quality = mkAP (mkA "gereed") ;
    Calm_Quality = mkAP (mkA "kalm") ;
    Absent_Quality = mkAP (mkA "afwesig") ;
    Available_Quality = mkAP (mkA "beskikbaar") ;
    Tired_Quality = mkAP (mkA "moeg") ;
    Guide_Kind = mkN "gids" ;
    Artist_Kind = mkN "kunstenaar" ;
    Scientist_Kind = mkN "wetenskaplike" ;
    Work_Event = mkV "werk" ;
    Walk_Event = L.walk_V ;
    Speak_Event = speak ;
    Arrive_Event = mkV "aankom" "aankom" "aangekom" ;
    Return_Event = mkV "terugkeer" "terugkeer" "teruggekeer" ;
    Rest_Event = mkV "rus" ;
    Function_Event = mkV "werk" ;
    Wait_Event = wait ;
    Carry_Action = mkV2 "dra" ;
    Watch_Action = L.watch_V2 ;
    Visit_Action = mkV2 (mkV "besoek" "besoek" "besoek") ;
    Book_Object = mkNP a_Quant (mkCN L.book_N) ;
    Document_Object = mkNP a_Quant (mkCN (mkN "dokument")) ;
    Flower_Object = mkNP a_Quant (mkCN L.flower_N) ;
    Here_Place = here_Adv ;
    There_Place = there_Adv ;
    InParis_Place = SyntaxAfr.mkAdv in_Prep (mkNP (mkPN "Parys")) ;
    InHouse_Place = SyntaxAfr.mkAdv in_Prep (mkNP the_Quant (mkCN L.house_N)) ;
    Wait_Command = wait ;
    Walk_Command = L.walk_V ;
    Speak_Command = speak ;
    Wait_Practical_Command = wait ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "vergadering")) ;
    After_Relation = after_Prep ;
    Possible_Modal = withPast (mkV "kan") "kon" ;
    Obligatory_Modal = withPast (mkV "moet") "moes" ;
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
    speak : V = mkV "praat" ;
    wait : V = mkV "wag" ;
    withComma : Adv -> Adv = \clause -> lin Adv {s = clause.s ++ BIND ++ ","} ;
    command : V -> Pol -> Str = \verb,pol ->
      let imperative : Utt = mkUtt (mkImp verb) in
      case pol.p of {R.Pos => imperative.s ; R.Neg => "moenie" ++ imperative.s ++ "nie"} ;
    subordinate : NP -> VP -> Pol -> Tense -> S = \subject,phrase,pol,time ->
      let
        predication : VP = case pol.p of {
          R.Pos => phrase ;
          R.Neg => phrase ** {n0 = \\agr => phrase.n0 ! agr ++ "nie" ; ext = phrase.ext ++ "nie"}
        }
      in mkS time (mkCl subject predication) ;
    condition : NP -> V -> Pol -> Adv = \subject,verb,pol ->
      SyntaxAfr.mkAdv if_Subj (subordinate subject (mkVP verb) pol presentTense) ;
    withPast : V -> Str -> V = \verb,past -> verb ** {
      s = \\form => case form of {R.VPast => past ; _ => verb.s ! form}
    } ;
    -- Modal auxiliaries take a bare infinitive. Use RGL clause order and double negation.
    bareModal : NP -> V -> V -> Cl = \subject,verb,modal ->
      let
        name = subject.s ! R.NPNom ;
        current = R.mkClause name subject.a (R.insertInf (verb.s ! R.VInf) (R.predVGen True modal)) ;
        future = R.mkClause name subject.a (R.insertInf
          (modal.s ! R.VInf ++ verb.s ! R.VInf) (R.predV R.sal_V))
      in lin Cl {s = \\time,anteriority,polarity,order => case time of {
        R.Fut => future.s ! R.Pres ! anteriority ! polarity ! order ;
        R.Cond => future.s ! R.Past ! anteriority ! polarity ! order ;
        _ => current.s ! time ! anteriority ! polarity ! order
      }} ;
}

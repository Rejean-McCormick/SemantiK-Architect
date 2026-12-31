concrete DefluensPracticalEng of DefluensPractical = DefluensCoreEng **
  open SyntaxEng, ParadigmsEng, Prelude, (L = LexiconEng) in {
  lincat CountN = N ; Count = Numeral ; TimeAnchor = NP ; TimeRelation = Prep ; Modal = VV ; ReportV = VS ;
  lin
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense p (mkCl x v))).s} ;
    RealizeTemporalEvent x v r a p t = {s =
      (mkUtt (mkS t p (mkCl x (mkVP (mkVP v) (SyntaxEng.mkAdv r a))))).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (mkS t p (mkCl x (mkVP m (mkVP v))))).s} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS t p (mkCl x v (mkNP c (mkCN n))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS
      (withComma (SyntaxEng.mkAdv if_Subj (mkS presentTense ap (mkCl a av))))
      (mkS ct cp (mkCl c cv)))).s} ;
    RealizeAttribution x v e a ep et p t = {s =
      (mkUtt (mkS t p (mkCl x v (mkS et ep (mkCl e a))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (mkUtt p (mkImp (mkVP (mkVP v)
      (SyntaxEng.mkAdv if_Subj (mkS presentTense cp (mkCl x ev)))))).s} ;
    Device_Subject = mkNP the_Quant (mkCN (mkN "device")) ;
    You_Subject = mkNP youSg_Pron ;
    Tired_Quality = mkAP (mkA "tired") ;
    Arrive_Event = mkV "arrive" ;
    Return_Event = mkV "return" ;
    Rest_Event = mkV "rest" ;
    Function_Event = mkV "work" ;
    Wait_Event = mkV "wait" ;
    Wait_Practical_Command = mkV "wait" ;
    InHouse_Place = SyntaxEng.mkAdv in_Prep (mkNP the_Quant (mkCN L.house_N)) ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "meeting")) ;
    After_Relation = after_Prep ;
    Possible_Modal = can_VV ;
    Obligatory_Modal = must_VV ;
    Say_Report = L.say_VS ;
    Book_Noun = L.book_N ;
    One_Count = n1_Numeral ;
    Two_Count = n2_Numeral ;
    Three_Count = n3_Numeral ;
  oper withComma : Adv -> Adv = \clause -> lin Adv {s = clause.s ++ BIND ++ ","} ;
}

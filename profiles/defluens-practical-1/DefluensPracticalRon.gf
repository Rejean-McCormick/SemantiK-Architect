--# -path=.:alltenses:prelude
concrete DefluensPracticalRon of DefluensPractical =
  open SyntaxRon, ParadigmsRon, Prelude, (L = LexiconRon), (B = BeschRon),
       (M = MorphoRon), (R = ResRon) in {
  flags coding = utf8 ;
  flags unlexer = text ;
  param
    SubjectId = MiraId | LeaId | NoaId | DeviceId | YouId ;
    QualityId = ReadyId | CalmId | AbsentId | AvailableId | TiredId ;
  lincat
    Output = {s : Str} ; Subject = {id : SubjectId} ; Quality = {id : QualityId} ; Kind = N ;
    EventV = V ; ActionV2 = V2 ; ObjectNP = NP ; Place = Adv ; CommandV = V ;
    Polarity = Pol ; TimeRef = Tense ; CountN = N ; Count = Numeral ;
    TimeAnchor = NP ; TimeRelation = Prep ; Modal = {verb : VV ; impersonal : Bool} ; ReportV = VS ;
  lin
    RealizeAttribute x a p t = {s = case t.t of {
      R.RPast => imperfectAttribute (subjectNP x.id) (qualityAP a.id) p ;
      _ => (mkUtt (mkS t p (mkCl (subjectNP x.id) (qualityAP a.id)))).s
    }} ;
    RealizeClass x k p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.id) (SyntaxRon.mkNP k)))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.id) v))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.id) v o))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.id) a))).s} ;
    RealizeDirective v p = {s = (mkUtt p (mkImp v)).s} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense p (mkCl (subjectNP x.id) v))).s} ;
    RealizeTemporalEvent x v r a p t = {s =
      (mkUtt (mkS t p (mkCl (subjectNP x.id) (mkVP (mkVP v) (SyntaxRon.mkAdv r a))))).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (mkS t p (modalCl x.id v m.verb m.impersonal t))).s} ;
    RealizeCountedAction x v n c p t = {s =
      (mkUtt (mkS t p (mkCl (subjectNP x.id) v (SyntaxRon.mkNP c (mkCN n))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS
      (withComma (SyntaxRon.mkAdv if_Subj (mkS presentTense ap (mkCl (subjectNP a.id) av))))
      (mkS ct cp (mkCl (subjectNP c.id) cv)))).s} ;
    RealizeAttribution x v e a ep et p t = {s =
      (mkUtt (mkS t p (mkCl (subjectNP x.id) (reportVP v
        (mkS et ep (mkCl (subjectNP e.id) (qualityAP a.id))))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (mkUtt p (mkImp (mkVP (mkVP v)
      (SyntaxRon.mkAdv if_Subj (mkS presentTense cp (mkCl (subjectNP x.id) ev)))))).s} ;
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
    Guide_Kind = mkN "ghid" "ghizi" masculine ;
    Artist_Kind = mkN "artist" "artiști" masculine ;
    Scientist_Kind = mkN "cercetător" "cercetători" masculine ;
    Work_Event = mkV "lucra" ;
    Walk_Event = L.walk_V ;
    Speak_Event = speak ;
    Arrive_Event = arrive ;
    Return_Event = B.v_besch136 "reveni" ;
    Rest_Event = rest ;
    Function_Event = mkV "funcționa" ;
    Wait_Event = wait ;
    Carry_Action = dirV2 (B.v_besch49 "purta") ;
    Watch_Action = L.watch_V2 ;
    Visit_Action = dirV2 (mkV "vizita") ;
    Book_Object = SyntaxRon.mkNP a_Quant (mkCN book) ;
    Document_Object = SyntaxRon.mkNP a_Quant (mkCN (mkN "document" "documente" neuter)) ;
    Flower_Object = SyntaxRon.mkNP a_Quant (mkCN L.flower_N) ;
    Here_Place = here_Adv ;
    There_Place = there_Adv ;
    InParis_Place = SyntaxRon.mkAdv in_Prep (SyntaxRon.mkNP (mkPN "Paris" Masculine)) ;
    InHouse_Place = SyntaxRon.mkAdv in_Prep (SyntaxRon.mkNP the_Quant (mkCN L.house_N)) ;
    Wait_Command = wait ;
    Walk_Command = L.walk_V ;
    Speak_Command = speak ;
    Wait_Practical_Command = wait ;
    Meeting_Anchor = SyntaxRon.mkNP the_Quant (mkCN (mkN "întâlnire" "întâlniri" feminine)) ;
    After_Relation = after_Prep ;
    Possible_Modal = {verb = can_VV ; impersonal = False} ;
    Obligatory_Modal = let modal : VV = must_VV in
      {verb = modal ** {s = table {R.Indi R.Presn _ _ => "trebuie" ; form => modal.s ! form}} ;
       impersonal = True} ;
    Say_Report = L.say_VS ;
    Book_Noun = book ;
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
      MiraId => SyntaxRon.mkNP (mkPN "Mira" Feminine) ;
      LeaId => SyntaxRon.mkNP (mkPN "Lea" Feminine) ;
      NoaId => SyntaxRon.mkNP (mkPN "Noa" Masculine) ;
      DeviceId => SyntaxRon.mkNP the_Quant (mkCN (mkN "aparat" "aparate" neuter)) ;
      YouId => SyntaxRon.mkNP youSg_Pron
    } ;
    qualityAP : QualityId -> AP = \quality -> case quality of {
      ReadyId => mkAP (mkA "pregătit") ;
      CalmId => mkAP (mkA "calm") ;
      AbsentId => mkAP (mkA "absent") ;
      AvailableId => mkAP (mkA "disponibil") ;
      TiredId => mkAP (mkA "obosit")
    } ;
    speak : V = mkV "vorbi" ;
    arrive : V = let verb : V = mkV "sosi" in
      lin V (verb ** {s = table {R.Indi R.Presn R.Sg R.P3 => "sosește" ; form => verb.s ! form}}) ;
    rest : V = let verb : V = B.mkRVAcc (M.mkV119 "odihni") in
      lin V (verb ** {s = table {R.Indi R.Presn R.Sg R.P3 => "odihnește" ; form => verb.s ! form}}) ;
    wait : V = let verb : V = B.v_besch30 "aștepta" in
      lin V (verb ** {s = table {R.Subjo R.SPres R.Sg R.P2 => "aștepți" ; form => verb.s ! form}}) ;
    book : N = mkN "carte" "cărți" feminine ;
    withComma : Adv -> Adv = \clause -> lin Adv {s = clause.s ++ BIND ++ ","} ;
    imperfectAttribute : NP -> AP -> Pol -> Str = \subject,quality,pol ->
      let agreement = subject.a in
      (subject.s ! R.No).comp ++ (case pol.p of {R.Pos => [] ; R.Neg => "nu"})
        ++ (R.copula.s ! R.Indi R.Imparf agreement.n agreement.p)
        ++ (quality.s ! R.AF agreement.g agreement.n R.Indef R.ANomAcc) ;
    modalVP : VV -> V -> VP = \modal,verb ->
      let complement : VP = mkVP verb in
      lin VP (R.insertSimpObj (\\agreement => "să" ++ R.conjVP complement agreement) (R.useVerb modal)) ;
    modalCl : SubjectId -> V -> VV -> Bool -> Tense -> Cl = \subject,verb,modal,impersonal,time ->
      let
        actor : NP = subjectNP subject ;
        complement : VP = mkVP verb
      in case <impersonal,subject,time.t> of {
        <True,YouId,R.RPast|R.RFut|R.RCond> => lin Cl (R.mkClause [] False {g = R.Masc ; n = R.Sg ; p = R.P3}
          (R.insertSimpObj (\\_ => "să" ++ R.conjVP complement actor.a) (R.useVerb modal))) ;
        _ => mkCl actor (modalVP modal verb)
      } ;
    reportVP : VS -> S -> VP = \verb,statement ->
      lin VP (R.insertExtrapos (\\_ => "că" ++ statement.s ! R.Indic) (R.predV verb)) ;
}

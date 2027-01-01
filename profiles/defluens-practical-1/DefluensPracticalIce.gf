--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalIce of DefluensPractical =
  open SyntaxIce, ParadigmsIce, IrregIce, ResIce, Prelude in {
  flags coding = utf8 ;
  flags unlexer = text ;
  param
    SubjectId = MiraId | DeviceId | YouId ;
    QualityId = ReadyId | TiredId ;
    EventId = ArriveId | ReturnId | RestId | FunctionId | WaitId ;
    CountId = One | Two | Three ;
    OpPol = Affirm | Deny ;
    Moment = Now | Before | Later ;
    Modality = Possible | Required ;
  lincat
    Output = {s : Str} ;
    Subject = SubjectId ;
    Quality = QualityId ;
    Kind = Str ;
    EventV = EventId ;
    ActionV2 = V2 ;
    ObjectNP = Str ;
    Place = Adv ;
    CommandV = V ;
    Polarity = OpPol ;
    TimeRef = Moment ;
    CountN = N ;
    Count = CountId ;
    TimeAnchor = SyntaxIce.NP ;
    TimeRelation = Prep ;
    Modal = Modality ;
    ReportV = VS ;
  lin
    RealizeAttribute x a p t = {s = case <t,p> of { <Now,Affirm> => (mkUtt (mkCl (subject x) (quality a))).s ; <Now,Deny> => (mkUtt (mkS negativePol (mkCl (subject x) (quality a)))).s ; <Before,Affirm> => (mkUtt (mkS pastTense (mkCl (subject x) (quality a)))).s ; _ => (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (quality a)))).s }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <t,p> of { <Later,Affirm> => (mkUtt (mkS futureTense (mkCl (subject x) (mkVP (mkVP (event v)) (ParadigmsIce.mkAdv "aftur"))))).s ; _ => (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (event v)))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (place a)))).s} ;
    RealizeDirective v p = {s = case p of { Affirm => (mkUtt (mkImp (directive v))).s ; Deny => (mkUtt negativePol (mkImp (directive v))).s }} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense (pol p) (mkCl (subject x) (event v)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (mkVP (mkVP (event v)) (SyntaxIce.mkAdv (ParadigmsIce.mkPrep "eftir" accusative) ((anchor a))))))).s} ;
    RealizeModalEvent x v m p t = {s = case m of { Possible => (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (mkVP (mkVV IrregIce.geta_V) (mkVP (mkVP (lin V ((event v) ** {s = table {VInf voice => (event v).s ! VSup voice ; f => (event v).s ! f}}))) (ParadigmsIce.mkAdv "aftur")))))).s ; Required => (mkUtt (mkS (tense t) (pol p) (mkCl (mkNP youSg_Pron) (mkVP must_VV (mkVP (event v)))))).s }} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (action v) (mkNP (number c) (mkCN (book n)))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (lin Utt {s = (SyntaxIce.mkAdv if_Subj (mkS presentTense (pol ap) (mkCl (subject a) (event av)))).s ++ BIND ++ "," ++ (mkS (tense ct) (pol cp) (mkCl (subject c) (event cv))).s}).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (report v) (lin S {s = that_Subj.s ++ (mkS (tense et) (pol ep) (mkCl (subject e) (quality a))).s})))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (lin Utt {s = (SyntaxIce.mkAdv if_Subj (mkS presentTense (pol cp) (mkCl (subject x) (event ev)))).s ++ BIND ++ "," ++ (mkUtt (pol p) (mkImp (directive v))).s}).s} ;
    Mira_Subject = MiraId ;
    Lea_Subject = MiraId ;
    Noa_Subject = MiraId ;
    Device_Subject = DeviceId ;
    You_Subject = YouId ;
    Ready_Quality = ReadyId ;
    Calm_Quality = ReadyId ;
    Absent_Quality = ReadyId ;
    Available_Quality = ReadyId ;
    Tired_Quality = TiredId ;
    Work_Event = FunctionId ;
    Walk_Event = RestId ;
    Speak_Event = RestId ;
    Arrive_Event = ArriveId ;
    Return_Event = ReturnId ;
    Rest_Event = RestId ;
    Function_Event = FunctionId ;
    Wait_Event = WaitId ;
    Carry_Action = (mkV2 IrregIce.bera_V) ;
    Watch_Action = (mkV2 IrregIce.bera_V) ;
    Visit_Action = (mkV2 IrregIce.bera_V) ;
    Here_Place = SyntaxIce.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "hús" neuter))) ;
    There_Place = SyntaxIce.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "hús" neuter))) ;
    InParis_Place = SyntaxIce.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "hús" neuter))) ;
    InHouse_Place = SyntaxIce.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "hús" neuter))) ;
    Wait_Command = (lin V (IrregIce.bíða_V ** {s = table {VImp Active Sg => "bíddu" ; f => IrregIce.bíða_V.s ! f}})) ;
    Walk_Command = (lin V (IrregIce.bíða_V ** {s = table {VImp Active Sg => "bíddu" ; f => IrregIce.bíða_V.s ! f}})) ;
    Speak_Command = (lin V (IrregIce.bíða_V ** {s = table {VImp Active Sg => "bíddu" ; f => IrregIce.bíða_V.s ! f}})) ;
    Wait_Practical_Command = (lin V (IrregIce.bíða_V ** {s = table {VImp Active Sg => "bíddu" ; f => IrregIce.bíða_V.s ! f}})) ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "fundur" "fundar" "fundir" masculine)) ;
    After_Relation = after_Prep ;
    Possible_Modal = Possible ;
    Obligatory_Modal = Required ;
    Say_Report = (mkVS (mkV "segja" "segi" "sagði" "sagður")) ;
    Book_Noun = (mkN "bók" "bókar" "bækur" feminine) ;
    One_Count = One ;
    Two_Count = Two ;
    Three_Count = Three ;
    Positive_Polarity = Affirm ;
    Negative_Polarity = Deny ;
    Present_Time = Now ;
    Past_Time = Before ;
    Future_Time = Later ;
    Guide_Kind = nonExist ;
    Artist_Kind = nonExist ;
    Scientist_Kind = nonExist ;
    Book_Object = nonExist ;
    Document_Object = nonExist ;
    Flower_Object = nonExist ;
  oper
    subject : SubjectId -> SyntaxIce.NP = \k -> case k of {
      MiraId => (mkNP (lin PN {s = table {ResIce.Nom => "Míra" ; _ => "Míru"} ; g = feminine})) ;
      DeviceId => (mkNP the_Quant (mkCN (mkN "tæki" neuter))) ;
      YouId => mkNP youSg_Pron
    } ;
    quality : QualityId -> AP = \k -> case k of {
      ReadyId => (mkAP (mkA "tilbúinn")) ;
      TiredId => (mkAP (mkA "þreyttur"))
    } ;
    event : EventId -> V = \k -> case k of {
      ArriveId => IrregIce.koma_V ;
      ReturnId => IrregIce.snúa_V ;
      RestId => (mkV "hvílast") ;
      WaitId => (lin V (IrregIce.bíða_V ** {s = table {VImp Active Sg => "bíddu" ; f => IrregIce.bíða_V.s ! f}})) ;
      FunctionId => (mkV "virka" "virka" "virkaði" "virkaður")
    } ;
    pol : OpPol -> Pol = \k -> case k of {
      Affirm => positivePol ;
      Deny => negativePol
    } ;
    tense : Moment -> SyntaxIce.Tense = \k -> case k of {
      Now => presentTense ;
      Before => pastTense ;
      Later => futureTense
    } ;
    number : CountId -> Numeral = \k -> case k of {
      One => n1_Numeral ;
      Two => n2_Numeral ;
      Three => n3_Numeral
    } ;
    place : Adv -> Adv = \x -> x ;
    report : VS -> VS = \x -> x ;
    directive : V -> V = \x -> x ;
    action : V2 -> V2 = \x -> x ;
    book : N -> N = \x -> x ;
    anchor : SyntaxIce.NP -> SyntaxIce.NP = \x -> x ;
    relation : Prep -> Prep = \x -> x ;
}

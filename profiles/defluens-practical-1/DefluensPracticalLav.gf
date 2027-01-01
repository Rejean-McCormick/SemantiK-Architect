--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalLav of DefluensPractical =
  open SyntaxLav, ParadigmsLav, ResLav, Prelude in {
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
    TimeAnchor = NP ;
    TimeRelation = Prep ;
    Modal = Modality ;
    ReportV = V ;
  lin
    RealizeAttribute x a p t = {s = case <t,p> of { <Now,Affirm> => (mkUtt (mkCl (subject x) (quality a))).s ; <Now,Deny> => (mkUtt (mkS negativePol (mkCl (subject x) (quality a)))).s ; <Before,Affirm> => (mkUtt (mkS pastTense (mkCl (subject x) (quality a)))).s ; _ => (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (quality a)))).s }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <t,p> of { <Later,Affirm> => (mkUtt (mkS futureTense (mkCl (subject x) (event v)))).s ; _ => (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (event v)))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (place a)))).s} ;
    RealizeDirective v p = {s = case p of { Affirm => (mkUtt (mkImp (directive v))).s ; Deny => (mkUtt negativePol (mkImp (directive v))).s }} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense (pol p) (mkCl (subject x) (event v)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (mkVP (mkVP (event v)) (SyntaxLav.mkAdv (relation r) ((anchor a))))))).s} ;
    RealizeModalEvent x v m p t = {s = case m of { Possible => (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (mkVP can_VV (mkVP (event v)))))).s ; Required => (lin Utt {s = youSg_Pron.s ! dative ++ (event v).s ! (pol p).p ! ResLav.VDeb}).s }} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (action v) (mkNP (number c) (mkCN (book n)))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (lin Utt {s = (SyntaxLav.mkAdv if_Subj (mkS presentTense (pol ap) (mkCl (subject a) (event av)))).s ++ BIND ++ "," ++ (mkS (tense ct) (pol cp) (mkCl (subject c) (event cv))).s}).s} ;
    RealizeAttribution x v e a ep et p t = {s = (lin Utt {s = (mkS (tense t) (pol p) (mkCl (subject x) (report v))).s ++ BIND ++ "," ++ that_Subj.s ++ (mkS (tense et) (pol ep) (mkCl (subject e) (quality a))).s}).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (lin Utt {s = (SyntaxLav.mkAdv if_Subj (mkS presentTense (pol cp) (mkCl (subject x) (event ev)))).s ++ BIND ++ "," ++ (mkUtt (pol p) (mkImp (directive v))).s}).s} ;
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
    Carry_Action = (mkV2 (mkV "nest" "nesu" "nesu")) ;
    Watch_Action = (mkV2 (mkV "nest" "nesu" "nesu")) ;
    Visit_Action = (mkV2 (mkV "nest" "nesu" "nesu")) ;
    Here_Place = SyntaxLav.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "māja"))) ;
    There_Place = SyntaxLav.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "māja"))) ;
    InParis_Place = SyntaxLav.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "māja"))) ;
    InHouse_Place = SyntaxLav.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "māja"))) ;
    Wait_Command = (mkV "gaidīt" third_conjugation) ;
    Walk_Command = (mkV "gaidīt" third_conjugation) ;
    Speak_Command = (mkV "gaidīt" third_conjugation) ;
    Wait_Practical_Command = (mkV "gaidīt" third_conjugation) ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "sanāksme")) ;
    After_Relation = after_Prep ;
    Possible_Modal = Possible ;
    Obligatory_Modal = Required ;
    Say_Report = (mkV "sacīt" third_conjugation) ;
    Book_Noun = (mkN "grāmata") ;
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
    subject : SubjectId -> NP = \k -> case k of {
      MiraId => (mkNP (mkPN "Mira")) ;
      DeviceId => (mkNP the_Quant (mkCN (mkN "ierīce"))) ;
      YouId => mkNP youSg_Pron
    } ;
    quality : QualityId -> AP = \k -> case k of {
      ReadyId => (mkAP (mkA "gatavs")) ;
      TiredId => (mkAP (mkA "nogurusi"))
    } ;
    event : EventId -> V = \k -> case k of {
      ArriveId => (mkV "ierasties" "ierodos" "ierados") ;
      ReturnId => (mkV "atgriezties" "atgriežos" "atgriezos") ;
      RestId => (mkV "atpūsties" "atpūšos" "atpūtos") ;
      WaitId => (mkV "gaidīt" third_conjugation) ;
      FunctionId => (mkV "darboties" second_conjugation)
    } ;
    pol : OpPol -> Pol = \k -> case k of {
      Affirm => positivePol ;
      Deny => negativePol
    } ;
    tense : Moment -> SyntaxLav.Tense = \k -> case k of {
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
    report : V -> V = \x -> x ;
    directive : V -> V = \x -> x ;
    action : V2 -> V2 = \x -> x ;
    book : N -> N = \x -> x ;
    anchor : NP -> NP = \x -> x ;
    relation : Prep -> Prep = \x -> x ;
}

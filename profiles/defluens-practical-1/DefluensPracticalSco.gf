--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalSco of DefluensPractical =
  open SyntaxSco, ParadigmsSco, Prelude in {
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
    ReportV = VS ;
  lin
    RealizeAttribute x a p t = {s = case <t,p> of { <Now,Affirm> => (mkUtt (mkCl (subject x) (quality a))).s ; <Now,Deny> => (mkUtt (mkS negativePol (mkCl (subject x) (quality a)))).s ; <Before,Affirm> => (mkUtt (mkS pastTense (mkCl (subject x) (quality a)))).s ; _ => (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (quality a)))).s }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <t,p> of { <Later,Affirm> => (mkUtt (mkS futureTense (mkCl (subject x) (event v)))).s ; _ => (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (event v)))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (place a)))).s} ;
    RealizeDirective v p = {s = case p of { Affirm => (mkUtt (mkImp (directive v))).s ; Deny => (lin Utt {s = "dinna" ++ (mkUtt (mkImp (directive v))).s}).s }} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense (pol p) (mkCl (subject x) (event v)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (mkVP (mkVP (event v)) (SyntaxSco.mkAdv (mkPrep "efter") ((anchor a))))))).s} ;
    RealizeModalEvent x v m p t = {s = case m of { Possible => (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (mkVP can_VV (mkVP (event v)))))).s ; Required => (lin Utt {s = "ye" ++ (case p of { Affirm => "maun" ; Deny => "maunna" }) ++ (mkUtt (mkImp (event v))).s}).s }} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (action v) (mkNP (number c) (mkCN (book n)))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS (lin Adv {s = (SyntaxSco.mkAdv if_Subj (mkS presentTense (pol ap) (mkCl (subject a) (event av)))).s ++ BIND ++ ","}) (mkS (tense ct) (pol cp) (mkCl (subject c) (event cv))))).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (report v) (mkS (tense et) (pol ep) (mkCl (subject e) (quality a)))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (lin Utt {s = (SyntaxSco.mkAdv if_Subj (mkS presentTense (pol cp) (mkCl (subject x) (event ev)))).s ++ BIND ++ "," ++ (case p of { Affirm => (mkUtt (mkImp (directive v))).s ; Deny => (lin Utt {s = "dinna" ++ (mkUtt (mkImp (directive v))).s}).s })}).s} ;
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
    Carry_Action = (mkV2 "cairry") ;
    Watch_Action = (mkV2 "cairry") ;
    Visit_Action = (mkV2 "cairry") ;
    Here_Place = SyntaxSco.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "house"))) ;
    There_Place = SyntaxSco.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "house"))) ;
    InParis_Place = SyntaxSco.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "house"))) ;
    InHouse_Place = SyntaxSco.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "house"))) ;
    Wait_Command = (mkV "wait") ;
    Walk_Command = (mkV "wait") ;
    Speak_Command = (mkV "wait") ;
    Wait_Practical_Command = (mkV "wait") ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "meeting")) ;
    After_Relation = after_Prep ;
    Possible_Modal = Possible ;
    Obligatory_Modal = Required ;
    Say_Report = (mkVS (mkV "say" "said" "said")) ;
    Book_Noun = (mkN "buik") ;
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
      DeviceId => (mkNP the_Quant (mkCN (mkN "device"))) ;
      YouId => mkNP youSg_Pron
    } ;
    quality : QualityId -> AP = \k -> case k of {
      ReadyId => (mkAP (mkA "ready")) ;
      TiredId => (mkAP (mkA "weary"))
    } ;
    event : EventId -> V = \k -> case k of {
      ArriveId => (mkV "arrive" "arrives" "arrived" "arrived" "arrivin") ;
      ReturnId => (mkV "return" "returns" "returned" "returned" "returnin") ;
      RestId => (mkV "rest") ;
      WaitId => (mkV "wait") ;
      FunctionId => (mkV "wirk" "wrocht" "wrocht")
    } ;
    pol : OpPol -> Pol = \k -> case k of {
      Affirm => positivePol ;
      Deny => negativePol
    } ;
    tense : Moment -> SyntaxSco.Tense = \k -> case k of {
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
    anchor : NP -> NP = \x -> x ;
    relation : Prep -> Prep = \x -> x ;
}

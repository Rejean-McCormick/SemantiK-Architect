--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalPol of DefluensPractical =
  open SyntaxPol, ParadigmsPol, MorphoPol, ResPol, LexiconPol, Prelude in {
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
    RealizeEvent x v p t = {s = case <t,p> of { <Later,Affirm> => (mkUtt (mkS futureTense anteriorAnt (mkCl (subject x) (event v)))).s ; _ => (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (event v)))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (place a)))).s} ;
    RealizeDirective v p = {s = case p of { Affirm => (mkUtt (mkImp (directive v))).s ; Deny => (mkUtt negativePol (mkImp (directive v))).s }} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense (pol p) (mkCl (subject x) (event v)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (lin Utt {s = (mkS (tense t) (pol p) (mkCl (subject x) (event v))).s ++ (SyntaxPol.mkAdv (relation r) ((anchor a))).s}).s} ;
    RealizeModalEvent x v m p t = {s = case m of { Possible => (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (mkVP can_VV (mkVP (event v)))))).s ; Required => (mkUtt (mkS (tense t) (pol p) (mkCl (lin NP {nom = [] ; voc = youSg_Pron.voc ; dep = youSg_Pron.dep ; gn = youSg_Pron.gn ; p = youSg_Pron.p}) (mkVP must_VV (mkVP (event v)))))).s }} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (action v) (mkNP (number c) (mkCN (book n)))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (lin Utt {s = (SyntaxPol.mkAdv if_Subj (mkS presentTense (pol ap) (mkCl (subject a) (event av)))).s ++ BIND ++ "," ++ (mkS (tense ct) (pol cp) (mkCl (subject c) (event cv))).s}).s} ;
    RealizeAttribution x v e a ep et p t = {s = (lin Utt {s = (mkS (tense t) (pol p) (mkCl (subject x) (report v))).s ++ BIND ++ "," ++ "że" ++ (mkS (tense et) (pol ep) (mkCl (subject e) (quality a))).s}).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (lin Utt {s = (SyntaxPol.mkAdv if_Subj (mkS presentTense (pol cp) (mkCl (subject x) (event ev)))).s ++ BIND ++ "," ++ (mkUtt (pol p) (mkImp (directive v))).s}).s} ;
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
    Carry_Action = (dirV2 (mkMonoVerb "nieść" conj31 Imperfective)) ;
    Watch_Action = (dirV2 (mkMonoVerb "nieść" conj31 Imperfective)) ;
    Visit_Action = (dirV2 (mkMonoVerb "nieść" conj31 Imperfective)) ;
    Here_Place = SyntaxPol.mkAdv in_Prep (mkNP the_Quant (mkCN LexiconPol.house_N)) ;
    There_Place = SyntaxPol.mkAdv in_Prep (mkNP the_Quant (mkCN LexiconPol.house_N)) ;
    InParis_Place = SyntaxPol.mkAdv in_Prep (mkNP the_Quant (mkCN LexiconPol.house_N)) ;
    InHouse_Place = SyntaxPol.mkAdv in_Prep (mkNP the_Quant (mkCN LexiconPol.house_N)) ;
    Wait_Command = (mkItVerb (mkMonoVerb "czekać" conj98 Imperfective)) ;
    Walk_Command = (mkItVerb (mkMonoVerb "czekać" conj98 Imperfective)) ;
    Speak_Command = (mkItVerb (mkMonoVerb "czekać" conj98 Imperfective)) ;
    Wait_Practical_Command = (mkItVerb (mkMonoVerb "czekać" conj98 Imperfective)) ;
    Meeting_Anchor = mkNP the_Quant (mkCN (MorphoPol.mkN (mkNTable0402 "spotkanie") Neut)) ;
    After_Relation = after_Prep ;
    Possible_Modal = Possible ;
    Obligatory_Modal = Required ;
    Say_Report = (mkMonoVerb "mówić" conj72 Imperfective) ;
    Book_Noun = LexiconPol.book_N ;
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
      MiraId => (mkNP (mkPN "Mira" mkNTable0180 FemSg)) ;
      DeviceId => (mkNP the_Quant (mkCN (ParadigmsPol.mkN "urządzenie"))) ;
      YouId => mkNP youSg_Pron
    } ;
    quality : QualityId -> AP = \k -> case k of {
      ReadyId => (mkAP (mkCompAdj "gotowy")) ;
      TiredId => (mkAP (mkCompAdj "zmęczony"))
    } ;
    event : EventId -> V = \k -> case k of {
      ArriveId => (mkItVerb (mkMonoVerb "przyjść" conj41 Perfective)) ;
      ReturnId => (mkItVerb (mkMonoVerb "wrócić" conj72 Perfective)) ;
      RestId => (mkItVerb (mkMonoVerb "odpoczywać" conj98 Imperfective)) ;
      WaitId => (mkItVerb (mkMonoVerb "czekać" conj98 Imperfective)) ;
      FunctionId => (mkItVerb (mkMonoVerb "działać" conj98 Imperfective))
    } ;
    pol : OpPol -> Pol = \k -> case k of {
      Affirm => positivePol ;
      Deny => negativePol
    } ;
    tense : Moment -> SyntaxPol.Tense = \k -> case k of {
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

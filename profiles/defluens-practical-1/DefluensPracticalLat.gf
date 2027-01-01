--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalLat of DefluensPractical =
  open SyntaxLat, ParadigmsLat, IrregLat, ResLat, Prelude in {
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
    RealizeDirective v p = {s = case p of { Affirm => (mkUtt (lin Imp {s = table {Pos => (directive v).imp ; _ => (directive v).imp}})).s ; Deny => (mkUtt (lin Imp {s = table {Pos => table {VImp1 singular => IrregLat.not8want_V.imp ! VImp1 singular ++ (directive v).inf ! VInfActPres ; _ => (directive v).imp ! VImp1 plural} ; _ => (directive v).imp}})).s }} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS anteriorAnt (pol p) (mkCl (subject x) (event v)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (mkVP (mkVP (event v)) (SyntaxLat.mkAdv (relation r) ((anchor a))))))).s} ;
    RealizeModalEvent x v m p t = {s = case m of { Possible => (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (mkVP (mkVV IrregLat.can_V True) (mkVP (event v)))))).s ; Required => (mkUtt (mkS (tense t) (pol p) (mkCl (mkNP youSg_Pron) (mkVP must_VV (mkVP (event v)))))).s }} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS (tense t) (pol p) (mkCl (subject x) (action v) (mkNP (number c) (mkCN (book n)))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (lin Utt {s = (SyntaxLat.mkAdv if_Subj (mkS presentTense (pol ap) (mkCl (subject a) (event av)))).s ! Posit ++ BIND ++ "," ++ (mkUtt (mkS (tense ct) (pol cp) (mkCl (subject c) (event cv)))).s}).s} ;
    RealizeAttribution x v e a ep et p t = {s = (lin Utt {s = (mkUtt (subject x)).s ++ combineNounPhrase (subject e) ! PronNonDrop ! APostN ! DPreN ! acc ++ (case ep of { Affirm => [] ; Deny => "non" }) ++ (quality a).s ! Ag (subject e).g (subject e).n acc ++ IrregLat.be_V.inf ! VInfActPres ++ (case p of { Affirm => [] ; Deny => "non" }) ++ (report v).act ! VAct VSim (VPres VInd) (subject x).n (subject x).p}).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (lin Utt {s = (SyntaxLat.mkAdv if_Subj (mkS presentTense (pol cp) (mkCl (subject x) (event ev)))).s ! Posit ++ BIND ++ "," ++ (case p of { Affirm => (mkUtt (lin Imp {s = table {Pos => (directive v).imp ; _ => (directive v).imp}})).s ; Deny => (mkUtt (lin Imp {s = table {Pos => table {VImp1 singular => IrregLat.not8want_V.imp ! VImp1 singular ++ (directive v).inf ! VInfActPres ; _ => (directive v).imp ! VImp1 plural} ; _ => (directive v).imp}})).s })}).s} ;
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
    Carry_Action = (mkV2 "portare") ;
    Watch_Action = (mkV2 "portare") ;
    Visit_Action = (mkV2 "portare") ;
    Here_Place = SyntaxLat.mkAdv (mkPrep "in" abl) (mkNP the_Quant (mkCN (lin N {g = feminine ; s = table {Sg => table {Abl => "domo" ; c => (mkN "domus" "domus" feminine).s ! Sg ! c} ; n => (mkN "domus" "domus" feminine).s ! n}}))) ;
    There_Place = SyntaxLat.mkAdv (mkPrep "in" abl) (mkNP the_Quant (mkCN (lin N {g = feminine ; s = table {Sg => table {Abl => "domo" ; c => (mkN "domus" "domus" feminine).s ! Sg ! c} ; n => (mkN "domus" "domus" feminine).s ! n}}))) ;
    InParis_Place = SyntaxLat.mkAdv (mkPrep "in" abl) (mkNP the_Quant (mkCN (lin N {g = feminine ; s = table {Sg => table {Abl => "domo" ; c => (mkN "domus" "domus" feminine).s ! Sg ! c} ; n => (mkN "domus" "domus" feminine).s ! n}}))) ;
    InHouse_Place = SyntaxLat.mkAdv (mkPrep "in" abl) (mkNP the_Quant (mkCN (lin N {g = feminine ; s = table {Sg => table {Abl => "domo" ; c => (mkN "domus" "domus" feminine).s ! Sg ! c} ; n => (mkN "domus" "domus" feminine).s ! n}}))) ;
    Wait_Command = (mkV "exspectare") ;
    Walk_Command = (mkV "exspectare") ;
    Speak_Command = (mkV "exspectare") ;
    Wait_Practical_Command = (mkV "exspectare") ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "conventus" "conventus" masculine)) ;
    After_Relation = after_Prep ;
    Possible_Modal = Possible ;
    Obligatory_Modal = Required ;
    Say_Report = (mkV "dicere" "dico" "dixi" "dictum") ;
    Book_Noun = (mkN "liber" "libri" masculine) ;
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
      MiraId => (mkNP (mkPN (mkN "Mira") singular)) ;
      DeviceId => (mkNP the_Quant (mkCN (mkN "machina"))) ;
      YouId => mkNP youSg_Pron
    } ;
    quality : QualityId -> AP = \k -> case k of {
      ReadyId => (mkAP (mkA "paratus")) ;
      TiredId => (mkAP (mkA "fessus"))
    } ;
    event : EventId -> V = \k -> case k of {
      ArriveId => (mkV "advenere" "adveno" "adveni" "adventum") ;
      ReturnId => (mkV "revenire" "revenio" "reveni" "reventum") ;
      RestId => (mkV "quiescere" "quiesco" "quievi" "quietum") ;
      WaitId => (mkV "exspectare") ;
      FunctionId => (mkV "operari")
    } ;
    pol : OpPol -> Pol = \k -> case k of {
      Affirm => positivePol ;
      Deny => negativePol
    } ;
    tense : Moment -> SyntaxLat.Tense = \k -> case k of {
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

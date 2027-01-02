--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalPes of DefluensPractical =
  open SyntaxPes, ParadigmsPes, Prelude, ResPes in {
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
    RealizeAttribute x a p t = {s = case <t,p> of { <Now,Affirm> => (mkUtt (mkCl (prSubject x) (prQuality a))).s ; <Now,Deny> => (mkUtt (mkS negativePol (mkCl (prSubject x) (prQuality a)))).s ; <Before,Affirm> => (mkUtt (mkS pastTense (mkCl (prSubject x) (prQuality a)))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prQuality a)))).s }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <t,p> of { <Later,Affirm> => (mkUtt (mkS futureTense (mkCl (prSubject x) (mkV "باز" (mkV "گشتن" "گرد"))))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prEvent v)))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prPlace a)))).s} ;
    RealizeDirective v p = {s = case p of { Affirm => (mkUtt (mkImp (prDirective v))).s ; Deny => (mkUtt negativePol (mkImp (prDirective v))).s }} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense (prPol p) (mkCl (prSubject x) (prEvent v)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP (mkVP (prEvent v)) (SyntaxPes.mkAdv (prRelation r) ((prAnchor a))))) )).s} ;
    RealizeModalEvent x v m p t = {s = case <m,p,t> of {
      <Possible,_,Now> => (lin Utt {s =
        (mkUtt (mkS (prPol p) (mkCl (prSubject x) (mkV "توانستن" "توان")))).s ++ (prEvent v).s ! VAor Pos (prSubject x).a}).s ;
      <Required,Affirm,Now> => (mkUtt (mkCl (prSubject x) (mkVP must_VV (mkVP (prEvent v))))).s ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prAction v) (mkNP (prNumber c) (mkCN (prBook n)))) )).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS (lin Adv {s = if_Subj.s ++ (mkS presentTense (prPol ap) (mkCl (prSubject a) (prEvent av))).s ! subjunctive ++ BIND ++ "،"}) (mkS (prTense ct) (prPol cp) (mkCl (prSubject c) (prEvent cv))))).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prReport v) (mkS (prTense et) (prPol ep) (mkCl (prSubject e) (prQuality a)))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (mkUtt (prPol p) (mkImp (mkVP (mkVP (prDirective v)) (lin Adv {s = if_Subj.s ++ (mkS presentTense (prPol cp) (mkCl (prSubject x) (prEvent ev))).s ! subjunctive ++ BIND ++ "،"})))).s} ;
    Mira_Subject = MiraId ;
    Lea_Subject = variants {} ;
    Noa_Subject = variants {} ;
    Device_Subject = DeviceId ;
    You_Subject = YouId ;
    Ready_Quality = ReadyId ;
    Calm_Quality = variants {} ;
    Absent_Quality = variants {} ;
    Available_Quality = variants {} ;
    Tired_Quality = TiredId ;
    Work_Event = variants {} ;
    Walk_Event = variants {} ;
    Speak_Event = variants {} ;
    Arrive_Event = ArriveId ;
    Return_Event = ReturnId ;
    Rest_Event = RestId ;
    Function_Event = FunctionId ;
    Wait_Event = WaitId ;
    Carry_Action = (mkV2 (mkV "حمل" doVerb) (mkPrep "")) ;
    Watch_Action = variants {} ;
    Visit_Action = variants {} ;
    Here_Place = variants {} ;
    There_Place = variants {} ;
    InParis_Place = variants {} ;
    InHouse_Place = SyntaxPes.mkAdv in_Prep (mkNP the_Quant (mkCN (ParadigmsPes.mkN "خانه"))) ;
    Wait_Command = variants {} ;
    Walk_Command = variants {} ;
    Speak_Command = variants {} ;
    Wait_Practical_Command = (mkV "صبر" doVerb) ;
    Meeting_Anchor = mkNP the_Quant (mkCN (ParadigmsPes.mkN "جلسه")) ;
    After_Relation = after_Prep ;
    Possible_Modal = Possible ;
    Obligatory_Modal = Required ;
    Say_Report = (mkVS indicative (mkV "گفتن" "گوی")) ;
    Book_Noun = (ParadigmsPes.mkN "کتاب") ;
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
    prSubject : SubjectId -> NP = \k -> case k of {
      MiraId => (mkNP (mkPN "میرا" human)) ;
      DeviceId => (mkNP the_Quant (mkCN (ParadigmsPes.mkN "دستگاه"))) ;
      YouId => mkNP youSg_Pron
    } ;
    prQuality : QualityId -> AP = \k -> case k of {
      ReadyId => (mkAP (mkA "آماده")) ;
      TiredId => (mkAP (mkA "خسته"))
    } ;
    prEvent : EventId -> SyntaxPes.V = \k -> case k of {
      ArriveId => (mkV "رسیدن") ;
      ReturnId => (mkV "بازگشتن" "بازگرد") ;
      RestId => (mkV "استراحت" doVerb) ;
      WaitId => (mkV "صبر" doVerb) ;
      FunctionId => (mkV "کار" doVerb)
    } ;
    prPol : OpPol -> SyntaxPes.Pol = \k -> case k of {
      Affirm => positivePol ;
      Deny => negativePol
    } ;
    prTense : Moment -> SyntaxPes.Tense = \k -> case k of {
      Now => presentTense ;
      Before => pastTense ;
      Later => futureTense
    } ;
    prNumber : CountId -> Numeral = \k -> case k of {
      One => n1_Numeral ;
      Two => n2_Numeral ;
      Three => n3_Numeral
    } ;
    prPlace : Adv -> Adv = \x -> x ;
    prReport : VS -> VS = \x -> x ;
    prDirective : V -> SyntaxPes.V = \x -> x ;
    prAction : V2 -> V2 = \x -> x ;
    prBook : N -> N = \x -> x ;
    prAnchor : NP -> NP = \x -> x ;
    prRelation : Prep -> Prep = \x -> x ;
}

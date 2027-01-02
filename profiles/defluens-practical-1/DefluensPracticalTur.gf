--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalTur of DefluensPractical =
  open SyntaxTur, ParadigmsTur, ResTur, Prelude in {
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
    Place = NP ;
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
    RealizeAttribute x a p t = {s = case <t,p> of { <Now,Affirm> => (mkUtt (mkCl (prSubject x) (prQuality a))).s ; <Now,Deny> => (lin Utt {s = (mkUtt (mkCl (prSubject x) (prQuality a))).s ++ "değil"}).s ; <Before,Affirm> => (mkUtt (mkS pastTense (mkCl (prSubject x) (prQuality a)))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prQuality a)))).s }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <t,p> of { <Later,Affirm> => (mkUtt (mkS futureTense (mkCl (prSubject x) (prEvent v)))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prEvent v)))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = case t of {
      Now => (mkUtt (prSubject x)).s ++ (prPlace a).s ! Loc ++ case p of {Affirm => [] ; Deny => "değil"} ;
      _ => nonExist
    }} ;
    RealizeDirective v p = {s = case p of { Affirm => (mkUtt (mkImp (prDirective v))).s ; Deny => (mkUtt negativePol (mkImp (prDirective v))).s }} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense (prPol p) (mkCl (prSubject x) (prEvent v)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP (mkVP (prEvent v)) (SyntaxTur.mkAdv (prRelation r) ((prAnchor a))))) )).s} ;
    RealizeModalEvent x v m p t = {s = case <m,v,p,t> of {
      <Possible,ReturnId,Affirm,Now> => (mkUtt (mkCl (prSubject x) (mkV "dönebilmek"))).s ;
      <Possible,ReturnId,Deny,Now> => (mkUtt (mkS negativePol (mkCl (prSubject x) (mkV "dönemek")))).s ;
      <Required,WaitId,Affirm,Now> => (lin Utt {s = (prSubject x).s ! Nom ++ (prEvent v).s ++ "zorundasın"}).s ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prAction v) (SyntaxTur.mkNP (prNumber c) (mkCN (prBook n)))) )).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS (lin Adv {s = "Eğer" ++ (mkS presentTense (prPol ap) (mkCl (prSubject a) (prEvent av))).s ++ BIND ++ "se" ++ BIND ++ ","}) (mkS (prTense ct) (prPol cp) (mkCl (prSubject c) (prEvent cv))))).s} ;
    RealizeAttribution x v e a ep et p t = {s = case <et,ep> of { <Now,Affirm> => (lin Utt {s = (mkUtt (prSubject x)).s ++ (prSubject e).s ! Gen ++ (prQuality a).s ! Sg ! Nom ++ "olduğunu" ++ (mkVP (prReport v)).s ! Perf ! VFin (prTense t).t Simul (prPol p).p (prSubject x).a}).s ; _ => nonExist }} ;
    RealizeConditionalDirective v x ev p cp = {s = (mkUtt (prPol p) (mkImp (mkVP (mkVP (prDirective v)) (lin Adv {s = "Eğer" ++ (mkS presentTense (prPol cp) (mkCl (prSubject x) (prEvent ev))).s ++ BIND ++ "se" ++ BIND ++ ","})))).s} ;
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
    Carry_Action = (mkV2 (mkV "taşımak") (lin Prep {s = []; c = Nom})) ;
    Watch_Action = variants {} ;
    Visit_Action = variants {} ;
    Here_Place = variants {} ;
    There_Place = variants {} ;
    InParis_Place = variants {} ;
    InHouse_Place = SyntaxTur.mkNP the_Quant (mkCN (mkN "ev")) ;
    Wait_Command = variants {} ;
    Walk_Command = variants {} ;
    Speak_Command = variants {} ;
    Wait_Practical_Command = (mkV "beklemek") ;
    Meeting_Anchor = SyntaxTur.mkNP the_Quant (mkCN (mkN "toplantı")) ;
    After_Relation = after_Prep ;
    Possible_Modal = Possible ;
    Obligatory_Modal = Required ;
    Say_Report = (mkV "söylemek") ;
    Book_Noun = (mkN "kitap") ;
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
      MiraId => (SyntaxTur.mkNP (mkPN "Mira")) ;
      DeviceId => (SyntaxTur.mkNP the_Quant (mkCN (mkN "cihaz"))) ;
      YouId => SyntaxTur.mkNP youSg_Pron
    } ;
    prQuality : QualityId -> AP = \k -> case k of {
      ReadyId => (mkAP (mkA "hazır")) ;
      TiredId => (mkAP (mkA "yorgun"))
    } ;
    prEvent : EventId -> SyntaxTur.V = \k -> case k of {
      ArriveId => (mkV "gelmek" SgSylConIrreg) ;
      ReturnId => (mkV "dönmek") ;
      RestId => (mkV "dinlenmek") ;
      WaitId => (mkV "beklemek") ;
      FunctionId => (mkV "çalışmak")
    } ;
    prPol : OpPol -> SyntaxTur.Pol = \k -> case k of {
      Affirm => positivePol ;
      Deny => negativePol
    } ;
    prTense : Moment -> SyntaxTur.Tense = \k -> case k of {
      Now => presentTense ;
      Before => pastTense ;
      Later => futureTense
    } ;
    prNumber : CountId -> Numeral = \k -> case k of {
      One => n1_Numeral ;
      Two => n2_Numeral ;
      Three => n3_Numeral
    } ;
    prPlace : NP -> NP = \x -> x ;
    prReport : V -> SyntaxTur.V = \x -> x ;
    prDirective : V -> SyntaxTur.V = \x -> x ;
    prAction : V2 -> V2 = \x -> x ;
    prBook : N -> N = \x -> x ;
    prAnchor : NP -> NP = \x -> x ;
    prRelation : Prep -> Prep = \x -> x ;
}

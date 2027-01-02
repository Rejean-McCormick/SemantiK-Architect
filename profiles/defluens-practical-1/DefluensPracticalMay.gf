--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalMay of DefluensPractical =
  open SyntaxMay, ParadigmsMay, ParamMay, Prelude in {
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
    RealizeAttribute x a p t = {s = case <a,t,p> of { <_,Now,Affirm> => (mkUtt (mkCl (prSubject x) (prQuality a))).s ; <_,Now,Deny> => (mkUtt (mkS negativePol (mkCl (prSubject x) (prQuality a)))).s ; <TiredId,Before,Affirm> => (mkUtt (mkS pastTense (mkCl (prSubject x) (mkAP (mkA "letih ketika itu"))))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prQuality a)))).s }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <t,p> of { <Later,Affirm> => (mkUtt (mkS futureTense (mkCl (prSubject x) (prEvent v)))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prEvent v)))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prPlace a)))).s} ;
    RealizeDirective v p = {s = case p of { Affirm => (mkUtt (mkImp (prDirective v))).s ; Deny => (mkUtt negativePol (mkImp (prDirective v))).s }} ;
    RealizeCompletedEvent x v p = {s = case <v,p> of {
      <ArriveId,Affirm> => (mkUtt (mkS pastTense (mkCl (prSubject x) (mkV "telah tiba" NoPrefix)))).s ;
      <ArriveId,Deny> => (mkUtt (mkS negativePol (mkCl (prSubject x)
        (mkVP (mkVP (prEvent v)) (ParadigmsMay.mkAdv "ketika itu"))))).s ;
      _ => nonExist
    }} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP (mkVP (prEvent v)) (SyntaxMay.mkAdv (prRelation r) ((prAnchor a))))) )).s} ;
    RealizeModalEvent x v m p t = {s = case <m,p,t> of {
      <Possible,_,Now> => (mkUtt (mkS (prPol p) (mkCl (prSubject x) (mkVP can_VV (mkVP (prEvent v)))))).s ;
      <Required,Affirm,Now> => (mkUtt (mkCl (prSubject x) (mkVP (mkVV "mesti") (mkVP (prEvent v))))).s ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s =
      let cl : SyntaxMay.Cl = mkCl (prSubject x) (prAction v) (mkNP (prNumber c) (mkCN (prBook n))) in
      case <t,p> of {
        <Before,Affirm> => (mkUtt (mkS (mkTemp presentTense anteriorAnt) positivePol cl)).s ;
        <Before,Deny> => nonExist ;
        _ => (mkUtt (mkS (prTense t) (prPol p) cl)).s
      }
    } ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS (lin Adv {s = (SyntaxMay.mkAdv if_Subj (mkS presentTense (prPol ap) (mkCl (prSubject a) (prEvent av)))).s ++ BIND ++ ","}) (mkS (prTense ct) (prPol cp) (mkCl (prSubject c) (prEvent cv))))).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP (mkVP (prReport v)) (lin Adv {s = (mkS (prTense et) (prPol ep) (mkCl (prSubject e) (prQuality a))).s}))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (lin Utt {s = (SyntaxMay.mkAdv if_Subj (mkS presentTense (prPol cp) (mkCl (prSubject x) (prEvent ev)))).s ++ BIND ++ "," ++ (mkUtt (prPol p) (mkImp (prDirective v))).s}).s} ;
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
    Carry_Action = (mkV2 "bawa") ;
    Watch_Action = variants {} ;
    Visit_Action = variants {} ;
    Here_Place = variants {} ;
    There_Place = variants {} ;
    InParis_Place = variants {} ;
    InHouse_Place = SyntaxMay.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "rumah"))) ;
    Wait_Command = variants {} ;
    Walk_Command = variants {} ;
    Speak_Command = variants {} ;
    Wait_Practical_Command = (lin V {s = table VForm {_ => "tunggu"}}) ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "mesyuarat")) ;
    After_Relation = after_Prep ;
    Possible_Modal = Possible ;
    Obligatory_Modal = Required ;
    Say_Report = (mkV "mengatakan bahawa" NoPrefix) ;
    Book_Noun = (mkN "buku") ;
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
      MiraId => (mkNP (mkPN "Mira")) ;
      DeviceId => (mkNP the_Quant (mkCN (mkN "peranti"))) ;
      YouId => mkNP youSg_Pron
    } ;
    prQuality : QualityId -> AP = \k -> case k of {
      ReadyId => (mkAP (mkA "bersedia")) ;
      TiredId => (mkAP (mkA "letih"))
    } ;
    prEvent : EventId -> SyntaxMay.V = \k -> case k of {
      ArriveId => (mkV "tiba" NoPrefix) ;
      ReturnId => (mkV "kembali" NoPrefix) ;
      RestId => (mkV "rehat") ;
      WaitId => (mkV "menunggu" NoPrefix) ;
      FunctionId => (mkV "berfungsi" NoPrefix)
    } ;
    prPol : OpPol -> SyntaxMay.Pol = \k -> case k of {
      Affirm => positivePol ;
      Deny => negativePol
    } ;
    prTense : Moment -> SyntaxMay.Tense = \k -> case k of {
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
    prReport : V -> SyntaxMay.V = \x -> x ;
    prDirective : V -> SyntaxMay.V = \x -> x ;
    prAction : V2 -> V2 = \x -> x ;
    prBook : N -> N = \x -> x ;
    prAnchor : NP -> NP = \x -> x ;
    prRelation : Prep -> Prep = \x -> x ;
}

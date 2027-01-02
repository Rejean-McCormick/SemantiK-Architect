--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalKor of DefluensPractical =
  open SyntaxKor, ParadigmsKor, ParamKor, Prelude in {
  flags coding = utf8 ;
  flags unlexer = text ;
  param
    SubjectId = MiraId | DeviceId | YouId ;
    QualityId = ReadyId | TiredId ;
    EventId = ArriveId | ReturnId | RestId | FunctionId | WaitId ;
    ActionId = CarryId ;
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
    ActionV2 = ActionId ;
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
    RealizeAttribute x a p t = {s = case <a,t,p> of { <_,Now,Affirm> => (mkUtt (mkCl (prSubject x) (prQuality a))).s ; <ReadyId,Now,Deny> => (mkUtt (mkS negativePol (mkCl (prSubject x) (mkAP (mkA "준비되다"))))).s ; <TiredId,Before,Affirm> => (mkUtt (mkS pastTense (mkCl (prSubject x) (mkAP (mkA "피곤했다" "피곤했어요" "피곤했습니다" "피곤했던"))))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prQuality a)))).s }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <v,t,p> of { <ReturnId,Later,Affirm> => (mkUtt (mkS futureTense (mkCl (prSubject x) (mkV "돌아올 것이다" "돌아올 거예요" "돌아올 겁니다" "돌아올")))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prEvent v)))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP (mkVP (mkV "있다")) (prPlace a))))).s} ;
    RealizeDirective v p = {s = case p of { Affirm => (lin Utt {s = (prDirective v).s ! VStem Pos ++ BIND ++ "십시오"}).s ; Deny => (lin Utt {s = (prDirective v).s ! VStem Pos ++ BIND ++ "지 마십시오"}).s }} ;
    RealizeCompletedEvent x v p = {s = case <v,p> of {
      <ArriveId,Affirm> => (mkUtt (mkCl (prSubject x) (mkV "도착했다" "도착했어요" "도착했습니다" "도착한"))).s ;
      <ArriveId,Deny> => (mkUtt (mkCl (prSubject x) (mkV "도착하지 않았다" "도착하지 않았어요" "도착하지 않았습니다" "도착하지 않은"))).s ;
      _ => nonExist
    }} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP (mkVP (prEvent v)) (SyntaxKor.mkAdv (prRelation r) (prAnchor a)))) )).s} ;
    RealizeModalEvent x v m p t = {s = case <m,v,p,t> of {
      <Possible,ReturnId,Affirm,Now> => (mkUtt (mkCl (prSubject x) (mkV "돌아올 수 있다" "돌아올 수 있어요" "돌아올 수 있습니다" "돌아올 수 있는"))).s ;
      <Possible,ReturnId,Deny,Now> => (mkUtt (mkCl (prSubject x) (mkV "돌아올 수 없다" "돌아올 수 없어요" "돌아올 수 없습니다" "돌아올 수 없는"))).s ;
      <Required,WaitId,Affirm,Now> => "기다려야 합니다" ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <p,t> of {
      <Deny,Before> | <Deny,Later> => nonExist ;
      _ => (mkUtt (mkS (prPol p) (mkCl (prSubject x) (prAction v t) (mkNP (prNumber c) (mkCN (prBook n)))))).s
    }} ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS (lin Adv {s = (mkS presentTense (prPol ap) (mkCl (prSubject a) (prEvent av))).s ! WithConj ++ BIND ++ "면"}) (mkS (prTense ct) (prPol cp) (mkCl (prSubject c) (prEvent cv))))).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP (mkVP (prReport v)) (lin Adv {s = (mkS (prTense et) (prPol ep) (mkCl (prSubject e) (prQuality a))).s ! Statement Plain ++ BIND ++ "고"}))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (lin Utt {s = (mkS presentTense (prPol cp) (mkCl (prSubject x) (prEvent ev))).s ! WithConj ++ BIND ++ "면" ++ (prDirective v).s ! VStem Pos ++ BIND ++ (case p of {Affirm => "십시오" ; Deny => "지 마십시오"})}).s} ;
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
    Carry_Action = CarryId ;
    Watch_Action = variants {} ;
    Visit_Action = variants {} ;
    Here_Place = variants {} ;
    There_Place = variants {} ;
    InParis_Place = variants {} ;
    InHouse_Place = SyntaxKor.mkAdv to_Prep (mkNP the_Quant (mkCN (mkN "집"))) ;
    Wait_Command = variants {} ;
    Walk_Command = variants {} ;
    Speak_Command = variants {} ;
    Wait_Practical_Command = (mkV "기다리다" "기다리세요" "기다립니다" "기다리는") ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "회의")) ;
    After_Relation = mkPrep "후에" False ;
    Possible_Modal = Possible ;
    Obligatory_Modal = Required ;
    Say_Report = (mkV "말하다") ;
    Book_Noun = (mkN "책" "권") ;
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
      MiraId => (mkNP (mkPN "미라")) ;
      DeviceId => (mkNP the_Quant (mkCN (mkN "장치"))) ;
      YouId => mkNP youSg_Pron
    } ;
    prQuality : QualityId -> AP = \k -> case k of {
      ReadyId => (mkAP (mkA "준비됐다" "준비됐어요" "준비됐습니다" "준비된")) ;
      TiredId => (mkAP (mkA "피곤하다"))
    } ;
    prEvent : EventId -> SyntaxKor.V = \k -> case k of {
      ArriveId => (mkV "도착하다") ;
      ReturnId => (mkV "돌아오다") ;
      RestId => (mkV "쉬다") ;
      WaitId => (mkV "기다리다" "기다리세요" "기다립니다" "기다리는") ;
      FunctionId => (mkV "작동하다")
    } ;
    prPol : OpPol -> SyntaxKor.Pol = \k -> case k of {
      Affirm => positivePol ;
      Deny => negativePol
    } ;
    prTense : Moment -> SyntaxKor.Tense = \k -> case k of {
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
    prReport : V -> SyntaxKor.V = \x -> x ;
    prDirective : V -> SyntaxKor.V = \x -> x ;
    prAction : ActionId -> Moment -> V2 = \v,t -> case <v,t> of {
      <CarryId,Now> => mkV2 "나르다" ;
      <CarryId,Before> => mkV2 (mkV "날랐다" "날랐어요" "날랐습니다" "나른") ;
      <CarryId,Later> => mkV2 (mkV "나를 것이다" "나를 거예요" "나를 겁니다" "나를")
    } ;
    prBook : N -> N = \x -> x ;
    prAnchor : NP -> NP = \x -> x ;
    prRelation : Prep -> Prep = \x -> x ;
}

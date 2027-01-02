--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalTha of DefluensPractical =
  open SyntaxTha, ParadigmsTha, Prelude, ParamX in {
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
    RealizeAttribute x a p t = {s = case <t,p> of { <Now,Affirm> => (mkUtt (mkCl (prSubject x) (prQuality a))).s ; <Now,Deny> => (mkUtt (mkS negativePol (mkCl (prSubject x) (prQuality a)))).s ; <Before,Affirm> => (mkUtt (mkS pastTense (mkCl (prSubject x) (mkVP (mkVP (prQuality a)) (ParadigmsTha.mkAdv "ตอนนั้น"))))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prQuality a)))).s }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <v,t,p> of { <ReturnId,Later,Affirm> => (mkUtt (mkS futureTense (mkCl (prSubject x) (mkV "จะกลับมา")))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prEvent v)))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prPlace a)))).s} ;
    RealizeDirective v p = {s = case p of { Affirm => (lin Utt {s = (mkVP (prDirective v)).s ! Pos}).s ; Deny => (mkUtt negativePol (mkImp (prDirective v))).s }} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense (prPol p) (mkCl (prSubject x) (mkVP (mkVP (prEvent v)) (ParadigmsTha.mkAdv "แล้ว"))))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP (mkVP (prEvent v)) (SyntaxTha.mkAdv (prRelation r) ((prAnchor a))))) )).s} ;
    RealizeModalEvent x v m p t = {s = case m of { Possible => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP can_VV (mkVP (prEvent v)))))).s ; Required => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP must_VV (mkVP (prEvent v)))))).s }} ;
    RealizeCountedAction x v n c p t = {s =
      let action : V2 = case t of {
            Later => lin V2 ((prAction v) ** {s1 = "จะ"}) ;
            _ => prAction v
          } ;
          vp : VP = mkVP action (mkNP (prNumber c) (mkCN (prBook n))) ;
          timed : VP = case t of {
            Before => mkVP vp (ParadigmsTha.mkAdv "ตอนนั้น") ;
            _ => vp
          }
      in (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) timed))).s
    } ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS (SyntaxTha.mkAdv if_Subj (mkS presentTense (prPol ap) (mkCl (prSubject a) (prEvent av)))) (mkS (prTense ct) (prPol cp) (mkCl (prSubject c) (lin V ((prEvent cv) ** {s1 = "ก็"})))))).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prReport v) (mkS (prTense et) (prPol ep) (mkCl (prSubject e) (prQuality a)))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (lin Utt {s = (SyntaxTha.mkAdv if_Subj (mkS presentTense (prPol cp) (mkCl (prSubject x) (prEvent ev)))).s ++ "ก็" ++ (case p of {Affirm => (mkVP (prDirective v)).s ! Pos ; Deny => (mkUtt negativePol (mkImp (prDirective v))).s})}).s} ;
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
    Carry_Action = (mkV2 "ถือ") ;
    Watch_Action = variants {} ;
    Visit_Action = variants {} ;
    Here_Place = variants {} ;
    There_Place = variants {} ;
    InParis_Place = variants {} ;
    InHouse_Place = SyntaxTha.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "บ้าน" "หลัง"))) ;
    Wait_Command = variants {} ;
    Walk_Command = variants {} ;
    Speak_Command = variants {} ;
    Wait_Practical_Command = (mkV "รอ") ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "การประชุม")) ;
    After_Relation = after_Prep ;
    Possible_Modal = Possible ;
    Obligatory_Modal = Required ;
    Say_Report = (mkVS (mkV "พูด")) ;
    Book_Noun = (mkN "หนังสือ" "เล่ม") ;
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
      MiraId => (mkNP (mkPN "มีรา")) ;
      DeviceId => (mkNP (mkN "อุปกรณ์" "ชิ้น")) ;
      YouId => mkNP youSg_Pron
    } ;
    prQuality : QualityId -> AP = \k -> case k of {
      ReadyId => (mkAP (mkA "พร้อม")) ;
      TiredId => (mkAP (mkA "เหนื่อย"))
    } ;
    prEvent : EventId -> SyntaxTha.V = \k -> case k of {
      ArriveId => (mkV "มาถึง") ;
      ReturnId => (mkV "กลับมา") ;
      RestId => (mkV "พัก") ;
      WaitId => (mkV "รอ") ;
      FunctionId => (mkV "ทำงาน")
    } ;
    prPol : OpPol -> SyntaxTha.Pol = \k -> case k of {
      Affirm => positivePol ;
      Deny => negativePol
    } ;
    prTense : Moment -> SyntaxTha.Tense = \k -> case k of {
      Now => presentTense ;
      Before => pastTense ;
      Later => futureTense
    } ;
    prNumber : CountId -> Numeral = \k -> case k of {
      One => lin Numeral {s = "หนึ่ง"} ;
      Two => n2_Numeral ;
      Three => n3_Numeral
    } ;
    prPlace : Adv -> Adv = \x -> x ;
    prReport : VS -> VS = \x -> x ;
    prDirective : V -> SyntaxTha.V = \x -> x ;
    prAction : V2 -> V2 = \x -> x ;
    prBook : N -> N = \x -> x ;
    prAnchor : NP -> NP = \x -> x ;
    prRelation : Prep -> Prep = \x -> x ;
}

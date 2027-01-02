--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalJpn of DefluensPractical =
  open SyntaxJpn, ParadigmsJpn, Prelude, ResJpn in {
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
    RealizeAttribute x a p t = {s = case <t,p> of { <Now,Affirm> => (mkUtt (mkCl (prSubject x) (prQuality a))).s ! Wa ! Plain ; <Now,Deny> => (mkUtt (mkS negativePol (mkCl (prSubject x) (prQuality a)))).s ! Wa ! Plain ; <Before,Affirm> => (mkUtt (mkS pastTense (mkCl (prSubject x) (prQuality a)))).s ! Wa ! Plain ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prQuality a)))).s ! Wa ! Plain }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <t,p> of { <Later,Affirm> => (mkUtt (mkS futureTense (mkCl (prSubject x) (mkVP (mkVP (prEvent v)) (ParadigmsJpn.mkAdv "これから"))))).s ! Wa ! Plain ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prEvent v)))).s ! Wa ! Plain }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP (mkVP (mkV "いる" gr2)) (prPlace a))))).s ! Wa ! Plain} ;
    RealizeDirective v p = {s = case p of { Affirm => (mkImp (prDirective v)).s ! Resp ! ResJpn.Pos ++ "ください" ; Deny => (mkImp (prDirective v)).s ! Resp ! ResJpn.Neg ++ "ください" }} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense (prPol p) (mkCl (prSubject x) (prEvent v)))).s ! Wa ! Plain} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP (mkVP (prEvent v)) (SyntaxJpn.mkAdv (prRelation r) ((prAnchor a))))) )).s ! Wa ! Plain} ;
    RealizeModalEvent x v m p t = {s = case <m,p,t> of {
      <Possible,_,Now> => (mkUtt (mkS (prPol p) (mkCl (prSubject x) (mkVP can_VV (mkVP (prEvent v)))))).s ! Wa ! Plain ;
      <Required,Affirm,Now> => (mkUtt (mkCl (mkVP must_VV (mkVP (prEvent v))))).s ! Wa ! Plain ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s =
      let vp : SyntaxJpn.VP = mkVP (prAction v) (SyntaxJpn.mkNP (prNumber c) (mkCN (prBook n))) ;
          timed : SyntaxJpn.VP = case t of {Later => mkVP vp (ParadigmsJpn.mkAdv "これから") ; _ => vp}
      in (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) timed))).s ! Wa ! Plain
    } ;
    RealizeCondition a av ap c cv cp ct = {s = (mkS presentTense (prPol ap) (mkCl (prSubject a) (prEvent av))).ba ! Ga ! Plain ++ "、" ++ (mkS (prTense ct) (prPol cp) (mkCl (prSubject c) (prEvent cv))).s ! Ga ! Plain} ;
    RealizeAttribution x v e a ep et p t = {s = (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prReport v))).subj ! Wa ! Plain ++ (prSubject e).s ! Plain ++ "の" ++ (mkS (prTense et) (prPol ep) (mkCl (prSubject e) (prQuality a))).pred ! Plain ++ "と" ++ (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prReport v))).pred ! Plain} ;
    RealizeConditionalDirective v x ev p cp = {s = (mkS presentTense (prPol cp) (mkCl (prSubject x) (prEvent ev))).ba ! Ga ! Plain ++ "、" ++ (mkImp (prDirective v)).s ! Resp ! (prPol p).b ++ "ください"} ;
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
    Carry_Action = (mkV2 "運ぶ") ;
    Watch_Action = variants {} ;
    Visit_Action = variants {} ;
    Here_Place = variants {} ;
    There_Place = variants {} ;
    InParis_Place = variants {} ;
    InHouse_Place = SyntaxJpn.mkAdv in_Prep (SyntaxJpn.mkNP the_Quant (mkCN (mkN "家" inanimate "軒"))) ;
    Wait_Command = variants {} ;
    Walk_Command = variants {} ;
    Speak_Command = variants {} ;
    Wait_Practical_Command = (mkV "待つ") ;
    Meeting_Anchor = SyntaxJpn.mkNP the_Quant (mkCN (mkN "会議")) ;
    After_Relation = after_Prep ;
    Possible_Modal = Possible ;
    Obligatory_Modal = Required ;
    Say_Report = (mkV "言う" gr1) ;
    Book_Noun = (mkN "本" inanimate "冊") ;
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
      MiraId => (SyntaxJpn.mkNP (mkPN "ミラ")) ;
      DeviceId => (SyntaxJpn.mkNP the_Quant (mkCN (mkN "装置"))) ;
      YouId => SyntaxJpn.mkNP youSg_Pron
    } ;
    prQuality : QualityId -> AP = \k -> case k of {
      ReadyId => (mkAP (mkA "準備ができている" "準備ができた")) ;
      TiredId => (mkAP (mkA "疲れている" "疲れた"))
    } ;
    prEvent : EventId -> SyntaxJpn.V = \k -> case k of {
      ArriveId => (mkV "到着する" suru) ;
      ReturnId => (mkV "戻る") ;
      RestId => (mkV "休む") ;
      WaitId => (mkV "待つ") ;
      FunctionId => (mkV "動く")
    } ;
    prPol : OpPol -> SyntaxJpn.Pol = \k -> case k of {
      Affirm => positivePol ;
      Deny => negativePol
    } ;
    prTense : Moment -> SyntaxJpn.Tense = \k -> case k of {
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
    prReport : V -> SyntaxJpn.V = \x -> x ;
    prDirective : V -> SyntaxJpn.V = \x -> x ;
    prAction : V2 -> V2 = \x -> x ;
    prBook : N -> N = \x -> x ;
    prAnchor : NP -> NP = \x -> x ;
    prRelation : Prep -> Prep = \x -> x ;
}

--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalPnb of DefluensPractical =
  open SyntaxPnb, ParadigmsPnb, MorphoPnb, ResPnb, Prelude in {
  flags coding = utf8 ;
  flags unlexer = text ;
  param
    SubjectId = MiraId | DeviceId | YouId ;
    QualityId = ReadyId | TiredId ;
    EventId = ArriveId | ReturnId | RestId | FunctionId | WaitId ;
    CountId = PrOne | PrTwo | PrThree ;
    OpPol = PrAffirm | PrDeny ;
    Moment = PrNow | PrBefore | PrLater ;
    Modality = PrPossible | PrRequired ;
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
    TimeAnchor = SyntaxPnb.NP ;
    TimeRelation = Prep ;
    Modal = Modality ;
    ReportV = V ;
  lin
    RealizeAttribute x a p t = {s = case <t,p> of { <PrNow,PrAffirm> => (mkUtt (mkCl (prSubject x) (prQuality a))).s ; <PrNow,PrDeny> => (mkUtt (mkS negativePol (mkCl (prSubject x) (prQuality a)))).s ; <PrBefore,PrAffirm> => (mkUtt (mkS pastTense (mkCl (prSubject x) (prQuality a)))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prQuality a)))).s }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <t,p> of { <PrLater,PrAffirm> => (mkUtt (mkS futureTense (mkCl (prSubject x) (prEvent v)))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prEvent v)))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prPlace a)))).s} ;
    RealizeDirective v p = {s = imperative (prDirective v) p} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense (prPol p) (mkCl (prSubject x) (prEvent v)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkCl (prSubject x) (mkVP (mkVP (prEvent v)) (SyntaxPnb.mkAdv (prRelation r) ((prAnchor a)))))).s} ;
    RealizeModalEvent x v m p t = {s = case <m,t> of {
      <PrPossible,PrNow> => (lin Utt {s = (mkUtt (prSubject x)).s ++ (prEvent v).s ! Root ++ (case p of {PrAffirm => [] ; PrDeny => "نہیں"}) ++ (mkV "سکنا").s ! VF Imperf Pers3_Near Sg Fem ++ copula CPresent Sg Pers3_Near Fem}).s ;
      <PrRequired,PrNow> => case p of {PrAffirm => (lin Utt {s = "تینوں" ++ (prEvent v).s ! Inf ++ "چاہیدا اے"}).s ; PrDeny => nonExist} ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prAction v) (mkNP (prNumber c) (mkCN (prBook n)))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (lin Utt {s = (SyntaxPnb.mkAdv if_Subj (mkS (mkCl (prSubject a) (prEvent av)))).s ! Masc ++ BIND ++ "،" ++ "تاں" ++ (mkUtt (mkCl (prSubject c) (prEvent cv))).s}).s} ;
    RealizeAttribution x v e a ep et p t = {s = (lin Utt {s = (mkUtt (mkCl (prSubject x) (prReport v))).s ++ "کہ" ++ (mkUtt (mkCl (prSubject e) (prQuality a))).s}).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (lin Utt {s = (SyntaxPnb.mkAdv if_Subj (mkS (prPol cp) (mkCl (prSubject x) (prEvent ev)))).s ! Masc ++ BIND ++ "،" ++ "تاں" ++ imperative (prDirective v) p}).s} ;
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
    Work_Event = FunctionId ;
    Walk_Event = variants {} ;
    Speak_Event = variants {} ;
    Arrive_Event = ArriveId ;
    Return_Event = ReturnId ;
    Rest_Event = RestId ;
    Function_Event = FunctionId ;
    Wait_Event = WaitId ;
    Carry_Action = (mkV2 "چکنا") ;
    Watch_Action = variants {} ;
    Visit_Action = variants {} ;
    Here_Place = SyntaxPnb.mkAdv in_Prep (mkNP the_Quant (mkCN (lin N (mkN02 "گھر")))) ;
    There_Place = SyntaxPnb.mkAdv in_Prep (mkNP the_Quant (mkCN (lin N (mkN02 "گھر")))) ;
    InParis_Place = SyntaxPnb.mkAdv in_Prep (mkNP the_Quant (mkCN (lin N (mkN02 "گھر")))) ;
    InHouse_Place = SyntaxPnb.mkAdv in_Prep (mkNP the_Quant (mkCN (lin N (mkN02 "گھر")))) ;
    Wait_Command = variants {} ;
    Walk_Command = variants {} ;
    Speak_Command = variants {} ;
    Wait_Practical_Command = (mkV "اڈیکنا") ;
    Meeting_Anchor = mkNP the_Quant (mkCN (lin N (mkN04 "ملاقات"))) ;
    After_Relation = after_Prep ;
    Possible_Modal = PrPossible ;
    Obligatory_Modal = PrRequired ;
    Say_Report = (mkV "کہنا") ;
    Book_Noun = (lin N (mkN04 "کتاب")) ;
    One_Count = PrOne ;
    Two_Count = PrTwo ;
    Three_Count = PrThree ;
    Positive_Polarity = PrAffirm ;
    Negative_Polarity = PrDeny ;
    Present_Time = PrNow ;
    Past_Time = PrBefore ;
    Future_Time = PrLater ;
    Guide_Kind = nonExist ;
    Artist_Kind = nonExist ;
    Scientist_Kind = nonExist ;
    Book_Object = nonExist ;
    Document_Object = nonExist ;
    Flower_Object = nonExist ;
  oper
    imperative : V -> OpPol -> Str = \v,p -> case p of { PrAffirm => (lin Utt {s = v.s ! Root}).s ; PrDeny => (lin Utt {s = "نہ" ++ v.s ! Root}).s } ;
    prSubject : SubjectId -> SyntaxPnb.NP = \k -> case k of {
      MiraId => (mkNP (mkPN "میرا" feminine)) ;
      DeviceId => (mkNP the_Quant (mkCN (lin N (mkN01 "آلہ")))) ;
      YouId => mkNP youSg_Pron
    } ;
    prQuality : QualityId -> SyntaxPnb.AP = \k -> case k of {
      ReadyId => (mkAP (lin A (mkAdj3 "تیار"))) ;
      TiredId => (mkAP (lin A (mkAdj3 "تھکی")))
    } ;
    prEvent : EventId -> V = \k -> case k of {
      ArriveId => (mkV "آنا") ;
      ReturnId => (compoundV "واپس" (mkV "آنا")) ;
      RestId => (compoundV "آرام" (mkV "کرنا")) ;
      WaitId => (mkV "اڈیکنا") ;
      FunctionId => (compoundV "کم" (mkV "کرنا"))
    } ;
    prPol : OpPol -> Pol = \k -> case k of {
      PrAffirm => positivePol ;
      PrDeny => negativePol
    } ;
    prTense : Moment -> SyntaxPnb.Tense = \k -> case k of {
      PrNow => presentTense ;
      PrBefore => pastTense ;
      PrLater => futureTense
    } ;
    prNumber : CountId -> Numeral = \k -> case k of {
      PrOne => n1_Numeral ;
      PrTwo => n2_Numeral ;
      PrThree => n3_Numeral
    } ;
    prPlace : Adv -> Adv = \x -> x ;
    prReport : V -> V = \x -> x ;
    prDirective : V -> V = \x -> x ;
    prAction : V2 -> V2 = \x -> x ;
    prBook : N -> N = \x -> x ;
    prAnchor : NP -> SyntaxPnb.NP = \x -> x ;
    prRelation : Prep -> Prep = \x -> x ;
}

--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalAra of DefluensPractical =
  open SyntaxAra, ParadigmsAra, ResAra, Prelude in {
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
    TimeAnchor = SyntaxAra.NP ;
    TimeRelation = Prep ;
    Modal = Modality ;
    ReportV = V ;
  lin
    RealizeAttribute x a p t = {s = case <t,p> of { <PrNow,PrAffirm> => (mkUtt (mkCl (prSubject x) (prQuality a))).s ! Masc ; <PrNow,PrDeny> => (mkUtt (mkS negativePol (mkCl (prSubject x) (prQuality a)))).s ! Masc ; <PrBefore,PrAffirm> => (mkUtt (mkS pastTense (mkCl (prSubject x) (prQuality a)))).s ! Masc ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prQuality a)))).s ! Masc }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <t,p> of { <PrLater,PrAffirm> => (mkUtt (mkS futureTense (mkCl (prSubject x) (prEvent v)))).s ! Masc ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prEvent v)))).s ! Masc }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prPlace a)))).s ! Masc} ;
    RealizeDirective v p = {s = imperative (prDirective v) p} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense (prPol p) (mkCl (prSubject x) (prEvent v)))).s ! Masc} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkCl (prSubject x) (mkVP (mkVP (prEvent v)) (SyntaxAra.mkAdv (prRelation r) ((prAnchor a)))))).s ! Masc} ;
    RealizeModalEvent x v m p t = {s = case <m,t> of {
      <PrPossible,PrNow> => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP can_VV (mkVP (prEvent v)))))).s ! Masc ;
      <PrRequired,PrNow> => case p of {PrAffirm => (mkUtt (mkCl (mkNP youSg_Pron) (mkVP (mkVV (lin V (forcePerson (Per3 Masc Sg) (v1 "وجب" va vi)))) (mkVP (prEvent v))))).s ! Masc ; PrDeny => nonExist} ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case c of { PrTwo => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prAction v) (mkNP (lin Det (ResAra.mkDetDecl False "" Dl Indef)) (mkCN (prBook n)))) )).s ! Masc ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prAction v) (mkNP (prNumber c) (mkCN (prBook n)))) )).s ! Masc }} ;
    RealizeCondition a av ap c cv cp ct = {s = (lin Utt {s = table {Masc => (SyntaxAra.mkAdv if_Subj (mkS pastTense (mkCl (prSubject a) (prEvent av)))).s ++ BIND ++ "،" ++ (mkUtt (mkCl (prSubject c) (prEvent cv))).s ! Masc ; Fem => []}}).s ! Masc} ;
    RealizeAttribution x v e a ep et p t = {s = (lin Utt {s = table {Masc => (mkUtt (mkCl (prSubject x) (prReport v))).s ! Masc ++ "إِنَّ" ++ (mkS (mkCl (prSubject e) (prQuality a))).s ! (mkVS (prReport v)).o ; Fem => []}}).s ! Masc} ;
    RealizeConditionalDirective v x ev p cp = {s = (lin Utt {s = table {Masc => (SyntaxAra.mkAdv if_Subj (mkS pastTense (prPol cp) (mkCl (prSubject x) (prEvent ev)))).s ++ BIND ++ "،" ++ imperative (prDirective v) p ; Fem => []}}).s ! Masc} ;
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
    Carry_Action = (mkV2 (v1 "حمل" va vi)) ;
    Watch_Action = variants {} ;
    Visit_Action = variants {} ;
    Here_Place = SyntaxAra.mkAdv in_Prep (mkNP the_Quant (mkCN (brkN "بيت" "فَعل" "فُعُول" masc nohum))) ;
    There_Place = SyntaxAra.mkAdv in_Prep (mkNP the_Quant (mkCN (brkN "بيت" "فَعل" "فُعُول" masc nohum))) ;
    InParis_Place = SyntaxAra.mkAdv in_Prep (mkNP the_Quant (mkCN (brkN "بيت" "فَعل" "فُعُول" masc nohum))) ;
    InHouse_Place = SyntaxAra.mkAdv in_Prep (mkNP the_Quant (mkCN (brkN "بيت" "فَعل" "فُعُول" masc nohum))) ;
    Wait_Command = variants {} ;
    Walk_Command = variants {} ;
    Speak_Command = variants {} ;
    Wait_Practical_Command = (v8 "نظر") ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "اِجتِماع" "اِجتِماعات" masc nohum)) ;
    After_Relation = after_Prep ;
    Possible_Modal = PrPossible ;
    Obligatory_Modal = PrRequired ;
    Say_Report = (v1 "قول" va vu) ;
    Book_Noun = (brkN "كتب" "فِعَال" "فُعُل" masc nohum) ;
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
    imperative : V -> OpPol -> Str = \v,p -> (mkUtt (prPol p) (mkImp v)).s ! Masc ;
    prSubject : SubjectId -> SyntaxAra.NP = \k -> case k of {
      MiraId => (mkNP (lin PN {s = table {Nom|Acc|Gen|Bare|Dat => "ميرا"} ; g = fem ; h = hum})) ;
      DeviceId => (mkNP the_Quant (mkCN (mkN "جِهَاز" "أَجهِزَة" masc nohum))) ;
      YouId => mkNP youSg_Pron
    } ;
    prQuality : QualityId -> SyntaxAra.AP = \k -> case k of {
      ReadyId => (mkAP (mkA "جهز" "فاعِل")) ;
      TiredId => (mkAP (mkA "تعب" "مُفْعَل"))
    } ;
    prEvent : EventId -> V = \k -> case k of {
      ArriveId => (v1 "وصل" va vi) ;
      ReturnId => (v1 "عود" va vu) ;
      RestId => (v10 "روح") ;
      WaitId => (v8 "نظر") ;
      FunctionId => (v1 "عمل" vi va)
    } ;
    prPol : OpPol -> Pol = \k -> case k of {
      PrAffirm => positivePol ;
      PrDeny => negativePol
    } ;
    prTense : Moment -> SyntaxAra.Tense = \k -> case k of {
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
    prAnchor : NP -> SyntaxAra.NP = \x -> x ;
    prRelation : Prep -> Prep = \x -> x ;
}

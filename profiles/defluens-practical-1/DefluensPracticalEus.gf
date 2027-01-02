--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalEus of DefluensPractical =
  open SyntaxEus, ParadigmsEus, ResEus, Prelude in {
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
    TimeAnchor = SyntaxEus.NP ;
    TimeRelation = Prep ;
    Modal = Modality ;
    ReportV = VS ;
  lin
    RealizeAttribute x a p t = {s = case <t,p> of { <PrNow,PrAffirm> => (mkUtt (mkCl (prSubject x) (prQuality a))).s ; <PrNow,PrDeny> => (mkUtt (mkS negativePol (mkCl (prSubject x) (prQuality a)))).s ; <PrBefore,PrAffirm> => (mkUtt (mkS pastTense (mkCl (prSubject x) (prQuality a)))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prQuality a)))).s }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <t,p> of { <PrLater,PrAffirm> => (mkUtt (mkS futureTense (mkCl (prSubject x) (prEvent v)))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prEvent v)))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prPlace a)))).s} ;
    RealizeDirective v p = {s = imperative (prDirective v) p} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense anteriorAnt (prPol p) (mkCl (prSubject x) (prEvent v)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkCl (prSubject x) (mkVP (mkVP (prEvent v)) (SyntaxEus.mkAdv (prRelation r) ((prAnchor a)))))).s} ;
    RealizeModalEvent x v m p t = {s = case <m,t> of {
      <PrPossible,PrNow> => case p of {
        PrAffirm => (lin Utt {s = (mkUtt (prSubject x)).s ++ prPotential v ++ "daiteke"}).s ;
        PrDeny => (mkUtt (prSubject x)).s ++ "ezin" ++ "da" ++ (mkUtt (mkImp (prEvent v))).s
      } ;
      <PrRequired,PrNow> => case p of {PrAffirm => (mkUtt (mkCl (mkNP youSg_Pron) (mkVP must_VV (mkVP (prEvent v))))).s ; PrDeny => nonExist} ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prAction v) (countedBook c n)))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (mkUtt (mkS (lin Adv {s = (SyntaxEus.mkAdv if_Subj (mkS (mkCl (prSubject a) (prEvent av)))).s ++ BIND ++ ","}) (mkS (mkCl (prSubject c) (prEvent cv))))).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkCl (prSubject x) (prReport v) (mkS (mkCl (prSubject e) (prQuality a))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (lin Utt {s = (SyntaxEus.mkAdv if_Subj (mkS (prPol cp) (mkCl (prSubject x) (prEvent ev)))).s ++ BIND ++ "," ++ imperative (prDirective v) p}).s} ;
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
    Carry_Action = (mkV2 "eraman") ;
    Watch_Action = (mkV2 "eraman") ;
    Visit_Action = (mkV2 "eraman") ;
    Here_Place = SyntaxEus.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "etxe"))) ;
    There_Place = SyntaxEus.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "etxe"))) ;
    InParis_Place = SyntaxEus.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "etxe"))) ;
    InHouse_Place = SyntaxEus.mkAdv in_Prep (mkNP the_Quant (mkCN (mkN "etxe"))) ;
    Wait_Command = (mkV "itxaron") ;
    Walk_Command = (mkV "itxaron") ;
    Speak_Command = (mkV "itxaron") ;
    Wait_Practical_Command = (mkV "itxaron") ;
    Meeting_Anchor = mkNP the_Quant (mkCN (mkN "bilera")) ;
    After_Relation = after_Prep ;
    Possible_Modal = PrPossible ;
    Obligatory_Modal = PrRequired ;
    Say_Report = (mkVS "esan") ;
    Book_Noun = (mkN "liburu") ;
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
    imperative : V -> OpPol -> Str = \v,p -> (mkUtt (prPol p) (mkImp v)).s ;
    prSubject : SubjectId -> SyntaxEus.NP = \k -> case k of {
      MiraId => lin NP {s = table {Erg => "Mirak" ; _ => "Mira"} ; agr = Hau ; anim = Anim ; stem = "Mira" ; isDef = True} ;
      DeviceId => (mkNP the_Quant (mkCN (mkN "gailu"))) ;
      YouId => mkNP youSg_Pron
    } ;
    prQuality : QualityId -> Adv = \k -> case k of {
      ReadyId => (ParadigmsEus.mkAdv "prest") ;
      TiredId => (ParadigmsEus.mkAdv "nekatuta")
    } ;
    prEvent : EventId -> V = \k -> case k of {
      ArriveId => (mkV "etorri") ;
      ReturnId => (mkV "itzuli") ;
      RestId => (mkV "atseden" (lin V (mkV2 "hartu"))) ;
      WaitId => (mkV "itxaron") ;
      FunctionId => (lin V (mkV2 "funtzionatu"))
    } ;
    prPol : OpPol -> Pol = \k -> case k of {
      PrAffirm => positivePol ;
      PrDeny => negativePol
    } ;
    prTense : Moment -> SyntaxEus.Tense = \k -> case k of {
      PrNow => presentTense ;
      PrBefore => pastTense ;
      PrLater => futureTense
    } ;
    countedBook : CountId -> N -> SyntaxEus.NP = \c,n -> case c of {
      PrOne => mkNP (prNumber c) (mkCN n) ;
      _ => mkNP (lin Det (indefDet (prNumber c).s Pl)) (mkCN n)
    } ;
    prNumber : CountId -> Numeral = \k -> case k of {
      PrOne => n1_Numeral ;
      PrTwo => n2_Numeral ;
      PrThree => n3_Numeral
    } ;
    prPlace : Adv -> Adv = \x -> x ;
    prReport : VS -> VS = \x -> x ;
    prPotential : EventId -> Str = \v -> case v of {
      ReturnId => "itzul" ; ArriveId => "etor" ; WaitId => "itxaron" ;
      RestId => "atseden har" ; FunctionId => "funtziona"
    } ;
    prDirective : V -> V = \x -> x ;
    prAction : V2 -> V2 = \x -> x ;
    prBook : N -> N = \x -> x ;
    prAnchor : NP -> SyntaxEus.NP = \x -> x ;
    prRelation : Prep -> Prep = \x -> x ;
}

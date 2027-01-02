--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalMlt of DefluensPractical =
  open SyntaxMlt, ParadigmsMlt, DictMlt, ResMlt, Prelude in {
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
    CommandV = {positive, negative : Str} ;
    Polarity = OpPol ;
    TimeRef = Moment ;
    CountN = N ;
    Count = CountId ;
    TimeAnchor = SyntaxMlt.NP ;
    TimeRelation = Prep ;
    Modal = Modality ;
    ReportV = VS ;
  lin
    RealizeAttribute x a p t = {s = case <t,p> of { <PrNow,PrAffirm> => (mkUtt (mkCl (prSubject x) (prQuality a))).s ; <PrNow,PrDeny> => (lin Utt {s = (mkUtt (prSubject x)).s ++ mhux ! AgP3Sg Fem ++ (prQuality a).s ! GSg Fem}).s ; <PrBefore,PrAffirm> => (mkUtt (mkS pastTense (mkCl (prSubject x) (prQuality a)))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prQuality a)))).s }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <t,p> of { <PrLater,PrAffirm> => (mkUtt (mkS futureTense (mkCl (prSubject x) (prEvent v)))).s ; _ => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prEvent v)))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prPlace a)))).s} ;
    RealizeDirective v p = {s = imperative v p} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense (prPol p) (mkCl (prSubject x) (prEvent v)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkCl (prSubject x) (mkVP (mkVP (prEvent v)) (SyntaxMlt.mkAdv (ParadigmsMlt.mkPrep "wara" "wara l-" "wara t-") ((prAnchor a)))))).s} ;
    RealizeModalEvent x v m p t = {s = case <m,t> of {
      <PrPossible,PrNow> => (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (mkVP (lin VV (can_VV ** {s = table {VImpf (AgP3Sg Fem) => {s1 = "tista'" ; s2 = "tistax" ; s3 = "tistax"} ; f => can_VV.s ! f}})) (mkVP (prEvent v)))))).s ;
      <PrRequired,PrNow> => case p of {PrAffirm => (mkUtt (mkCl (SyntaxMlt.mkNP youSg_Pron) (mkVP must_VV (mkVP (prEvent v))))).s ; PrDeny => nonExist} ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS (prTense t) (prPol p) (mkCl (prSubject x) (prAction v) (SyntaxMlt.mkNP (prNumber c) (mkCN (prBook n)))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (lin Utt {s = (SyntaxMlt.mkAdv if_Subj (mkS (mkCl (prSubject a) (prEvent av)))).s ++ BIND ++ "," ++ (mkUtt (mkCl (prSubject c) (prEvent cv))).s}).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkCl (prSubject x) (prReport v) (mkS (mkCl (prSubject e) (prQuality a))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (lin Utt {s = (SyntaxMlt.mkAdv if_Subj (mkS (prPol cp) (mkCl (prSubject x) (prEvent ev)))).s ++ BIND ++ "," ++ imperative v p}).s} ;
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
    Carry_Action = (dirV2 (mkV "ġarr" (ResMlt.mkRoot "ġ-r-r"))) ;
    Watch_Action = variants {} ;
    Visit_Action = variants {} ;
    Here_Place = SyntaxMlt.mkAdv in_Prep (SyntaxMlt.mkNP the_Quant (mkCN (mkN "dar" "djar" ParadigmsMlt.feminine))) ;
    There_Place = SyntaxMlt.mkAdv in_Prep (SyntaxMlt.mkNP the_Quant (mkCN (mkN "dar" "djar" ParadigmsMlt.feminine))) ;
    InParis_Place = SyntaxMlt.mkAdv in_Prep (SyntaxMlt.mkNP the_Quant (mkCN (mkN "dar" "djar" ParadigmsMlt.feminine))) ;
    InHouse_Place = SyntaxMlt.mkAdv in_Prep (SyntaxMlt.mkNP the_Quant (mkCN (mkN "dar" "djar" ParadigmsMlt.feminine))) ;
    Wait_Command = waitCommand ;
    Walk_Command = waitCommand ;
    Speak_Command = waitCommand ;
    Wait_Practical_Command = waitCommand ;
    Meeting_Anchor = SyntaxMlt.mkNP the_Quant (mkCN (mkN "laqgħa" "laqgħat" ParadigmsMlt.feminine)) ;
    After_Relation = after_Prep ;
    Possible_Modal = PrPossible ;
    Obligatory_Modal = PrRequired ;
    Say_Report = (mkVS qal_QWL_1_9357_V) ;
    Book_Noun = (mkN "ktieb" "kotba") ;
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
    imperative : {positive, negative : Str} -> OpPol -> Str = \v,p -> case p of {
      PrAffirm => v.positive ; PrDeny => v.negative
    } ;
    prSubject : SubjectId -> SyntaxMlt.NP = \k -> case k of {
      MiraId => (SyntaxMlt.mkNP (ParadigmsMlt.mkPN "Mira" ParadigmsMlt.feminine)) ;
      DeviceId => (SyntaxMlt.mkNP the_Quant (mkCN (mkN "apparat"))) ;
      YouId => SyntaxMlt.mkNP youSg_Pron
    } ;
    prQuality : QualityId -> SyntaxMlt.AP = \k -> case k of {
      ReadyId => (mkAP (mkA "lest" "lesta" "lesti")) ;
      TiredId => (mkAP (mkA "għajjien" "għajjiena" "għajjenin"))
    } ;
    prEvent : EventId -> V = \k -> case k of {
      ArriveId => (mkV "wasal" (ResMlt.mkRoot "w-s-l")) ;
      ReturnId => (mkV "irritorna") ;
      RestId => (lin V (strah_SRH_8_9746_V ** {s = table {VImpf (AgP3Sg Fem) => {s1 = "tistrieħ" ; s2 = "tistriħ" ; s3 = "tistriħ"} ; f => strah_SRH_8_9746_V.s ! f}})) ;
      WaitId => stenna_'NJ_10_10781_V ;
      FunctionId => (mkV "ħadem" (ResMlt.mkRoot "ħ-d-m"))
    } ;
    prPol : OpPol -> Pol = \k -> case k of {
      PrAffirm => positivePol ;
      PrDeny => negativePol
    } ;
    prTense : Moment -> SyntaxMlt.Tense = \k -> case k of {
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
    prReport : VS -> VS = \x -> x ;
    waitCommand : {positive, negative : Str} = {
      positive = (stenna_'NJ_10_10781_V.s ! VImp Pl).s1 ;
      negative = Predef.tk 1 ((stenna_'NJ_10_10781_V.s ! VImpf (AgP2 Sg)).s1) ++ BIND ++ "iex"
    } ;
    prAction : V2 -> V2 = \x -> x ;
    prBook : N -> N = \x -> x ;
    prAnchor : NP -> SyntaxMlt.NP = \x -> x ;
    prRelation : Prep -> Prep = \x -> x ;
}

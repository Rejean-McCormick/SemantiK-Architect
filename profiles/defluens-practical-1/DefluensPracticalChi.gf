--# -path=.:alltenses:prelude
-- Defluens practical profile, lexical forms from the WordBench pilot.
concrete DefluensPracticalChi of DefluensPractical =
  open SyntaxChi, ParadigmsChi, Prelude, ParamX, ResChi in {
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
    Subject = NP ;
    Quality = SyntaxChi.V ;
    Kind = Str ;
    EventV = {base, inCondition : SyntaxChi.V} ;
    ActionV2 = V2 ;
    ObjectNP = Str ;
    Place = SyntaxChi.NP ;
    CommandV = {positive,negative : V} ;
    Polarity = SyntaxChi.Pol ;
    TimeRef = SyntaxChi.Tense ;
    CountN = N ;
    Count = CountId ;
    TimeAnchor = NP ;
    TimeRelation = Prep ;
    Modal = Modality ;
    ReportV = VS ;
  lin
    RealizeAttribute x a p t = {s = case <t.t,p.p> of { <ResChi.APlain,Pos> => (mkUtt (mkS pastTense (mkCl x a))).s ; <ResChi.APlain,Neg> => (mkUtt (mkS negativePol (mkCl x a))).s ; <ResChi.APerf,Pos> => (mkUtt (mkS pastTense (mkCl x (mkVP (mkVP a) (ParadigmsChi.mkAdv "当时" timeAdvType))))).s ; _ => (mkUtt (mkS t (mkCl x a))).s }} ;
    RealizeClass x k p t = {s = nonExist} ;
    RealizeEvent x v p t = {s = case <t.t,p.p> of { <ResChi.AFut,Pos> => (mkUtt (mkS futureTense (mkCl x v.base))).s ; _ => (mkUtt (mkS t (mkCl x v.base))).s }} ;
    RealizeAction x v o p t = {s = nonExist} ;
    RealizeLocation x a p t = {s = case t.t of {
      APlain => (mkUtt (mkS t p (mkCl x (mkV2 "在") a))).s ;
      _ => nonExist
    }} ;
    RealizeDirective v p = {s = directive v p} ;
    RealizeCompletedEvent x v p = {s = case p.p of {
      Pos => (mkUtt (mkS pastTense (mkCl x v.base))).s ;
      Neg => (mkUtt (mkS negativePol (mkCl x (lin V (v.base ** {neg = "没"}))))).s
    }} ;
    RealizeTemporalEvent x v r a p t = {s = case <p.p,t.t> of { <Pos,APlain> => (mkUtt (mkCl x (mkVP (mkVP v.base) (SyntaxChi.mkAdv (prRelation r) ((prAnchor a)))))).s ; _ => nonExist }} ;
    RealizeModalEvent x v m p t = {s = case <m,p.p,t.t> of {
      <Possible,_,APlain> => (mkUtt (mkS t p (mkCl x (mkVP can_VV (mkVP v.base))))).s ;
      <Required,Pos,APlain> => (mkUtt (mkCl x (mkVP must_VV (mkVP v.base)))).s ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s =
      let cl : SyntaxChi.Cl = mkCl x (prAction v) (SyntaxChi.mkNP (prNumber c) (mkCN (prBook n))) in
      case <p.p,t.t> of {
        <Neg,APerf> => nonExist ;
        _ => (mkUtt (mkS t p cl)).s
      }
    } ;
    RealizeCondition a av ap c cv cp ct = {s = case <ap.p,cp.p,ct.t> of { <Pos,Pos,APlain> => (SyntaxChi.mkAdv if_Subj (mkS pastTense (mkCl a av.inCondition))).s ++ "，" ++ (mkUtt (mkCl c cv.inCondition)).s ; _ => nonExist }} ;
    RealizeAttribution x v e a ep et p t = {s = case <p.p,t.t,ep.p,et.t> of { <Pos,APlain,Pos,APlain> => (mkUtt (mkCl x (prReport v) (mkS pastTense (mkCl e a)))).s ; _ => nonExist }} ;
    RealizeConditionalDirective v x ev p cp = {s = case cp.p of {
      Pos => (SyntaxChi.mkAdv if_Subj (mkS pastTense (mkCl x ev.inCondition))).s ++ "，" ++ directive v p ;
      _ => nonExist
    }} ;
    Mira_Subject = SyntaxChi.mkNP (mkPN "米拉") ;
    Lea_Subject = variants {} ;
    Noa_Subject = variants {} ;
    Device_Subject = SyntaxChi.mkNP (mkN "设备" "台") ;
    You_Subject = SyntaxChi.mkNP youSg_Pron ;
    Ready_Quality = mkV "准备好" "了" [] [] [] "没" ;
    Calm_Quality = variants {} ;
    Absent_Quality = variants {} ;
    Available_Quality = variants {} ;
    Tired_Quality = lin V ((mkVerb "很累" [] [] [] [] "不") ** {sn = "累"}) ;
    Work_Event = variants {} ;
    Walk_Event = variants {} ;
    Speak_Event = variants {} ;
    Arrive_Event = {base = mkV "到达" ; inCondition = mkV "到"} ;
    Return_Event = {base = mkV "回来" ; inCondition = mkV "回来"} ;
    Rest_Event = {base = mkV "休息" ; inCondition = mkV "休息"} ;
    Function_Event = {base = mkV "运转" ; inCondition = mkV "就会运转"} ;
    Wait_Event = {base = mkV "等" ; inCondition = mkV "等"} ;
    Carry_Action = (mkV2 "带") ;
    Watch_Action = variants {} ;
    Visit_Action = variants {} ;
    Here_Place = variants {} ;
    There_Place = variants {} ;
    InParis_Place = variants {} ;
    InHouse_Place = lin NP (ResChi.mkNP
      (SyntaxChi.mkAdv (mkPrep [] "里" placeAdvType) (SyntaxChi.mkNP the_Quant (mkCN (mkN "房子" "间")))).s) ;
    Wait_Command = variants {} ;
    Walk_Command = variants {} ;
    Speak_Command = variants {} ;
    Wait_Practical_Command = {positive = mkV "等等" ; negative = mkV "等"} ;
    Meeting_Anchor = SyntaxChi.mkNP the_Quant (mkCN (mkN "会议")) ;
    After_Relation = after_Prep ;
    Possible_Modal = Possible ;
    Obligatory_Modal = Required ;
    Say_Report = (mkVS (mkV "说")) ;
    Book_Noun = (mkN "书" "本") ;
    One_Count = One ;
    Two_Count = Two ;
    Three_Count = Three ;
    Positive_Polarity = positivePol ;
    Negative_Polarity = negativePol ;
    Present_Time = presentTense ;
    Past_Time = pastTense ;
    Future_Time = futureTense ;
    Guide_Kind = nonExist ;
    Artist_Kind = nonExist ;
    Scientist_Kind = nonExist ;
    Book_Object = nonExist ;
    Document_Object = nonExist ;
    Flower_Object = nonExist ;
  oper
    directive : {positive,negative : V} -> SyntaxChi.Pol -> Str = \v,p -> case p.p of {
      Pos => (mkUtt (mkImp v.positive)).s ;
      Neg => (mkUtt negativePol (lin Imp {s = table {
        Neg => "别" ++ (mkImp v.negative).s ! Pos ;
        Pos => (mkImp v.positive).s ! Pos
      }})).s
    } ;
    prNumber : CountId -> Numeral = \k -> case k of {
      One => n1_Numeral ;
      Two => n2_Numeral ;
      Three => n3_Numeral
    } ;

    prReport : VS -> VS = \x -> x ;
    prAction : V2 -> V2 = \x -> x ;
    prBook : N -> N = \x -> x ;
    prAnchor : NP -> NP = \x -> x ;
    prRelation : Prep -> Prep = \x -> x ;
}

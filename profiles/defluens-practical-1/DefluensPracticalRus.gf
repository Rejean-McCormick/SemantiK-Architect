-- Russian practical constructions extend the six bounded Core operations.
concrete DefluensPracticalRus of DefluensPractical =
  DefluensCoreRus - [Subject, Mira_Subject, Lea_Subject, Noa_Subject,
    EventV, Work_Event, Walk_Event, Speak_Event, RealizeAttribute, RealizeClass,
    RealizeEvent, RealizeAction, RealizeLocation] **
  open SyntaxRus, ParadigmsRus, Prelude, (L = LexiconRus), (R = ResRus), (P = ParamX) in {
  param
    PracticalSubject = Mira | Lea | Noa | Device | Addressee ;
    EventChoice = Work | Walk | Speak | Arrive | Return | Rest | Wait ;
    Countable = Book ;
    Cardinal = One | Two | Three ;
    Anchor = Meeting ;
    Relation = After ;
    Modality = Possibility | Obligation ;
    Reporting = Say ;
  lincat
    Subject = {key : PracticalSubject} ; EventV = {key : EventChoice} ;
    CountN = {key : Countable} ; Count = {key : Cardinal} ;
    TimeAnchor = {key : Anchor} ; TimeRelation = {key : Relation} ;
    Modal = {key : Modality} ; ReportV = {key : Reporting} ;
  oper
    waitVerb : V = mkV imperfective transitive "ждать" "жду" "ждёт" "6°b/c" ;
    subject : PracticalSubject -> NP = \key -> case key of {
      Mira => mkNP (mkPN "Мира" feminine animate) ;
      Lea => mkNP (mkPN "Лея" feminine animate) ;
      Noa => mkNP (mkPN "Ноа" masculine animate) ;
      Device => mkNP the_Quant (mkN "устройство") ;
      Addressee => mkNP youSg_Pron
    } ;
    eventVerb : EventChoice -> V = \key -> case key of {
      Work => mkV imperfective intransitive "работать" "работаю" "работает" "1a" ;
      Walk => walk ;
      Speak => speak ;
      Arrive => mkV perfective intransitive "прибыть" ;
      Return => mkV perfective intransitive "вернуться" "вернусь" "вернётся" "3b" ;
      Rest => mkV imperfective intransitive "отдыхать" "отдыхаю" "отдыхает" "1a" ;
      Wait => waitVerb
    } ;
    countNoun : Countable -> N = \key -> case key of {Book => L.book_N} ;
    numeral : Cardinal -> Numeral = \key -> case key of {
      One => n1_Numeral ; Two => n2_Numeral ; Three => n3_Numeral
    } ;
    temporalAnchor : Anchor -> NP = \key -> case key of {Meeting => mkNP the_Quant (mkN "встреча")} ;
    temporalRelation : Relation -> Prep = \key -> case key of {After => after_Prep} ;
    reportVerb : Reporting -> VS = \key -> case key of {Say => L.say_VS} ;
    conditionText : NP -> V -> Pol -> Str = \x,v,p ->
      (SyntaxRus.mkAdv if_Subj (mkS futureTense p (mkCl x v))).s ++ BIND ++ "," ;
    deontic : NP -> V -> Pol -> Tense -> Str = \x,v,p,t ->
      x.s ! R.Dat ++ (case p.p of {P.Neg => "не" ; _ => []}) ++ "нужно"
      ++ (case t.t of {P.Past => "было" ; P.Fut => "будет" ; _ => []}) ++ R.verbInf v ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) a))).s} ;
    RealizeClass x k p t = {s = (mkUtt (mkS t p
      (mkCl (subject x.key) (mkVP (kindComp k t.t))))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (eventVerb v.key)))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) v o))).s} ;
    RealizeLocation x a p t = let place : Comp = lin Comp {
      s = \\_ => a.s ; adv = [] ; cop = R.EllCopula
    } in {s = (mkUtt (mkS t p (mkCl (subject x.key) (mkVP place)))).s} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense p (mkCl (subject x.key) (eventVerb v.key)))).s} ;
    RealizeTemporalEvent x v r a p t = {s =
      (mkUtt (mkS t p (mkCl (subject x.key) (mkVP (mkVP (eventVerb v.key))
        (SyntaxRus.mkAdv (temporalRelation r.key) (temporalAnchor a.key)))))).s} ;
    RealizeModalEvent x v m p t = {s = case m.key of {
      Obligation => deontic (subject x.key) (eventVerb v.key) p t ;
      Possibility => (mkUtt (mkS t p (mkCl (subject x.key) (mkVP can_VV (mkVP (eventVerb v.key)))))).s
    }} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS t p
      (mkCl (subject x.key) v (mkNP (numeral c.key) (countNoun n.key))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = conditionText (subject a.key) (eventVerb av.key) ap
      ++ (mkUtt (mkS ct cp (mkCl (subject c.key) (eventVerb cv.key)))).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (reportVerb v.key)
      (mkS et ep (mkCl (subject e.key) a))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = conditionText (subject x.key) (eventVerb ev.key) cp
      ++ (mkUtt p (mkImp v)).s} ;
    Mira_Subject = {key = Mira} ;
    Lea_Subject = {key = Lea} ;
    Noa_Subject = {key = Noa} ;
    Device_Subject = {key = Device} ;
    You_Subject = {key = Addressee} ;
    Tired_Quality = mkAP (mkA "усталый" "" "1*a/c'" full) ;
    Work_Event = {key = Work} ;
    Walk_Event = {key = Walk} ;
    Speak_Event = {key = Speak} ;
    Arrive_Event = {key = Arrive} ;
    Return_Event = {key = Return} ;
    Rest_Event = {key = Rest} ;
    Function_Event = {key = Work} ;
    Wait_Event = {key = Wait} ;
    Wait_Practical_Command = waitVerb ;
    InHouse_Place = SyntaxRus.mkAdv in_Prep (mkNP the_Quant L.house_N) ;
    Meeting_Anchor = {key = Meeting} ;
    After_Relation = {key = After} ;
    Possible_Modal = {key = Possibility} ;
    Obligatory_Modal = {key = Obligation} ;
    Say_Report = {key = Say} ;
    Book_Noun = {key = Book} ;
    One_Count = {key = One} ;
    Two_Count = {key = Two} ;
    Three_Count = {key = Three} ;
}

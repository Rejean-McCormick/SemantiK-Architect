--# -path=.:alltenses:prelude
-- Candidate constructions follow the fifteen Portuguese WordBench probes.
concrete DefluensPracticalPor of DefluensPractical =
  open SyntaxPor, ParadigmsPor, Prelude, (L = LexiconPor), (R = CommonRomance),
       (B = BeschPor), (I = IrregPor) in {
  flags coding = utf8 ;
  flags unlexer = text ;
  -- Keep closed lexical categories compact until their RGL arguments are used.
  param
    SubjectId = IdMiraSubject | IdLeaSubject | IdNoaSubject | IdDeviceSubject | IdYouSubject ;
    QualityId = IdReadyQuality | IdCalmQuality | IdAbsentQuality | IdAvailableQuality | IdTiredQuality ;
    KindId = IdGuideKind | IdArtistKind | IdScientistKind ;
    EventVId = IdWorkEvent | IdWalkEvent | IdSpeakEvent | IdArriveEvent | IdReturnEvent | IdRestEvent | IdFunctionEvent | IdWaitEvent ;
    ActionV2Id = IdCarryAction | IdWatchAction | IdVisitAction ;
    ObjectNPId = IdBookObject | IdDocumentObject | IdFlowerObject ;
    PlaceId = IdHerePlace | IdTherePlace | IdInParisPlace | IdInHousePlace ;
    CommandVId = IdWaitCommand | IdWalkCommand | IdSpeakCommand | IdWaitPracticalCommand ;
    PolarityId = IdPositivePolarity | IdNegativePolarity ;
    TimeRefId = IdPresentTime | IdPastTime | IdFutureTime ;
    CountNId = IdBookNoun ;
    CountId = IdOneCount | IdTwoCount | IdThreeCount ;
    TimeAnchorId = IdMeetingAnchor ;
    TimeRelationId = IdAfterRelation ;
    ModalId = IdPossibleModal | IdObligatoryModal ;
    ReportVId = IdSayReport ;
  lincat
    Output = {s : Str} ;
    Subject = {id : SubjectId} ;
    Quality = {id : QualityId} ;
    Kind = {id : KindId} ;
    EventV = {id : EventVId} ;
    ActionV2 = {id : ActionV2Id} ;
    ObjectNP = {id : ObjectNPId} ;
    Place = {id : PlaceId} ;
    CommandV = {id : CommandVId} ;
    Polarity = {id : PolarityId} ;
    TimeRef = {id : TimeRefId} ;
    CountN = {id : CountNId} ;
    Count = {id : CountId} ;
    TimeAnchor = {id : TimeAnchorId} ;
    TimeRelation = {id : TimeRelationId} ;
    Modal = {id : ModalId} ;
    ReportV = {id : ReportVId} ;
  lin
    RealizeAttribute x a p t = {s = attribute x a p t} ;
    RealizeClass x k p t = {s = (mkUtt (mkS (getTimeRef t.id) (getPolarity p.id)
      (mkCl (getSubject x.id) (mkNP (mkCN (getKind k.id)))))).s} ;
    RealizeEvent x v p t = {s = eventText x v p t} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS (getTimeRef t.id) (getPolarity p.id)
      (mkCl (getSubject x.id) (getActionV2 v.id) (getObjectNP o.id)))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS (getTimeRef t.id) (getPolarity p.id)
      (mkCl (getSubject x.id) (getPlace a.id)))).s} ;
    RealizeDirective v p = {s = command v p} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS (lin Tense {s = []; t = R.RPasse}) (getPolarity p.id) (mkCl (getSubject x.id) ((getEventV v.id).verb)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS (getTimeRef t.id) (getPolarity p.id)
      (mkCl (getSubject x.id) (mkVP (mkVP ((getEventV v.id).verb)) (SyntaxPor.mkAdv (getTimeRelation r.id) (getTimeAnchor a.id)))))).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (mkS (getTimeRef t.id) (getPolarity p.id)
      (mkCl (getSubject x.id) (mkVP (getModal m.id) (mkVP ((getEventV v.id).verb)))))).s} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS (getTimeRef t.id) (getPolarity p.id)
      (mkCl (getSubject x.id) (getActionV2 v.id) (mkNP (getCount c.id) (mkCN (getCountN n.id)))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s =
      (condition (getSubject a.id) (getEventV av.id) (getPolarity ap.id)) ++ BIND ++ "," ++ eventText c cv cp ct} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkS (getTimeRef t.id) (getPolarity p.id)
      (mkCl (getSubject x.id) (getReportV v.id)))).s ++ "que" ++ attribute e a ep et} ;
    RealizeConditionalDirective v x ev p cp = {s = command v p ++ (condition (getSubject x.id) (getEventV ev.id) (getPolarity cp.id))} ;
    Mira_Subject = {id = IdMiraSubject} ;
    Lea_Subject = {id = IdLeaSubject} ;
    Noa_Subject = {id = IdNoaSubject} ;
    Device_Subject = {id = IdDeviceSubject} ;
    You_Subject = {id = IdYouSubject} ;
    Ready_Quality = {id = IdReadyQuality} ;
    Calm_Quality = {id = IdCalmQuality} ;
    Absent_Quality = {id = IdAbsentQuality} ;
    Available_Quality = {id = IdAvailableQuality} ;
    Tired_Quality = {id = IdTiredQuality} ;
    Guide_Kind = {id = IdGuideKind} ;
    Artist_Kind = {id = IdArtistKind} ;
    Scientist_Kind = {id = IdScientistKind} ;
    Work_Event = {id = IdWorkEvent} ;
    Walk_Event = {id = IdWalkEvent} ;
    Speak_Event = {id = IdSpeakEvent} ;
    Arrive_Event = {id = IdArriveEvent} ;
    Return_Event = {id = IdReturnEvent} ;
    Rest_Event = {id = IdRestEvent} ;
    Function_Event = {id = IdFunctionEvent} ;
    Wait_Event = {id = IdWaitEvent} ;
    Carry_Action = {id = IdCarryAction} ;
    Watch_Action = {id = IdWatchAction} ;
    Visit_Action = {id = IdVisitAction} ;
    Book_Object = {id = IdBookObject} ;
    Document_Object = {id = IdDocumentObject} ;
    Flower_Object = {id = IdFlowerObject} ;
    Here_Place = {id = IdHerePlace} ;
    There_Place = {id = IdTherePlace} ;
    InParis_Place = {id = IdInParisPlace} ;
    InHouse_Place = {id = IdInHousePlace} ;
    Wait_Command = {id = IdWaitCommand} ;
    Walk_Command = {id = IdWalkCommand} ;
    Speak_Command = {id = IdSpeakCommand} ;
    Wait_Practical_Command = {id = IdWaitPracticalCommand} ;
    Positive_Polarity = {id = IdPositivePolarity} ;
    Negative_Polarity = {id = IdNegativePolarity} ;
    Present_Time = {id = IdPresentTime} ;
    Past_Time = {id = IdPastTime} ;
    Future_Time = {id = IdFutureTime} ;
    Book_Noun = {id = IdBookNoun} ;
    One_Count = {id = IdOneCount} ;
    Two_Count = {id = IdTwoCount} ;
    Three_Count = {id = IdThreeCount} ;
    Meeting_Anchor = {id = IdMeetingAnchor} ;
    After_Relation = {id = IdAfterRelation} ;
    Possible_Modal = {id = IdPossibleModal} ;
    Obligatory_Modal = {id = IdObligatoryModal} ;
    Say_Report = {id = IdSayReport} ;
  oper
    attribute : {id : SubjectId} -> {id : QualityId} -> {id : PolarityId} -> {id : TimeRefId} -> Str =
      \x,a,p,t -> (mkUtt (mkS (getTimeRef t.id) (getPolarity p.id)
        (mkCl (getSubject x.id) (getQuality a.id)))).s ;
    eventText : {id : SubjectId} -> {id : EventVId} -> {id : PolarityId} -> {id : TimeRefId} -> Str =
      \x,v,p,t -> (mkUtt (mkS (getTimeRef t.id) (getPolarity p.id)
        (mkCl (getSubject x.id) ((getEventV v.id).verb)))).s ;
    command : {id : CommandVId} -> {id : PolarityId} -> Str =
      \v,p -> (mkUtt (getPolarity p.id) (mkImp (getCommandV v.id))).s ;
    getSubject : SubjectId -> NP = \key -> case key of {
      IdMiraSubject => mkNP (mkPN "Mira" feminine) ;
      IdLeaSubject => mkNP (mkPN "Lea" feminine) ;
      IdNoaSubject => mkNP (mkPN "Noa" masculine) ;
      IdDeviceSubject => mkNP the_Quant (mkCN (mkN "dispositivo")) ;
      IdYouSubject => mkNP youSg_Pron
      } ;
    getQuality : QualityId -> AP = \key -> case key of {
      IdReadyQuality => mkAP L.ready_A ;
      IdCalmQuality => state "calmo" ;
      IdAbsentQuality => state "ausente" ;
      IdAvailableQuality => state "disponível" ;
      IdTiredQuality => state "cansado"
      } ;
    getKind : KindId -> N = \key -> case key of {
      IdGuideKind => mkN "guia" masculine ;
      IdArtistKind => mkN "artista" masculine ;
      IdScientistKind => mkN "cientista" masculine
      } ;
    getEventV : EventVId -> EventForms = \key -> case key of {
      IdWorkEvent => regular "trabalhar" ;
      IdWalkEvent => regular "caminhar" ;
      IdSpeakEvent => regular "falar" ;
      IdArriveEvent => event (B.chegar_Besch "chegar") ;
      IdReturnEvent => regular "voltar" ;
      IdRestEvent => regular "descansar" ;
      IdFunctionEvent => regular "funcionar" ;
      IdWaitEvent => regular "esperar"
      } ;
    getActionV2 : ActionV2Id -> V2 = \key -> case key of {
      IdCarryAction => mkV2 "carregar" ;
      IdWatchAction => L.watch_V2 ;
      IdVisitAction => mkV2 "visitar"
      } ;
    getObjectNP : ObjectNPId -> NP = \key -> case key of {
      IdBookObject => mkNP a_Quant (mkCN L.book_N) ;
      IdDocumentObject => mkNP a_Quant (mkCN (mkN "documento")) ;
      IdFlowerObject => mkNP a_Quant (mkCN L.flower_N)
      } ;
    getPlace : PlaceId -> Adv = \key -> case key of {
      IdHerePlace => here_Adv ;
      IdTherePlace => there_Adv ;
      IdInParisPlace => SyntaxPor.mkAdv in_Prep (mkNP (mkPN "Paris")) ;
      IdInHousePlace => SyntaxPor.mkAdv in_Prep (mkNP the_Quant (mkCN L.house_N))
      } ;
    getCommandV : CommandVId -> V = \key -> case key of {
      IdWaitCommand => wait ;
      IdWalkCommand => mkV "caminhar" ;
      IdSpeakCommand => mkV "falar" ;
      IdWaitPracticalCommand => wait
      } ;
    getPolarity : PolarityId -> Pol = \key -> case key of {
      IdPositivePolarity => positivePol ;
      IdNegativePolarity => negativePol
      } ;
    getTimeRef : TimeRefId -> Tense = \key -> case key of {
      IdPresentTime => presentTense ;
      IdPastTime => pastTense ;
      IdFutureTime => futureTense
      } ;
    getCountN : CountNId -> N = \key -> case key of {
      IdBookNoun => L.book_N
      } ;
    getCount : CountId -> Numeral = \key -> case key of {
      IdOneCount => n1_Numeral ;
      IdTwoCount => n2_Numeral ;
      IdThreeCount => n3_Numeral
      } ;
    getTimeAnchor : TimeAnchorId -> NP = \key -> case key of {
      IdMeetingAnchor => mkNP the_Quant (mkCN (mkN "reunião" feminine))
      } ;
    getTimeRelation : TimeRelationId -> Prep = \key -> case key of {
      IdAfterRelation => after_Prep
      } ;
    getModal : ModalId -> VV = \key -> case key of {
      IdPossibleModal => can_VV ;
      IdObligatoryModal => must_VV
      } ;
    getReportV : ReportVId -> V = \key -> case key of {
      IdSayReport => I.dizer_V
      } ;
    EventForms : Type = {verb : V ; futureSubj : R.Number => R.Person => Str} ;
    event : B.Verbum -> EventForms = \forms -> {
      verb = mkV forms ;
      futureSubj = \\number,person => forms.s ! B.VPB (B.Fut B.Sub number person)
      } ;
    regular : Str -> EventForms = \infinitive -> event (B.comprar_Besch infinitive) ;
    wait : V = mkV "esperar" ;
    state : Str -> AP = \adjective -> mkAP (mkA (mkA adjective) estarCopula) ;
    condition : NP -> EventForms -> Pol -> Str = \subject,forms,pol ->
      "se" ++ (mkUtt subject).s
      ++ (case pol.p of {R.RPos => [] ; R.RNeg _ => "não"})
      ++ forms.futureSubj ! subject.a.n ! subject.a.p ;
}

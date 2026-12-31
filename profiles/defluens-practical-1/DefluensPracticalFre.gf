-- The constructions reuse the qualified practical RGL probes.
concrete DefluensPracticalFre of DefluensPractical = DefluensCoreFre - [Subject, Mira_Subject, Lea_Subject, Noa_Subject,
  EventV, Work_Event, Walk_Event, Speak_Event, RealizeAttribute, RealizeClass, RealizeEvent, RealizeAction, RealizeLocation] **
  open SyntaxFre, ParadigmsFre, Prelude, (L = LexiconFre), (I = IrregFre) in {
  param
    SubjectKey = Mira | Lea | Noa | Device | You ;
    EventKey = Work | Walk | Speak | Arrive | Return | Rest | Function | Wait ;
    NumberKey = One | Two | Three ; ModalityKey = Possible | Obligatory ;
    NounKey = Book ; AnchorKey = Meeting ; PrepKey = After ; ReportKey = Say ;
  lincat
    Subject = {key : SubjectKey} ; EventV = {key : EventKey} ;
    CountN = {key : NounKey} ; TimeAnchor = {key : AnchorKey} ; TimeRelation = {key : PrepKey} ;
    ReportV = {key : ReportKey} ; Count = {key : NumberKey} ; Modal = {key : ModalityKey} ;
  oper
    subject : SubjectKey -> NP = \key -> case key of {
      Mira => mkNP (mkPN "Mira" feminine) ;
      Lea => mkNP (mkPN "Léa" feminine) ;
      Noa => mkNP (mkPN "Noa" masculine) ;
      Device => mkNP the_Quant (mkCN (mkN "dispositif")) ;
      You => mkNP youSg_Pron
    } ;
    eventVerb : EventKey -> V = \key -> case key of {
      Work => mkV "travailler" ;
      Walk => mkV "marcher" ;
      Speak => mkV "parler" ;
      Arrive => etreV (mkV "arriver") ;
      Return => I.revenir_V ;
      Rest => reflV (mkV "reposer") ;
      Function => mkV "fonctionner" ;
      Wait => mkV "attendre"
    } ;
    numeral : NumberKey -> Numeral = \key -> case key of {
      One => n1_Numeral ;
      Two => n2_Numeral ;
      Three => n3_Numeral
    } ;
    modalVerb : ModalityKey -> VV = \key -> case key of {
      Possible => can_VV ;
      Obligatory => must_VV
    } ;
    countNoun : NounKey -> N = \key -> case key of {Book => L.book_N} ;
    anchor : AnchorKey -> NP = \key -> case key of {Meeting => mkNP the_Quant (mkCN (mkN "réunion" feminine))} ;
    relation : PrepKey -> Prep = \key -> case key of {After => after_Prep} ;
    reportVerb : ReportKey -> V = \key -> case key of {Say => I.dire_V} ;
    condition : NP -> V -> Pol -> Adv = \x,v,p -> SyntaxFre.mkAdv if_Subj (mkS presentTense p (mkCl x v)) ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) a))).s} ;
    RealizeClass x k p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) k))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (eventVerb v.key)))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) v o))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) a))).s} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS anteriorAnt p (mkCl (subject x.key) (eventVerb v.key)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (mkVP (mkVP (eventVerb v.key)) (SyntaxFre.mkAdv (relation r.key) (anchor a.key)))))).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (mkVP (modalVerb m.key) (mkVP (eventVerb v.key)))))).s} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) v (mkNP (numeral c.key) (mkCN (countNoun n.key)))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (condition (subject a.key) (eventVerb av.key) ap).s ++ BIND ++ ","
      ++ (mkUtt (mkS ct cp (mkCl (subject c.key) (eventVerb cv.key)))).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (reportVerb v.key)))).s ++ "que" ++ (mkUtt (mkS et ep (mkCl (subject e.key) a))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = (mkUtt p (mkImp v)).s ++ (condition (subject x.key) (eventVerb ev.key) cp).s} ;
    Mira_Subject = {key = Mira} ;
    Lea_Subject = {key = Lea} ;
    Noa_Subject = {key = Noa} ;
    Device_Subject = {key = Device} ;
    You_Subject = {key = You} ;
    Work_Event = {key = Work} ;
    Walk_Event = {key = Walk} ;
    Speak_Event = {key = Speak} ;
    Arrive_Event = {key = Arrive} ;
    Return_Event = {key = Return} ;
    Rest_Event = {key = Rest} ;
    Function_Event = {key = Function} ;
    Wait_Event = {key = Wait} ;
    Possible_Modal = {key = Possible} ;
    Obligatory_Modal = {key = Obligatory} ;
    One_Count = {key = One} ;
    Two_Count = {key = Two} ;
    Three_Count = {key = Three} ;
    Meeting_Anchor = {key = Meeting} ;
    After_Relation = {key = After} ;
    Say_Report = {key = Say} ;
    Book_Noun = {key = Book} ;
    Tired_Quality = mkAP (mkA "fatigué") ;
    Wait_Practical_Command = mkV "attendre" ;
    InHouse_Place = SyntaxFre.mkAdv in_Prep (mkNP the_Quant (mkCN L.house_N)) ;
}

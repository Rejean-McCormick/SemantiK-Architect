--# -path=.:alltenses:prelude
concrete DefluensPracticalIta of DefluensPractical =
  open SyntaxIta, ParadigmsIta, Prelude, (L = LexiconIta), (I = IrregIta) in {
  flags coding = utf8 ;
  flags unlexer = text ;
  lincat
    Output = {s : Str} ; Quality = AP ; Kind = N ;
    ActionV2 = V2 ; ObjectNP = NP ; Place = Adv ; CommandV = V ;
    Polarity = Pol ; TimeRef = Tense ;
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
      Lea => mkNP (mkPN "Lea" feminine) ;
      Noa => mkNP (mkPN "Noa" masculine) ;
      Device => mkNP the_Quant (mkCN (mkN "dispositivo")) ;
      You => mkNP youSg_Pron
    } ;
    eventVerb : EventKey -> V = \key -> case key of {
      Work => mkV "lavorare" ;
      Walk => mkV "camminare" ;
      Speak => mkV "parlare" ;
      Arrive => essereV (mkV "arrivare") ;
      Return => mkV "tornare" ;
      Rest => mkV "riposare" ;
      Function => mkV "funzionare" ;
      Wait => mkV "aspettare"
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
    anchor : AnchorKey -> NP = \key -> case key of {Meeting => mkNP the_Quant (mkCN (mkN "riunione" feminine))} ;
    relation : PrepKey -> Prep = \key -> case key of {After => after_Prep} ;
    reportVerb : ReportKey -> V = \key -> case key of {Say => I.dire_V} ;
    condition : NP -> V -> Pol -> Adv = \x,v,p -> SyntaxIta.mkAdv if_Subj (mkS presentTense p (mkCl x v)) ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) a))).s} ;
    RealizeDirective v p = {s = (mkUtt p (mkImp v)).s} ;
    RealizeClass x k p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) k))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (eventVerb v.key)))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) v o))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) a))).s} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS anteriorAnt p (mkCl (subject x.key) (eventVerb v.key)))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (mkVP (mkVP (eventVerb v.key)) (SyntaxIta.mkAdv (relation r.key) (anchor a.key)))))).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (mkVP (modalVerb m.key) (mkVP (eventVerb v.key)))))).s} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) v (mkNP (numeral c.key) (mkCN (countNoun n.key)))))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = (condition (subject a.key) (eventVerb av.key) ap).s ++ BIND ++ ","
      ++ (mkUtt (mkS ct cp (mkCl (subject c.key) (eventVerb cv.key)))).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (reportVerb v.key)))).s ++ "che" ++ (mkUtt (mkS et ep (mkCl (subject e.key) a))).s} ;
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
    Ready_Quality = mkAP L.ready_A ;
    Calm_Quality = mkAP (mkA "calmo") ;
    Absent_Quality = mkAP (mkA "assente") ;
    Available_Quality = mkAP (mkA "disponibile") ;
    Tired_Quality = mkAP (mkA "stanco") ;
    Guide_Kind = mkN "guida" ;
    Artist_Kind = mkN "artista" ;
    Scientist_Kind = mkN "scienziato" ;
    Carry_Action = mkV2 "portare" ;
    Watch_Action = mkV2 "guardare" ;
    Visit_Action = mkV2 "visitare" ;
    Book_Object = mkNP a_Quant (mkCN L.book_N) ;
    Document_Object = mkNP a_Quant (mkCN (mkN "documento")) ;
    Flower_Object = mkNP a_Quant (mkCN L.flower_N) ;
    Here_Place = here_Adv ;
    There_Place = there_Adv ;
    InParis_Place = SyntaxIta.mkAdv in_Prep (mkNP (mkPN "Paris" feminine)) ;
    InHouse_Place = SyntaxIta.mkAdv in_Prep (mkNP the_Quant (mkCN L.house_N)) ;
    Wait_Command = mkV "aspettare" ;
    Walk_Command = mkV "camminare" ;
    Speak_Command = mkV "parlare" ;
    Wait_Practical_Command = mkV "aspettare" ;
    Positive_Polarity = positivePol ;
    Negative_Polarity = negativePol ;
    Present_Time = presentTense ;
    Past_Time = pastTense ;
    Future_Time = futureTense ;
}

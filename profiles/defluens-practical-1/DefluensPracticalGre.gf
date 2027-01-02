-- Modern Greek practical constructions with bounded RGL lexical categories.
concrete DefluensPracticalGre of DefluensPractical =
  DefluensCoreGre - [Subject, Mira_Subject, Lea_Subject, Noa_Subject,
    RealizeAttribute, RealizeClass, RealizeEvent, RealizeAction, RealizeLocation] **
  open SyntaxGre, ParadigmsGre, Prelude, (L = LexiconGre), (R = ResGre) in {
  param
    PracticalSubject = Named Name | Device | Addressee ;
    Countable = Book ;
    Cardinal = One | Two | Three ;
    Anchor = Meeting ;
    Relation = After ;
    Modality = Possibility | Obligation ;
    Reporting = Say ;
  lincat
    Subject = {key : PracticalSubject} ; CountN = {key : Countable} ; Count = {key : Cardinal} ;
    TimeAnchor = {key : Anchor} ; TimeRelation = {key : Relation} ;
    Modal = {key : Modality} ; ReportV = {key : Reporting} ;
  oper
    subject : PracticalSubject -> NP = \key -> case key of {
      Named n => subjectNP n ;
      Device => mkNP the_Quant (mkCN (mkN "συσκευή" "συσκευής" "συσκευή" "συσκευή"
        "συσκευές" "συσκευών" "συσκευές" "συσκευές" feminine)) ;
      Addressee => mkNP youSg_Pron
    } ;
    countNoun : Countable -> N = \key -> case key of {Book => L.book_N} ;
    numeral : Cardinal -> Numeral = \key -> case key of {
      One => n1_Numeral ; Two => n2_Numeral ; Three => n3_Numeral
    } ;
    countedBook : Cardinal -> Countable -> NP = \c,n -> case c of {
      One => mkNP a_Quant (mkCN (countNoun n)) ;
      _ => mkNP (numeral c) (mkCN (countNoun n))
    } ;
    temporalAnchor : Anchor -> NP = \key -> case key of {
      Meeting => mkNP the_Quant (mkCN (mkN "συνάντηση" feminine))
    } ;
    temporalRelation : Relation -> Prep = \key -> case key of {After => after_Prep} ;
    modalVerb : Modality -> VV = \key -> case key of {Possibility => can_VV ; Obligation => must_VV} ;
    reportVerb : Reporting -> VS = \key -> case key of {Say => L.say_VS} ;
    waitVerb : V = v_VerbNoPassive "περιμένω" "περιμένω" "περίμενα" "περίμενα" "περίμενε" [] ;
    conditionText : NP -> V -> Pol -> Str = \x,v,p ->
      let features = R.agrFeatures x.a in
      if_Subj.s ++ R.neg p.p R.Ind ++ v.s ! (R.VPres R.Con features.n features.p R.Active R.Perf)
      ++ (x.s ! R.Nom).comp ++ BIND ++ "," ;
    modalClause : PracticalSubject -> VV -> V -> Cl = \key,m,v ->
      let x : NP = subject key ; predicate : VP = mkVP m (mkVP v) in case key of {
        Addressee => lin Cl (R.predVP [] x.a predicate) ;
        _ => mkCl x predicate
      } ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) a))).s} ;
    RealizeClass x k p t = let np : NP = subject x.key in
      {s = (mkUtt (mkS t p (mkCl np (kindN np k)))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) v))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) (actionVerb v.action) o))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key) a))).s} ;
    RealizeCompletedEvent x v p = {s = (mkUtt (mkS pastTense p (mkCl (subject x.key) v))).s} ;
    RealizeTemporalEvent x v r a p t = {s = (mkUtt (mkS t p (mkCl (subject x.key)
      (mkVP (mkVP v) (SyntaxGre.mkAdv (temporalRelation r.key) (temporalAnchor a.key)))))).s} ;
    RealizeModalEvent x v m p t = {s = (mkUtt (mkS t p (modalClause x.key (modalVerb m.key) v))).s} ;
    RealizeCountedAction x v n c p t = {s = (mkUtt (mkS t p (mkCl (subject x.key)
      (actionVerb v.action) (countedBook c.key n.key)))).s} ;
    RealizeCondition a av ap c cv cp ct = {s = conditionText (subject a.key) av ap
      ++ (mkUtt (mkS ct cp (mkCl (subject c.key) cv))).s} ;
    RealizeAttribution x v e a ep et p t = {s = (mkUtt (mkS t p (mkCl (subject x.key)
      (reportVerb v.key) (mkS et ep (mkCl (subject e.key) a))))).s} ;
    RealizeConditionalDirective v x ev p cp = {s = conditionText (subject x.key) ev cp ++ (mkUtt p (mkImp v)).s} ;
    Mira_Subject = {key = Named Mira} ;
    Lea_Subject = {key = Named Lea} ;
    Noa_Subject = {key = Named Noa} ;
    Device_Subject = {key = Device} ;
    You_Subject = {key = Addressee} ;
    Tired_Quality = mkVP (mkAP (mkA "κουρασμένος")) ;
    Arrive_Event = v_VerbNoPassive "φτάνω" "φτάσω" "έφτασα" "έφτανα" "φτάσε" [] ;
    Return_Event = v_VerbNoPassive "επιστρέφω" "επιστρέψω" "επέστρεψα" "επέστρεφα" "επίστρεψε" [] ;
    Rest_Event = v_VerbDeponent2 "ξεκουράζομαι" "ξεκουραστώ" "ξεκουράστηκα" "ξεκουραζόμουν" "ξεκουράσου" "ξεκούραστος" ;
    Function_Event = v_Verb2Ba "λειτουργώ" "λειτουργήσω" "λειτούργησα" "λειτουργούσα" ;
    Wait_Event = waitVerb ;
    Wait_Practical_Command = waitVerb ;
    InHouse_Place = SyntaxGre.mkAdv in_Prep (mkNP the_Quant (mkCN L.house_N)) ;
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

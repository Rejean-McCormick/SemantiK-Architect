-- Modern Greek concrete for the bounded, typed Defluens core candidate.
concrete DefluensCoreGre of DefluensCore =
  open SyntaxGre, ParadigmsGre, (L = LexiconGre), (R = ResGre) in {
  flags coding = utf8 ;
  flags unlexer = text ;
  param Action = Carry | Watch | Visit ;
  param Name = Mira | Lea | Noa ;
  lincat Output = {s : Str} ; Subject = {name : Name} ; Quality = VP ;
    Kind = {male, female : N} ; EventV = V ; ActionV2 = {action : Action} ; ObjectNP = NP ;
    Place = Adv ; CommandV = V ; Polarity = Pol ; TimeRef = Tense ;
  oper
    subjectNP : Name -> NP = \name -> case name of {
      Mira => mkNP (mkPN "Μίρα") ;
      Lea => mkNP (mkPN "Λέα") ;
      Noa => mkNP (mkPN "Νόα" "Νόα" "Νόα" "Νόα" "Νόα" "Νόα" masculine)
    } ;
    kindN : NP -> {male, female : N} -> N = \x,k ->
      case (R.agrFeatures x.a).g of {R.Fem => k.female ; _ => k.male} ;
    actionVerb : Action -> V2 = \action -> case action of {
      Carry => mkV2 (v_Verb1a "μεταφέρω" "μεταφέρω" "μετέφερα" "μετέφερα") ;
      Watch => L.watch_V2 ;
      Visit => mkV2 (v_VerbDeponent2 "επισκέπτομαι" "επισκεφτώ" "επισκέφτηκα"
                                     "επισκεπτόμουν" "επισκέψου" "επισκέφτηκε")
    } ;
    speak : V = v_Verb2a "μιλώ" "μιλήσω" "μίλησα" "μιλούσα" ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.name) a))).s} ;
    RealizeClass x k p t = let subject : NP = subjectNP x.name in
      {s = (mkUtt (mkS t p (mkCl subject (kindN subject k)))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.name) v))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.name) (actionVerb v.action) o))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS t p (mkCl (subjectNP x.name) a))).s} ;
    RealizeDirective v p = {s = (mkUtt p (mkImp v)).s} ;
    Mira_Subject = {name = Mira} ;
    Lea_Subject = {name = Lea} ;
    Noa_Subject = {name = Noa} ;
    Ready_Quality = mkVP (mkAP L.ready_A) ;
    Calm_Quality = mkVP (mkAP (mkA "ήρεμος")) ;
    Absent_Quality = mkVP (v_Verb1b "απουσιάζω" "απουσιάσω" "απουσίασα" "απουσίαζα") ;
    Available_Quality = mkVP (mkAP (mkA "διαθέσιμος")) ;
    Guide_Kind = {male = mkN "ξεναγός" "ξεναγού" "ξεναγό" "ξεναγέ" "ξεναγοί" "ξεναγών" "ξεναγούς" "ξεναγοί" masculine ;
                  female = mkN "ξεναγός" "ξεναγού" "ξεναγό" "ξεναγέ" "ξεναγοί" "ξεναγών" "ξεναγούς" "ξεναγοί" feminine} ;
    Artist_Kind = {male = mkN "καλλιτέχνης" masculine ; female = mkN "καλλιτέχνιδα" feminine} ;
    Scientist_Kind = {male = mkN "επιστήμονας" masculine ; female = mkN "επιστήμονας" feminine} ;
    Work_Event = v_Verb1b "δουλεύω" "δουλέψω" "δούλεψα" "δούλευα" ;
    Walk_Event = L.walk_V ;
    Speak_Event = speak ;
    Carry_Action = {action = Carry} ;
    Watch_Action = {action = Watch} ;
    Visit_Action = {action = Visit} ;
    Book_Object = mkNP L.book_N ;
    Document_Object = mkNP (mkN "έγγραφο" "εγγράφου" "έγγραφο" "έγγραφο"
                              "έγγραφα" "εγγράφων" "έγγραφα" "έγγραφα" R.Neut) ;
    Flower_Object = mkNP L.flower_N ;
    Here_Place = here_Adv ;
    There_Place = there_Adv ;
    InParis_Place = SyntaxGre.mkAdv in_Prep (mkNP (mkPN "Παρίσι")) ;
    Wait_Command = v_VerbNoPassive "περιμένω" "περιμένω" "περίμενα" "περίμενα" "περίμενε" [] ;
    Walk_Command = L.walk_V ;
    Speak_Command = speak ;
    Positive_Polarity = positivePol ;
    Negative_Polarity = negativePol ;
    Present_Time = presentTense ;
    Past_Time = pastTense ;
    Future_Time = futureTense ;
}

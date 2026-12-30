-- Modern Greek concrete for the bounded, typed Defluens core candidate.
concrete DefluensCoreGre of DefluensCore =
  open SyntaxGre, ParadigmsGre, (L = LexiconGre), (R = ResGre) in {
  flags coding = utf8 ;
  flags unlexer = text ;
  lincat Output = {s : Str} ; Subject = NP ; Quality = AP ;
    Kind = {male, female : N} ; EventV = V ; ActionV2 = V2 ; ObjectNP = NP ;
    Place = Adv ; CommandV = V ; Polarity = Pol ; TimeRef = Tense ;
  oper
    kindN : NP -> {male, female : N} -> N = \x,k ->
      case (R.agrFeatures x.a).g of {R.Fem => k.female ; _ => k.male} ;
    speak : V = v_Verb2a "μιλώ" "μιλήσω" "μίλησα" "μιλούσα" ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl x a))).s} ;
    RealizeClass x k p t = {s = (mkUtt (mkS t p (mkCl x (kindN x k)))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl x v))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl x v o))).s} ;
    RealizeLocation x a p t = {s = (mkUtt (mkS t p (mkCl x a))).s} ;
    RealizeDirective v p = {s = (mkUtt p (mkImp v)).s} ;
    Mira_Subject = mkNP (mkPN "Μίρα") ;
    Lea_Subject = mkNP (mkPN "Λέα") ;
    Noa_Subject = mkNP (mkPN "Νόα" "Νόα" "Νόα" "Νόα" "Νόα" "Νόα" masculine) ;
    Ready_Quality = mkAP L.ready_A ;
    Calm_Quality = mkAP (mkA "ήρεμος") ;
    Absent_Quality = mkAP (mkA "απών" "απούσα") ;
    Available_Quality = mkAP (mkA "διαθέσιμος") ;
    Guide_Kind = {male = mkN "ξεναγός" "ξεναγού" "ξεναγό" "ξεναγέ" "ξεναγοί" "ξεναγών" "ξεναγούς" "ξεναγοί" masculine ;
                  female = mkN "ξεναγός" "ξεναγού" "ξεναγό" "ξεναγέ" "ξεναγοί" "ξεναγών" "ξεναγούς" "ξεναγοί" feminine} ;
    Artist_Kind = {male = mkN "καλλιτέχνης" masculine ; female = mkN "καλλιτέχνιδα" feminine} ;
    Scientist_Kind = {male = mkN "επιστήμονας" masculine ; female = mkN "επιστήμονας" feminine} ;
    Work_Event = v_Verb2Ba "δουλεύω" "δουλέψω" "δούλεψα" "δούλευα" ;
    Walk_Event = L.walk_V ;
    Speak_Event = speak ;
    Carry_Action = mkV2 (v_Verb1a "μεταφέρω" "μεταφέρω" "μετέφερα" "μετέφερα") ;
    Watch_Action = L.watch_V2 ;
    Visit_Action = mkV2 (v_VerbDeponent2 "επισκέπτομαι" "επισκεφτώ" "επισκέφτηκα" "επισκεπτόμουν" "επισκέψου" "επισκέφτηκε") ;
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

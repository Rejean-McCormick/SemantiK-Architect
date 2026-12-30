-- Russian concrete for the bounded, typed Defluens core candidate.
concrete DefluensCoreRus of DefluensCore =
  open SyntaxRus, ParadigmsRus, (L = LexiconRus), (R = ResRus), (P = ParamX), Prelude in {
  flags coding = utf8 ;
  flags unlexer = text ;
  lincat Output = {s : Str} ; Subject = NP ; Quality = AP ;
    Kind = {male, female : P.Tense => Str} ;
    EventV = V ; ActionV2 = V2 ; ObjectNP = NP ; Place = Adv ; CommandV = V ;
    Polarity = Pol ; TimeRef = Tense ;
  oper
    walk : V = L.walk_V ;
    speak : V = mkV imperfective intransitive "говорить" "говорю" "говорит" "4b" ;
    kindForms : N -> P.Tense => Str = \n ->
      let np : NP = mkNP n in table {P.Pres => np.s ! R.Nom ; _ => np.s ! R.Ins} ;
    kindComp : {male, female : P.Tense => Str} -> P.Tense -> Comp = \k,t -> lin Comp {
      s = \\a => case a of {R.Ag (R.GSg R.Fem) _ => k.female ! t ; _ => k.male ! t} ;
      adv = [] ;
      cop = case t of {P.Pres => R.NomCopula ; _ => R.InsCopula}
    } ;
  lin
    RealizeAttribute x a p t = {s = (mkUtt (mkS t p (mkCl x a))).s} ;
    RealizeClass x k p t = {s = (mkUtt (mkS t p (mkCl x (mkVP (kindComp k t.t))))).s} ;
    RealizeEvent x v p t = {s = (mkUtt (mkS t p (mkCl x v))).s} ;
    RealizeAction x v o p t = {s = (mkUtt (mkS t p (mkCl x v o))).s} ;
    RealizeLocation x a p t = let place : Comp = lin Comp {
      s = \\_ => a.s ; adv = [] ; cop = R.EllCopula
    } in {s = (mkUtt (mkS t p (mkCl x (mkVP place)))).s} ;
    RealizeDirective v p = {s = (mkUtt p (mkImp v)).s} ;
    Mira_Subject = mkNP (mkPN "Мира" feminine animate) ;
    Lea_Subject = mkNP (mkPN "Лея" feminine animate) ;
    Noa_Subject = mkNP (mkPN "Ноа" masculine animate) ;
    Ready_Quality = mkAP (ShortenA L.ready_A) ;
    Calm_Quality = mkAP (ShortenA (mkA "спокойный")) ;
    Absent_Quality = mkAP (mkA "отсутствующий") ;
    Available_Quality = mkAP (ShortenA (mkA "доступный")) ;
    Guide_Kind = let guide : P.Tense => Str = kindForms (mkN "гид" masculine animate) in
      {male = guide ; female = guide} ;
    Artist_Kind = {male = kindForms (mkN "художник" masculine animate) ; female = kindForms (mkN "художница" feminine animate)} ;
    Scientist_Kind = {male = kindForms (mkN "учёный" masculine animate) ; female = kindForms (mkN "учёная" feminine animate)} ;
    Work_Event = mkV imperfective intransitive "работать" "работаю" "работает" "1a" ;
    Walk_Event = walk ;
    Speak_Event = speak ;
    Carry_Action = mkV2 (mkV imperfective transitive "нести" "несу" "несёт" "7b/b") ;
    Watch_Action = L.watch_V2 ;
    Visit_Action = mkV2 (mkV imperfective transitive "посещать" "посещаю" "посещает" "1a") ;
    Book_Object = mkNP L.book_N ;
    Document_Object = mkNP (mkN "документ") ;
    Flower_Object = mkNP L.flower_N ;
    Here_Place = here_Adv ;
    There_Place = there_Adv ;
    InParis_Place = SyntaxRus.mkAdv in_Prep (mkNP (mkPN "Париж")) ;
    Wait_Command = mkV imperfective transitive "ждать" "жду" "ждёт" "6°b/c" ;
    Walk_Command = walk ;
    Speak_Command = speak ;
    Positive_Polarity = positivePol ;
    Negative_Polarity = negativePol ;
    Present_Time = presentTense ;
    Past_Time = pastTense ;
    Future_Time = futureTense ;
}

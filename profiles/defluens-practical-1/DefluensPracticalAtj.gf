-- Private practical pilot. Only the documented lexical cells are available.
concrete DefluensPracticalAtj of DefluensPractical = open Prelude in {
  flags coding = utf8 ;
  param
    Animacy = Animate | Inanimate ;
    Person = Second | Third ;
    Moment = Now | Before | Later ;
    Sign = Affirm | Deny ;
    Mode = Possible | Required ;
    Number = Singular | Plural ;
  lincat
    Output = {s : Str} ;
    Subject = {s, quoted : Str ; anim : Animacy ; person : Person} ;
    Quality = {positive, negative, previous, embedded : Str} ;
    EventV = {present, completed, conditional, second : Str ; anim : Animacy} ;
    ActionV2, Place, TimeAnchor, TimeRelation, ReportV = {s : Str} ;
    CountN = {s : Number => Str} ;
    Count = {s : Str ; number : Number} ;
    CommandV = {positive, negative : Str} ;
    Polarity = {sign : Sign} ;
    TimeRef = {moment : Moment} ;
    Modal = {mode : Mode} ;
    Kind, ObjectNP = {s : Str} ;
  oper
    comma : Str = BIND ++ "," ;
    directive : {positive, negative : Str} -> Sign -> Str = \v,p ->
      case p of {Affirm => v.positive ; Deny => v.negative} ;
    condition : {s : Str ; anim : Animacy ; person : Person} ->
                {present, completed, conditional, second : Str ; anim : Animacy} -> Sign -> Str =
      \x,v,p -> case <x.anim,x.person,v.anim,p> of {
        <Animate,Third,Animate,Affirm> => "kecpin" ++ v.conditional ++ x.s ;
        _ => nonExist
      } ;
  lin
    RealizeAttribute x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ a.positive ;
      <Animate,Third,Deny,Now> => x.s ++ a.negative ;
      <Animate,Third,Affirm,Before> => x.s ++ a.previous ;
      _ => nonExist
    }} ;
    RealizeEvent x v p t = {s = case <x.anim,x.person,v.anim,p.sign,t.moment> of {
      <Animate,Third,Animate,Affirm,Now> => x.s ++ v.present ;
      <Animate,Third,Animate,Affirm,Later> => x.s ++ "kata" ++ v.present ;
      <Inanimate,Third,Inanimate,Affirm,Now> => x.s ++ v.present ;
      _ => nonExist
    }} ;
    RealizeCompletedEvent x v p = {s = case <x.anim,x.person,v.anim,p.sign> of {
      <Animate,Third,Animate,Affirm> => x.s ++ v.completed ;
      _ => nonExist
    }} ;
    RealizeTemporalEvent x v r a p t = {s = case <x.anim,x.person,v.anim,p.sign,t.moment> of {
      <Animate,Third,Animate,Affirm,Now> => r.s ++ a.s ++ comma ++ x.s ++ v.present ;
      _ => nonExist
    }} ;
    RealizeCondition x v p y w q t = {s = case <y.anim,y.person,w.anim,q.sign,t.moment> of {
      <Inanimate,Third,Inanimate,Affirm,Now> => condition x v p.sign ++ comma ++ y.s ++ w.present ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => x.s ++ "kackitaw" ++ "kitci" ++ v.conditional ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ "ki" ++ "ta" ++ v.second ;
      _ => nonExist
    }} ;
    RealizeAttribution x v y a ep et p t = {s = case <x.anim,x.person,y.anim,y.person,ep.sign,et.moment,p.sign,t.moment> of {
      <Animate,Third,Inanimate,Third,Affirm,Now,Affirm,Now> => "«" ++ y.quoted ++ a.embedded ++ "»" ++ comma ++ v.s ++ x.s ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ v.s ++ c.s ++ n.s ! c.number ;
      _ => nonExist
    }} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ "tacikew" ++ a.s ;
      _ => nonExist
    }} ;
    RealizeDirective v p = {s = directive v p.sign} ;
    RealizeConditionalDirective v x ev p cp = {s = condition x ev cp.sign ++ comma ++ directive v p.sign} ;
    RealizeClass x k p t = variants {} ;
    RealizeAction x v o p t = variants {} ;
    Mira_Subject = {s = "Mira" ; quoted = "Mira" ; anim = Animate ; person = Third} ;
    Device_Subject = {s = "kitotakan" ; quoted = "Kitotakan" ; anim = Inanimate ; person = Third} ;
    You_Subject = {s = [] ; quoted = [] ; anim = Animate ; person = Second} ;
    Ready_Quality = {positive = "ki" ++ "nisawiw" ; negative = "nama" ++ "ki" ++ "nisawiw" ; previous = nonExist ; embedded = "ki" ++ "nisawitakaniwon"} ;
    Tired_Quality = {positive = "aieskosiw" ; negative = nonExist ; previous = "aieskosi" ++ BIND ++ "pan" ; embedded = nonExist} ;
    Arrive_Event = {present = "takocin" ; completed = "ki" ++ "takocin" ; conditional = "takocike" ; second = nonExist ; anim = Animate} ;
    Return_Event = {present = "pe" ++ "takocin" ; completed = nonExist ; conditional = "pe" ++ "takocik" ; second = nonExist ; anim = Animate} ;
    Rest_Event = {present = "arwepiw" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Animate} ;
    Function_Event = {present = "miroparin" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Inanimate} ;
    Wait_Event = {present = nonExist ; completed = nonExist ; conditional = nonExist ; second = "pehon" ; anim = Animate} ;
    Wait_Practical_Command = {positive = "peho" ; negative = "aka" ++ "peho"} ;
    InHouse_Place = {s = "mikiwam" ++ BIND ++ "ik"} ;
    Meeting_Anchor = {s = "aiarimwaniwoke"} ;
    After_Relation = {s = "ickwa"} ;
    Say_Report = {s = "itew"} ;
    Carry_Action = {s = "miwotaw"} ;
    Book_Noun = {s = table {Singular => "masinahikan" ; Plural => "masinahikan" ++ BIND ++ "a"}} ;
    One_Count = {s = nonExist ; number = Singular} ;
    Two_Count = {s = "nicw" ; number = Plural} ;
    Three_Count = {s = nonExist ; number = Plural} ;
    Positive_Polarity = {sign = Affirm} ;
    Negative_Polarity = {sign = Deny} ;
    Possible_Modal = {mode = Possible} ;
    Obligatory_Modal = {mode = Required} ;
    Present_Time = {moment = Now} ;
    Past_Time = {moment = Before} ;
    Future_Time = {moment = Later} ;
    Lea_Subject = variants {} ;
    Noa_Subject = variants {} ;
    Calm_Quality = variants {} ;
    Absent_Quality = variants {} ;
    Available_Quality = variants {} ;
    Guide_Kind = variants {} ;
    Artist_Kind = variants {} ;
    Scientist_Kind = variants {} ;
    Work_Event = variants {} ;
    Walk_Event = variants {} ;
    Speak_Event = variants {} ;
    Watch_Action = variants {} ;
    Visit_Action = variants {} ;
    Book_Object = variants {} ;
    Document_Object = variants {} ;
    Flower_Object = variants {} ;
    Here_Place = variants {} ;
    There_Place = variants {} ;
    InParis_Place = variants {} ;
    Wait_Command = variants {} ;
    Walk_Command = variants {} ;
    Speak_Command = variants {} ;
}

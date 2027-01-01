-- Practical campaign. Provisional lexical cells and limited grammatical coverage.
concrete DefluensPracticalIku of DefluensPractical = open Prelude in {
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
    condition : {s, quoted : Str ; anim : Animacy ; person : Person} ->
                {present, completed, conditional, second : Str ; anim : Animacy} -> Sign -> Str =
      \x,v,p -> case <x.anim,x.person,v.anim,p> of {
        <Animate,Third,Animate,Affirm> => x.s ++ v.conditional ;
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
      <Animate,Third,Animate,Affirm,Later> => x.s ++ v.present ++ BIND ++ "rniatuq" ;
      <Inanimate,Third,Inanimate,Affirm,Now> => x.s ++ v.present ;
      _ => nonExist
    }} ;
    RealizeCompletedEvent x v p = {s = case <x.anim,x.person,v.anim,p.sign> of {
      <Animate,Third,Animate,Affirm> => x.s ++ v.completed ;
      _ => nonExist
    }} ;
    RealizeTemporalEvent x v r a p t = {s = case <x.anim,x.person,v.anim,p.sign,t.moment> of {
      <Animate,Third,Animate,Affirm,Now> => a.s ++ comma ++ x.s ++ v.present ;
      _ => nonExist
    }} ;
    RealizeCondition x v p y w q t = {s = case <y.anim,y.person,w.anim,q.sign,t.moment> of {
      <Inanimate,Third,Inanimate,Affirm,Now> => condition x v p.sign ++ comma ++ y.s ++ w.present ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => x.s ++ v.present ++ BIND ++ "runnaqtuq" ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ [] ++ v.second ;
      _ => nonExist
    }} ;
    RealizeAttribution x v y a ep et p t = {s = case <x.anim,x.person,y.anim,y.person,ep.sign,et.moment,p.sign,t.moment> of {
      <Animate,Third,Inanimate,Third,Affirm,Now,Affirm,Now> => x.s ++ v.s ++ "«" ++ y.quoted ++ a.embedded ++ "»" ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ n.s ! c.number ++ c.s ++ v.s ;
      _ => nonExist
    }} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ a.s ;
      _ => nonExist
    }} ;
    RealizeDirective v p = {s = directive v p.sign} ;
    RealizeConditionalDirective v x ev p cp = {s = condition x ev cp.sign ++ comma ++ directive v p.sign} ;
    RealizeClass x k p t = variants {} ;
    RealizeAction x v o p t = variants {} ;
    Mira_Subject = {s = "Miira" ; quoted = "Miira" ; anim = Animate ; person = Third} ;
    Device_Subject = {s = "qarasaujaq" ; quoted = "Qarasaujaq" ; anim = Inanimate ; person = Third} ;
    You_Subject = {s = [] ; quoted = [] ; anim = Animate ; person = Second} ;
    Ready_Quality = {positive = "parnasima" ++ BIND ++ "juq" ; negative = "parnasima" ++ BIND ++ "ngituq" ; previous = nonExist ; embedded = "pijariiqtuq"} ;
    Tired_Quality = {positive = "taqatuq" ; negative = nonExist ; previous = "taqa" ++ BIND ++ "lauq" ++ BIND ++ "tuq" ; embedded = nonExist} ;
    Arrive_Event = {present = "tikituq" ; completed = "tiki" ++ BIND ++ "lauq" ++ BIND ++ "tuq" ; conditional = "tiki" ++ BIND ++ "kkuni" ; second = nonExist ; anim = Animate} ;
    Return_Event = {present = "uti" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Animate} ;
    Rest_Event = {present = "sinittuq" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Animate} ;
    Function_Event = {present = "ajunngituq" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Inanimate} ;
    Wait_Event = {present = nonExist ; completed = nonExist ; conditional = nonExist ; second = "utaqqi" ++ BIND ++ "jariaqa" ++ BIND ++ "tutit" ; anim = Animate} ;
    Wait_Practical_Command = {positive = "utaqqi" ++ BIND ++ "git" ; negative = "utaqqi" ++ BIND ++ "ngilutit"} ;
    InHouse_Place = {s = "iglu" ++ BIND ++ "miit" ++ BIND ++ "tuq"} ;
    Meeting_Anchor = {s = "katima" ++ BIND ++ "jariira" ++ BIND ++ "mi"} ;
    After_Relation = {s = []} ;
    Say_Report = {s = "uqaqtuq"} ;
    Carry_Action = {s = "naksasijuq"} ;
    Book_Noun = {s = table {Singular => "uqalimaagaq" ; Plural => "uqalimaaga" ++ BIND ++ "nnik"}} ;
    One_Count = {s = nonExist ; number = Singular} ;
    Two_Count = {s = "marruu" ++ BIND ++ "nnik" ; number = Plural} ;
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

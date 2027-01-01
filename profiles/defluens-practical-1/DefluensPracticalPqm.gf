-- Practical campaign. Provisional lexical cells and limited grammatical coverage.
concrete DefluensPracticalPqm of DefluensPractical = open Prelude in {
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
    Subject = {s : Str ; anim : Animacy ; person : Person} ;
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
        <Animate,Third,Animate,Affirm> => v.conditional ++ x.s ;
        _ => nonExist
      } ;
  lin
    RealizeAttribute x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => a.positive ++ x.s ;
      <Animate,Third,Deny,Now> => a.negative ++ x.s ;
      <Animate,Third,Affirm,Before> => x.s ++ a.previous ;
      _ => nonExist
    }} ;
    RealizeEvent x v p t = {s = case <x.anim,x.person,v.anim,p.sign,t.moment> of {
      <Animate,Third,Animate,Affirm,Now> => x.s ++ v.present ;
      <Animate,Third,Animate,Affirm,Later> => x.s ++ "koti" ++ BIND ++ "-" ++ BIND ++ v.present ;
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
      <Inanimate,Third,Inanimate,Affirm,Now> => condition x v p.sign ++ comma ++ w.present ++ y.s ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => x.s ++ "kisi" ++ BIND ++ "-" ++ BIND ++ v.present ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ "cuwi" ++ v.second ;
      _ => nonExist
    }} ;
    RealizeAttribution x v y a ep et p t = {s = case <x.anim,x.person,y.anim,y.person,ep.sign,et.moment,p.sign,t.moment> of {
      <Animate,Third,Inanimate,Third,Affirm,Now,Affirm,Now> => x.s ++ v.s ++ "«" ++ a.embedded ++ y.s ++ "»" ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ v.s ++ c.s ++ n.s ! c.number ;
      _ => nonExist
    }} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ "iyu" ++ a.s ;
      _ => nonExist
    }} ;
    RealizeDirective v p = {s = directive v p.sign} ;
    RealizeConditionalDirective v x ev p cp = {s = condition x ev cp.sign ++ comma ++ directive v p.sign} ;
    RealizeClass x k p t = variants {} ;
    RealizeAction x v o p t = variants {} ;
    Mira_Subject = {s = "Mira" ; anim = Animate ; person = Third} ;
    Device_Subject = {s = "mosin" ; anim = Inanimate ; person = Third} ;
    You_Subject = {s = [] ; anim = Animate ; person = Second} ;
    Ready_Quality = {positive = "kisacu" ; negative = "ma-te" ++ "kisaciw" ; previous = nonExist ; embedded = "Kisacuwiw"} ;
    Tired_Quality = {positive = "kospone" ; negative = nonExist ; previous = "kospone" ++ BIND ++ "hpon" ; embedded = nonExist} ;
    Arrive_Event = {present = "peciye" ; completed = "peciye" ++ BIND ++ "hpon" ; conditional = "peciya" ++ BIND ++ "t" ; second = nonExist ; anim = Animate} ;
    Return_Event = {present = "apaciye" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Animate} ;
    Rest_Event = {present = "atolahsimu" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Animate} ;
    Function_Event = {present = "woli-pomiye" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Inanimate} ;
    Wait_Event = {present = nonExist ; completed = nonExist ; conditional = nonExist ; second = "ktolaskuwas" ; anim = Animate} ;
    Wait_Practical_Command = {positive = "tolaskuwasi" ++ BIND ++ "n" ; negative = "kat-cu" ++ "tolaskuwasihkoc"} ;
    InHouse_Place = {s = "wikuwamok"} ;
    Meeting_Anchor = {s = "kisi-mawopit"} ;
    After_Relation = {s = "neke"} ;
    Say_Report = {s = "itom"} ;
    Carry_Action = {s = "uckuwiptun" ++ BIND ++ "ol"} ;
    Book_Noun = {s = table {Singular => "wikhikon" ; Plural => "wikhikon" ++ BIND ++ "ol"}} ;
    One_Count = {s = nonExist ; number = Singular} ;
    Two_Count = {s = "nis" ; number = Plural} ;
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

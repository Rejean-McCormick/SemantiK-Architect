-- Practical campaign. Provisional lexical cells and limited grammatical coverage.
concrete DefluensPracticalHur of DefluensPractical = open Prelude in {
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
        <Animate,Third,Animate,Affirm> => "de" ++ v.conditional ++ x.s ;
        _ => nonExist
      } ;
  lin
    RealizeAttribute x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => a.positive ++ x.s ;
      <Animate,Third,Deny,Now> => a.negative ++ x.s ;
      <Animate,Third,Affirm,Before> => a.previous ++ x.s ;
      _ => nonExist
    }} ;
    RealizeEvent x v p t = {s = case <x.anim,x.person,v.anim,p.sign,t.moment> of {
      <Animate,Third,Animate,Affirm,Now> => v.present ++ x.s ;
      <Animate,Third,Animate,Affirm,Later> => v.present ++ x.s ;
      <Inanimate,Third,Inanimate,Affirm,Now> => v.present ++ x.s ;
      _ => nonExist
    }} ;
    RealizeCompletedEvent x v p = {s = case <x.anim,x.person,v.anim,p.sign> of {
      <Animate,Third,Animate,Affirm> => v.completed ++ x.s ;
      _ => nonExist
    }} ;
    RealizeTemporalEvent x v r a p t = {s = case <x.anim,x.person,v.anim,p.sign,t.moment> of {
      <Animate,Third,Animate,Affirm,Now> => a.s ++ r.s ++ comma ++ v.present ++ x.s ;
      _ => nonExist
    }} ;
    RealizeCondition x v p y w q t = {s = case <y.anim,y.person,w.anim,q.sign,t.moment> of {
      <Inanimate,Third,Inanimate,Affirm,Now> => condition x v p.sign ++ comma ++ y.s ++ w.present ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => "innonhȣa" ++ v.present ++ x.s ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ [] ++ v.second ;
      _ => nonExist
    }} ;
    RealizeAttribution x v y a ep et p t = {s = case <x.anim,x.person,y.anim,y.person,ep.sign,et.moment,p.sign,t.moment> of {
      <Animate,Third,Inanimate,Third,Affirm,Now,Affirm,Now> => v.s ++ x.s ++ "«" ++ y.quoted ++ a.embedded ++ "»" ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => v.s ++ x.s ++ comma ++ c.s ++ n.s ! c.number ;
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
    Mira_Subject = {s = "Mira" ; quoted = "Mira" ; anim = Animate ; person = Third} ;
    Device_Subject = {s = "kȣaʿkaȣach" ; quoted = "Kȣaʿkaȣach" ; anim = Inanimate ; person = Third} ;
    You_Subject = {s = [] ; quoted = [] ; anim = Animate ; person = Second} ;
    Ready_Quality = {positive = "aȣatechondi" ; negative = "te" ++ "aȣatechondi" ; previous = nonExist ; embedded = "aȣakaȣa"} ;
    Tired_Quality = {positive = "aȣatonkȣand" ; negative = nonExist ; previous = "aȣatonkȣandi" ++ BIND ++ "nnen" ; embedded = nonExist} ;
    Arrive_Event = {present = "aɩaon" ; completed = "aɩaon" ; conditional = "eɩaon" ; second = nonExist ; anim = Animate} ;
    Return_Event = {present = "te" ++ BIND ++ "kȣe" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Animate} ;
    Rest_Event = {present = "iorhon" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Animate} ;
    Function_Event = {present = "aȣakaȣa" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Inanimate} ;
    Wait_Event = {present = nonExist ; completed = nonExist ; conditional = nonExist ; second = "aiachiataten" ; anim = Animate} ;
    Wait_Practical_Command = {positive = "sehȣen" ; negative = "ennonchien" ++ "echiataten"} ;
    InHouse_Place = {s = "ɩannonskon"} ;
    Meeting_Anchor = {s = "aɩotiesti"} ;
    After_Relation = {s = "andiare"} ;
    Say_Report = {s = "iȣatonk"} ;
    Carry_Action = {s = "aɩarihȣaɩendist"} ;
    Book_Noun = {s = table {Singular => "ɩarihȣa" ; Plural => "ɩarihȣa"}} ;
    One_Count = {s = nonExist ; number = Singular} ;
    Two_Count = {s = "tendi" ; number = Plural} ;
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

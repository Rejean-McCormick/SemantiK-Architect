-- Private practical pilot. Only the documented lexical cells are available.
concrete DefluensPracticalCrj of DefluensPractical = open Prelude in {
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
        <Animate,Third,Animate,Affirm> => [] ++ v.conditional ++ x.s ;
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
      <Animate,Third,Animate,Affirm,Later> => "miin" ++ "kata" ++ v.present ++ x.s ;
      <Inanimate,Third,Inanimate,Affirm,Now> => v.present ++ x.s ;
      _ => nonExist
    }} ;
    RealizeCompletedEvent x v p = {s = case <x.anim,x.person,v.anim,p.sign> of {
      <Animate,Third,Animate,Affirm> => v.completed ++ x.s ;
      _ => nonExist
    }} ;
    RealizeTemporalEvent x v r a p t = {s = case <x.anim,x.person,v.anim,p.sign,t.moment> of {
      <Animate,Third,Animate,Affirm,Now> => r.s ++ a.s ++ comma ++ v.present ++ x.s ;
      _ => nonExist
    }} ;
    RealizeCondition x v p y w q t = {s = case <y.anim,y.person,w.anim,q.sign,t.moment> of {
      <Inanimate,Third,Inanimate,Affirm,Now> => condition x v p.sign ++ comma ++ w.present ++ y.s ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => "miin" ++ "chika" ++ "chii" ++ v.present ++ x.s ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ "chipah" ++ v.second ;
      _ => nonExist
    }} ;
    RealizeAttribution x v y a ep et p t = {s = case <x.anim,x.person,y.anim,y.person,ep.sign,et.moment,p.sign,t.moment> of {
      <Animate,Third,Inanimate,Third,Affirm,Now,Affirm,Now> => v.s ++ x.s ++ "«" ++ a.embedded ++ y.s ++ "»" ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => v.s ++ c.s ++ n.s ! c.number ++ x.s ;
      _ => nonExist
    }} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => "ihtaau" ++ x.s ++ a.s ;
      _ => nonExist
    }} ;
    RealizeDirective v p = {s = directive v p.sign} ;
    RealizeConditionalDirective v x ev p cp = {s = condition x ev cp.sign ++ comma ++ directive v p.sign} ;
    RealizeClass x k p t = variants {} ;
    RealizeAction x v o p t = variants {} ;
    Mira_Subject = {s = "Mira" ; anim = Animate ; person = Third} ;
    Device_Subject = {s = "an" ++ "waach" ; anim = Inanimate ; person = Third} ;
    You_Subject = {s = [] ; anim = Animate ; person = Second} ;
    Ready_Quality = {positive = "weyikaapuu" ; negative = "namui" ++ "weyikaapuu" ; previous = nonExist ; embedded = "Shaash" ++ "aapatin"} ;
    Tired_Quality = {positive = "ayeskusiiu" ; negative = nonExist ; previous = "chii" ++ "ayeskusiiu" ; embedded = nonExist} ;
    Arrive_Event = {present = "takushin" ; completed = "chii" ++ "takushin" ; conditional = "takushihke" ; second = nonExist ; anim = Animate} ;
    Return_Event = {present = "takushin" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Animate} ;
    Rest_Event = {present = "nipaau" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Animate} ;
    Function_Event = {present = "aapatin" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Inanimate} ;
    Wait_Event = {present = nonExist ; completed = nonExist ; conditional = nonExist ; second = "pehuun" ; anim = Animate} ;
    Wait_Practical_Command = {positive = "ekaa" ++ "pitimaa" ; negative = "ekaa" ++ "pehuuh"} ;
    InHouse_Place = {s = "waaskaahiikanihch"} ;
    Meeting_Anchor = {s = "ayiminaanuuhch"} ;
    After_Relation = {s = "kaa" ++ "ishkwaa"} ;
    Say_Report = {s = "itweu"} ;
    Carry_Action = {s = "pimipahtwaau"} ;
    Book_Noun = {s = table {Singular => "masinahiikan" ; Plural => "masinahiikanh"}} ;
    One_Count = {s = nonExist ; number = Singular} ;
    Two_Count = {s = "niishu" ; number = Plural} ;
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

-- Practical campaign. Provisional lexical cells and limited grammatical coverage.
concrete DefluensPracticalMoh of DefluensPractical = open Prelude in {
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
        <Animate,Third,Animate,Affirm> => "tóka’" ++ v.conditional ++ "ne" ++ x.s ;
        _ => nonExist
      } ;
  lin
    RealizeAttribute x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => a.positive ++ "ne" ++ x.s ;
      <Animate,Third,Deny,Now> => a.negative ++ "ne" ++ x.s ;
      <Animate,Third,Affirm,Before> => a.previous ++ "ne" ++ x.s ;
      _ => nonExist
    }} ;
    RealizeEvent x v p t = {s = case <x.anim,x.person,v.anim,p.sign,t.moment> of {
      <Animate,Third,Animate,Affirm,Now> => v.present ++ "ne" ++ x.s ;
      <Animate,Third,Animate,Affirm,Later> => v.present ++ "ne" ++ x.s ;
      <Inanimate,Third,Inanimate,Affirm,Now> => v.present ++ "ne" ++ x.s ;
      _ => nonExist
    }} ;
    RealizeCompletedEvent x v p = {s = case <x.anim,x.person,v.anim,p.sign> of {
      <Animate,Third,Animate,Affirm> => v.completed ++ "ne" ++ x.s ;
      _ => nonExist
    }} ;
    RealizeTemporalEvent x v r a p t = {s = case <x.anim,x.person,v.anim,p.sign,t.moment> of {
      <Animate,Third,Animate,Affirm,Now> => r.s ++ a.s ++ comma ++ v.present ++ "ne" ++ x.s ;
      _ => nonExist
    }} ;
    RealizeCondition x v p y w q t = {s = case <y.anim,y.person,w.anim,q.sign,t.moment> of {
      <Inanimate,Third,Inanimate,Affirm,Now> => condition x v p.sign ++ comma ++ w.present ++ y.s ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => "enwá:ton’" ++ v.present ++ "ne" ++ x.s ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ [] ++ v.second ;
      _ => nonExist
    }} ;
    RealizeAttribution x v y a ep et p t = {s = case <x.anim,x.person,y.anim,y.person,ep.sign,et.moment,p.sign,t.moment> of {
      <Animate,Third,Inanimate,Third,Affirm,Now,Affirm,Now> => v.s ++ "ne" ++ x.s ++ "«" ++ a.embedded ++ y.s ++ "»" ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => v.s ++ "ne" ++ x.s ++ c.s ++ n.s ! c.number ;
      _ => nonExist
    }} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => a.s ++ "ié:te" ++ "ne" ++ x.s ;
      _ => nonExist
    }} ;
    RealizeDirective v p = {s = directive v p.sign} ;
    RealizeConditionalDirective v x ev p cp = {s = condition x ev cp.sign ++ comma ++ directive v p.sign} ;
    RealizeClass x k p t = variants {} ;
    RealizeAction x v o p t = variants {} ;
    Mira_Subject = {s = "Mira" ; anim = Animate ; person = Third} ;
    Device_Subject = {s = "ne" ++ "másin" ; anim = Inanimate ; person = Third} ;
    You_Subject = {s = [] ; anim = Animate ; person = Second} ;
    Ready_Quality = {positive = "iakotateweiennentà:’on" ; negative = "iah" ++ "teiakotateweiennentà:’on" ; previous = nonExist ; embedded = "Ioió’te"} ;
    Tired_Quality = {positive = "teiakohwihsenhé:ion" ; negative = nonExist ; previous = "teiakohwihsenhé:ion" ++ BIND ++ "hne" ; embedded = nonExist} ;
    Arrive_Event = {present = "on’we" ; completed = "wá:on’we" ; conditional = "én:on’we" ; second = nonExist ; anim = Animate} ;
    Return_Event = {present = "enseiahten:ti" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Animate} ;
    Rest_Event = {present = "ietoríhsen" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Animate} ;
    Function_Event = {present = "ioió’te" ; completed = nonExist ; conditional = nonExist ; second = nonExist ; anim = Inanimate} ;
    Wait_Event = {present = nonExist ; completed = nonExist ; conditional = nonExist ; second = "ahserhá:re" ; anim = Animate} ;
    Wait_Practical_Command = {positive = "sahrhá:re" ; negative = "tóhsa" ++ "sahrhá:re"} ;
    InHouse_Place = {s = "kanónhsakon"} ;
    Meeting_Anchor = {s = "wa’akwatkenni’sa"} ;
    After_Relation = {s = "ó:nen" ++ "tsi"} ;
    Say_Report = {s = "ié:rons"} ;
    Carry_Action = {s = "iehá:wi"} ;
    Book_Noun = {s = table {Singular => "kahiatónhsera" ; Plural => "kahiatónhsera"}} ;
    One_Count = {s = nonExist ; number = Singular} ;
    Two_Count = {s = "tékeni" ; number = Plural} ;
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

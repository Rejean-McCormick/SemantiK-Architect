-- Private diagnostic extension. Each new combination requires linguistic review.
concrete DefluensPracticalMoeExtended of DefluensPractical =
  DefluensPracticalMoe - [One_Count, Three_Count, Tired_Quality,
    RealizeLocation, RealizeCompletedEvent, RealizeModalEvent,
    RealizeCountedAction] ** open Prelude in {
  lin
    One_Count = {s = "peiku" ; number = Singular} ;
    Three_Count = {s = "nishtu" ; number = Plural} ;
    Tired_Quality = {positive = "aieshkushiu" ; negative = "apu" ++ "aieshkushit" ; previous = "aieshkushi" ++ BIND ++ "pan" ; embedded = nonExist} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ "tau" ++ a.s ;
      <Animate,Third,Deny,Now> => x.s ++ "apu" ++ "tat" ++ a.s ;
      _ => nonExist
    }} ;
    RealizeCompletedEvent x v p = {s = case <x.anim,x.person,v.anim,p.sign> of {
      <Animate,Third,Animate,Affirm> => x.s ++ v.completed ;
      <Animate,Third,Animate,Deny> => x.s ++ "apu" ++ "ut" ++ "takushinit" ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => x.s ++ "tshi" ++ v.present ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ "tshipa" ++ v.second ;
      <Animate,Third,Animate,Possible,Deny,Now> => x.s ++ "apu" ++ "tshi" ++ "tshiueut" ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ v.s ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Deny,Now> => x.s ++ "apu" ++ "takunamut" ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Affirm,Before> => x.s ++ v.s ++ BIND ++ "pan" ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Affirm,Later> => x.s ++ "tshika" ++ v.s ++ c.s ++ n.s ! c.number ;
      _ => nonExist
    }} ;
}

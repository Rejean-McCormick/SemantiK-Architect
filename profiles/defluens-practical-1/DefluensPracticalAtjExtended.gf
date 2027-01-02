-- Private diagnostic extension. Each new combination requires linguistic review.
concrete DefluensPracticalAtjExtended of DefluensPractical =
  DefluensPracticalAtj - [One_Count, Three_Count, Tired_Quality,
    RealizeLocation, RealizeCompletedEvent, RealizeModalEvent,
    RealizeCountedAction] ** open Prelude in {
  lin
    One_Count = {s = "peikw" ; number = Singular} ;
    Three_Count = {s = "nicto" ; number = Plural} ;
    Tired_Quality = {positive = "aieskosiw" ; negative = "nama" ++ "aieskosiw" ; previous = "aieskosi" ++ BIND ++ "pan" ; embedded = nonExist} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ "tacikew" ++ a.s ;
      <Animate,Third,Deny,Now> => x.s ++ "nama" ++ "tacikew" ++ a.s ;
      _ => nonExist
    }} ;
    RealizeCompletedEvent x v p = {s = case <x.anim,x.person,v.anim,p.sign> of {
      <Animate,Third,Animate,Affirm> => x.s ++ v.completed ;
      <Animate,Third,Animate,Deny> => x.s ++ "nama" ++ v.completed ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => x.s ++ "kackitaw" ++ "kitci" ++ v.conditional ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ "ki" ++ "ta" ++ v.second ;
      <Animate,Third,Animate,Possible,Deny,Now> => x.s ++ "nama" ++ "kackitaw" ++ "kitci" ++ v.conditional ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ v.s ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Deny,Now> => x.s ++ "nama" ++ v.s ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Affirm,Before> => x.s ++ "ki" ++ v.s ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Affirm,Later> => x.s ++ "kata" ++ v.s ++ c.s ++ n.s ! c.number ;
      _ => nonExist
    }} ;
}

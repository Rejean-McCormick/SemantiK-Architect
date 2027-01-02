-- Private diagnostic extension. Each new combination requires linguistic review.
concrete DefluensPracticalCrjExtended of DefluensPractical =
  DefluensPracticalCrj - [One_Count, Three_Count, Tired_Quality,
    RealizeLocation, RealizeCompletedEvent, RealizeModalEvent,
    RealizeCountedAction] ** open Prelude in {
  lin
    One_Count = {s = "peyakw" ; number = Singular} ;
    Three_Count = {s = "nishtu" ; number = Plural} ;
    Tired_Quality = {positive = "ayeskusiiu" ; negative = "namui" ++ "ayeskusiiu" ; previous = "chii" ++ "ayeskusiiu" ; embedded = nonExist} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => "ihtaau" ++ x.s ++ a.s ;
      <Animate,Third,Deny,Now> => "namui" ++ "ihtaau" ++ x.s ++ a.s ;
      _ => nonExist
    }} ;
    RealizeCompletedEvent x v p = {s = case <x.anim,x.person,v.anim,p.sign> of {
      <Animate,Third,Animate,Affirm> => v.completed ++ x.s ;
      <Animate,Third,Animate,Deny> => "namui" ++ "uhchi" ++ v.completed ++ x.s ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => "miin" ++ "chika" ++ "chii" ++ v.present ++ x.s ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ "chipah" ++ v.second ;
      <Animate,Third,Animate,Possible,Deny,Now> => "namui" ++ "miin" ++ "chika" ++ "chii" ++ v.present ++ x.s ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => v.s ++ c.s ++ n.s ! c.number ++ x.s ;
      <Animate,Third,Deny,Now> => "namui" ++ v.s ++ c.s ++ n.s ! c.number ++ x.s ;
      <Animate,Third,Affirm,Before> => "chii" ++ v.s ++ c.s ++ n.s ! c.number ++ x.s ;
      <Animate,Third,Affirm,Later> => "chika" ++ v.s ++ c.s ++ n.s ! c.number ++ x.s ;
      _ => nonExist
    }} ;
}

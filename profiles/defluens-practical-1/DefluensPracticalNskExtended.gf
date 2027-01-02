-- Private diagnostic extension. Each new combination requires linguistic review.
concrete DefluensPracticalNskExtended of DefluensPractical =
  DefluensPracticalNsk - [One_Count, Three_Count, Tired_Quality,
    RealizeLocation, RealizeCompletedEvent, RealizeModalEvent,
    RealizeCountedAction] ** open Prelude in {
  lin
    One_Count = {s = "paayikw" ; number = Singular} ;
    Three_Count = {s = "nistu" ; number = Plural} ;
    Tired_Quality = {positive = "aayaaskusuw" ; negative = "nama" ++ "aayaaskusuw" ; previous = "chii-aayaaskusuw" ; embedded = nonExist} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ "taaw" ++ a.s ;
      <Animate,Third,Deny,Now> => x.s ++ "nama" ++ "taaw" ++ a.s ;
      _ => nonExist
    }} ;
    RealizeCompletedEvent x v p = {s = case <x.anim,x.person,v.anim,p.sign> of {
      <Animate,Third,Animate,Affirm> => x.s ++ v.completed ;
      <Animate,Third,Animate,Deny> => x.s ++ "nama" ++ v.completed ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => x.s ++ "chiki-chii" ++ BIND ++ "-" ++ BIND ++ v.present ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ "chipa" ++ BIND ++ "-" ++ BIND ++ v.second ;
      <Animate,Third,Animate,Possible,Deny,Now> => x.s ++ "nama" ++ "chiki-chii" ++ BIND ++ "-" ++ BIND ++ v.present ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ v.s ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Deny,Now> => x.s ++ "nama" ++ v.s ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Affirm,Before> => x.s ++ "chii-" ++ BIND ++ v.s ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Affirm,Later> => x.s ++ "chiki-" ++ BIND ++ v.s ++ c.s ++ n.s ! c.number ;
      _ => nonExist
    }} ;
}

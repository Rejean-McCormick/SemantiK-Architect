-- Private diagnostic extension. Each new combination requires linguistic review.
concrete DefluensPracticalAbeExtended of DefluensPractical =
  DefluensPracticalAbe - [One_Count, Three_Count, RealizeLocation,
    RealizeModalEvent, RealizeCountedAction] ** open Prelude in {
  lin
    One_Count = {s = "pazegw" ; number = Singular} ;
    Three_Count = {s = "nas" ; number = Plural} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ "ao" ++ a.s ;
      <Animate,Third,Deny,Now> => x.s ++ "ôda" ++ "aiwi" ++ a.s ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => x.s ++ "kizi" ++ v.present ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ "k'aiagô" ++ v.second ;
      <Animate,Third,Animate,Possible,Deny,Now> => x.s ++ "ôda" ++ "kizi" ++ v.present ++ BIND ++ "wi" ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ v.s ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Deny,Now> => x.s ++ "ôda" ++ v.s ++ BIND ++ "wi" ++ c.s ++ n.s ! c.number ;
      _ => nonExist
    }} ;
}

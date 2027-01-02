-- Private diagnostic extension. Each new combination requires linguistic review.
concrete DefluensPracticalPqmExtended of DefluensPractical =
  DefluensPracticalPqm - [One_Count, Three_Count, Tired_Quality,
    RealizeLocation, RealizeModalEvent, RealizeCountedAction] ** open Prelude in {
  lin
    One_Count = {s = "pesqon" ; number = Singular} ;
    Three_Count = {s = "nohonul" ; number = Plural} ;
    Tired_Quality = {positive = "kospone" ; negative = "ma-te" ++ "kosponew" ; previous = "kospone" ++ BIND ++ "hpon" ; embedded = nonExist} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ "iyu" ++ a.s ;
      <Animate,Third,Deny,Now> => x.s ++ "ma-te" ++ "ihiw" ++ a.s ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => x.s ++ "kisi" ++ BIND ++ "-" ++ BIND ++ v.present ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ "cuwi" ++ v.second ;
      <Animate,Third,Animate,Possible,Deny,Now> => x.s ++ "ma-te" ++ "kisi" ++ BIND ++ "-" ++ BIND ++ "apaciyew" ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ (case c.number of {Singular => "uckuwiptun" ; Plural => v.s}) ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Deny,Now> => x.s ++ "ma-te" ++ "uckuwiptuwonol" ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Affirm,Later> => x.s ++ "koti-" ++ BIND ++ v.s ++ c.s ++ n.s ! c.number ;
      _ => nonExist
    }} ;
}

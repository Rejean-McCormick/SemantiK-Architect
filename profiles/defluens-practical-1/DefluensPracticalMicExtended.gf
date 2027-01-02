-- Private diagnostic extension. Each new combination requires linguistic review.
concrete DefluensPracticalMicExtended of DefluensPractical =
  DefluensPracticalMic - [Three_Count, Tired_Quality, RealizeLocation,
    RealizeModalEvent, RealizeCountedAction] ** open Prelude in {
  lin
    Three_Count = {s = "nemigl" ; number = Plural} ;
    Tired_Quality = {positive = "gispnet" ; negative = "mu" ++ "gispnegw" ; previous = "gispnet" ++ BIND ++ "'p" ; embedded = nonExist} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ "eig" ++ a.s ;
      <Animate,Third,Deny,Now> => x.s ++ "mu" ++ "eigw" ++ a.s ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => x.s ++ "gisi" ++ BIND ++ v.present ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ "amujpa" ++ v.second ;
      <Animate,Third,Animate,Possible,Deny,Now> => x.s ++ "mu" ++ "gisi" ++ BIND ++ "apaja'sigw" ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ v.s ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Deny,Now> => x.s ++ "mu" ++ "alawlatmugl" ++ c.s ++ n.s ! c.number ;
      _ => nonExist
    }} ;
}

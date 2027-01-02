-- Private diagnostic extension. Each new combination requires linguistic review.
concrete DefluensPracticalAlqExtended of DefluensPractical =
  DefluensPracticalAlq - [One_Count, Three_Count, Count,
    Two_Count, Tired_Quality, RealizeLocation,
    RealizeCompletedEvent, RealizeModalEvent, RealizeCountedAction] ** open Prelude in {
  param ObjectEnding = Bare | PluralEnding ;
  lincat Count = {s : Str ; number : Number ; ending : ObjectEnding} ;
  lin
    One_Count = {s = "pejik" ; ending = Bare ; number = Singular} ;
    Three_Count = {s = "niswi" ; ending = PluralEnding ; number = Plural} ;
    Two_Count = {s = "nij" ; ending = Bare ; number = Plural} ;
    Tired_Quality = {positive = "aiekosi" ; negative = "kawin" ++ "aiekosisi" ; previous = "aiekosi" ++ BIND ++ "ban" ; embedded = nonExist} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => a.s ++ "api" ++ x.s ;
      <Animate,Third,Deny,Now> => a.s ++ "kawin" ++ "apisi" ++ x.s ;
      _ => nonExist
    }} ;
    RealizeCompletedEvent x v p = {s = case <x.anim,x.person,v.anim,p.sign> of {
      <Animate,Third,Animate,Affirm> => x.s ++ v.completed ;
      <Animate,Third,Animate,Deny> => x.s ++ "kawin" ++ "ki" ++ "tagocinsi" ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => x.s ++ "gackito" ++ "kitci" ++ v.present ++ BIND ++ "tc" ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ "ki" ++ "ta" ++ v.second ;
      <Animate,Third,Animate,Possible,Deny,Now> => x.s ++ "kawin" ++ "gackitosi" ++ "kitci" ++ v.present ++ BIND ++ "tc" ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ (case c.ending of {Bare => v.s ; PluralEnding => v.s ++ BIND ++ "an"}) ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Affirm,Before> => x.s ++ "o" ++ "ki" ++ "pitonan" ++ c.s ++ n.s ! c.number ;
      <Animate,Third,Affirm,Later> => x.s ++ "o" ++ "ka" ++ "pitonan" ++ c.s ++ n.s ! c.number ;
      _ => nonExist
    }} ;
}

-- Private diagnostic extension. Each new combination requires linguistic review.
concrete DefluensPracticalIkuExtended of DefluensPractical =
  DefluensPracticalIku - [One_Count, Three_Count, Count,
    CountN, Two_Count, Book_Noun,
    Tired_Quality, RealizeLocation, RealizeCompletedEvent,
    RealizeModalEvent, RealizeCountedAction] ** open Prelude in {
  param BookNumber = SingleBook | TwoBooks | SeveralBooks ;
  lincat
    CountN = {s : BookNumber => Str} ;
    Count = {s : Str ; number : BookNumber} ;
  lin
    One_Count = {s = "atausirmik" ; number = SingleBook} ;
    Three_Count = {s = "pingasunik" ; number = SeveralBooks} ;
    Two_Count = {s = "marruu" ++ BIND ++ "nnik" ; number = TwoBooks} ;
    Book_Noun = {s = table {
      SingleBook => "uqalimaagarmik" ;
      TwoBooks => "uqalimaagannik" ;
      SeveralBooks => "uqalimaaganik"
    }} ;
    Tired_Quality = {positive = "taqatuq" ; negative = "taqangittuq" ; previous = "taqa" ++ BIND ++ "lauq" ++ BIND ++ "tuq" ; embedded = nonExist} ;
    RealizeLocation x a p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ a.s ;
      <Animate,Third,Deny,Now> => x.s ++ "iglumiinngittuq" ;
      _ => nonExist
    }} ;
    RealizeCompletedEvent x v p = {s = case <x.anim,x.person,v.anim,p.sign> of {
      <Animate,Third,Animate,Affirm> => x.s ++ v.completed ;
      <Animate,Third,Animate,Deny> => x.s ++ "tikilaunngittuq" ;
      _ => nonExist
    }} ;
    RealizeModalEvent x v m p t = {s = case <x.anim,x.person,v.anim,m.mode,p.sign,t.moment> of {
      <Animate,Third,Animate,Possible,Affirm,Now> => x.s ++ v.present ++ BIND ++ "runnaqtuq" ;
      <Animate,Second,Animate,Required,Affirm,Now> => x.s ++ [] ++ v.second ;
      <Animate,Third,Animate,Possible,Deny,Now> => x.s ++ v.present ++ BIND ++ "runnanngittuq" ;
      _ => nonExist
    }} ;
    RealizeCountedAction x v n c p t = {s = case <x.anim,x.person,p.sign,t.moment> of {
      <Animate,Third,Affirm,Now> => x.s ++ n.s ! c.number ++ c.s ++ v.s ;
      <Animate,Third,Deny,Now> => x.s ++ n.s ! c.number ++ c.s ++ "naksasinngittuq" ;
      <Animate,Third,Affirm,Before> => x.s ++ n.s ! c.number ++ c.s ++ "naksasilauqtuq" ;
      <Animate,Third,Affirm,Later> => x.s ++ n.s ! c.number ++ c.s ++ "naksasiniaqtuq" ;
      _ => nonExist
    }} ;
}

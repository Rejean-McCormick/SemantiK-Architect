-- Private diagnostic extension. Each new combination requires linguistic review.
concrete DefluensPracticalHurExtended of DefluensPractical =
  DefluensPracticalHur - [One_Count, Three_Count] ** open Prelude in {
  lin
    One_Count = {s = "skat" ; number = Singular} ;
    Three_Count = {s = "achink" ; number = Plural} ;
}

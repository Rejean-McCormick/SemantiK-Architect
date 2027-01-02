-- Private diagnostic extension. Each new combination requires linguistic review.
concrete DefluensPracticalMohExtended of DefluensPractical =
  DefluensPracticalMoh - [One_Count, Three_Count] ** open Prelude in {
  lin
    One_Count = {s = "énskat" ; number = Singular} ;
    Three_Count = {s = "áhsen" ; number = Plural} ;
}

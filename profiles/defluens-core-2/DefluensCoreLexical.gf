-- Adds lexical constants without changing Core 1's operation signatures.
abstract DefluensCoreLexical = DefluensCore ** {
  fun
    Tired_Quality : Quality ;
    Arrive_Event, Return_Event : EventV ;
    InHouse_Place : Place ;
}

-- Additive practical candidate. Arguments are bound through the SemantiK bridge.
abstract DefluensPractical = DefluensCore ** {
  cat CountN ; Count ; TimeAnchor ; TimeRelation ; Modal ; ReportV ;
  fun
    RealizeCompletedEvent : Subject -> EventV -> Polarity -> Output ;
    RealizeTemporalEvent : Subject -> EventV -> TimeRelation -> TimeAnchor -> Polarity -> TimeRef -> Output ;
    RealizeModalEvent : Subject -> EventV -> Modal -> Polarity -> TimeRef -> Output ;
    RealizeCountedAction : Subject -> ActionV2 -> CountN -> Count -> Polarity -> TimeRef -> Output ;
    RealizeCondition : Subject -> EventV -> Polarity -> Subject -> EventV -> Polarity -> TimeRef -> Output ;
    RealizeAttribution : Subject -> ReportV -> Subject -> Quality -> Polarity -> TimeRef -> Polarity -> TimeRef -> Output ;
    RealizeConditionalDirective : CommandV -> Subject -> EventV -> Polarity -> Polarity -> Output ;
    Device_Subject, You_Subject : Subject ;
    Tired_Quality : Quality ;
    Arrive_Event, Return_Event, Rest_Event, Function_Event, Wait_Event : EventV ;
    Wait_Practical_Command : CommandV ;
    InHouse_Place : Place ;
    Meeting_Anchor : TimeAnchor ;
    After_Relation : TimeRelation ;
    Possible_Modal, Obligatory_Modal : Modal ;
    Say_Report : ReportV ;
    Book_Noun : CountN ;
    One_Count, Two_Count, Three_Count : Count ;
}

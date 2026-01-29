namespace Nubimancy.SportsBroadcasting.Promotion;

page 55011 "Campaign City Targets Subform"
{
    Caption = 'City Targets';
    PageType = ListPart;
    SourceTable = "Campaign City Target";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(CityTargetsGroup)
            {
                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the target city code.';
                }
                field("City Name"; Rec."City Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city name.';
                }
                field("Delayed Distribution"; Rec."Delayed Distribution")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether distribution is delayed for this city.';
                }
                field("Distribution Date"; Rec."Distribution Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the distribution date for this city.';
                }
                field("Cultural Validation Status"; Rec."Cultural Validation Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cultural validation status for this city.';
                }
                field("Validation Notes"; Rec."Validation Notes")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies validation notes for this city.';
                }
            }
        }
    }
}

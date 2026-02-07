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
                }
                field("City Name"; Rec."City Name")
                {
                    ApplicationArea = All;
                }
                field("Delayed Distribution"; Rec."Delayed Distribution")
                {
                    ApplicationArea = All;
                }
                field("Distribution Date"; Rec."Distribution Date")
                {
                    ApplicationArea = All;
                }
                field("Cultural Validation Status"; Rec."Cultural Validation Status")
                {
                    ApplicationArea = All;
                }
                field("Validation Notes"; Rec."Validation Notes")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}

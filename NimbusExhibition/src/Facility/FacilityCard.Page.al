namespace Nubimancy.Exhibition.Facility;

page 82021 "Facility Card"
{
    Caption = 'Facility Card';
    PageType = Card;
    AboutTitle = 'About Facility';
    AboutText = 'View and edit detailed information for a facility. Configure facility type, location, capacity, daily rates, maintenance schedules, and availability. Navigate related records using the navigation pane.';
    SourceTable = "Facility Profile";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for the facility.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the facility.';
                }
                field("Facility Type"; Rec."Facility Type")
                {
                    ApplicationArea = All;
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the facility is currently active and available for booking.';
                }
            }
            group(Details)
            {
                Caption = 'Details';

                field("City Code"; Rec."City Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the city code where the facility is located.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field(Capacity; Rec.Capacity)
                {
                    ApplicationArea = All;
                }
                field("Daily Rate"; Rec."Daily Rate")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    MultiLine = true;
                }
                field("Maintenance Schedule"; Rec."Maintenance Schedule")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}

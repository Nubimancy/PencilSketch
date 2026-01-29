namespace Nubimancy.Exhibition.Facility;

page 82021 "Facility Card"
{
    Caption = 'Facility Card';
    PageType = Card;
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
                    ToolTip = 'Specifies the type of facility (Arena, Preserve, Workshop, Classroom, Venue).';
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
                    ToolTip = 'Specifies the location code for the facility.';
                }
                field(Capacity; Rec.Capacity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum capacity of the facility.';
                }
                field("Daily Rate"; Rec."Daily Rate")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the daily rental rate for the facility.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies additional details about the facility.';
                    MultiLine = true;
                }
                field("Maintenance Schedule"; Rec."Maintenance Schedule")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maintenance schedule for the facility.';
                }
            }
        }
    }
}

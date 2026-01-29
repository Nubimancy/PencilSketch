namespace Nubimancy.Exhibition.Facility;

page 82020 "Facility List"
{
    Caption = 'Facility List';
    PageType = List;
    SourceTable = "Facility Profile";
    CardPageId = "Facility Card";
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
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
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the facility is currently active and available for booking.';
                }
            }
        }
    }
}

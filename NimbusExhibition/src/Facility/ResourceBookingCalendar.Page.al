namespace Nubimancy.Exhibition.Facility;

using Nubimancy.Exhibition.Event;

page 82022 "Resource Booking Calendar"
{
    Caption = 'Resource Booking Calendar';
    PageType = List;
    SourceTable = "Event Schedule Entry";
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                }
                field("Resource No."; Rec."Resource No.")
                {
                    ApplicationArea = All;
                }
                field("Schedule Date"; Rec."Schedule Date")
                {
                    ApplicationArea = All;
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        // Default filter to show entries with resources assigned
        if Rec.GetFilter("Resource No.") = '' then
            Rec.SetFilter("Resource No.", '<>%1', '');
    end;
}

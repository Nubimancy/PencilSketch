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
                    ToolTip = 'Specifies the unique identifier for the schedule entry.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the event number this schedule entry belongs to.';
                }
                field("Resource No."; Rec."Resource No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the resource assigned to this scheduled activity.';
                }
                field("Schedule Date"; Rec."Schedule Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date of the scheduled activity.';
                }
                field("Start Time"; Rec."Start Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the start time of the scheduled activity.';
                }
                field("End Time"; Rec."End Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the end time of the scheduled activity.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the scheduled activity.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location code for the scheduled activity.';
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

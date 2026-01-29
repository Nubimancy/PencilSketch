namespace Nubimancy.Exhibition.Setup;

page 82000 "Exhibition Setup"
{
    Caption = 'Exhibition Setup';
    PageType = Card;
    SourceTable = ExhibitionSetup;
    ApplicationArea = All;
    UsageCategory = Administration;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Default Event Location Code"; Rec."Default Event Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default location code for events.';
                }
            }
            group(NumberSeries)
            {
                Caption = 'Number Series';

                field("Event Nos."; Rec."Event Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for events.';
                }
                field("Registration Nos."; Rec."Registration Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for registrations.';
                }
                field("Facility Nos."; Rec."Facility Nos.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number series for facilities.';
                }
            }
            group(Registration)
            {
                Caption = 'Registration';

                field("Enable Waitlist Management"; Rec."Enable Waitlist Management")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether waitlist management is enabled for registrations.';
                }
                field("Auto-Confirm Registrations"; Rec."Auto-Confirm Registrations")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether registrations are automatically confirmed.';
                }
                field("Default Registration Fee"; Rec."Default Registration Fee")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default fee for event registrations.';
                }
            }
            group(Facility)
            {
                Caption = 'Facility';

                field("Facility Booking Lead Time"; Rec."Facility Booking Lead Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the minimum number of days required to book a facility in advance.';
                }
                field("Max Event Duration Days"; Rec."Max Event Duration Days")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum duration in days for a single event.';
                }
            }
            group(Patron)
            {
                Caption = 'Patron';

                field("Default Patron Classification"; Rec."Default Patron Classification")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the default classification for new patrons.';
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec."Primary Key" := '';
            Rec.Insert();
        end;
    end;
}

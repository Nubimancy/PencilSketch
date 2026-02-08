namespace Nubimancy.Exhibition.Setup;

page 82000 ExhibitionSetup
{
    Caption = 'Exhibition Setup';
    PageType = Card;
    AboutTitle = 'About Exhibition Setup';
    AboutText = 'Configure system-wide settings for Nimbus Exhibition module. Manage default values, number series for events and facilities, registration settings, facility booking parameters, and patron classifications.';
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
                }
            }
            group(NumberSeries)
            {
                Caption = 'Number Series';

                field("Event Nos."; Rec."Event Nos.")
                {
                    ApplicationArea = All;
                }
                field("Registration Nos."; Rec."Registration Nos.")
                {
                    ApplicationArea = All;
                }
                field("Facility Nos."; Rec."Facility Nos.")
                {
                    ApplicationArea = All;
                }
            }
            group(Registration)
            {
                Caption = 'Registration';

                field("Enable Waitlist Management"; Rec."Enable Waitlist Management")
                {
                    ApplicationArea = All;
                }
                field("Auto-Confirm Registrations"; Rec."Auto-Confirm Registrations")
                {
                    ApplicationArea = All;
                }
                field("Default Registration Fee"; Rec."Default Registration Fee")
                {
                    ApplicationArea = All;
                }
            }
            group(Facility)
            {
                Caption = 'Facility';

                field("Facility Booking Lead Time"; Rec."Facility Booking Lead Time")
                {
                    ApplicationArea = All;
                }
                field("Max Event Duration Days"; Rec."Max Event Duration Days")
                {
                    ApplicationArea = All;
                }
            }
            group(Patron)
            {
                Caption = 'Patron';

                field("Default Patron Classification"; Rec."Default Patron Classification")
                {
                    ApplicationArea = All;
                }
            }
            group(PatronTiers)
            {
                Caption = 'Patron Tier Thresholds';

                field("Platinum Event Threshold"; Rec."Platinum Event Threshold")
                {
                    ApplicationArea = All;
                }
                field("Gold Event Threshold"; Rec."Gold Event Threshold")
                {
                    ApplicationArea = All;
                }
                field("Silver Event Threshold"; Rec."Silver Event Threshold")
                {
                    ApplicationArea = All;
                }
                field("Platinum Donation Threshold"; Rec."Platinum Donation Threshold")
                {
                    ApplicationArea = All;
                }
                field("Gold Donation Threshold"; Rec."Gold Donation Threshold")
                {
                    ApplicationArea = All;
                }
                field("Silver Donation Threshold"; Rec."Silver Donation Threshold")
                {
                    ApplicationArea = All;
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

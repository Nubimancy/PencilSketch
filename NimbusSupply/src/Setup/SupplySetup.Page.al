namespace Nubimancy.Supply.Setup;

using Nubimancy.Supply.Logistics;

/// <summary>
/// Configuration page for Nimbus Supply module settings.
/// </summary>
page 81000 SupplySetup
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = SupplySetup;
    Caption = 'Supply Setup';
    AboutTitle = 'About Supply Setup';
    AboutText = 'Configure system-wide settings for Nimbus Supply module. Enable or disable features like route planning and logistics tracking, and set default values for routes and transport modes.';
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Enable Route Planning"; Rec."Enable Route Planning")
                {
                    ApplicationArea = All;
                }
                field("Enable Logistics Tracking"; Rec."Enable Logistics Tracking")
                {
                    ApplicationArea = All;
                }
            }
            group(Defaults)
            {
                Caption = 'Defaults';

                field("Default Route Difficulty"; Rec."Default Route Difficulty")
                {
                    ApplicationArea = All;
                }
                field("Default Transport Mode"; Rec."Default Transport Mode")
                {
                    ApplicationArea = All;
                }
                field("Auto-Calculate Route Costs"; Rec."Auto-Calculate Route Costs")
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
